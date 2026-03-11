.data
    main_msg:         .asciiz "  Hallo in unit converter program "
    main_msg2:        .asciiz "\nchoose the physical quantity you want to convert:\n1.length \n2.currency\n3.wight\n4.temperature\n5.speed\n6.pressure\n"
    menumsg:          .asciiz "\nEnter 1 to return to the main menu, or any other key to exit\n"
    invalid_msg:      .asciiz "\nInvalid unit selection. Returning...\n"
    continuePrompt:   .asciiz "\nDo you want to continue? (1=Yes, 0=No): "
    end_msg:          .asciiz " Goodbye!"
    new_line:         .asciiz "\n"
#length
    msg_input_unitlength: .asciiz "\nSelect the unit you are entering:\n1) cm\n2) meter\n3) feet\n4) inch\n"
    msg2length:       .asciiz "\nEnter the length:\n"
    msg3length:       .asciiz "\nSelect the unit to convert to:\n1) cm\n2) meter\n3) feet\n4) inch\n"
    msg4length:       .asciiz "\nYour answer is:\n"
#wight
    w_menu:           .asciiz "\nSelect conversion:\n 1) Kg to grams\n 2) Kg to pounds\n 3)grams to Kg\n 4) grams to pounds\n 5) pounds to grams\n 6) pounds to Kg\n Enter choice (1to6)"
    w_prompt:         .asciiz "\nEnter weight: "
    wprint_result:    .asciiz "\nResult: "
    invalidw:        .asciiz "Invalid choice. Please enter a number between 1 and 6.\n "
#currency
    c_prompt_val:     .asciiz "Enter amount: "
    c_prompt_from:    .asciiz "Convert from (1=USD, 2=SAR, 3=EGP, 4=EUR): "
    c_prompt_to:      .asciiz "Convert to (1=USD, 2=SAR, 3=EGP, 4=EUR): "
    c_result_msg:     .asciiz "Converted amount: "
    invalid_choice:   .asciiz "\nInvalid choice! Please enter a number between 1 and 4.\n"
#temp
    T_prompt_temp:    .asciiz "Enter the temperature value (float): "
    T_prompt_from:    .asciiz "Enter the unit to convert from \n1-Celcius\n2-Fahrenheit\n3-Kelvin\n: "
    T_prompt_to:      .asciiz "Enter the unit to convert to\n1-Celcius\n2-Fahrenheit\n3-Kelvin\n: "
    T_result_msg:     .asciiz "Converted temperature: "
    T_inv_msg:        .asciiz "Invalid unit. Please enter a number between 1 and 3.\n"
#speed
    s_prompt:         .asciiz "\nChoose the unit to convert from:\n1. km/s\n2. m/s\n3. km/h\n4. mile/h\nChoice: "
    s_prompt2:        .asciiz "\nChoose the unit to convert to:\n1. km/s\n2. m/s\n3. km/h\n4. mile/h\nChoice: "
    s_prompt3:        .asciiz "\nEnter the speed value (float): "
    s_invalidChoice:  .asciiz "\nInvalid choice! Please enter a number between 1 and 4.\n"
    s_resultText:     .asciiz "\nConverted speed is: "
#pressure
    prompt_val:       .asciiz "Enter pressure value: "
    prompt_from:      .asciiz "Convert from (1=mmHg, 2=Bar, 3=atm): "
    prompt_to:        .asciiz "Convert to (1=mmHg, 2=Bar, 3=atm): "
    result_msg:       .asciiz "Converted value: "
    p_invalid_choice: .asciiz "\nInvalid choice! Please enter 1, 2, or 3.\n"
#floating_constant
#length
    ipl: .word 0
    raw_input: .word 0 
    m_to_cm: .float 100.0
    ft_to_cm: .float 30.48
    in_to_cm: .float 2.54
    f_factor: .float 0.0328084
    f3: .float 0.393701
#wight    
    kg_to_g:       .double 1000.0
    kg_to_lb:      .double 2.20462
    g_to_kg:       .double 0.001
    g_to_lb:       .double 0.00220462
    lb_to_g:       .double 453.592
    lb_to_kg:      .double 0.453592
#currancy    
    rates:          .float 1.0, 0.2666, 0.0197, 1.1384
#temp    
    float_5:       .float 5.0
    float_9:       .float 9.0
    float_32:      .float 32.0
    float_273:     .float 273.0
#speed    
    km_s_to_m_s:   .float 1000.0
    km_h_to_m_s:   .float 0.277777778
    mph_to_m_s:    .float 0.447040058
    m_s_to_km_s:   .float 0.001
    m_s_to_km_h:   .float 3.6
    m_s_to_mph:    .float 2.236936
#pressure    
    rates2:        .float 133.322, 100000.0, 101325.0

.text
main:
    li $v0, 4
    la $a0, main_msg
    syscall

menu:
    li $v0, 4
    la $a0, main_msg2
    syscall

    li $v0, 5    
    syscall
    move $s0, $v0
    
    li $t1, 1
    beq $s0, $t1, length_program
    li $t2, 2
    beq $s0, $t2, currency_program
    li $t3, 3
    beq $s0, $t3, wight_program
    li $t4, 4
    beq $s0, $t4, temperature_program
    li $t5, 5
    beq $s0, $t5, speed_program
    li $t6, 6
    beq $s0, $t6, pressure_program

    j menu
#case1
length_program:
    la $a0, msg_input_unitlength
    li $v0, 4
    syscall

    li $v0, 5
    syscall
    move $t7, $v0

    blt $t7, 1, invalid_input_unit
    bgt $t7, 4, invalid_input_unit

    la $a0, msg2length
    li $v0, 4
    syscall
    li $v0, 5
    syscall
    move $t0, $v0
    sw $t0, raw_input

    li $t8, 1
    beq $t7, $t8, skip_convert
    li $t8, 2
    beq $t7, $t8, m_to_cm_convert
    li $t8, 3
    beq $t7, $t8, ft_to_cm_convert
    li $t8, 4
    beq $t7, $t8, in_to_cm_convert

invalid_input_unit:
    la $a0, invalid_msg
    li $v0, 4
    syscall
    j length_program

skip_convert:
    lw $t0, raw_input
    sw $t0, ipl
    j select_output_unit

m_to_cm_convert:
    l.s $f1, m_to_cm
    lw $t0, raw_input
    mtc1 $t0, $f12
    cvt.s.w $f12, $f12
    mul.s $f12, $f12, $f1
    cvt.w.s $f12, $f12
    mfc1 $t0, $f12
    sw $t0, ipl
    j select_output_unit

ft_to_cm_convert:
    l.s $f1, ft_to_cm
    lw $t0, raw_input
    mtc1 $t0, $f12
    cvt.s.w $f12, $f12
    mul.s $f12, $f12, $f1
    cvt.w.s $f12, $f12
    mfc1 $t0, $f12
    sw $t0, ipl
    j select_output_unit

in_to_cm_convert:
    l.s $f1, in_to_cm
    lw $t0, raw_input
    mtc1 $t0, $f12
    cvt.s.w $f12, $f12
    mul.s $f12, $f12, $f1
    cvt.w.s $f12, $f12
    mfc1 $t0, $f12
    sw $t0, ipl
    j select_output_unit

select_output_unit:
    la $a0, msg3length
    li $v0, 4
    syscall
    li $v0, 5 
    syscall
    move $t0, $v0

    blt $t0, 1, invalid_output_unit
    bgt $t0, 4, invalid_output_unit

    li $t1, 1
    beq $t0, $t1, cm
    li $t2, 2
    beq $t0, $t2, m
    li $t3, 3
    beq $t0, $t3, f
    li $t4, 4
    beq $t0, $t4, i

invalid_output_unit:
    la $a0, invalid_msg
    li $v0, 4
    syscall
    j select_output_unit

m:
    lw $s0, ipl 
    div $s0, $s0, 100
    mtc1 $s0, $f12
    cvt.s.w $f12, $f12
    j l_print_result

f:
    l.s $f1, f_factor
    lw $s0, ipl
    mtc1 $s0, $f12
    cvt.s.w $f12, $f12
    mul.s $f12, $f12, $f1
    j l_print_result

cm:
    lw $s0, ipl
    mtc1 $s0, $f12
    cvt.s.w $f12, $f12
    j l_print_result

i:
    l.s $f1, f3
    lw $s0, ipl
    mtc1 $s0, $f12
    cvt.s.w $f12, $f12
    mul.s $f12, $f12, $f1
    j l_print_result

l_print_result:
    la $a0, msg4length
    li $v0, 4
    syscall
    li $v0, 2
    syscall
    j goback
#case2
currency_program: 
    li $v0, 4
    la $a0, c_prompt_val
    syscall
    li $v0, 6
    syscall
    mov.s $f12, $f0

ask_from:
    li $v0, 4
    la $a0, c_prompt_from
    syscall
    li $v0, 5
    syscall
    move $t0, $v0
    
    blt $t0, 1, invalid_from
    bgt $t0, 4, invalid_from
    j ask_to
        
invalid_from:
    li $v0, 4
    la $a0, invalid_choice
    syscall
    j ask_from

ask_to:
    li $v0, 4
    la $a0, c_prompt_to
    syscall
    li $v0, 5
    syscall
    move $t1, $v0
    
    blt $t1, 1, invalid_to
    bgt $t1, 4, invalid_to
    j convert
        
invalid_to:
    li $v0, 4
    la $a0, invalid_choice
    syscall
    j ask_to

convert:
    la $t2, rates
    addi $t3, $t0, -1
    sll $t3, $t3, 2
    addu $t3, $t3, $t2
    l.s $f1, 0($t3)

    addi $t4, $t1, -1
    sll $t4, $t4, 2
    addu $t4, $t4, $t2
    l.s $f2, 0($t4)

    mul.s $f3, $f12, $f1
    div.s $f4, $f3, $f2

    li $v0, 4
    la $a0, c_result_msg
    syscall
    mov.s $f12, $f4
    li $v0, 2
    syscall
    li $v0, 4
    la $a0, new_line
    syscall
    j goback  

wight_program:
    li $v0, 4
    la $a0, w_menu
    syscall

    li $v0, 5
    syscall
    move $t0, $v0
   
    blt $t0, 1, invalid_weight_choice
    bgt $t0, 6, invalid_weight_choice
        
    j ask_weight   
    
invalid_weight_choice:
    li $v0, 4
    la $a0, invalidw
    syscall
    j wight_program

ask_weight:
    li $v0, 4
    la $a0, w_prompt
    syscall

    li $v0, 7
    syscall

    la $a0, wprint_result
    li $v0, 4
    syscall

    li $t1, 1
    beq $t0, $t1, conv_1
    li $t1, 2
    beq $t0, $t1, conv_2
    li $t1, 3
    beq $t0, $t1, conv_3
    li $t1, 4
    beq $t0, $t1, conv_4
    li $t1, 5
    beq $t0, $t1, conv_5
    li $t1, 6
    beq $t0, $t1, conv_6

conv_1:
    ldc1 $f2, kg_to_g
    mul.d $f4, $f0, $f2
    j w_print_result

conv_2:
    ldc1 $f2, kg_to_lb
    mul.d $f4, $f0, $f2
    j w_print_result

conv_3:
    ldc1 $f2, g_to_kg
    mul.d $f4, $f0, $f2
    j w_print_result

conv_4:
    ldc1 $f2, g_to_lb
    mul.d $f4, $f0, $f2
    j w_print_result

conv_5:
    ldc1 $f2, lb_to_g
    mul.d $f4, $f0, $f2
    j w_print_result

conv_6:
    ldc1 $f2, lb_to_kg
    mul.d $f4, $f0, $f2
    j w_print_result

w_print_result:
    li $v0, 3
    mov.d $f12, $f4
    syscall
    li $v0, 4
    la $a0, new_line
    syscall
    j goback
#case4 
temperature_program:
input_from:
    li $v0, 4
    la $a0, T_prompt_from
    syscall
    li $v0, 5    
    syscall
    move $t1, $v0

    blt $t1, 1, invalid_unit
    bgt $t1, 3, invalid_unit
    
input_to:
    li $v0, 4
    la $a0, T_prompt_to
    syscall
    li $v0, 5    
    syscall
    move $t2, $v0

    blt $t2, 1, invalid_unit2
    bgt $t2, 3, invalid_unit2

ask_temp_value:
    li $v0, 4
    la $a0, T_prompt_temp
    syscall
    li $v0, 6
    syscall
    mov.s $f1, $f0

    beq $t1, $t2, t_print_result

    li $t3, 1
    beq $t1, $t3, from_celsius
    li $t3, 2
    beq $t1, $t3, from_fahrenheit
    li $t3, 3
    beq $t1, $t3, from_kelvin
    
invalid_unit:
    li $v0, 4
    la $a0, T_inv_msg
    syscall
    j input_from 
    
invalid_unit2:
    li $v0, 4
    la $a0, T_inv_msg
    syscall
    j input_to 
    
from_celsius:
    li $t3, 2
    beq $t2, $t3, c_to_f
    li $t3, 3
    beq $t2, $t3, c_to_k
    j t_print_result

from_fahrenheit:
    li $t3, 1
    beq $t2, $t3, f_to_c
    li $t3, 3
    beq $t2, $t3, f_to_k
    j t_print_result

from_kelvin:
    li $t3, 1
    beq $t2, $t3, k_to_c
    li $t3, 2
    beq $t2, $t3, k_to_f
    j t_print_result

c_to_f:
    la $t0, float_9
    lwc1 $f2, 0($t0)
    mul.s $f1, $f1, $f2
    la $t0, float_5
    lwc1 $f2, 0($t0)
    div.s $f1, $f1, $f2
    la $t0, float_32
    lwc1 $f2, 0($t0)
    add.s $f1, $f1, $f2
    j t_print_result

f_to_c:
    la $t0, float_32
    lwc1 $f2, 0($t0)
    sub.s $f1, $f1, $f2
    la $t0, float_5
    lwc1 $f2, 0($t0)
    mul.s $f1, $f1, $f2
    la $t0, float_9
    lwc1 $f2, 0($t0)
    div.s $f1, $f1, $f2
    j t_print_result

c_to_k:
    la $t0, float_273
    lwc1 $f2, 0($t0)
    add.s $f1, $f1, $f2
    j t_print_result

k_to_c:
    la $t0, float_273
    lwc1 $f2, 0($t0)
    sub.s $f1, $f1, $f2
    j t_print_result

f_to_k:
    la $t0, float_32
    lwc1 $f2, 0($t0)
    sub.s $f1, $f1, $f2
    la $t0, float_5
    lwc1 $f2, 0($t0)
    mul.s $f1, $f1, $f2
    la $t0, float_9
    lwc1 $f2, 0($t0)
    div.s $f1, $f1, $f2
    la $t0, float_273
    lwc1 $f2, 0($t0)
    add.s $f1, $f1, $f2
    j t_print_result

k_to_f:
    la $t0, float_273
    lwc1 $f2, 0($t0)
    sub.s $f1, $f1, $f2
    la $t0, float_9
    lwc1 $f2, 0($t0)
    mul.s $f1, $f1, $f2
    la $t0, float_5
    lwc1 $f2, 0($t0)
    div.s $f1, $f1, $f2
    la $t0, float_32
    lwc1 $f2, 0($t0)
    add.s $f1, $f1, $f2
    j t_print_result

t_print_result:
    li $v0, 4
    la $a0, T_result_msg
    syscall
    li $v0, 2
    mov.s $f12, $f1
    syscall
    li $v0, 4
    la $a0, new_line
    syscall
    j goback
#case5
speed_program:
ask_source:
    li $v0, 4
    la $a0, s_prompt
    syscall
    li $v0, 5
    syscall
    move $t0, $v0

    blt $t0, 1, invalid_source
    bgt $t0, 4, invalid_source
    j ask_target

invalid_source:
    li $v0, 4
    la $a0, s_invalidChoice
    syscall
    j ask_source

ask_target:
    li $v0, 4
    la $a0, s_prompt2
    syscall
    li $v0, 5
    syscall
    move $t1, $v0

    blt $t1, 1, invalid_target
    bgt $t1, 4, invalid_target
    j ask_speed

invalid_target:
    li $v0, 4
    la $a0, s_invalidChoice
    syscall
    j ask_target

ask_speed:
    li $v0, 4
    la $a0, s_prompt3
    syscall
    li $v0, 6
    syscall
    mov.s $f12, $f0

    li $t2, 1
    beq $t0, $t2, from_kms
    li $t2, 2
    beq $t0, $t2, from_ms
    li $t2, 3
    beq $t0, $t2, from_kmh
    li $t2, 4
    beq $t0, $t2, from_mph

from_kms:
    l.s $f1, km_s_to_m_s
    mul.s $f12, $f12, $f1
    j convert_to_target

from_ms:
    j convert_to_target

from_kmh:
    l.s $f1, km_h_to_m_s
    mul.s $f12, $f12, $f1
    j convert_to_target

from_mph:
    l.s $f1, mph_to_m_s
    mul.s $f12, $f12, $f1
    j convert_to_target

convert_to_target:
    li $t2, 1
    beq $t1, $t2, to_kms
    li $t2, 2
    beq $t1, $t2, to_ms
    li $t2, 3
    beq $t1, $t2, to_kmh
    li $t2, 4
    beq $t1, $t2, to_mph

to_kms:
    l.s $f1, m_s_to_km_s
    mul.s $f12, $f12, $f1
    j display_result

to_ms:
    j display_result

to_kmh:
    l.s $f1, m_s_to_km_h
    mul.s $f12, $f12, $f1
    j display_result

to_mph:
    l.s $f1, m_s_to_mph
    mul.s $f12, $f12, $f1
    j display_result

display_result:
    li $v0, 4
    la $a0, s_resultText
    syscall
    li $v0, 2
    mov.s $f12, $f12
    syscall
    li $v0, 4
    la $a0, new_line
    syscall
    j goback
#case6
pressure_program:
    li $v0, 4
    la $a0, prompt_val
    syscall
    li $v0, 6
    syscall
    mov.s $f12, $f0

p_ask_from:
    li $v0, 4
    la $a0, prompt_from
    syscall
    li $v0, 5
    syscall
    move $t0, $v0
    
    blt $t0, 1, p_invalid_from
    bgt $t0, 3, p_invalid_from
    j p_ask_to
        
p_invalid_from:
    li $v0, 4
    la $a0, p_invalid_choice
    syscall
    j p_ask_from

p_ask_to:
    li $v0, 4
    la $a0, prompt_to
    syscall
    li $v0, 5
    syscall
    move $t1, $v0
    
    blt $t1, 1, p_invalid_to
    bgt $t1, 3, p_invalid_to
    j p_convert
        
p_invalid_to:
    li $v0, 4
    la $a0, p_invalid_choice
    syscall
    j p_ask_to

p_convert:
    la $t2, rates2
    addi $t3, $t0, -1
    sll $t3, $t3, 2
    add $t3, $t3, $t2
    l.s $f1, 0($t3)

    addi $t4, $t1, -1
    sll $t4, $t4, 2
    add $t4, $t4, $t2
    l.s $f2, 0($t4)

    mul.s $f3, $f12, $f1
    div.s $f4, $f3, $f2

    li $v0, 4
    la $a0, result_msg
    syscall
    mov.s $f12, $f4
    li $v0, 2
    syscall
    li $v0, 4
    la $a0, new_line
    syscall
    j goback

goback:
    li $v0, 4
    la $a0, continuePrompt
    syscall
    li $v0, 5    
    syscall
    move $t6, $v0

    li $t7, 1
    beq $t6, $t7, menu

    li $t7, 0
    beq $t6, $t7, end

end:
    li $v0, 4
    la $a0, end_msg
    syscall
    li $v0, 10
    syscall
