	.build_version ios, 15, 0	sdk_version 27, 2
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
                                        ; Start of file scope inline assembly
	.linker_option "-framework", "CydiaSubstrate"


                                        ; End of file scope inline assembly
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _logosLocalCtor_2024305a
__logosLocalCtor_2024305a:              ; @_logosLocalCtor_2024305a
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
Lloh0:
	adrp	x0, l_.str.4@PAGE
Lloh1:
	add	x0, x0, l_.str.4@PAGEOFF
	bl	_rl_getClass
	mov	x19, x0
Lloh2:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh3:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Lloh4:
	adrp	x3, __logos_orig$TimeDisplay$STUIStatusBarStringView$applyStyleAttributes$@PAGE
Lloh5:
	add	x3, x3, __logos_orig$TimeDisplay$STUIStatusBarStringView$applyStyleAttributes$@PAGEOFF
	adrp	x16, __logos_method$TimeDisplay$STUIStatusBarStringView$applyStyleAttributes$@PAGE
	add	x16, x16, __logos_method$TimeDisplay$STUIStatusBarStringView$applyStyleAttributes$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Lloh6:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh7:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
Lloh8:
	adrp	x3, __logos_orig$TimeDisplay$STUIStatusBarStringView$setText$@PAGE
Lloh9:
	add	x3, x3, __logos_orig$TimeDisplay$STUIStatusBarStringView$setText$@PAGEOFF
	adrp	x16, __logos_method$TimeDisplay$STUIStatusBarStringView$setText$@PAGE
	add	x16, x16, __logos_method$TimeDisplay$STUIStatusBarStringView$setText$@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x19
	bl	_MSHookMessageEx
Lloh10:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh11:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
Lloh12:
	adrp	x3, __logos_orig$TimeDisplay$STUIStatusBarStringView$setAttributedText$@PAGE
Lloh13:
	add	x3, x3, __logos_orig$TimeDisplay$STUIStatusBarStringView$setAttributedText$@PAGEOFF
	adrp	x16, __logos_method$TimeDisplay$STUIStatusBarStringView$setAttributedText$@PAGE
	add	x16, x16, __logos_method$TimeDisplay$STUIStatusBarStringView$setAttributedText$@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x19
	bl	_MSHookMessageEx
Lloh14:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh15:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
Lloh16:
	adrp	x3, __logos_orig$TimeDisplay$STUIStatusBarStringView$didMoveToWindow@PAGE
Lloh17:
	add	x3, x3, __logos_orig$TimeDisplay$STUIStatusBarStringView$didMoveToWindow@PAGEOFF
	adrp	x16, __logos_method$TimeDisplay$STUIStatusBarStringView$didMoveToWindow@PAGE
	add	x16, x16, __logos_method$TimeDisplay$STUIStatusBarStringView$didMoveToWindow@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x19
	bl	_MSHookMessageEx
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh18:
	adrp	x0, ___block_literal_global@PAGE
Lloh19:
	add	x0, x0, ___block_literal_global@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x20
	bl	_dispatch_async
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
Lloh20:
	adrp	x0, l_.str.12@PAGE
Lloh21:
	add	x0, x0, l_.str.12@PAGEOFF
Lloh22:
	adrp	x1, ___block_literal_global.14@PAGE
Lloh23:
	add	x1, x1, ___block_literal_global.14@PAGEOFF
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp95
	brk	#0xc471
Ltmp95:
	b	_rl_pref_changed
	.loh AdrpAdd	Lloh22, Lloh23
	.loh AdrpAdd	Lloh20, Lloh21
	.loh AdrpAdd	Lloh18, Lloh19
	.loh AdrpAdd	Lloh16, Lloh17
	.loh AdrpLdr	Lloh14, Lloh15
	.loh AdrpAdd	Lloh12, Lloh13
	.loh AdrpLdr	Lloh10, Lloh11
	.loh AdrpAdd	Lloh8, Lloh9
	.loh AdrpLdr	Lloh6, Lloh7
	.loh AdrpAdd	Lloh4, Lloh5
	.loh AdrpLdr	Lloh2, Lloh3
	.loh AdrpAdd	Lloh0, Lloh1
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$TimeDisplay$STUIStatusBarStringView$applyStyleAttributes$
__logos_method$TimeDisplay$STUIStatusBarStringView$applyStyleAttributes$: ; @"_logos_method$TimeDisplay$STUIStatusBarStringView$applyStyleAttributes$"
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception0
; %bb.0:
	pacibsp
	stp	x26, x25, [sp, #-80]!           ; 16-byte Folded Spill
	stp	x24, x23, [sp, #16]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #32]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	mov	x22, x1
	mov	x21, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh24:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.16@PAGE
Lloh25:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.16@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh26:
	adrp	x8, _trackedTimeViews@PAGE
Lloh27:
	ldr	x0, [x8, _trackedTimeViews@PAGEOFF]
Lloh28:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.18@PAGE
Lloh29:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.18@PAGEOFF]
	mov	x2, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB1_5
; %bb.1:
	mov	x0, x20
	bl	_isClock
	tbnz	w0, #0, LBB1_5
; %bb.2:
	cbz	x20, LBB1_4
; %bb.3:
Lloh30:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.23@PAGE
Lloh31:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.23@PAGEOFF]
Lloh32:
	adrp	x2, l__unnamed_cfstring_.21@PAGE
Lloh33:
	add	x2, x2, l__unnamed_cfstring_.21@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
	mov	x8, #9223372036854775807        ; =0x7fffffffffffffff
	cmp	x0, x8
	b.ne	LBB1_5
LBB1_4:
Lloh34:
	adrp	x8, __logos_orig$TimeDisplay$STUIStatusBarStringView$applyStyleAttributes$@PAGE
Lloh35:
	ldr	x8, [x8, __logos_orig$TimeDisplay$STUIStatusBarStringView$applyStyleAttributes$@PAGEOFF]
	mov	x0, x21
	mov	x1, x22
	mov	x2, x19
	blraaz	x8
	b	LBB1_16
LBB1_5:
	cbz	x19, LBB1_16
; %bb.6:
	mov	x0, x21
	bl	_objc_retain
	mov	x21, x0
	mov	x0, x19
	bl	_objc_retain
	mov	x22, x0
Lloh36:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh37:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
Ltmp0:
Lloh38:
	adrp	x2, l__unnamed_cfstring_.37@PAGE
Lloh39:
	add	x2, x2, l__unnamed_cfstring_.37@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1:
; %bb.7:
	mov	x23, x0
Lloh40:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.40@PAGE
Lloh41:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.40@PAGEOFF]
Ltmp2:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp3:
; %bb.8:
Ltmp4:
	mov	x0, x23
	bl	_objc_opt_isKindOfClass
Ltmp5:
; %bb.9:
	tbz	w0, #0, LBB1_14
; %bb.10:
Lloh42:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.42@PAGE
Lloh43:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.42@PAGEOFF]
Ltmp6:
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp7:
; %bb.11:
	mov	x24, x0
Lloh44:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.44@PAGE
Lloh45:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.44@PAGEOFF]
Ltmp8:
	mov	x0, x23
	mov	x2, x24
	bl	_objc_msgSend
Ltmp9:
; %bb.12:
	mov	x25, x0
	mov	x0, x24
	bl	_objc_release
	tbnz	w25, #0, LBB1_14
; %bb.13:
Lloh46:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.46@PAGE
Lloh47:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.46@PAGEOFF]
Ltmp10:
	mov	x0, x21
	mov	x2, x23
	bl	_objc_msgSend
Ltmp11:
LBB1_14:
	mov	x0, x23
	bl	_objc_release
LBB1_15:
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
LBB1_16:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp96
	brk	#0xc471
Ltmp96:
	b	_objc_release
LBB1_17:
Ltmp12:
	cmp	w1, #1
	b.ne	LBB1_19
; %bb.18:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB1_15
LBB1_19:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh28, Lloh29
	.loh AdrpAdrp	Lloh26, Lloh28
	.loh AdrpLdr	Lloh26, Lloh27
	.loh AdrpLdr	Lloh24, Lloh25
	.loh AdrpAdd	Lloh32, Lloh33
	.loh AdrpLdr	Lloh30, Lloh31
	.loh AdrpLdr	Lloh34, Lloh35
	.loh AdrpAdd	Lloh38, Lloh39
	.loh AdrpLdr	Lloh36, Lloh37
	.loh AdrpLdr	Lloh40, Lloh41
	.loh AdrpLdr	Lloh42, Lloh43
	.loh AdrpLdr	Lloh44, Lloh45
	.loh AdrpLdr	Lloh46, Lloh47
Lfunc_end0:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table1:
Lexception0:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase0-Lttbaseref0
Lttbaseref0:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end0-Lcst_begin0
Lcst_begin0:
	.uleb128 Lfunc_begin0-Lfunc_begin0      ; >> Call Site 1 <<
	.uleb128 Ltmp0-Lfunc_begin0             ;   Call between Lfunc_begin0 and Ltmp0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp0-Lfunc_begin0             ; >> Call Site 2 <<
	.uleb128 Ltmp9-Ltmp0                    ;   Call between Ltmp0 and Ltmp9
	.uleb128 Ltmp12-Lfunc_begin0            ;     jumps to Ltmp12
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp9-Lfunc_begin0             ; >> Call Site 3 <<
	.uleb128 Ltmp10-Ltmp9                   ;   Call between Ltmp9 and Ltmp10
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp10-Lfunc_begin0            ; >> Call Site 4 <<
	.uleb128 Ltmp11-Ltmp10                  ;   Call between Ltmp10 and Ltmp11
	.uleb128 Ltmp12-Lfunc_begin0            ;     jumps to Ltmp12
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp11-Lfunc_begin0            ; >> Call Site 5 <<
	.uleb128 Lfunc_end0-Ltmp11              ;   Call between Ltmp11 and Lfunc_end0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end0:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp97:                                 ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp97
Lttbase0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _logos_method$TimeDisplay$STUIStatusBarStringView$setText$
__logos_method$TimeDisplay$STUIStatusBarStringView$setText$: ; @"_logos_method$TimeDisplay$STUIStatusBarStringView$setText$"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x21, x1
	mov	x20, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	bl	_isClock
	cbz	w0, LBB2_2
; %bb.1:
	mov	x0, x20
	bl	_applyTimeString
	b	LBB2_3
LBB2_2:
Lloh48:
	adrp	x8, __logos_orig$TimeDisplay$STUIStatusBarStringView$setText$@PAGE
Lloh49:
	ldr	x8, [x8, __logos_orig$TimeDisplay$STUIStatusBarStringView$setText$@PAGEOFF]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	blraaz	x8
LBB2_3:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp98
	brk	#0xc471
Ltmp98:
	b	_objc_release
	.loh AdrpLdr	Lloh48, Lloh49
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$TimeDisplay$STUIStatusBarStringView$setAttributedText$
__logos_method$TimeDisplay$STUIStatusBarStringView$setAttributedText$: ; @"_logos_method$TimeDisplay$STUIStatusBarStringView$setAttributedText$"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x21, x1
	mov	x20, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh50:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.89@PAGE
Lloh51:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.89@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	_isClock
	cbz	w0, LBB3_2
; %bb.1:
	mov	x0, x20
	bl	_applyTimeString
	b	LBB3_3
LBB3_2:
Lloh52:
	adrp	x8, __logos_orig$TimeDisplay$STUIStatusBarStringView$setAttributedText$@PAGE
Lloh53:
	ldr	x8, [x8, __logos_orig$TimeDisplay$STUIStatusBarStringView$setAttributedText$@PAGEOFF]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	blraaz	x8
LBB3_3:
	mov	x0, x22
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp99
	brk	#0xc471
Ltmp99:
	b	_objc_release
	.loh AdrpLdr	Lloh50, Lloh51
	.loh AdrpLdr	Lloh52, Lloh53
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$TimeDisplay$STUIStatusBarStringView$didMoveToWindow
__logos_method$TimeDisplay$STUIStatusBarStringView$didMoveToWindow: ; @"_logos_method$TimeDisplay$STUIStatusBarStringView$didMoveToWindow"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x19, x0
Lloh54:
	adrp	x8, __logos_orig$TimeDisplay$STUIStatusBarStringView$didMoveToWindow@PAGE
Lloh55:
	ldr	x8, [x8, __logos_orig$TimeDisplay$STUIStatusBarStringView$didMoveToWindow@PAGEOFF]
	blraaz	x8
Lloh56:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.91@PAGE
Lloh57:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.91@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB4_3
; %bb.1:
	mov	x20, x0
Lloh58:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.93@PAGE
Lloh59:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.93@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
	cmp	x21, #2
	b.ne	LBB4_3
; %bb.2:
	bl	_buildTimeString
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x20
	bl	_setString
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp100
	brk	#0xc471
Ltmp100:
	b	_objc_release
LBB4_3:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh56, Lloh57
	.loh AdrpLdr	Lloh54, Lloh55
	.loh AdrpLdr	Lloh58, Lloh59
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function ___logosLocalCtor_2024305a_block_invoke
____logosLocalCtor_2024305a_block_invoke: ; @___logosLocalCtor_2024305a_block_invoke
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	adrp	x21, _timeRefreshTimer@PAGE
	ldr	x8, [x21, _timeRefreshTimer@PAGEOFF]
	cbz	x8, LBB5_2
; %bb.1:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB5_2:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh60:
	adrp	x0, __dispatch_source_type_timer@GOTPAGE
Lloh61:
	ldr	x0, [x0, __dispatch_source_type_timer@GOTPAGEOFF]
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	x3, x19
	bl	_dispatch_source_create
	ldr	x8, [x21, _timeRefreshTimer@PAGEOFF]
	str	x0, [x21, _timeRefreshTimer@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldr	x19, [x21, _timeRefreshTimer@PAGEOFF]
	mov	x0, #0                          ; =0x0
	mov	w1, #51712                      ; =0xca00
	movk	w1, #15258, lsl #16
	bl	_dispatch_time
	mov	x1, x0
	mov	x0, x19
	mov	w2, #51712                      ; =0xca00
	movk	w2, #15258, lsl #16
	mov	w3, #49664                      ; =0xc200
	movk	w3, #3051, lsl #16
	bl	_dispatch_source_set_timer
	ldr	x19, [x21, _timeRefreshTimer@PAGEOFF]
Lloh62:
	adrp	x0, ___block_literal_global.95@PAGE
Lloh63:
	add	x0, x0, ___block_literal_global.95@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x20
	bl	_jinsb_timer_handler
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x21, _timeRefreshTimer@PAGEOFF]
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp101
	brk	#0xc471
Ltmp101:
	b	_dispatch_resume
	.loh AdrpAdd	Lloh62, Lloh63
	.loh AdrpLdrGot	Lloh60, Lloh61
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function ___logosLocalCtor_2024305a_block_invoke_2
____logosLocalCtor_2024305a_block_invoke_2: ; @___logosLocalCtor_2024305a_block_invoke_2
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x8, _lastPlain@PAGE
	ldr	x0, [x8, _lastPlain@PAGEOFF]
	str	xzr, [x8, _lastPlain@PAGEOFF]
	bl	_objc_release
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp102
	brk	#0xc471
Ltmp102:
	b	_tickRefresh
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tickRefresh
_tickRefresh:                           ; @tickRefresh
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception1
; %bb.0:
	pacibsp
	stp	d9, d8, [sp, #-112]!            ; 16-byte Folded Spill
	stp	x28, x27, [sp, #16]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #32]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	sub	sp, sp, #624
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	.cfi_offset b8, -104
	.cfi_offset b9, -112
Lloh64:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh65:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh66:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
Ltmp13:
	bl	_CACurrentMediaTime
Ltmp14:
; %bb.1:
	mov.16b	v8, v0
	adrp	x8, _repairFonts.last@PAGE
	ldr	d0, [x8, _repairFonts.last@PAGEOFF]
	fcmp	d0, #0.0
	cset	w9, eq
	fsub	d0, d8, d0
	fmov	d1, #3.00000000
	fcmp	d0, d1
	csinc	w26, w9, wzr, le
	str	d8, [x8, _repairFonts.last@PAGEOFF]
	tbnz	w26, #0, LBB7_3
; %bb.2:
	adrp	x8, _repairFonts.ticks@PAGE
	ldr	w9, [x8, _repairFonts.ticks@PAGEOFF]
	add	w10, w9, #1
	str	w10, [x8, _repairFonts.ticks@PAGEOFF]
	tbz	w9, #0, LBB7_39
LBB7_3:
Ltmp15:
	bl	_buildTimeString
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp16:
; %bb.4:
	mov	x19, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
Lloh67:
	adrp	x8, _trackedTimeViews@PAGE
Lloh68:
	ldr	x0, [x8, _trackedTimeViews@PAGEOFF]
Lloh69:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.99@PAGE
Lloh70:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.99@PAGEOFF]
Ltmp17:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp18:
; %bb.5:
	mov	x21, x0
Lloh71:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.101@PAGE
Lloh72:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.101@PAGEOFF]
Ltmp19:
	add	x2, sp, #96
	add	x3, sp, #352
	str	x1, [sp, #24]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp20:
; %bb.6:
	mov	x22, x0
	cbz	x0, LBB7_23
; %bb.7:
	mov	w28, #0                         ; =0x0
	ldr	x8, [sp, #112]
	ldr	x27, [x8]
LBB7_8:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB7_9 Depth 2
	mov	x20, #0                         ; =0x0
Lloh73:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.91@PAGE
Lloh74:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.91@PAGEOFF]
LBB7_9:                                 ;   Parent Loop BB7_8 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	LBB7_11
; %bb.10:                               ;   in Loop: Header=BB7_9 Depth=2
Ltmp21:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp22:
LBB7_11:                                ;   in Loop: Header=BB7_9 Depth=2
	ldr	x8, [sp, #104]
	ldr	x24, [x8, x20, lsl #3]
Ltmp23:
	mov	x0, x24
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp24:
; %bb.12:                               ;   in Loop: Header=BB7_9 Depth=2
Ltmp25:
	mov	x25, x0
	bl	_objc_release
Ltmp26:
; %bb.13:                               ;   in Loop: Header=BB7_9 Depth=2
	cmp	x25, #0
	cset	w8, ne
	csinc	w9, w26, wzr, ne
	tbz	w9, #0, LBB7_15
; %bb.14:                               ;   in Loop: Header=BB7_9 Depth=2
	orr	w28, w8, w28
	b	LBB7_17
LBB7_15:                                ;   in Loop: Header=BB7_9 Depth=2
Ltmp27:
	mov	x0, x24
	mov	x1, x19
	bl	_repairView
Ltmp28:
; %bb.16:                               ;   in Loop: Header=BB7_9 Depth=2
	mov	w28, #1                         ; =0x1
LBB7_17:                                ;   in Loop: Header=BB7_9 Depth=2
	add	x20, x20, #1
	subs	x22, x22, #1
	b.ne	LBB7_9
; %bb.18:                               ;   in Loop: Header=BB7_8 Depth=1
Ltmp30:
	add	x2, sp, #96
	add	x3, sp, #352
	mov	x0, x21
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp31:
; %bb.19:                               ;   in Loop: Header=BB7_8 Depth=1
	mov	x22, x0
	cbnz	x0, LBB7_8
; %bb.20:
Ltmp33:
	mov	x0, x21
	bl	_objc_release
Ltmp34:
; %bb.21:
	tbnz	w26, #0, LBB7_26
; %bb.22:
	tbz	w28, #0, LBB7_25
	b	LBB7_38
LBB7_23:
Ltmp35:
	mov	x0, x21
	bl	_objc_release
Ltmp36:
; %bb.24:
	tbnz	w26, #0, LBB7_26
LBB7_25:
Lloh75:
	adrp	x8, _repairFonts.lastWalk@PAGE
Lloh76:
	ldr	d0, [x8, _repairFonts.lastWalk@PAGEOFF]
	fsub	d0, d8, d0
	fmov	d1, #20.00000000
	fcmp	d0, d1
	b.le	LBB7_38
LBB7_26:
	adrp	x8, _repairFonts.lastWalk@PAGE
	str	d8, [x8, _repairFonts.lastWalk@PAGEOFF]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
Ltmp37:
Lloh77:
	adrp	x0, l_.str.4@PAGE
Lloh78:
	add	x0, x0, l_.str.4@PAGEOFF
	bl	_rl_find_views
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp38:
; %bb.27:
Ltmp39:
	mov	x21, x0
	add	x2, sp, #32
	add	x3, sp, #224
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp40:
; %bb.28:
	mov	x22, x0
	cbz	x0, LBB7_37
; %bb.29:
	ldr	x8, [sp, #48]
	ldr	x20, [x8]
LBB7_30:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB7_31 Depth 2
	mov	x23, #0                         ; =0x0
LBB7_31:                                ;   Parent Loop BB7_30 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	LBB7_33
; %bb.32:                               ;   in Loop: Header=BB7_31 Depth=2
Ltmp42:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp43:
LBB7_33:                                ;   in Loop: Header=BB7_31 Depth=2
	ldr	x8, [sp, #40]
	ldr	x0, [x8, x23, lsl #3]
Ltmp44:
	mov	x1, x19
	bl	_repairView
Ltmp45:
; %bb.34:                               ;   in Loop: Header=BB7_31 Depth=2
	add	x23, x23, #1
	subs	x22, x22, #1
	b.ne	LBB7_31
; %bb.35:                               ;   in Loop: Header=BB7_30 Depth=1
Ltmp47:
	add	x2, sp, #32
	add	x3, sp, #224
	mov	x0, x21
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp48:
; %bb.36:                               ;   in Loop: Header=BB7_30 Depth=1
	mov	x22, x0
	cbnz	x0, LBB7_30
LBB7_37:
Ltmp50:
	mov	x0, x21
	bl	_objc_release
Ltmp51:
LBB7_38:
Ltmp52:
	mov	x0, x19
	bl	_objc_release
Ltmp53:
LBB7_39:
Ltmp54:
	bl	_buildTimeString
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp55:
; %bb.40:
	mov	x20, x0
Lloh79:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.89@PAGE
Lloh80:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.89@PAGEOFF]
Ltmp56:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
Ltmp57:
; %bb.41:
Ltmp58:
	mov	x0, x20
	bl	_objc_release
Ltmp59:
; %bb.42:
Lloh81:
	adrp	x8, _lastPlain@PAGE
Lloh82:
	ldr	x2, [x8, _lastPlain@PAGEOFF]
	cbz	x2, LBB7_45
; %bb.43:
Lloh83:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh84:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
Ltmp60:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp61:
; %bb.44:
	tbnz	w0, #0, LBB7_68
LBB7_45:
Ltmp62:
Lloh85:
	adrp	x0, _lastPlain@PAGE
Lloh86:
	add	x0, x0, _lastPlain@PAGEOFF
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_storeStrong
Ltmp63:
; %bb.46:
Ltmp64:
	bl	_buildTimeString
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp65:
; %bb.47:
	mov	x20, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #160]
Lloh87:
	adrp	x8, _trackedTimeViews@PAGE
Lloh88:
	ldr	x0, [x8, _trackedTimeViews@PAGEOFF]
Lloh89:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.99@PAGE
Lloh90:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.99@PAGEOFF]
Ltmp66:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Ltmp67:
; %bb.48:
Lloh91:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.101@PAGE
Lloh92:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.101@PAGEOFF]
Ltmp68:
	add	x2, sp, #160
	sub	x3, x29, #240
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp69:
; %bb.49:
	mov	x23, x0
	cbz	x0, LBB7_66
; %bb.50:
	ldr	x8, [sp, #176]
	ldr	x19, [x8]
LBB7_51:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB7_52 Depth 2
	mov	x22, #0                         ; =0x0
Lloh93:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.91@PAGE
Lloh94:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.91@PAGEOFF]
Lloh95:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.112@PAGE
Lloh96:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.112@PAGEOFF]
Lloh97:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.50@PAGE
Lloh98:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
Lloh99:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.48@PAGE
Lloh100:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.48@PAGEOFF]
LBB7_52:                                ;   Parent Loop BB7_51 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB7_54
; %bb.53:                               ;   in Loop: Header=BB7_52 Depth=2
Ltmp70:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp71:
LBB7_54:                                ;   in Loop: Header=BB7_52 Depth=2
	ldr	x8, [sp, #168]
	ldr	x28, [x8, x22, lsl #3]
Ltmp72:
	mov	x0, x28
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp73:
; %bb.55:                               ;   in Loop: Header=BB7_52 Depth=2
	cbz	x0, LBB7_57
; %bb.56:                               ;   in Loop: Header=BB7_52 Depth=2
Ltmp74:
	bl	_objc_release
Ltmp75:
	b	LBB7_60
LBB7_57:                                ;   in Loop: Header=BB7_52 Depth=2
Ltmp76:
	mov	x0, x28
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp77:
; %bb.58:                               ;   in Loop: Header=BB7_52 Depth=2
	cmp	x0, #0
	cset	w21, eq
Ltmp78:
	bl	_objc_release
Ltmp79:
; %bb.59:                               ;   in Loop: Header=BB7_52 Depth=2
	tbnz	w21, #0, LBB7_63
LBB7_60:                                ;   in Loop: Header=BB7_52 Depth=2
Ltmp80:
	mov	x0, x28
	mov	x1, x26
	mov	w2, #2                          ; =0x2
	bl	_objc_msgSend
Ltmp81:
; %bb.61:                               ;   in Loop: Header=BB7_52 Depth=2
Ltmp82:
	mov	x0, x28
	mov	x1, x27
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp83:
; %bb.62:                               ;   in Loop: Header=BB7_52 Depth=2
Ltmp84:
	mov	x0, x28
	mov	x1, x20
	bl	_setString
Ltmp85:
LBB7_63:                                ;   in Loop: Header=BB7_52 Depth=2
	add	x22, x22, #1
	subs	x23, x23, #1
	b.ne	LBB7_52
; %bb.64:                               ;   in Loop: Header=BB7_51 Depth=1
Ltmp86:
	add	x2, sp, #160
	sub	x3, x29, #240
	ldp	x1, x0, [sp, #16]               ; 16-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp87:
; %bb.65:                               ;   in Loop: Header=BB7_51 Depth=1
	mov	x23, x0
	cbnz	x0, LBB7_51
LBB7_66:
Ltmp88:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp89:
; %bb.67:
Ltmp90:
	mov	x0, x20
	bl	_objc_release
Ltmp91:
LBB7_68:
Ltmp92:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp93:
; %bb.69:
	ldur	x8, [x29, #-112]
Lloh101:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh102:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh103:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB7_71
; %bb.70:
	add	sp, sp, #624
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #112              ; 16-byte Folded Reload
	retab
LBB7_71:
	bl	___stack_chk_fail
LBB7_72:
Ltmp41:
	cbnz	w1, LBB7_78
	b	LBB7_81
LBB7_73:
Ltmp49:
	b	LBB7_77
LBB7_74:
Ltmp32:
	b	LBB7_77
LBB7_75:
Ltmp46:
	b	LBB7_77
LBB7_76:
Ltmp29:
LBB7_77:
	mov	x8, x1
	cbz	w8, LBB7_81
LBB7_78:
	cmp	w1, #1
	b.ne	LBB7_81
; %bb.79:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB7_39
LBB7_80:
Ltmp94:
LBB7_81:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh64, Lloh65, Lloh66
	.loh AdrpLdr	Lloh69, Lloh70
	.loh AdrpAdrp	Lloh67, Lloh69
	.loh AdrpLdr	Lloh67, Lloh68
	.loh AdrpLdr	Lloh71, Lloh72
	.loh AdrpLdr	Lloh73, Lloh74
	.loh AdrpLdr	Lloh75, Lloh76
	.loh AdrpAdd	Lloh77, Lloh78
	.loh AdrpLdr	Lloh79, Lloh80
	.loh AdrpLdr	Lloh81, Lloh82
	.loh AdrpLdr	Lloh83, Lloh84
	.loh AdrpAdd	Lloh85, Lloh86
	.loh AdrpLdr	Lloh89, Lloh90
	.loh AdrpAdrp	Lloh87, Lloh89
	.loh AdrpLdr	Lloh87, Lloh88
	.loh AdrpLdr	Lloh91, Lloh92
	.loh AdrpLdr	Lloh99, Lloh100
	.loh AdrpAdrp	Lloh97, Lloh99
	.loh AdrpLdr	Lloh97, Lloh98
	.loh AdrpAdrp	Lloh95, Lloh97
	.loh AdrpLdr	Lloh95, Lloh96
	.loh AdrpAdrp	Lloh93, Lloh95
	.loh AdrpLdr	Lloh93, Lloh94
	.loh AdrpLdrGotLdr	Lloh101, Lloh102, Lloh103
Lfunc_end1:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table7:
Lexception1:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase1-Lttbaseref1
Lttbaseref1:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end1-Lcst_begin1
Lcst_begin1:
	.uleb128 Ltmp13-Lfunc_begin1            ; >> Call Site 1 <<
	.uleb128 Ltmp20-Ltmp13                  ;   Call between Ltmp13 and Ltmp20
	.uleb128 Ltmp41-Lfunc_begin1            ;     jumps to Ltmp41
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp21-Lfunc_begin1            ; >> Call Site 2 <<
	.uleb128 Ltmp24-Ltmp21                  ;   Call between Ltmp21 and Ltmp24
	.uleb128 Ltmp29-Lfunc_begin1            ;     jumps to Ltmp29
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp25-Lfunc_begin1            ; >> Call Site 3 <<
	.uleb128 Ltmp26-Ltmp25                  ;   Call between Ltmp25 and Ltmp26
	.uleb128 Ltmp94-Lfunc_begin1            ;     jumps to Ltmp94
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp27-Lfunc_begin1            ; >> Call Site 4 <<
	.uleb128 Ltmp28-Ltmp27                  ;   Call between Ltmp27 and Ltmp28
	.uleb128 Ltmp29-Lfunc_begin1            ;     jumps to Ltmp29
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp30-Lfunc_begin1            ; >> Call Site 5 <<
	.uleb128 Ltmp31-Ltmp30                  ;   Call between Ltmp30 and Ltmp31
	.uleb128 Ltmp32-Lfunc_begin1            ;     jumps to Ltmp32
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp33-Lfunc_begin1            ; >> Call Site 6 <<
	.uleb128 Ltmp36-Ltmp33                  ;   Call between Ltmp33 and Ltmp36
	.uleb128 Ltmp94-Lfunc_begin1            ;     jumps to Ltmp94
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp37-Lfunc_begin1            ; >> Call Site 7 <<
	.uleb128 Ltmp40-Ltmp37                  ;   Call between Ltmp37 and Ltmp40
	.uleb128 Ltmp41-Lfunc_begin1            ;     jumps to Ltmp41
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp42-Lfunc_begin1            ; >> Call Site 8 <<
	.uleb128 Ltmp45-Ltmp42                  ;   Call between Ltmp42 and Ltmp45
	.uleb128 Ltmp46-Lfunc_begin1            ;     jumps to Ltmp46
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp47-Lfunc_begin1            ; >> Call Site 9 <<
	.uleb128 Ltmp48-Ltmp47                  ;   Call between Ltmp47 and Ltmp48
	.uleb128 Ltmp49-Lfunc_begin1            ;     jumps to Ltmp49
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp50-Lfunc_begin1            ; >> Call Site 10 <<
	.uleb128 Ltmp93-Ltmp50                  ;   Call between Ltmp50 and Ltmp93
	.uleb128 Ltmp94-Lfunc_begin1            ;     jumps to Ltmp94
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp93-Lfunc_begin1            ; >> Call Site 11 <<
	.uleb128 Lfunc_end1-Ltmp93              ;   Call between Ltmp93 and Lfunc_end1
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end1:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp103:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp103
Lttbase1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function isClock
_isClock:                               ; @isClock
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	bl	_objc_retain
	mov	x19, x0
Lloh104:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.25@PAGE
Lloh105:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.25@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	cmp	x0, #4
	b.lo	LBB8_2
; %bb.1:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	cmp	x0, #20
	b.ls	LBB8_3
LBB8_2:
	mov	w20, #0                         ; =0x0
	b	LBB8_6
LBB8_3:
Lloh106:
	adrp	x8, _isClock.once@PAGE
Lloh107:
	ldr	x8, [x8, _isClock.once@PAGEOFF]
	cmn	x8, #1
	b.ne	LBB8_7
; %bb.4:
	; InlineAsm Start
	; InlineAsm End
LBB8_5:
Lloh108:
	adrp	x8, _isClock.re@PAGE
Lloh109:
	ldr	x21, [x8, _isClock.re@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x5, x0
Lloh110:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.34@PAGE
Lloh111:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.34@PAGEOFF]
	mov	x0, x21
	mov	x2, x19
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	cmp	x0, #0
	cset	w20, ne
LBB8_6:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB8_7:
	bl	_isClock.cold.1
	b	LBB8_5
	.loh AdrpLdr	Lloh104, Lloh105
	.loh AdrpLdr	Lloh106, Lloh107
	.loh AdrpLdr	Lloh110, Lloh111
	.loh AdrpLdr	Lloh108, Lloh109
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __isClock_block_invoke
___isClock_block_invoke:                ; @__isClock_block_invoke
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh112:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh113:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh114:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh115:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Lloh116:
	adrp	x2, l__unnamed_cfstring_.30@PAGE
Lloh117:
	add	x2, x2, l__unnamed_cfstring_.30@PAGEOFF
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	adrp	x9, _isClock.re@PAGE
	ldr	x8, [x9, _isClock.re@PAGEOFF]
	str	x0, [x9, _isClock.re@PAGEOFF]
	mov	x0, x8
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp104
	brk	#0xc471
Ltmp104:
	b	_objc_release
	.loh AdrpAdd	Lloh116, Lloh117
	.loh AdrpLdr	Lloh114, Lloh115
	.loh AdrpAdrp	Lloh112, Lloh114
	.loh AdrpLdr	Lloh112, Lloh113
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function applyTimeString
_applyTimeString:                       ; @applyTimeString
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	bl	_objc_retain
	mov	x19, x0
	bl	_objc_autoreleasePoolPush
	mov	x20, x0
Lloh118:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.48@PAGE
Lloh119:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.48@PAGEOFF]
	mov	x0, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Lloh120:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.50@PAGE
Lloh121:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
	mov	x0, x19
	mov	w2, #2                          ; =0x2
	bl	_objc_msgSend
	bl	_buildTimeString
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x21
	bl	_setString
	mov	x0, x21
	bl	_objc_release
	adrp	x21, _trackedTimeViews@PAGE
	ldr	x0, [x21, _trackedTimeViews@PAGEOFF]
	cbnz	x0, LBB10_2
; %bb.1:
Lloh122:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.51@PAGE
Lloh123:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.51@PAGEOFF]
Lloh124:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.53@PAGE
Lloh125:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.53@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x21, _trackedTimeViews@PAGEOFF]
	str	x0, [x21, _trackedTimeViews@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x21, _trackedTimeViews@PAGEOFF]
LBB10_2:
Lloh126:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.55@PAGE
Lloh127:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.55@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_autoreleasePoolPop
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp105
	brk	#0xc471
Ltmp105:
	b	_objc_release
	.loh AdrpLdr	Lloh120, Lloh121
	.loh AdrpLdr	Lloh118, Lloh119
	.loh AdrpLdr	Lloh124, Lloh125
	.loh AdrpAdrp	Lloh122, Lloh124
	.loh AdrpLdr	Lloh122, Lloh123
	.loh AdrpLdr	Lloh126, Lloh127
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function setString
_setString:                             ; @setString
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x20, x1
	bl	_objc_retain
	mov	x19, x0
Lloh128:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.42@PAGE
Lloh129:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.42@PAGEOFF]
	mov	x0, x20
	bl	_objc_retain
	mov	x22, x0
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh130:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh131:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	mov	x0, x19
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	cbz	x20, LBB11_2
; %bb.1:
Lloh132:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.46@PAGE
Lloh133:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.46@PAGEOFF]
	mov	x0, x19
	mov	x2, x20
	bl	_objc_msgSend
LBB11_2:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp106
	brk	#0xc471
Ltmp106:
	b	_objc_release
	.loh AdrpLdr	Lloh130, Lloh131
	.loh AdrpLdr	Lloh128, Lloh129
	.loh AdrpLdr	Lloh132, Lloh133
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function buildTimeString
_buildTimeString:                       ; @buildTimeString
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #192
	stp	d9, d8, [sp, #80]               ; 16-byte Folded Spill
	stp	x28, x27, [sp, #96]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #112]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #128]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #144]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #160]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #176]            ; 16-byte Folded Spill
	add	x29, sp, #176
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	.cfi_offset b8, -104
	.cfi_offset b9, -112
Lloh134:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh135:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh136:
	ldr	x8, [x8]
	str	x8, [sp, #72]
Lloh137:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh138:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
	bl	_objc_alloc_init
	mov	x23, x0
Lloh139:
	adrp	x21, l_.str.12@PAGE
Lloh140:
	add	x21, x21, l_.str.12@PAGEOFF
Lloh141:
	adrp	x1, l_.str.83@PAGE
Lloh142:
	add	x1, x1, l_.str.83@PAGEOFF
	mov	x0, x21
	bl	_rl_pref_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh143:
	adrp	x1, l_.str.84@PAGE
Lloh144:
	add	x1, x1, l_.str.84@PAGEOFF
	mov	x0, x21
	bl	_rl_pref_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh145:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.25@PAGE
Lloh146:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.25@PAGEOFF]
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	cbz	x0, LBB12_2
; %bb.1:
Lloh147:
	adrp	x0, _hour@PAGE
Lloh148:
	add	x0, x0, _hour@PAGEOFF
	mov	x1, x20
	bl	_objc_storeStrong
LBB12_2:
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	cbz	x0, LBB12_4
; %bb.3:
Lloh149:
	adrp	x0, _date@PAGE
Lloh150:
	add	x0, x0, _date@PAGEOFF
	mov	x1, x21
	bl	_objc_storeStrong
LBB12_4:
Lloh151:
	adrp	x22, l_.str.12@PAGE
Lloh152:
	add	x22, x22, l_.str.12@PAGEOFF
Lloh153:
	adrp	x1, l_.str.85@PAGE
Lloh154:
	add	x1, x1, l_.str.85@PAGEOFF
	mov	x0, x22
	bl	_rl_pref_double
	mov.16b	v8, v0
Lloh155:
	adrp	x1, l_.str.86@PAGE
Lloh156:
	add	x1, x1, l_.str.86@PAGEOFF
	mov	x0, x22
	bl	_rl_pref_double
	fmov	d1, #4.00000000
	fcmp	d8, d1
	adrp	x19, _fontSize1@PAGE
	b.lt	LBB12_6
; %bb.5:
	str	d8, [x19, _fontSize1@PAGEOFF]
LBB12_6:
	fcmp	d0, d1
	adrp	x8, _fontSize2@PAGE
	b.lt	LBB12_8
; %bb.7:
	str	d0, [x8, _fontSize2@PAGEOFF]
LBB12_8:
Lloh157:
	adrp	x0, l_.str.12@PAGE
Lloh158:
	add	x0, x0, l_.str.12@PAGEOFF
Lloh159:
	adrp	x1, l_.str.87@PAGE
Lloh160:
	add	x1, x1, l_.str.87@PAGEOFF
	bl	_rl_pref_choice
	cmp	w0, #3
	b.hi	LBB12_10
; %bb.9:
Lloh161:
	adrp	x8, l_switch.table.buildTimeString@PAGE
Lloh162:
	add	x8, x8, l_switch.table.buildTimeString@PAGEOFF
	ldr	x8, [x8, w0, uxtw #3]
	b	LBB12_11
LBB12_10:
Lloh163:
	adrp	x8, _UIFontWeightSemibold@GOTPAGE
Lloh164:
	ldr	x8, [x8, _UIFontWeightSemibold@GOTPAGEOFF]
LBB12_11:
	ldr	d0, [x8]
	adrp	x22, _timeWeight@PAGE
	str	d0, [x22, _timeWeight@PAGEOFF]
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
Lloh165:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGE
Lloh166:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
	bl	_objc_alloc_init
Lloh167:
	adrp	x8, _hour@PAGE
Lloh168:
	ldr	x2, [x8, _hour@PAGEOFF]
Lloh169:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.59@PAGE
Lloh170:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.59@PAGEOFF]
	mov	x20, x0
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
	mov	x1, x28
	bl	_objc_msgSend
Lloh171:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.60@PAGE
Lloh172:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.60@PAGEOFF]
	ldr	d0, [x19, _fontSize1@PAGEOFF]
	ldr	d1, [x22, _timeWeight@PAGEOFF]
Lloh173:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.62@PAGE
Lloh174:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.62@PAGEOFF]
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Lloh175:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGE
Lloh176:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	bl	_objc_alloc
	mov	x27, x0
Lloh177:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.64@PAGE
Lloh178:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.64@PAGEOFF]
Lloh179:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
Lloh180:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
	str	x1, [sp, #8]                    ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh181:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.68@PAGE
Lloh182:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.68@PAGEOFF]
	mov	x0, x20
	mov	x1, x25
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh183:
	adrp	x8, _NSFontAttributeName@GOTPAGE
Lloh184:
	ldr	x8, [x8, _NSFontAttributeName@GOTPAGEOFF]
Lloh185:
	ldr	x24, [x8]
	stp	x24, x22, [sp, #56]
Lloh186:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.69@PAGE
Lloh187:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.69@PAGEOFF]
Lloh188:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.71@PAGE
Lloh189:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.71@PAGEOFF]
	str	x1, [sp]                        ; 8-byte Folded Spill
	add	x2, sp, #64
	add	x3, sp, #56
	mov	w4, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh190:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh191:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
	mov	x0, x27
	mov	x1, x26
	mov	x2, x19
	mov	x3, x20
	bl	_objc_msgSend
	mov	x22, x0
Lloh192:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.75@PAGE
Lloh193:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.75@PAGEOFF]
	mov	x0, x23
	mov	x1, x27
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	bl	_objc_alloc
Lloh194:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh195:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
Lloh196:
	adrp	x2, l__unnamed_cfstring_.21@PAGE
Lloh197:
	add	x2, x2, l__unnamed_cfstring_.21@PAGEOFF
	bl	_objc_msgSend
	mov	x19, x0
	mov	x0, x23
	mov	x1, x27
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
Lloh198:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGE
Lloh199:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
	bl	_objc_alloc_init
	mov	x21, x0
Lloh200:
	adrp	x8, _date@PAGE
Lloh201:
	ldr	x2, [x8, _date@PAGEOFF]
	mov	x1, x28
	bl	_objc_msgSend
Lloh202:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.78@PAGE
Lloh203:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.78@PAGEOFF]
Lloh204:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.80@PAGE
Lloh205:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.80@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh206:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh207:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
	mov	x0, x21
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
Lloh208:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.60@PAGE
Lloh209:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.60@PAGEOFF]
Lloh210:
	adrp	x8, _fontSize2@PAGE
Lloh211:
	ldr	d0, [x8, _fontSize2@PAGEOFF]
Lloh212:
	adrp	x8, _UIFontWeightRegular@GOTPAGE
Lloh213:
	ldr	x8, [x8, _UIFontWeightRegular@GOTPAGEOFF]
Lloh214:
	ldr	d1, [x8]
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	bl	_objc_alloc
	mov	x19, x0
Lloh215:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.64@PAGE
Lloh216:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.64@PAGEOFF]
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	mov	x1, x25
	mov	x25, x23
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stp	x24, x22, [sp, #40]
Lloh217:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.69@PAGE
Lloh218:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.69@PAGEOFF]
	add	x2, sp, #48
	add	x3, sp, #40
	ldr	x1, [sp]                        ; 8-byte Folded Reload
	mov	w4, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	mov	x1, x26
	mov	x2, x23
	mov	x3, x24
	bl	_objc_msgSend
	mov	x19, x0
	mov	x0, x25
	mov	x1, x27
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x8, [sp, #72]
Lloh219:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh220:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh221:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB12_13
; %bb.12:
	mov	x0, x25
	ldp	x29, x30, [sp, #176]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #160]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #144]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #128]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #112]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #96]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #80]               ; 16-byte Folded Reload
	add	sp, sp, #192
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp107
	brk	#0xc471
Ltmp107:
	b	_objc_autoreleaseReturnValue
LBB12_13:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh145, Lloh146
	.loh AdrpAdd	Lloh143, Lloh144
	.loh AdrpAdd	Lloh141, Lloh142
	.loh AdrpAdd	Lloh139, Lloh140
	.loh AdrpLdr	Lloh137, Lloh138
	.loh AdrpLdrGotLdr	Lloh134, Lloh135, Lloh136
	.loh AdrpAdd	Lloh147, Lloh148
	.loh AdrpAdd	Lloh149, Lloh150
	.loh AdrpAdd	Lloh155, Lloh156
	.loh AdrpAdd	Lloh153, Lloh154
	.loh AdrpAdd	Lloh151, Lloh152
	.loh AdrpAdd	Lloh159, Lloh160
	.loh AdrpAdd	Lloh157, Lloh158
	.loh AdrpAdd	Lloh161, Lloh162
	.loh AdrpLdrGot	Lloh163, Lloh164
	.loh AdrpLdrGotLdr	Lloh219, Lloh220, Lloh221
	.loh AdrpLdr	Lloh217, Lloh218
	.loh AdrpLdr	Lloh215, Lloh216
	.loh AdrpLdrGotLdr	Lloh212, Lloh213, Lloh214
	.loh AdrpAdrp	Lloh210, Lloh212
	.loh AdrpLdr	Lloh210, Lloh211
	.loh AdrpAdrp	Lloh208, Lloh210
	.loh AdrpLdr	Lloh208, Lloh209
	.loh AdrpLdr	Lloh206, Lloh207
	.loh AdrpLdr	Lloh204, Lloh205
	.loh AdrpAdrp	Lloh202, Lloh204
	.loh AdrpLdr	Lloh202, Lloh203
	.loh AdrpLdr	Lloh200, Lloh201
	.loh AdrpLdr	Lloh198, Lloh199
	.loh AdrpAdd	Lloh196, Lloh197
	.loh AdrpLdr	Lloh194, Lloh195
	.loh AdrpLdr	Lloh192, Lloh193
	.loh AdrpLdr	Lloh190, Lloh191
	.loh AdrpLdr	Lloh188, Lloh189
	.loh AdrpAdrp	Lloh186, Lloh188
	.loh AdrpLdr	Lloh186, Lloh187
	.loh AdrpLdrGotLdr	Lloh183, Lloh184, Lloh185
	.loh AdrpLdr	Lloh181, Lloh182
	.loh AdrpLdr	Lloh179, Lloh180
	.loh AdrpAdrp	Lloh177, Lloh179
	.loh AdrpLdr	Lloh177, Lloh178
	.loh AdrpLdr	Lloh175, Lloh176
	.loh AdrpLdr	Lloh173, Lloh174
	.loh AdrpAdrp	Lloh171, Lloh173
	.loh AdrpLdr	Lloh171, Lloh172
	.loh AdrpLdr	Lloh169, Lloh170
	.loh AdrpAdrp	Lloh167, Lloh169
	.loh AdrpLdr	Lloh167, Lloh168
	.loh AdrpLdr	Lloh165, Lloh166
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __startRefreshTimer_block_invoke
___startRefreshTimer_block_invoke:      ; @__startRefreshTimer_block_invoke
	.cfi_startproc
; %bb.0:
	b	_tickRefresh
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function repairView
lCPI14_0:
	.quad	0x3fb999999999999a              ; double 0.10000000000000001
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_repairView:                            ; @repairView
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x20, x1
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
Lloh222:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.16@PAGE
Lloh223:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.16@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh224:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.25@PAGE
Lloh225:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.25@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	cbz	x0, LBB14_7
; %bb.1:
Lloh226:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.89@PAGE
Lloh227:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.89@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh228:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh229:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
	mov	x0, x21
	mov	x2, x23
	bl	_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	_objc_release
	cbz	w24, LBB14_7
; %bb.2:
Lloh230:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh231:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh232:
	adrp	x8, _NSFontAttributeName@GOTPAGE
Lloh233:
	ldr	x8, [x8, _NSFontAttributeName@GOTPAGEOFF]
Lloh234:
	ldr	x24, [x8]
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	sub	x3, x0, #1
Lloh235:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.105@PAGE
Lloh236:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.105@PAGEOFF]
	mov	x0, x23
	mov	x2, x24
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	_objc_release
	cbz	x22, LBB14_5
; %bb.3:
Lloh237:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.107@PAGE
Lloh238:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.107@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
Lloh239:
	adrp	x8, _fontSize2@PAGE
Lloh240:
	ldr	d1, [x8, _fontSize2@PAGEOFF]
	fabd	d0, d0, d1
Lloh241:
	adrp	x8, lCPI14_0@PAGE
Lloh242:
	ldr	d1, [x8, lCPI14_0@PAGEOFF]
	fcmp	d0, d1
	b.pl	LBB14_5
; %bb.4:
Lloh243:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.93@PAGE
Lloh244:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.93@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cmp	x0, #2
	b.eq	LBB14_6
LBB14_5:
Lloh245:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.50@PAGE
Lloh246:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
	mov	x0, x19
	mov	w2, #2                          ; =0x2
	bl	_objc_msgSend
Lloh247:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.48@PAGE
Lloh248:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.48@PAGEOFF]
	mov	x0, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	bl	_setString
Lloh249:
	adrp	x0, l__unnamed_cfstring_.110@PAGE
Lloh250:
	add	x0, x0, l__unnamed_cfstring_.110@PAGEOFF
	bl	_rl_log
LBB14_6:
	mov	x0, x22
	bl	_objc_release
LBB14_7:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp108
	brk	#0xc471
Ltmp108:
	b	_objc_release
	.loh AdrpLdr	Lloh224, Lloh225
	.loh AdrpLdr	Lloh222, Lloh223
	.loh AdrpLdr	Lloh228, Lloh229
	.loh AdrpLdr	Lloh226, Lloh227
	.loh AdrpLdr	Lloh235, Lloh236
	.loh AdrpLdrGotLdr	Lloh232, Lloh233, Lloh234
	.loh AdrpLdr	Lloh230, Lloh231
	.loh AdrpLdr	Lloh241, Lloh242
	.loh AdrpAdrp	Lloh239, Lloh241
	.loh AdrpLdr	Lloh239, Lloh240
	.loh AdrpLdr	Lloh237, Lloh238
	.loh AdrpLdr	Lloh243, Lloh244
	.loh AdrpAdd	Lloh249, Lloh250
	.loh AdrpLdr	Lloh247, Lloh248
	.loh AdrpLdr	Lloh245, Lloh246
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function isClock.cold.1
_isClock.cold.1:                        ; @isClock.cold.1
	.cfi_startproc
; %bb.0:
Lloh251:
	adrp	x0, _isClock.once@PAGE
Lloh252:
	add	x0, x0, _isClock.once@PAGEOFF
Lloh253:
	adrp	x1, ___block_literal_global.27@PAGE
Lloh254:
	add	x1, x1, ___block_literal_global.27@PAGEOFF
	b	_dispatch_once
	.loh AdrpAdd	Lloh253, Lloh254
	.loh AdrpAdd	Lloh251, Lloh252
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"HH:mm"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str
	.quad	5                               ; 0x5

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @hour
_hour:
	.quad	l__unnamed_cfstring_

	.section	__TEXT,__cstring,cstring_literals
l_.str.2:                               ; @.str.2
	.asciz	"E dd/MM/yyyy"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.3
l__unnamed_cfstring_.3:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.2
	.quad	12                              ; 0xc

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @date
_date:
	.quad	l__unnamed_cfstring_.3

.zerofill __DATA,__bss,_trackedTimeViews,8,3 ; @trackedTimeViews
.zerofill __DATA,__bss,_lastPlain,8,3   ; @lastPlain
.zerofill __DATA,__bss,_timeRefreshTimer,8,3 ; @timeRefreshTimer
	.section	__TEXT,__cstring,cstring_literals
l_.str.4:                               ; @.str.4
	.asciz	"STUIStatusBarStringView"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_:                  ; @OBJC_METH_VAR_NAME_
	.asciz	"applyStyleAttributes:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_

.zerofill __DATA,__bss,__logos_orig$TimeDisplay$STUIStatusBarStringView$applyStyleAttributes$,8,3 ; @"_logos_orig$TimeDisplay$STUIStatusBarStringView$applyStyleAttributes$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.5:                ; @OBJC_METH_VAR_NAME_.5
	.asciz	"setText:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.6
_OBJC_SELECTOR_REFERENCES_.6:
	.quad	l_OBJC_METH_VAR_NAME_.5

.zerofill __DATA,__bss,__logos_orig$TimeDisplay$STUIStatusBarStringView$setText$,8,3 ; @"_logos_orig$TimeDisplay$STUIStatusBarStringView$setText$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.7:                ; @OBJC_METH_VAR_NAME_.7
	.asciz	"setAttributedText:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.8
_OBJC_SELECTOR_REFERENCES_.8:
	.quad	l_OBJC_METH_VAR_NAME_.7

.zerofill __DATA,__bss,__logos_orig$TimeDisplay$STUIStatusBarStringView$setAttributedText$,8,3 ; @"_logos_orig$TimeDisplay$STUIStatusBarStringView$setAttributedText$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.9:                ; @OBJC_METH_VAR_NAME_.9
	.asciz	"didMoveToWindow"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.10
_OBJC_SELECTOR_REFERENCES_.10:
	.quad	l_OBJC_METH_VAR_NAME_.9

.zerofill __DATA,__bss,__logos_orig$TimeDisplay$STUIStatusBarStringView$didMoveToWindow,8,3 ; @"_logos_orig$TimeDisplay$STUIStatusBarStringView$didMoveToWindow"
	.section	__TEXT,__cstring,cstring_literals
l_.str.11:                              ; @.str.11
	.asciz	"v8@?0"

	.private_extern	"___block_descriptor_32_e5_v8?0l" ; @"__block_descriptor_32_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_32_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.11
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	____logosLocalCtor_2024305a_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.12:                              ; @.str.12
	.asciz	"2nd"

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.14
___block_literal_global.14:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	____logosLocalCtor_2024305a_block_invoke_2@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.15:               ; @OBJC_METH_VAR_NAME_.15
	.asciz	"text"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.16
_OBJC_SELECTOR_REFERENCES_.16:
	.quad	l_OBJC_METH_VAR_NAME_.15

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.17:               ; @OBJC_METH_VAR_NAME_.17
	.asciz	"containsObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.18
_OBJC_SELECTOR_REFERENCES_.18:
	.quad	l_OBJC_METH_VAR_NAME_.17

	.section	__TEXT,__cstring,cstring_literals
l_.str.20:                              ; @.str.20
	.asciz	"\n"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.21
l__unnamed_cfstring_.21:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.20
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.22:               ; @OBJC_METH_VAR_NAME_.22
	.asciz	"rangeOfString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.23
_OBJC_SELECTOR_REFERENCES_.23:
	.quad	l_OBJC_METH_VAR_NAME_.22

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.24:               ; @OBJC_METH_VAR_NAME_.24
	.asciz	"length"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.25
_OBJC_SELECTOR_REFERENCES_.25:
	.quad	l_OBJC_METH_VAR_NAME_.24

.zerofill __DATA,__bss,_isClock.re,8,3  ; @isClock.re
.zerofill __DATA,__bss,_isClock.once,8,3 ; @isClock.once
	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.27
___block_literal_global.27:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___isClock_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_"
_OBJC_CLASSLIST_REFERENCES_$_:
	.quad	_OBJC_CLASS_$_NSRegularExpression

	.section	__TEXT,__cstring,cstring_literals
l_.str.29:                              ; @.str.29
	.asciz	"^[\\p{L}.\\p{Z}]{0,8}\\d{1,2}[:.]\\d{2}([:.]\\d{2})?[\\p{L}.\\p{Z}]{0,8}$"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.30
l__unnamed_cfstring_.30:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.29
	.quad	66                              ; 0x42

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.31:               ; @OBJC_METH_VAR_NAME_.31
	.asciz	"regularExpressionWithPattern:options:error:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.32
_OBJC_SELECTOR_REFERENCES_.32:
	.quad	l_OBJC_METH_VAR_NAME_.31

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.33:               ; @OBJC_METH_VAR_NAME_.33
	.asciz	"numberOfMatchesInString:options:range:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.34
_OBJC_SELECTOR_REFERENCES_.34:
	.quad	l_OBJC_METH_VAR_NAME_.33

	.section	__TEXT,__cstring,cstring_literals
l_.str.36:                              ; @.str.36
	.asciz	"textColor"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.37
l__unnamed_cfstring_.37:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.36
	.quad	9                               ; 0x9

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.38:               ; @OBJC_METH_VAR_NAME_.38
	.asciz	"valueForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.39
_OBJC_SELECTOR_REFERENCES_.39:
	.quad	l_OBJC_METH_VAR_NAME_.38

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.40"
_OBJC_CLASSLIST_REFERENCES_$_.40:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.41:               ; @OBJC_METH_VAR_NAME_.41
	.asciz	"textColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.42
_OBJC_SELECTOR_REFERENCES_.42:
	.quad	l_OBJC_METH_VAR_NAME_.41

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.43:               ; @OBJC_METH_VAR_NAME_.43
	.asciz	"isEqual:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.44
_OBJC_SELECTOR_REFERENCES_.44:
	.quad	l_OBJC_METH_VAR_NAME_.43

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.45:               ; @OBJC_METH_VAR_NAME_.45
	.asciz	"setTextColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.46
_OBJC_SELECTOR_REFERENCES_.46:
	.quad	l_OBJC_METH_VAR_NAME_.45

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.47:               ; @OBJC_METH_VAR_NAME_.47
	.asciz	"setTextAlignment:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.48
_OBJC_SELECTOR_REFERENCES_.48:
	.quad	l_OBJC_METH_VAR_NAME_.47

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.49:               ; @OBJC_METH_VAR_NAME_.49
	.asciz	"setNumberOfLines:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.50
_OBJC_SELECTOR_REFERENCES_.50:
	.quad	l_OBJC_METH_VAR_NAME_.49

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.51"
_OBJC_CLASSLIST_REFERENCES_$_.51:
	.quad	_OBJC_CLASS_$_NSHashTable

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.52:               ; @OBJC_METH_VAR_NAME_.52
	.asciz	"weakObjectsHashTable"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.53
_OBJC_SELECTOR_REFERENCES_.53:
	.quad	l_OBJC_METH_VAR_NAME_.52

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.54:               ; @OBJC_METH_VAR_NAME_.54
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.55
_OBJC_SELECTOR_REFERENCES_.55:
	.quad	l_OBJC_METH_VAR_NAME_.54

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.56"
_OBJC_CLASSLIST_REFERENCES_$_.56:
	.quad	_OBJC_CLASS_$_NSMutableAttributedString

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.57"
_OBJC_CLASSLIST_REFERENCES_$_.57:
	.quad	_OBJC_CLASS_$_NSDateFormatter

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.58:               ; @OBJC_METH_VAR_NAME_.58
	.asciz	"setDateFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.59
_OBJC_SELECTOR_REFERENCES_.59:
	.quad	l_OBJC_METH_VAR_NAME_.58

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.60"
_OBJC_CLASSLIST_REFERENCES_$_.60:
	.quad	_OBJC_CLASS_$_UIFont

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @fontSize1
_fontSize1:
	.quad	0x402e000000000000              ; double 15

	.p2align	3, 0x0                          ; @timeWeight
_timeWeight:
	.quad	0x3fd3333333333333              ; double 0.29999999999999999

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.61:               ; @OBJC_METH_VAR_NAME_.61
	.asciz	"systemFontOfSize:weight:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.62
_OBJC_SELECTOR_REFERENCES_.62:
	.quad	l_OBJC_METH_VAR_NAME_.61

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.63"
_OBJC_CLASSLIST_REFERENCES_$_.63:
	.quad	_OBJC_CLASS_$_NSAttributedString

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.64"
_OBJC_CLASSLIST_REFERENCES_$_.64:
	.quad	_OBJC_CLASS_$_NSDate

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.65:               ; @OBJC_METH_VAR_NAME_.65
	.asciz	"date"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.66
_OBJC_SELECTOR_REFERENCES_.66:
	.quad	l_OBJC_METH_VAR_NAME_.65

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.67:               ; @OBJC_METH_VAR_NAME_.67
	.asciz	"stringFromDate:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.68
_OBJC_SELECTOR_REFERENCES_.68:
	.quad	l_OBJC_METH_VAR_NAME_.67

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.69"
_OBJC_CLASSLIST_REFERENCES_$_.69:
	.quad	_OBJC_CLASS_$_NSDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.70:               ; @OBJC_METH_VAR_NAME_.70
	.asciz	"dictionaryWithObjects:forKeys:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.71
_OBJC_SELECTOR_REFERENCES_.71:
	.quad	l_OBJC_METH_VAR_NAME_.70

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.72:               ; @OBJC_METH_VAR_NAME_.72
	.asciz	"initWithString:attributes:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.73
_OBJC_SELECTOR_REFERENCES_.73:
	.quad	l_OBJC_METH_VAR_NAME_.72

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.74:               ; @OBJC_METH_VAR_NAME_.74
	.asciz	"appendAttributedString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.75
_OBJC_SELECTOR_REFERENCES_.75:
	.quad	l_OBJC_METH_VAR_NAME_.74

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.76:               ; @OBJC_METH_VAR_NAME_.76
	.asciz	"initWithString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.77
_OBJC_SELECTOR_REFERENCES_.77:
	.quad	l_OBJC_METH_VAR_NAME_.76

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.78"
_OBJC_CLASSLIST_REFERENCES_$_.78:
	.quad	_OBJC_CLASS_$_NSLocale

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.79:               ; @OBJC_METH_VAR_NAME_.79
	.asciz	"autoupdatingCurrentLocale"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.80
_OBJC_SELECTOR_REFERENCES_.80:
	.quad	l_OBJC_METH_VAR_NAME_.79

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.81:               ; @OBJC_METH_VAR_NAME_.81
	.asciz	"setLocale:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.82
_OBJC_SELECTOR_REFERENCES_.82:
	.quad	l_OBJC_METH_VAR_NAME_.81

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @fontSize2
_fontSize2:
	.quad	0x4020000000000000              ; double 8

	.section	__TEXT,__cstring,cstring_literals
l_.str.83:                              ; @.str.83
	.asciz	"timeFormat"

l_.str.84:                              ; @.str.84
	.asciz	"dateFormat"

l_.str.85:                              ; @.str.85
	.asciz	"timeSize"

l_.str.86:                              ; @.str.86
	.asciz	"dateSize"

l_.str.87:                              ; @.str.87
	.asciz	"timeWeight"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.88:               ; @OBJC_METH_VAR_NAME_.88
	.asciz	"string"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.89
_OBJC_SELECTOR_REFERENCES_.89:
	.quad	l_OBJC_METH_VAR_NAME_.88

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.90:               ; @OBJC_METH_VAR_NAME_.90
	.asciz	"window"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.91
_OBJC_SELECTOR_REFERENCES_.91:
	.quad	l_OBJC_METH_VAR_NAME_.90

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.92:               ; @OBJC_METH_VAR_NAME_.92
	.asciz	"numberOfLines"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.93
_OBJC_SELECTOR_REFERENCES_.93:
	.quad	l_OBJC_METH_VAR_NAME_.92

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.95
___block_literal_global.95:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___startRefreshTimer_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.96:               ; @OBJC_METH_VAR_NAME_.96
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.97
_OBJC_SELECTOR_REFERENCES_.97:
	.quad	l_OBJC_METH_VAR_NAME_.96

.zerofill __DATA,__bss,_repairFonts.last,8,3 ; @repairFonts.last
.zerofill __DATA,__bss,_repairFonts.lastWalk,8,3 ; @repairFonts.lastWalk
.zerofill __DATA,__bss,_repairFonts.ticks,4,2 ; @repairFonts.ticks
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.98:               ; @OBJC_METH_VAR_NAME_.98
	.asciz	"allObjects"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.99
_OBJC_SELECTOR_REFERENCES_.99:
	.quad	l_OBJC_METH_VAR_NAME_.98

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.100:              ; @OBJC_METH_VAR_NAME_.100
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.101
_OBJC_SELECTOR_REFERENCES_.101:
	.quad	l_OBJC_METH_VAR_NAME_.100

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.102:              ; @OBJC_METH_VAR_NAME_.102
	.asciz	"attributedText"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.103
_OBJC_SELECTOR_REFERENCES_.103:
	.quad	l_OBJC_METH_VAR_NAME_.102

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.104:              ; @OBJC_METH_VAR_NAME_.104
	.asciz	"attribute:atIndex:effectiveRange:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.105
_OBJC_SELECTOR_REFERENCES_.105:
	.quad	l_OBJC_METH_VAR_NAME_.104

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.106:              ; @OBJC_METH_VAR_NAME_.106
	.asciz	"pointSize"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.107
_OBJC_SELECTOR_REFERENCES_.107:
	.quad	l_OBJC_METH_VAR_NAME_.106

	.section	__TEXT,__cstring,cstring_literals
l_.str.109:                             ; @.str.109
	.asciz	"[2nd] the clock had the status bar's font: set again"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.110
l__unnamed_cfstring_.110:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.109
	.quad	52                              ; 0x34

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.111:              ; @OBJC_METH_VAR_NAME_.111
	.asciz	"superview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.112
_OBJC_SELECTOR_REFERENCES_.112:
	.quad	l_OBJC_METH_VAR_NAME_.111

	.section	__DATA,__rl_ctors,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_tweak_name
	.quad	__logosLocalCtor_2024305a
	.section	__DATA,__const
	.p2align	3, 0x0                          ; @switch.table.buildTimeString
l_switch.table.buildTimeString:
	.quad	_UIFontWeightRegular
	.quad	_UIFontWeightMedium
	.quad	_UIFontWeightSemibold
	.quad	_UIFontWeightBold

	.linker_option "-framework", "UIKit"
	.linker_option "-framework", "FileProvider"
	.linker_option "-framework", "UserNotifications"
	.linker_option "-framework", "Symbols"
	.linker_option "-framework", "CoreText"
	.linker_option "-framework", "CoreImage"
	.linker_option "-framework", "ImageIO"
	.linker_option "-framework", "CoreMotion"
	.linker_option "-framework", "CoreLocation"
	.linker_option "-framework", "_LocationEssentials"
	.linker_option "-framework", "UIUtilities"
	.linker_option "-framework", "QuartzCore"
	.linker_option "-framework", "CoreVideo"
	.linker_option "-framework", "OpenGLES"
	.linker_option "-framework", "Metal"
	.linker_option "-framework", "IOSurface"
	.linker_option "-framework", "CoreGraphics"
	.linker_option "-framework", "Foundation"
	.linker_option "-framework", "CFNetwork"
	.linker_option "-framework", "Security"
	.linker_option "-framework", "CoreFoundation"
	.section	__DATA,__objc_imageinfo,regular,no_dead_strip
L_OBJC_IMAGE_INFO:
	.long	0
	.long	80

	.section	__TEXT,__cstring,cstring_literals
l_rl_tweak_name:
	.asciz	"2nd"
.subsections_via_symbols
