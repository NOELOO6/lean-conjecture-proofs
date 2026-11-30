#include <array>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>

// Minimize the published four-component automaton using repeated radix refinement.
struct Carry {
    int digits, current, previous;
};

int state_count(int n) {
    const int width = 3 * n;
    std::vector<int> index(4 * width * width, -1);
    auto key = [=](Carry c) {
        return (c.digits * width + c.current + n) * width + c.previous + n;
    };
    std::vector<Carry> states(1, {0, 0, 0});
    std::vector<std::array<int, 4>> edges;
    index[key(states[0])] = 0;
    for (unsigned i = 0; i < states.size(); ++i) {
        const auto s = states[i];
        std::array<int, 4> row{};
        const int carry = s.current + s.previous + (s.digits & 1) - n * (s.digits >> 1);
        for (int d = 0; d < 4; ++d) {
            Carry dest{d, carry + (d & 1) - n * (d >> 1), s.current};
            if ((s.digits & d) || dest.current < -n || dest.current >= 2 * n) {
                row[d] = -1;
            } else {
                int &j = index[key(dest)];
                if (j == -1) {
                    j = states.size();
                    states.push_back(dest);
                }
                row[d] = j;
            }
        }
        edges.push_back(row);
    }
    index.clear();
    index.shrink_to_fit();
    const int dead = states.size();
    for (auto &row : edges) for (auto &target : row) if (target < 0) target = dead;
    edges.push_back({dead, dead, dead, dead});
    const int size = dead + 1;
    std::vector<int> part(size), order(size), temp(size), counts(size+1), nextpart(size);
    for (int i=0; i<size; ++i) {
        order[i]=i;
        part[i]=i<dead && states[i].current==0;
    }
    int classes=2;
    while (true) {
        auto coordinate = [&](int i,int k) {
            return k==4 ? part[i] : part[edges[i][k]];
        };
        for (int k=0;k<5;++k) {
            std::fill_n(counts.begin(),classes,0);
            for (int i:order) ++counts[coordinate(i,k)];
            int start=0;
            for (int j=0;j<classes;++j) { int v=counts[j]; counts[j]=start; start+=v; }
            for (int i:order) temp[counts[coordinate(i,k)]++]=i;
            order.swap(temp);
        }
        int current=0,prev=order.front();
        nextpart[prev]=0;
        for (int j=1;j<size;++j) {
            int i=order[j];
            for (int k=0;k<5;++k)
                if (coordinate(i,k)!=coordinate(prev,k)) { ++current;break; }
            nextpart[i]=current;prev=i;
        }
        if (classes==current+1) return classes-1;
        classes=current+1;part.swap(nextpart);
    }
}

int main(int argc,char** argv) {
    const int first=std::atoi(argv[1]),last=std::atoi(argv[2]);
    for(int n=first;n<=last;++n) {
        const int s=state_count(n);
        const std::int64_t square=5LL*n*n;
        std::int64_t root=std::sqrt((long double)square);
        while ((root+1)*(root+1)<=square) ++root;
        while (root*root>square) --root;
        const std::int64_t upper=2LL*n*n+n+(n+root)/2+1;
        std::cout<<n<<" "<<s<<" "<<upper-s<<std::endl;
        if (s>upper) return 2;
    }
}
