// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Vtop.h for the primary calling header

#ifndef VERILATED_VTOP___024ROOT_H_
#define VERILATED_VTOP___024ROOT_H_  // guard

#include "verilated.h"


class Vtop__Syms;

class alignas(VL_CACHE_LINE_BYTES) Vtop___024root final : public VerilatedModule {
  public:

    // DESIGN SPECIFIC STATE
    VL_IN8(clk,0,0);
    VL_IN8(rst,0,0);
    CData/*0:0*/ top__DOT__e_v;
    CData/*0:0*/ top__DOT__s_v;
    CData/*0:0*/ top__DOT__o_v;
    CData/*0:0*/ top__DOT__i_ack;
    CData/*0:0*/ top__DOT__w2s;
    CData/*0:0*/ top__DOT__w2e;
    CData/*0:0*/ top__DOT__n2s;
    CData/*1:0*/ __Vtask_top__DOT__dut__DOT__SvOv__1__m_y;
    CData/*1:0*/ __Vtask_top__DOT__dut__DOT__SvOv__3__m_y;
    CData/*1:0*/ __Vtask_top__DOT__dut__DOT__SvOv__6__m_y;
    CData/*0:0*/ __VstlFirstIteration;
    CData/*0:0*/ __Vtrigprevexpr___TOP__clk__0;
    CData/*0:0*/ __VactContinue;
    IData/*31:0*/ top__DOT__test_num;
    IData/*31:0*/ top__DOT_____05FTEST_trace_fd;
    IData/*31:0*/ __VactIterCount;
    QData/*63:0*/ top__DOT__cur_test;
    VlUnpacked<QData/*63:0*/, 4096> top__DOT__tests;
    VlTriggerVec<1> __VstlTriggered;
    VlTriggerVec<2> __VactTriggered;
    VlTriggerVec<2> __VnbaTriggered;

    // INTERNAL VARIABLES
    Vtop__Syms* const vlSymsp;

    // CONSTRUCTORS
    Vtop___024root(Vtop__Syms* symsp, const char* v__name);
    ~Vtop___024root();
    VL_UNCOPYABLE(Vtop___024root);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
};


#endif  // guard
