module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus19656990720To20160307200Boundaries
import ConfirmedCensus19656990720To20160307200Bounds42
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus19656990720To20160307200
theorem c2720 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19927695360=879158514 :=
  positive_midpoint (a:=19924623360) (b:=19927695360) (c:=19931136000) (lo:=879028864) (mid:=879158514) (hi:=879303822) (u:=129650) (v:=145308) b2688_2720 b2720_2752 (c2688 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2704 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19926343680=879101370 :=
  positive_midpoint (a:=19924623360) (b:=19926343680) (c:=19927695360) (lo:=879028864) (mid:=879101370) (hi:=879158514) (u:=72506) (v:=57144) b2688_2704 b2704_2720 (c2688 h0 h1) (c2720 h0 h1) (by decide) (by decide)
theorem c2696 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19925483520=879065202 :=
  positive_midpoint (a:=19924623360) (b:=19925483520) (c:=19926343680) (lo:=879028864) (mid:=879065202) (hi:=879101370) (u:=36338) (v:=36168) b2688_2696 b2696_2704 (c2688 h0 h1) (c2704 h0 h1) (by decide) (by decide)
theorem c2692 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19924992000=879044448 :=
  positive_midpoint (a:=19924623360) (b:=19924992000) (c:=19925483520) (lo:=879028864) (mid:=879044448) (hi:=879065202) (u:=15584) (v:=20754) b2688_2692 b2692_2696 (c2688 h0 h1) (c2696 h0 h1) (by decide) (by decide)
theorem c2690 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19924746240=879034050 :=
  positive_midpoint (a:=19924623360) (b:=19924746240) (c:=19924992000) (lo:=879028864) (mid:=879034050) (hi:=879044448) (u:=5186) (v:=10398) b2688_2690 b2690_2692 (c2688 h0 h1) (c2692 h0 h1) (by decide) (by decide)
theorem c2689 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19924724392=879033150 :=
  positive_midpoint (a:=19924623360) (b:=19924724392) (c:=19924746240) (lo:=879028864) (mid:=879033150) (hi:=879034050) (u:=4286) (v:=900) delta2688 delta2689 (c2688 h0 h1) (c2690 h0 h1) (by decide) (by decide)
theorem c2691 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19924869120=879039239 :=
  positive_midpoint (a:=19924746240) (b:=19924869120) (c:=19924992000) (lo:=879034050) (mid:=879039239) (hi:=879044448) (u:=5189) (v:=5209) delta2690 delta2691 (c2690 h0 h1) (c2692 h0 h1) (by decide) (by decide)
theorem c2694 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19925237760=879054842 :=
  positive_midpoint (a:=19924992000) (b:=19925237760) (c:=19925483520) (lo:=879044448) (mid:=879054842) (hi:=879065202) (u:=10394) (v:=10360) b2692_2694 b2694_2696 (c2692 h0 h1) (c2696 h0 h1) (by decide) (by decide)
theorem c2693 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19925114880=879049677 :=
  positive_midpoint (a:=19924992000) (b:=19925114880) (c:=19925237760) (lo:=879044448) (mid:=879049677) (hi:=879054842) (u:=5229) (v:=5165) delta2692 delta2693 (c2692 h0 h1) (c2694 h0 h1) (by decide) (by decide)
theorem c2695 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19925360640=879060004 :=
  positive_midpoint (a:=19925237760) (b:=19925360640) (c:=19925483520) (lo:=879054842) (mid:=879060004) (hi:=879065202) (u:=5162) (v:=5198) delta2694 delta2695 (c2694 h0 h1) (c2696 h0 h1) (by decide) (by decide)
theorem c2700 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19925852160=879080674 :=
  positive_midpoint (a:=19925483520) (b:=19925852160) (c:=19926343680) (lo:=879065202) (mid:=879080674) (hi:=879101370) (u:=15472) (v:=20696) b2696_2700 b2700_2704 (c2696 h0 h1) (c2704 h0 h1) (by decide) (by decide)
theorem c2698 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19925729280=879075546 :=
  positive_midpoint (a:=19925483520) (b:=19925729280) (c:=19925852160) (lo:=879065202) (mid:=879075546) (hi:=879080674) (u:=10344) (v:=5128) b2696_2698 b2698_2700 (c2696 h0 h1) (c2700 h0 h1) (by decide) (by decide)
theorem c2697 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19925606400=879070455 :=
  positive_midpoint (a:=19925483520) (b:=19925606400) (c:=19925729280) (lo:=879065202) (mid:=879070455) (hi:=879075546) (u:=5253) (v:=5091) delta2696 delta2697 (c2696 h0 h1) (c2698 h0 h1) (by decide) (by decide)
theorem c2699 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19925756631=879076679 :=
  positive_midpoint (a:=19925729280) (b:=19925756631) (c:=19925852160) (lo:=879075546) (mid:=879076679) (hi:=879080674) (u:=1133) (v:=3995) delta2698 delta2699 (c2698 h0 h1) (c2700 h0 h1) (by decide) (by decide)
theorem c2702 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19926097920=879091054 :=
  positive_midpoint (a:=19925852160) (b:=19926097920) (c:=19926343680) (lo:=879080674) (mid:=879091054) (hi:=879101370) (u:=10380) (v:=10316) b2700_2702 b2702_2704 (c2700 h0 h1) (c2704 h0 h1) (by decide) (by decide)
theorem c2701 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19925975040=879085887 :=
  positive_midpoint (a:=19925852160) (b:=19925975040) (c:=19926097920) (lo:=879080674) (mid:=879085887) (hi:=879091054) (u:=5213) (v:=5167) delta2700 delta2701 (c2700 h0 h1) (c2702 h0 h1) (by decide) (by decide)
theorem c2703 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19926220800=879096131 :=
  positive_midpoint (a:=19926097920) (b:=19926220800) (c:=19926343680) (lo:=879091054) (mid:=879096131) (hi:=879101370) (u:=5077) (v:=5239) delta2702 delta2703 (c2702 h0 h1) (c2704 h0 h1) (by decide) (by decide)
theorem c2712 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19927106644=879133552 :=
  positive_midpoint (a:=19926343680) (b:=19927106644) (c:=19927695360) (lo:=879101370) (mid:=879133552) (hi:=879158514) (u:=32182) (v:=24962) b2704_2712 b2712_2720 (c2704 h0 h1) (c2720 h0 h1) (by decide) (by decide)
theorem c2708 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19926712320=879116931 :=
  positive_midpoint (a:=19926343680) (b:=19926712320) (c:=19927106644) (lo:=879101370) (mid:=879116931) (hi:=879133552) (u:=15561) (v:=16621) b2704_2708 b2708_2712 (c2704 h0 h1) (c2712 h0 h1) (by decide) (by decide)
theorem c2706 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19926589440=879111760 :=
  positive_midpoint (a:=19926343680) (b:=19926589440) (c:=19926712320) (lo:=879101370) (mid:=879111760) (hi:=879116931) (u:=10390) (v:=5171) b2704_2706 b2706_2708 (c2704 h0 h1) (c2708 h0 h1) (by decide) (by decide)
theorem c2705 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19926466560=879106544 :=
  positive_midpoint (a:=19926343680) (b:=19926466560) (c:=19926589440) (lo:=879101370) (mid:=879106544) (hi:=879111760) (u:=5174) (v:=5216) delta2704 delta2705 (c2704 h0 h1) (c2706 h0 h1) (by decide) (by decide)
theorem c2707 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19926630148=879113535 :=
  positive_midpoint (a:=19926589440) (b:=19926630148) (c:=19926712320) (lo:=879111760) (mid:=879113535) (hi:=879116931) (u:=1775) (v:=3396) delta2706 delta2707 (c2706 h0 h1) (c2708 h0 h1) (by decide) (by decide)
theorem c2710 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19926958080=879127298 :=
  positive_midpoint (a:=19926712320) (b:=19926958080) (c:=19927106644) (lo:=879116931) (mid:=879127298) (hi:=879133552) (u:=10367) (v:=6254) b2708_2710 b2710_2712 (c2708 h0 h1) (c2712 h0 h1) (by decide) (by decide)
theorem c2709 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19926835200=879122077 :=
  positive_midpoint (a:=19926712320) (b:=19926835200) (c:=19926958080) (lo:=879116931) (mid:=879122077) (hi:=879127298) (u:=5146) (v:=5221) delta2708 delta2709 (c2708 h0 h1) (c2710 h0 h1) (by decide) (by decide)
theorem c2711 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19927080960=879132490 :=
  positive_midpoint (a:=19926958080) (b:=19927080960) (c:=19927106644) (lo:=879127298) (mid:=879132490) (hi:=879133552) (u:=5192) (v:=1062) delta2710 delta2711 (c2710 h0 h1) (c2712 h0 h1) (by decide) (by decide)
theorem c2716 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19927424321=879147076 :=
  positive_midpoint (a:=19927106644) (b:=19927424321) (c:=19927695360) (lo:=879133552) (mid:=879147076) (hi:=879158514) (u:=13524) (v:=11438) b2712_2716 b2716_2720 (c2712 h0 h1) (c2720 h0 h1) (by decide) (by decide)
theorem c2714 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19927203840=879137752 :=
  positive_midpoint (a:=19927106644) (b:=19927203840) (c:=19927424321) (lo:=879133552) (mid:=879137752) (hi:=879147076) (u:=4200) (v:=9324) b2712_2714 b2714_2716 (c2712 h0 h1) (c2716 h0 h1) (by decide) (by decide)
theorem c2713 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19927186063=879136973 :=
  positive_midpoint (a:=19927106644) (b:=19927186063) (c:=19927203840) (lo:=879133552) (mid:=879136973) (hi:=879137752) (u:=3421) (v:=779) delta2712 delta2713 (c2712 h0 h1) (c2714 h0 h1) (by decide) (by decide)
theorem c2715 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19927326720=879142903 :=
  positive_midpoint (a:=19927203840) (b:=19927326720) (c:=19927424321) (lo:=879137752) (mid:=879142903) (hi:=879147076) (u:=5151) (v:=4173) delta2714 delta2715 (c2714 h0 h1) (c2716 h0 h1) (by decide) (by decide)
theorem c2718 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19927572480=879153372 :=
  positive_midpoint (a:=19927424321) (b:=19927572480) (c:=19927695360) (lo:=879147076) (mid:=879153372) (hi:=879158514) (u:=6296) (v:=5142) b2716_2718 b2718_2720 (c2716 h0 h1) (c2720 h0 h1) (by decide) (by decide)
theorem c2717 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19927449600=879148157 :=
  positive_midpoint (a:=19927424321) (b:=19927449600) (c:=19927572480) (lo:=879147076) (mid:=879148157) (hi:=879153372) (u:=1081) (v:=5215) delta2716 delta2717 (c2716 h0 h1) (c2718 h0 h1) (by decide) (by decide)
theorem c2719 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19927583163=879153802 :=
  positive_midpoint (a:=19927572480) (b:=19927583163) (c:=19927695360) (lo:=879153372) (mid:=879153802) (hi:=879158514) (u:=430) (v:=4712) delta2718 delta2719 (c2718 h0 h1) (c2720 h0 h1) (by decide) (by decide)
theorem c2736 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19929415680=879231365 :=
  positive_midpoint (a:=19927695360) (b:=19929415680) (c:=19931136000) (lo:=879158514) (mid:=879231365) (hi:=879303822) (u:=72851) (v:=72457) b2720_2736 b2736_2752 (c2720 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2728 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19928555520=879194955 :=
  positive_midpoint (a:=19927695360) (b:=19928555520) (c:=19929415680) (lo:=879158514) (mid:=879194955) (hi:=879231365) (u:=36441) (v:=36410) b2720_2728 b2728_2736 (c2720 h0 h1) (c2736 h0 h1) (by decide) (by decide)
theorem c2724 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19928139131=879177154 :=
  positive_midpoint (a:=19927695360) (b:=19928139131) (c:=19928555520) (lo:=879158514) (mid:=879177154) (hi:=879194955) (u:=18640) (v:=17801) b2720_2724 b2724_2728 (c2720 h0 h1) (c2728 h0 h1) (by decide) (by decide)
theorem c2722 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19927941120=879168893 :=
  positive_midpoint (a:=19927695360) (b:=19927941120) (c:=19928139131) (lo:=879158514) (mid:=879168893) (hi:=879177154) (u:=10379) (v:=8261) b2720_2722 b2722_2724 (c2720 h0 h1) (c2724 h0 h1) (by decide) (by decide)
theorem c2721 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19927818240=879163700 :=
  positive_midpoint (a:=19927695360) (b:=19927818240) (c:=19927941120) (lo:=879158514) (mid:=879163700) (hi:=879168893) (u:=5186) (v:=5193) delta2720 delta2721 (c2720 h0 h1) (c2722 h0 h1) (by decide) (by decide)
theorem c2723 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19928064000=879174020 :=
  positive_midpoint (a:=19927941120) (b:=19928064000) (c:=19928139131) (lo:=879168893) (mid:=879174020) (hi:=879177154) (u:=5127) (v:=3134) delta2722 delta2723 (c2722 h0 h1) (c2724 h0 h1) (by decide) (by decide)
theorem c2726 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19928309760=879184492 :=
  positive_midpoint (a:=19928139131) (b:=19928309760) (c:=19928555520) (lo:=879177154) (mid:=879184492) (hi:=879194955) (u:=7338) (v:=10463) b2724_2726 b2726_2728 (c2724 h0 h1) (c2728 h0 h1) (by decide) (by decide)
theorem c2725 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19928186880=879179266 :=
  positive_midpoint (a:=19928139131) (b:=19928186880) (c:=19928309760) (lo:=879177154) (mid:=879179266) (hi:=879184492) (u:=2112) (v:=5226) delta2724 delta2725 (c2724 h0 h1) (c2726 h0 h1) (by decide) (by decide)
theorem c2727 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19928432640=879189764 :=
  positive_midpoint (a:=19928309760) (b:=19928432640) (c:=19928555520) (lo:=879184492) (mid:=879189764) (hi:=879194955) (u:=5272) (v:=5191) delta2726 delta2727 (c2726 h0 h1) (c2728 h0 h1) (by decide) (by decide)
theorem c2732 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19929047040=879215701 :=
  positive_midpoint (a:=19928555520) (b:=19929047040) (c:=19929415680) (lo:=879194955) (mid:=879215701) (hi:=879231365) (u:=20746) (v:=15664) b2728_2732 b2732_2736 (c2728 h0 h1) (c2736 h0 h1) (by decide) (by decide)
theorem c2730 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19928801280=879205326 :=
  positive_midpoint (a:=19928555520) (b:=19928801280) (c:=19929047040) (lo:=879194955) (mid:=879205326) (hi:=879215701) (u:=10371) (v:=10375) b2728_2730 b2730_2732 (c2728 h0 h1) (c2732 h0 h1) (by decide) (by decide)
theorem c2729 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19928678400=879200109 :=
  positive_midpoint (a:=19928555520) (b:=19928678400) (c:=19928801280) (lo:=879194955) (mid:=879200109) (hi:=879205326) (u:=5154) (v:=5217) delta2728 delta2729 (c2728 h0 h1) (c2730 h0 h1) (by decide) (by decide)
theorem c2731 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19928924160=879210510 :=
  positive_midpoint (a:=19928801280) (b:=19928924160) (c:=19929047040) (lo:=879205326) (mid:=879210510) (hi:=879215701) (u:=5184) (v:=5191) delta2730 delta2731 (c2730 h0 h1) (c2732 h0 h1) (by decide) (by decide)
theorem c2734 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19929169920=879220889 :=
  positive_midpoint (a:=19929047040) (b:=19929169920) (c:=19929415680) (lo:=879215701) (mid:=879220889) (hi:=879231365) (u:=5188) (v:=10476) b2732_2734 b2734_2736 (c2732 h0 h1) (c2736 h0 h1) (by decide) (by decide)
theorem c2733 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19929092290=879217624 :=
  positive_midpoint (a:=19929047040) (b:=19929092290) (c:=19929169920) (lo:=879215701) (mid:=879217624) (hi:=879220889) (u:=1923) (v:=3265) delta2732 delta2733 (c2732 h0 h1) (c2734 h0 h1) (by decide) (by decide)
theorem c2735 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19929292800=879226125 :=
  positive_midpoint (a:=19929169920) (b:=19929292800) (c:=19929415680) (lo:=879220889) (mid:=879226125) (hi:=879231365) (u:=5236) (v:=5240) delta2734 delta2735 (c2734 h0 h1) (c2736 h0 h1) (by decide) (by decide)
theorem c2744 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19930275840=879267538 :=
  positive_midpoint (a:=19929415680) (b:=19930275840) (c:=19931136000) (lo:=879231365) (mid:=879267538) (hi:=879303822) (u:=36173) (v:=36284) b2736_2744 b2744_2752 (c2736 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2740 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19929784320=879246897 :=
  positive_midpoint (a:=19929415680) (b:=19929784320) (c:=19930275840) (lo:=879231365) (mid:=879246897) (hi:=879267538) (u:=15532) (v:=20641) b2736_2740 b2740_2744 (c2736 h0 h1) (c2744 h0 h1) (by decide) (by decide)
theorem c2738 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19929538560=879236537 :=
  positive_midpoint (a:=19929415680) (b:=19929538560) (c:=19929784320) (lo:=879231365) (mid:=879236537) (hi:=879246897) (u:=5172) (v:=10360) b2736_2738 b2738_2740 (c2736 h0 h1) (c2740 h0 h1) (by decide) (by decide)
theorem c2737 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19929489467=879234484 :=
  positive_midpoint (a:=19929415680) (b:=19929489467) (c:=19929538560) (lo:=879231365) (mid:=879234484) (hi:=879236537) (u:=3119) (v:=2053) delta2736 delta2737 (c2736 h0 h1) (c2738 h0 h1) (by decide) (by decide)
theorem c2739 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19929661440=879241737 :=
  positive_midpoint (a:=19929538560) (b:=19929661440) (c:=19929784320) (lo:=879236537) (mid:=879241737) (hi:=879246897) (u:=5200) (v:=5160) delta2738 delta2739 (c2738 h0 h1) (c2740 h0 h1) (by decide) (by decide)
theorem c2742 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19930030080=879257246 :=
  positive_midpoint (a:=19929784320) (b:=19930030080) (c:=19930275840) (lo:=879246897) (mid:=879257246) (hi:=879267538) (u:=10349) (v:=10292) b2740_2742 b2742_2744 (c2740 h0 h1) (c2744 h0 h1) (by decide) (by decide)
theorem c2741 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19929907200=879252041 :=
  positive_midpoint (a:=19929784320) (b:=19929907200) (c:=19930030080) (lo:=879246897) (mid:=879252041) (hi:=879257246) (u:=5144) (v:=5205) delta2740 delta2741 (c2740 h0 h1) (c2742 h0 h1) (by decide) (by decide)
theorem c2743 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19930152960=879262424 :=
  positive_midpoint (a:=19930030080) (b:=19930152960) (c:=19930275840) (lo:=879257246) (mid:=879262424) (hi:=879267538) (u:=5178) (v:=5114) delta2742 delta2743 (c2742 h0 h1) (c2744 h0 h1) (by decide) (by decide)
theorem c2748 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19930767360=879288291 :=
  positive_midpoint (a:=19930275840) (b:=19930767360) (c:=19931136000) (lo:=879267538) (mid:=879288291) (hi:=879303822) (u:=20753) (v:=15531) b2744_2748 b2748_2752 (c2744 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2746 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19930521600=879278004 :=
  positive_midpoint (a:=19930275840) (b:=19930521600) (c:=19930767360) (lo:=879267538) (mid:=879278004) (hi:=879288291) (u:=10466) (v:=10287) b2744_2746 b2746_2748 (c2744 h0 h1) (c2748 h0 h1) (by decide) (by decide)
theorem c2745 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19930398720=879272778 :=
  positive_midpoint (a:=19930275840) (b:=19930398720) (c:=19930521600) (lo:=879267538) (mid:=879272778) (hi:=879278004) (u:=5240) (v:=5226) delta2744 delta2745 (c2744 h0 h1) (c2746 h0 h1) (by decide) (by decide)
theorem c2747 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19930644480=879283191 :=
  positive_midpoint (a:=19930521600) (b:=19930644480) (c:=19930767360) (lo:=879278004) (mid:=879283191) (hi:=879288291) (u:=5187) (v:=5100) delta2746 delta2747 (c2746 h0 h1) (c2748 h0 h1) (by decide) (by decide)
theorem c2750 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19930998882=879298047 :=
  positive_midpoint (a:=19930767360) (b:=19930998882) (c:=19931136000) (lo:=879288291) (mid:=879298047) (hi:=879303822) (u:=9756) (v:=5775) b2748_2750 b2750_2752 (c2748 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2749 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19930890240=879293468 :=
  positive_midpoint (a:=19930767360) (b:=19930890240) (c:=19930998882) (lo:=879288291) (mid:=879293468) (hi:=879298047) (u:=5177) (v:=4579) delta2748 delta2749 (c2748 h0 h1) (c2750 h0 h1) (by decide) (by decide)
theorem c2751 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19931013120=879298638 :=
  positive_midpoint (a:=19930998882) (b:=19931013120) (c:=19931136000) (lo:=879298047) (mid:=879298638) (hi:=879303822) (u:=591) (v:=5184) delta2750 delta2751 (c2750 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem rank501889FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19924724391:ℕ).primeCounting=879033150 := c2689 h0 h1
theorem rank501863FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19925756630:ℕ).primeCounting=879076679 := c2699 h0 h1
theorem rank501841FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19926630147:ℕ).primeCounting=879113535 := c2707 h0 h1
theorem rank501829FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19927106643:ℕ).primeCounting=879133552 := c2712 h0 h1
theorem rank501827FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19927186062:ℕ).primeCounting=879136973 := c2713 h0 h1
theorem rank501821FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19927424320:ℕ).primeCounting=879147076 := c2716 h0 h1
theorem rank501817FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19927583162:ℕ).primeCounting=879153802 := c2719 h0 h1
theorem rank501803FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19928139130:ℕ).primeCounting=879177154 := c2724 h0 h1
theorem rank501779FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19929092289:ℕ).primeCounting=879217624 := c2733 h0 h1
theorem rank501769FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19929489466:ℕ).primeCounting=879234484 := c2737 h0 h1
theorem rank501731FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19930998881:ℕ).primeCounting=879298047 := c2750 h0 h1
end ConfirmedCensus19656990720To20160307200
