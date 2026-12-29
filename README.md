# ADK CounterReader

24 bloktan gelen 48 bağımsız 32 bit HB ve DB sayacını aynı saat kenarında kaydeden AXI4-Lite çevre birimi. Sayaçlar çalışmayı sürdürürken MicroBlaze son kaydı okur.

## Vivado

1. `ADK_CounterReader.vhd` dosyasını Design Sources'a ekle. Block Design'da **Add Module** ile modülü seç.
2. HB ve DB girişlerini aynı numaralı bloklara bağla. Kullanılmayan girişleri 32 bit sıfıra bağla.
3. `S_AXI` portunu MicroBlaze veri yoluna bağla. Address Editor'da 4 KiB ayır.
4. `s_axi_aclk` ve aktif düşük senkron `s_axi_aresetn` girişlerini bağla.

**Saat koşulu** — Bütün girişler AXI saatiyle senkron olmalı. Farklı saat alanlarında veri aktarımı için kaynak tarafında kayıt ve el sıkışma gerekir.

## Register haritası

| Byte ofseti | Erişim | İşlev |
|---|---|---|
| 0x00 | W | 1 yazınca tüm girişler kaydedilir. Ardından 0 yazmak gerekmez. |
| 0x04 | R | Bit 0 ilk kayıttan sonra reset gelene kadar 1 kalır. |
| 0x08 / 0x0C | R | HB01 / DB01 |
| 0x10 / 0x14 | R | HB02 / DB02 |
| 0xC0 / 0xC4 | R | HB24 / DB24 |

Blok numarası n = 1…24 için HB ofseti 8n, DB ofseti 8n + 4. İlk kayıttan önce değerler sıfırdır. Yazma yanıtını aldıktan sonra oku. Okuma tamamlanana kadar yeni kayıt başlatma.

## Vitis

`SendCounts.c` örneğine projendeki `Network_SendUdp` bildirimini içeren başlığı ekle. `SendCounts(base)` işlevine AXI taban adresini ver. UDP yükü 192 byte, işlemci byte sırasında HB01, DB01, …, HB24, DB24. Gönderici statik tamponu bırakana kadar işlevi yeniden çağırma.

## GHDL simülasyonu

```sh
ghdl -a --std=93 ADK_CounterReader.vhd tb_CounterReader.vhd
ghdl -r --std=93 tb_CounterReader --assert-level=error
```

Testbench 48 sayacın sırasını, kayıtların sabit kalmasını, bağımsız AW ve W kanallarını, beklemeyi, WSTRB, adres hataları ve reset davranışını sınar. Vivado ve fiziksel kart doğrulaması yapılmadı.
