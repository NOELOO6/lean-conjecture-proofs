#include <algorithm>
#include <array>
#include <cstdint>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

using Byte = std::uint8_t;
using Wide = std::uint64_t;
using Index = std::uint32_t;
using Bytes = std::vector<Byte>;
namespace fs = std::filesystem;
constexpr Index leafFlag = Index{1} << 31, lossFlag = Index{3} << 30;

static Bytes load(const fs::path& path, size_t width) {
    auto size=fs::file_size(path);
    if (size%width) throw std::runtime_error("unaligned source file");
    Bytes data(size);
    std::ifstream input(path,std::ios::binary);
    if (!input.read(reinterpret_cast<char*>(data.data()),size)) throw std::runtime_error("short file");
    return data;
}
static Wide field(const Byte* p,unsigned length) {
    Wide value=0;
    for (unsigned j=0;j<length;++j) value|=Wide(p[j])<<(8*j);
    return value;
}
static void add(Byte& dst, unsigned value) { dst=Byte((dst+value)%11); }

int main(int argc,char** argv) {
    if (argc!=3 && argc!=4) return 2;
    fs::path path(argv[1]);
    Index bound=std::stoul(argv[2]);
    auto graph=load(path/"graph.bin",28), leaves=load(path/"receipts.terms",18), losses=load(path/"deletions.bin",21);
    Bytes nodeWeight(graph.size()/28), leafWeight(leaves.size()/18), lossWeight(losses.size()/21);
    Wide rootx,last,rootid,expected;
    std::ifstream ans(path/"answers");
    if (!(ans>>rootx>>last>>rootid>>expected)||rootid+1!=nodeWeight.size()) throw std::runtime_error("unexpected root");
    // A single incoming edge per non-root vertex makes a local parent witness sufficient.
    const size_t n=nodeWeight.size(), l=leafWeight.size();
    Bytes incoming(n+l+lossWeight.size(),0);
    auto flat=[&](Index ref)->size_t {
        if (ref>=lossFlag) {if (ref-lossFlag>=lossWeight.size()) throw std::runtime_error("bad loss");return n+l+(ref-lossFlag);}
        if (ref>=leafFlag) {if (ref-leafFlag>=l) throw std::runtime_error("bad leaf");return n+(ref-leafFlag);}
        if (ref>=n) throw std::runtime_error("bad node");
        return ref;
    };
    for (size_t j=0;j<n;++j) {
        const auto* row=graph.data()+28*j;
        for (auto k:{20u,24u}) {
            if (++incoming.at(flat(field(row+k,4)))!=1) throw std::runtime_error("more than one parent");
        }
    }
    for (size_t j=0;j<incoming.size();++j)
        if (incoming[j]!=(j==rootid?0:1)) throw std::runtime_error("missing or unexpected parent");
    std::cout<<"checked single-parent relation for "<<incoming.size()<<" vertices and "<<2*n<<" child references\n";
    nodeWeight.at(rootid)=1;
    auto attach=[&](Index ref,Index parent,Byte v) {
        if (ref>=lossFlag) add(lossWeight.at(ref-lossFlag),v);
        else if (ref>=leafFlag) add(leafWeight.at(ref-leafFlag),v);
        else {
            if (ref>=parent) throw std::runtime_error("forward arithmetic reference");
            add(nodeWeight.at(ref),v);
        }
    };
    for (size_t id=nodeWeight.size();id-- > 0;) {
        if (!nodeWeight[id]) continue;
        auto p=graph.data()+28*id;
        attach(field(p+20,4),id,nodeWeight[id]);
        attach(field(p+24,4),id,11-nodeWeight[id]);
    }
    unsigned residue=0,rankExpected=0,rankConstant=0;
    for (size_t i=0;i<leafWeight.size();++i) residue=(residue+leafWeight[i]*(field(leaves.data()+18*i+10,7)%11))%11;
    std::vector<bool> flags(bound+1,true);
    flags[0]=flags[1]=false;
    std::vector<Index> primes;
    for (Index n=2;n<=bound;++n) if (flags[n]) {
        primes.push_back(n);
        if (n<=bound/n) for (Index j=n*n;j<=bound;j+=n) flags[j]=false;
    }
    const Index maxRank=134217728;
    Bytes rankWeights;
    std::vector<Wide> grid;
    std::array<size_t,3> usedRows{},rawRows{},rawTerms{},activeTerms{};
    auto putRank=[&](Wide q,Byte weight) {
        if (q>=maxRank) throw std::runtime_error("unexpected large rank");
        if (q>=rankWeights.size()) rankWeights.resize(std::min<size_t>(maxRank, std::max<size_t>(q+1, 2*rankWeights.size()+1)));
        add(rankWeights[q],weight);
    };
    for (size_t i=0;i<lossWeight.size();++i) {
        const auto* p=losses.data()+21*i;
        const Wide x=field(p,7),v=field(p+13,7);
        const Index a=field(p+7,3),b=field(p+10,3),kind=p[20];
        if (kind>2||b>bound) throw std::runtime_error("invalid deletion");
        const auto weight=lossWeight[i];
        ++rawRows[kind];
        const Index l=std::upper_bound(primes.begin(),primes.end(),a)-primes.begin();
        const Index h=std::upper_bound(primes.begin(),primes.end(),b)-primes.begin();
        rawTerms[kind]+=h-l;
        if (!weight) continue;
        ++usedRows[kind]; activeTerms[kind]+=h-l;
        residue=(residue+weight*(v%11))%11;
        if (kind<2) rankExpected=(rankExpected+weight*(v%11))%11;
        if (kind==0) { putRank(a,11-weight);putRank(b,weight);continue; }
        for (Index j=l;j<h;++j) {
            Wide t=x/primes[j];
            if (kind==2) {
                if (!j||t>=(Wide{1}<<40)||j>=(Index{1}<<20)) throw std::runtime_error("packed query overflow");
                grid.push_back(((t<<20)|j)*16+weight);
            } else if (t) {
                rankConstant=(rankConstant+weight)%11;
                if (t>=primes[j]) { putRank(t,weight);rankConstant=(rankConstant+(11-weight)*(j%11))%11; }
            }
        }
    }
    if (residue!=expected%11) throw std::runtime_error("weighted root did not reproduce the original value");
    size_t rankCount=0,maxUsed=0;
    for (size_t j=0;j<rankWeights.size();++j) if (rankWeights[j]) {++rankCount;maxUsed=j;}
    std::vector<bool> sieve(maxUsed+1,true);
    if (sieve.size()>0) sieve[0]=false;
    if (sieve.size()>1) sieve[1]=false;
    for (size_t p=2;p<=maxUsed/p;++p) if (sieve[p])
        for (size_t m=p*p;m<=maxUsed;m+=p) sieve[m]=false;
    unsigned check=rankConstant,pi=0;
    for (size_t t=0;t<=maxUsed;++t) {
        pi+=sieve[t];
        if (t<rankWeights.size()) check=(check+rankWeights[t]*(pi%11))%11;
    }
    if (check!=rankExpected) throw std::runtime_error("independent prime rank expansion disagreed");
    unsigned suffix=0, suffixCheck=rankConstant;
    size_t nonzeroPrimeWeights=0;
    for (size_t t=maxUsed+1;t-- > 0;) {
        if (t<rankWeights.size()) suffix=(suffix+rankWeights[t])%11;
        if (sieve[t]) {
            nonzeroPrimeWeights+=suffix!=0;
            suffixCheck=(suffixCheck+suffix)%11;
        }
    }
    if (suffixCheck!=rankExpected) throw std::runtime_error("prime suffix weights disagreed");
    if (argc==4) {
        fs::path dest(argv[3]);
        fs::create_directories(dest);
        constexpr size_t width=32768, bytes=width/8;
        const size_t pages=(maxUsed+width)/width;
        unsigned active=0, accumulated=0;
        std::ofstream out(dest/"planes.bin",std::ios::binary);
        std::ofstream totals(dest/"pages.txt");
        std::ofstream info(dest/"dimensions.txt");
        info<<width<<" "<<pages<<" "<<maxUsed<<" "<<rankConstant<<" "<<rankExpected<<"\n";
        // Write the pages in descending order, with the original page index in the text manifest.
        for (size_t page=pages;page-- > 0;) {
            std::vector<Byte> planes(4*bytes);
            unsigned tabulated=0;
            const size_t start=page*width;
            for (size_t i=width;i-- > 0;) {
                const size_t t=start+i;
                if (t>maxUsed) continue;
                if (t<rankWeights.size()) active=(active+rankWeights[t])%11;
                for (unsigned plane=0;plane<4;++plane) {
                    if ((active>>plane)&1) planes[plane*bytes+i/8]|=Byte(1u<<(i%8));
                }
                if (sieve[t]) tabulated+=active;
            }
            out.write(reinterpret_cast<const char*>(planes.data()),planes.size());
            totals<<page<<" "<<tabulated<<"\n";
            accumulated=(accumulated+tabulated)%11;
        }
        if (!out||!totals||!info||(accumulated+rankConstant)%11!=rankExpected)
            throw std::runtime_error("could not write or verify the weighted prime pages");
    }

    std::cout<<"nonzero suffix weights on primes "<<nonzeroPrimeWeights<<"/"<<pi<<" sum including constant "<<suffixCheck<<"\n";
    std::sort(grid.begin(),grid.end());
    size_t keys=0,nonzero=0;
    for (size_t i=0;i<grid.size();) {
        auto key=grid[i]>>4;unsigned weight=0;
        do {weight=(weight+(grid[i++]&15))%11;} while (i<grid.size()&&(grid[i]>>4)==key);
        ++keys;nonzero+=bool(weight);
    }
    auto count=[](const Bytes& b){return std::count_if(b.begin(),b.end(),[](Byte x){return x!=0;});};
    std::cout<<"root "<<rootx<<" residue "<<residue<<" agrees with original; rank residue "<<check<<"\n";
    std::cout<<"nonzero arithmetic weights "<<count(nodeWeight)<<"/"<<nodeWeight.size()<<" terminals "<<count(leafWeight)<<"/"<<leafWeight.size()<<"\n";
    for (unsigned k=0;k<3;++k) std::cout<<"family "<<k<<" live rows "<<usedRows[k]<<"/"<<rawRows[k]<<" weighted terms "<<activeTerms[k]<<"/"<<rawTerms[k]<<"\n";
    std::cout<<"nonzero distinct prime ranks "<<rankCount<<" maximum "<<maxUsed<<"; distinct grid keys "<<keys<<" nonzero "<<nonzero<<"\n";
}
