#include "firmware.h"

// // Helper to unmask the PicoRV32 custom IRQ
// uint32_t unmask_irq(uint32_t mask) {
//     uint32_t old;
//     __asm__ volatile (".insn r 0x0b, 3, 0, %0, %1, zero" : "=r"(old) : "r"(mask));
//     return old;
// }

// // The Interrupt Service Routine (Pause Menu)
// void uart_isr(void)
// {
//     // 1. Consume the character that fired the interrupt
//     char c = getchar(); 
    
//     print_str("\n\n=======================================\n");
//     print_str(" *** EXECUTION PAUSED ***\n");
//     print_str(" Interrupt triggered by key: '");
//     print_chr(c);
//     print_str("'\n\n");
//     print_str(" [R] Resume current tests\n");
//     print_str(" [M] Return to Main Menu\n");
//     print_str("=======================================\n> ");

//     // 2. Pause Menu Polling Loop
//     while (1) {
//         char cmd = getchar();
//         if (cmd == 'R' || cmd == 'r') {
//             print_str("R\n\nResuming tests...\n");
//             return; // Exits ISR, Assembly restores state, tests continue!
//         } 
//         else if (cmd == 'M' || cmd == 'm') {
//             print_str("M\n\nSoft Resetting...\n\n");
//             // Jump to the reset vector to restart the firmware from 0x00
//             __asm__ volatile ("j reset_vec"); 
//         }
//     }
// }

char hello(void)
{
    reg_uart_clkdiv = 104;
    
    print_str("\n--- Test Menu ---\n");
    print_str(" 1: Run LUI Test Suite\n");
    print_str(" 2: Run AUIPC Test Suite\n");
    print_str("Select a test: ");

    // Standard polling for initial menu
    char menu_choice = getchar(); 
    print_chr(menu_choice);       
    print_str("\n");

    // --- ENABLE INTERRUPTS ---
    // Right before returning to assembly to start tests, unmask IRQ 4
//unmask_irq(~(1 << 4));

    return menu_choice; 
}