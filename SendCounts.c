#include "xil_io.h"
#include <stdint.h>

/* base = Address Editor'daki S_AXI adresi. Mevcut Network_SendUdp
   prototipini projenin header'ından dahil et. Tek yazıcı varsayılır. */
static uint32_t counts[48];

void SendCounts(UINTPTR base)
{
    Xil_Out32(base, 1U);
    if ((Xil_In32(base + 4U) & 1U) == 0U)
        return;

    for (unsigned i = 0; i < 24; ++i) {
        counts[2*i]     = Xil_In32(base + 0x08U + 8U*i);
        counts[2*i + 1] = Xil_In32(base + 0x0CU + 8U*i);
    }

    Network_SendUdp((uint8_t *)counts, sizeof counts);
}

/* Ham 192 byte. Sıra HB01 DB01 ... HB24 DB24. İşlemci byte sırası.
   MODE_CEVAP benzeri bir ID/length başlığı gerekiyorsa uygulamada ekle.
   Gönderici bu tamponu kullanmayı bitirmeden tekrar çağırma. */
