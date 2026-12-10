#include <gba.h>

int main(void) {
    REG_DISPCNT = MODE3 | BG2_ENABLE;
    
    // Tela vermelha de teste — se aparecer, funcionou!
    for (int i = 0; i < 240 * 160; i++)
        VRAM[i] = RGB5(31, 0, 0);
    
    while (1) {
        VBlankIntrWait();
    }
    return 0;
}
