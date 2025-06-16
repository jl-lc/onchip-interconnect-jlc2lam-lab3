// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtop.h for the primary calling header

#include "Vtop__pch.h"
#include "Vtop___024root.h"

VL_ATTR_COLD void Vtop___024root___eval_static__TOP(Vtop___024root* vlSelf);

VL_ATTR_COLD void Vtop___024root___eval_static(Vtop___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vtop__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtop___024root___eval_static\n"); );
    // Body
    Vtop___024root___eval_static__TOP(vlSelf);
}

VL_ATTR_COLD void Vtop___024root___eval_static__TOP(Vtop___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vtop__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtop___024root___eval_static__TOP\n"); );
    // Body
    vlSelf->top__DOT__test_num = 0U;
}

VL_ATTR_COLD void Vtop___024root___eval_initial__TOP(Vtop___024root* vlSelf);

VL_ATTR_COLD void Vtop___024root___eval_initial(Vtop___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vtop__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtop___024root___eval_initial\n"); );
    // Body
    Vtop___024root___eval_initial__TOP(vlSelf);
    vlSelf->__Vtrigprevexpr___TOP__clk__0 = vlSelf->clk;
}

VL_ATTR_COLD void Vtop___024root___eval_initial__TOP(Vtop___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vtop__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtop___024root___eval_initial__TOP\n"); );
    // Init
    VlWide<6>/*191:0*/ __Vtemp_1;
    VlWide<3>/*95:0*/ __Vtemp_2;
    // Body
    __Vtemp_1[0U] = 0x2e686578U;
    __Vtemp_1[1U] = 0x6e707574U;
    __Vtemp_1[2U] = 0x6f725f69U;
    __Vtemp_1[3U] = 0x74612f64U;
    __Vtemp_1[4U] = 0x2e2f6461U;
    __Vtemp_1[5U] = 0x2eU;
    VL_READMEM_N(true, 64, 4096, 0, VL_CVT_PACK_STR_NW(6, __Vtemp_1)
                 ,  &(vlSelf->top__DOT__tests), 0, ~0ULL);
    __Vtemp_2[0U] = 0x2e686578U;
    __Vtemp_2[1U] = 0x74707574U;
    __Vtemp_2[2U] = 0x6f75U;
    vlSelf->top__DOT_____05FTEST_trace_fd = VL_FOPEN_NN(
                                                        VL_CVT_PACK_STR_NW(3, __Vtemp_2)
                                                        , 
                                                        std::string{"w"});
    ;
    VL_FWRITEF_NX(vlSelf->top__DOT_____05FTEST_trace_fd,"e_v,s_v,o_v,n2s,w2s,w2e,i_ack\n",0);
}

VL_ATTR_COLD void Vtop___024root___eval_final(Vtop___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vtop__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtop___024root___eval_final\n"); );
}

#ifdef VL_DEBUG
VL_ATTR_COLD void Vtop___024root___dump_triggers__stl(Vtop___024root* vlSelf);
#endif  // VL_DEBUG
VL_ATTR_COLD bool Vtop___024root___eval_phase__stl(Vtop___024root* vlSelf);

VL_ATTR_COLD void Vtop___024root___eval_settle(Vtop___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vtop__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtop___024root___eval_settle\n"); );
    // Init
    IData/*31:0*/ __VstlIterCount;
    CData/*0:0*/ __VstlContinue;
    // Body
    __VstlIterCount = 0U;
    vlSelf->__VstlFirstIteration = 1U;
    __VstlContinue = 1U;
    while (__VstlContinue) {
        if (VL_UNLIKELY((0x64U < __VstlIterCount))) {
#ifdef VL_DEBUG
            Vtop___024root___dump_triggers__stl(vlSelf);
#endif
            VL_FATAL_MT("tb/test_dor.sv", 3, "", "Settle region did not converge.");
        }
        __VstlIterCount = ((IData)(1U) + __VstlIterCount);
        __VstlContinue = 0U;
        if (Vtop___024root___eval_phase__stl(vlSelf)) {
            __VstlContinue = 1U;
        }
        vlSelf->__VstlFirstIteration = 0U;
    }
}

#ifdef VL_DEBUG
VL_ATTR_COLD void Vtop___024root___dump_triggers__stl(Vtop___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vtop__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtop___024root___dump_triggers__stl\n"); );
    // Body
    if ((1U & (~ (IData)(vlSelf->__VstlTriggered.any())))) {
        VL_DBG_MSGF("         No triggers active\n");
    }
    if ((1ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 0 is active: Internal 'stl' trigger - first iteration\n");
    }
}
#endif  // VL_DEBUG

VL_ATTR_COLD void Vtop___024root___stl_sequent__TOP__0(Vtop___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vtop__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtop___024root___stl_sequent__TOP__0\n"); );
    // Init
    CData/*0:0*/ top__DOT__dut__DOT__s_busy;
    top__DOT__dut__DOT__s_busy = 0;
    CData/*0:0*/ top__DOT__dut__DOT__e_busy;
    top__DOT__dut__DOT__e_busy = 0;
    CData/*0:0*/ top__DOT__dut__DOT__xEq;
    top__DOT__dut__DOT__xEq = 0;
    // Body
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

VL_ATTR_COLD void Vtop___024root___eval_stl(Vtop___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vtop__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtop___024root___eval_stl\n"); );
    // Body
    if ((1ULL & vlSelf->__VstlTriggered.word(0U))) {
        Vtop___024root___stl_sequent__TOP__0(vlSelf);
    }
}

VL_ATTR_COLD void Vtop___024root___eval_triggers__stl(Vtop___024root* vlSelf);

VL_ATTR_COLD bool Vtop___024root___eval_phase__stl(Vtop___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vtop__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtop___024root___eval_phase__stl\n"); );
    // Init
    CData/*0:0*/ __VstlExecute;
    // Body
    Vtop___024root___eval_triggers__stl(vlSelf);
    __VstlExecute = vlSelf->__VstlTriggered.any();
    if (__VstlExecute) {
        Vtop___024root___eval_stl(vlSelf);
    }
    return (__VstlExecute);
}

#ifdef VL_DEBUG
VL_ATTR_COLD void Vtop___024root___dump_triggers__act(Vtop___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vtop__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtop___024root___dump_triggers__act\n"); );
    // Body
    if ((1U & (~ (IData)(vlSelf->__VactTriggered.any())))) {
        VL_DBG_MSGF("         No triggers active\n");
    }
    if ((1ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 0 is active: @(posedge clk)\n");
    }
    if ((2ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 1 is active: @(negedge clk)\n");
    }
}
#endif  // VL_DEBUG

#ifdef VL_DEBUG
VL_ATTR_COLD void Vtop___024root___dump_triggers__nba(Vtop___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vtop__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtop___024root___dump_triggers__nba\n"); );
    // Body
    if ((1U & (~ (IData)(vlSelf->__VnbaTriggered.any())))) {
        VL_DBG_MSGF("         No triggers active\n");
    }
    if ((1ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 0 is active: @(posedge clk)\n");
    }
    if ((2ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 1 is active: @(negedge clk)\n");
    }
}
#endif  // VL_DEBUG

VL_ATTR_COLD void Vtop___024root___ctor_var_reset(Vtop___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vtop__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtop___024root___ctor_var_reset\n"); );
    // Body
    vlSelf->clk = VL_RAND_RESET_I(1);
    vlSelf->rst = VL_RAND_RESET_I(1);
    for (int __Vi0 = 0; __Vi0 < 4096; ++__Vi0) {
        vlSelf->top__DOT__tests[__Vi0] = VL_RAND_RESET_Q(64);
    }
    vlSelf->top__DOT__cur_test = VL_RAND_RESET_Q(64);
    vlSelf->top__DOT__test_num = VL_RAND_RESET_I(32);
    vlSelf->top__DOT__e_v = VL_RAND_RESET_I(1);
    vlSelf->top__DOT__s_v = VL_RAND_RESET_I(1);
    vlSelf->top__DOT__o_v = VL_RAND_RESET_I(1);
    vlSelf->top__DOT__i_ack = VL_RAND_RESET_I(1);
    vlSelf->top__DOT__w2s = VL_RAND_RESET_I(1);
    vlSelf->top__DOT__w2e = VL_RAND_RESET_I(1);
    vlSelf->top__DOT__n2s = VL_RAND_RESET_I(1);
    vlSelf->top__DOT_____05FTEST_trace_fd = VL_RAND_RESET_I(32);
    vlSelf->__Vtask_top__DOT__dut__DOT__SvOv__1__m_y = VL_RAND_RESET_I(2);
    vlSelf->__Vtask_top__DOT__dut__DOT__SvOv__3__m_y = VL_RAND_RESET_I(2);
    vlSelf->__Vtask_top__DOT__dut__DOT__SvOv__6__m_y = VL_RAND_RESET_I(2);
    vlSelf->__Vtrigprevexpr___TOP__clk__0 = VL_RAND_RESET_I(1);
}
