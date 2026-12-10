#include <gba.h>

int main(void) {
    // Configura modo de vídeo 3 + fundo 2
    REG_DISPCNT = MODE3 | BG2_ENABLE;
    
    // Pinta a tela toda de vermelho (teste de inicialização)
    for (int i = 0; i < 240 * 160; i++) {
        VRAM[i] = RGB5(31, 0, 0);
    }
    
    // Loop infinito — espera sincronização vertical
    while (1) {
        VBlankIntrWait();
    }
    
    return 0;
}
