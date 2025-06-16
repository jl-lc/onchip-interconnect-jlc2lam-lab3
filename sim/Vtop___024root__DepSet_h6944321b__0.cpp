// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtop.h for the primary calling header

#include "Vtop__pch.h"
#include "Vtop___024root.h"

void Vtop___024root___eval_act(Vtop___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vtop__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtop___024root___eval_act\n"); );
}

VL_INLINE_OPT void Vtop___024root___nba_sequent__TOP__0(Vtop___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vtop__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtop___024root___nba_sequent__TOP__0\n"); );
    // Body
    if (VL_UNLIKELY((1U & (~ (IData)(vlSelf->rst))))) {
        VL_FWRITEF_NX(vlSelf->top__DOT_____05FTEST_trace_fd,"%b,%b,%b,%b,%b,%b,%b\n",0,
                      1,vlSelf->top__DOT__e_v,1,(IData)(vlSelf->top__DOT__s_v),
                      1,vlSelf->top__DOT__o_v,1,(IData)(vlSelf->top__DOT__n2s),
                      1,vlSelf->top__DOT__w2s,1,(IData)(vlSelf->top__DOT__w2e),
                      1,vlSelf->top__DOT__i_ack);
    }
}

VL_INLINE_OPT void Vtop___024root___nba_sequent__TOP__1(Vtop___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vtop__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtop___024root___nba_sequent__TOP__1\n"); );
    // Init
    CData/*0:0*/ top__DOT__dut__DOT__s_busy;
    top__DOT__dut__DOT__s_busy = 0;
    CData/*0:0*/ top__DOT__dut__DOT__e_busy;
    top__DOT__dut__DOT__e_busy = 0;
    CData/*0:0*/ top__DOT__dut__DOT__xEq;
    top__DOT__dut__DOT__xEq = 0;
    // Body
    if (vlSelf->rst) {
        vlSelf->top__DOT__test_num = 0U;
    } else {
        if (VL_UNLIKELY((0xfffU == vlSelf->top__DOT__test_num))) {
            VL_FINISH_MT("tb/test_dor.sv", 28, "");
        }
        vlSelf->top__DOT__cur_test = vlSelf->top__DOT__tests
            [(0xfffU & vlSelf->top__DOT__test_num)];
        vlSelf->top__DOT__test_num = ((IData)(1U) + vlSelf->top__DOT__test_num);
    }
    vlSelf->top__DOT__e_v = 0U;
    vlSelf->top__DOT__s_v = 0U;
    vlSelf->top__DOT__o_v = 0U;
    vlSelf->top__DOT__n2s = 0U;
    vlSelf->top__DOT__w2s = 0U;
    vlSelf->top__DOT__w2e = 0U;
    top__DOT__dut__DOT__s_busy = 0U;
    top__DOT__dut__DOT__e_busy = 0U;
    if ((1U & (IData)((vlSelf->top__DOT__cur_test >> 5U)))) {
        vlSelf->__Vtask_top__DOT__dut__DOT__SvOv__1__m_y 
            = (3U & (IData)((vlSelf->top__DOT__cur_test 
                             >> 8U)));
        top__DOT__dut__DOT__s_busy = 1U;
        vlSelf->top__DOT__n2s = 1U;
        vlSelf->top__DOT__w2s = 0U;
        vlSelf->top__DOT__s_v = (2U != (IData)(vlSelf->__Vtask_top__DOT__dut__DOT__SvOv__1__m_y));
        vlSelf->top__DOT__o_v = (2U == (IData)(vlSelf->__Vtask_top__DOT__dut__DOT__SvOv__1__m_y));
    }
    top__DOT__dut__DOT__xEq = (2U == (3U & (IData)(
                                                   (vlSelf->top__DOT__cur_test 
                                                    >> 0xbU))));
    if ((1U & (IData)((vlSelf->top__DOT__cur_test >> 0xaU)))) {
        if (((IData)(top__DOT__dut__DOT__xEq) & (~ (IData)(top__DOT__dut__DOT__s_busy)))) {
            vlSelf->__Vtask_top__DOT__dut__DOT__SvOv__3__m_y 
                = (3U & (IData)((vlSelf->top__DOT__cur_test 
                                 >> 0xdU)));
            top__DOT__dut__DOT__s_busy = 1U;
            vlSelf->top__DOT__n2s = 0U;
            vlSelf->top__DOT__w2s = 1U;
            vlSelf->top__DOT__s_v = (2U != (IData)(vlSelf->__Vtask_top__DOT__dut__DOT__SvOv__3__m_y));
            vlSelf->top__DOT__o_v = (2U == (IData)(vlSelf->__Vtask_top__DOT__dut__DOT__SvOv__3__m_y));
        } else {
            top__DOT__dut__DOT__e_busy = 1U;
            vlSelf->top__DOT__w2e = 1U;
            vlSelf->top__DOT__e_v = 1U;
        }
    }
    vlSelf->top__DOT__i_ack = 0U;
    if ((1U & (IData)(vlSelf->top__DOT__cur_test))) {
        if ((2U == (3U & (IData)((vlSelf->top__DOT__cur_test 
                                  >> 1U))))) {
            if ((1U & (~ (IData)(top__DOT__dut__DOT__s_busy)))) {
                vlSelf->__Vtask_top__DOT__dut__DOT__SvOv__6__m_y 
                    = (3U & (IData)((vlSelf->top__DOT__cur_test 
                                     >> 3U)));
                top__DOT__dut__DOT__s_busy = 1U;
                vlSelf->top__DOT__n2s = 0U;
                vlSelf->top__DOT__w2s = 0U;
                vlSelf->top__DOT__i_ack = 1U;
                vlSelf->top__DOT__s_v = (2U != (IData)(vlSelf->__Vtask_top__DOT__dut__DOT__SvOv__6__m_y));
                vlSelf->top__DOT__o_v = (2U == (IData)(vlSelf->__Vtask_top__DOT__dut__DOT__SvOv__6__m_y));
            }
        } else if ((1U & (~ (IData)(top__DOT__dut__DOT__e_busy)))) {
            top__DOT__dut__DOT__e_busy = 1U;
            vlSelf->top__DOT__w2e = 0U;
            vlSelf->top__DOT__e_v = 1U;
            vlSelf->top__DOT__i_ack = 1U;
        }
    }
}

void Vtop___024root___eval_nba(Vtop___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vtop__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtop___024root___eval_nba\n"); );
    // Body
    if ((2ULL & vlSelf->__VnbaTriggered.word(0U))) {
        Vtop___024root___nba_sequent__TOP__0(vlSelf);
    }
    if ((1ULL & vlSelf->__VnbaTriggered.word(0U))) {
        Vtop___024root___nba_sequent__TOP__1(vlSelf);
    }
}

void Vtop___024root___eval_triggers__act(Vtop___024root* vlSelf);

bool Vtop___024root___eval_phase__act(Vtop___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vtop__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtop___024root___eval_phase__act\n"); );
    // Init
    VlTriggerVec<2> __VpreTriggered;
    CData/*0:0*/ __VactExecute;
    // Body
    Vtop___024root___eval_triggers__act(vlSelf);
    __VactExecute = vlSelf->__VactTriggered.any();
    if (__VactExecute) {
        __VpreTriggered.andNot(vlSelf->__VactTriggered, vlSelf->__VnbaTriggered);
        vlSelf->__VnbaTriggered.thisOr(vlSelf->__VactTriggered);
        Vtop___024root___eval_act(vlSelf);
    }
    return (__VactExecute);
}

bool Vtop___024root___eval_phase__nba(Vtop___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vtop__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtop___024root___eval_phase__nba\n"); );
    // Init
    CData/*0:0*/ __VnbaExecute;
    // Body
    __VnbaExecute = vlSelf->__VnbaTriggered.any();
    if (__VnbaExecute) {
        Vtop___024root___eval_nba(vlSelf);
        vlSelf->__VnbaTriggered.clear();
    }
    return (__VnbaExecute);
}

#ifdef VL_DEBUG
VL_ATTR_COLD void Vtop___024root___dump_triggers__nba(Vtop___024root* vlSelf);
#endif  // VL_DEBUG
#ifdef VL_DEBUG
VL_ATTR_COLD void Vtop___024root___dump_triggers__act(Vtop___024root* vlSelf);
#endif  // VL_DEBUG

void Vtop___024root___eval(Vtop___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vtop__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtop___024root___eval\n"); );
    // Init
    IData/*31:0*/ __VnbaIterCount;
    CData/*0:0*/ __VnbaContinue;
    // Body
    __VnbaIterCount = 0U;
    __VnbaContinue = 1U;
    while (__VnbaContinue) {
        if (VL_UNLIKELY((0x64U < __VnbaIterCount))) {
#ifdef VL_DEBUG
            Vtop___024root___dump_triggers__nba(vlSelf);
#endif
            VL_FATAL_MT("tb/test_dor.sv", 3, "", "NBA region did not converge.");
        }
        __VnbaIterCount = ((IData)(1U) + __VnbaIterCount);
        __VnbaContinue = 0U;
        vlSelf->__VactIterCount = 0U;
        vlSelf->__VactContinue = 1U;
        while (vlSelf->__VactContinue) {
            if (VL_UNLIKELY((0x64U < vlSelf->__VactIterCount))) {
#ifdef VL_DEBUG
                Vtop___024root___dump_triggers__act(vlSelf);
#endif
                VL_FATAL_MT("tb/test_dor.sv", 3, "", "Active region did not converge.");
            }
            vlSelf->__VactIterCount = ((IData)(1U) 
                                       + vlSelf->__VactIterCount);
            vlSelf->__VactContinue = 0U;
            if (Vtop___024root___eval_phase__act(vlSelf)) {
                vlSelf->__VactContinue = 1U;
            }
        }
        if (Vtop___024root___eval_phase__nba(vlSelf)) {
            __VnbaContinue = 1U;
        }
    }
}

#ifdef VL_DEBUG
void Vtop___024root___eval_debug_assertions(Vtop___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vtop__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtop___024root___eval_debug_assertions\n"); );
    // Body
    if (VL_UNLIKELY((vlSelf->clk & 0xfeU))) {
        Verilated::overWidthError("clk");}
    if (VL_UNLIKELY((vlSelf->rst & 0xfeU))) {
        Verilated::overWidthError("rst");}
}
#endif  // VL_DEBUG
