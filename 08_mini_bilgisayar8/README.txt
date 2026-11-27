# Mini Bilgisayar 8-bit

Bu proje, daha önce Logisim Evolution'da hazırladığım `mini_bilgisayar8.circ` devresinin Verilog ile yeniden kurulmuş eğitim versiyonudur.

Özgün Logisim devre dosyası da bu klasörde bulunuyor: mini_bilgisayar8.circ.

Projeyi hazırlarken PC, ROM, Control Unit, Register File ve ALU'nun birbirine nasıl bağlandığını inceledim. Testbench ve GTKWave kullanarak komutları, kontrol sinyallerini ve clock kenarlarında değişen değerleri simülasyonda takip ettim.

## Temel çalışma akışı

1. Program Counter (PC), sıradaki komutun ROM adresini tutar.
2. Instruction ROM, bu adresteki 16-bit komutu verir.
3. Komut; opcode, hedef register ve kaynak register adreslerine ayrılır.
4. Control Unit, opcode'a göre `ALUOp` ve `RegWrite` sinyallerini üretir.
5. Register File, iki kaynak register'dan verileri okur.
6. ALU, seçilen işlemi yapar.
7. `RegWrite` aktifse sonuç hedef register'a clock'un yükselen kenarında yazılır.

```mermaid
flowchart LR
    PC[Program Counter] --> ROM[Instruction ROM]
    ROM --> CU[Control Unit]
    ROM --> RF[Register File]
    CU -->|ALUOp / RegWrite| ALU[ALU]
    RF -->|A / B| ALU
    ALU -->|Result| RF
    CU -->|RegWrite| RF
    PC -->|Address| ROM
```
## Komut biçimi

| Bit aralığı | Alan |
|---|---|
| `[15:12]` | Opcode |
| `[11:9]` | Hedef register |
| `[8:6]` | Kaynak A |
| `[5:3]` | Kaynak B |
| `[2:0]` | Ayrılmış |

Register adresleri 3 bit olduğu için 8 register'dan biri seçilebilir. Her register 8 bit veri tutar.

## ROM programı

| PC adresi | Komut | İşlem |
|---|---|---|
| `0` | `0x1650` | `R1 + R2` sonucunu `R3`'e yaz |
| `1` | `0x28D0` | `R3 - R2` sonucunu `R4`'e yaz |

Control Unit eşlemesi:

| Opcode | Kontrol kelimesi | ALU işlemi | Register'a yaz |
|---|---|---|---|
| `1` | `101` | Toplama (`01`) | Evet |
| `2` | `110` | Çıkarma (`10`) | Evet |
| Diğer | `000` | Kullanılmıyor | Hayır |

## Modüller

- `ProgramCounter.v`: ROM adresini clock kenarlarında ilerletir.
- `InstructionROM.v`: Komutları adreslerine göre verir.
- `ControlUnit.v`: Opcode'u kontrol sinyallerine dönüştürür.
- `RegisterFile.v`: 8 adet 8-bit register'ı, iki okuma ve bir yazma portuyla birleştirir.
- `Register8Bit.v`: Enable ve senkron reset içeren 8-bit register.
- `Decoder3to8.v`: Yazma adresini tek-register enable sinyaline çevirir.
- `Mux8to1_8bit.v`: Okuma adresine göre register verisini seçer.
- `ALU.v`: 8-bit toplama ve çıkarma işlemlerini seçer.
- `main.v`: Alt modülleri birleştirir.
- `main_tb.v`: Tasarımı simülasyonda çalıştıran testbench.

## Simülasyon

MSYS2 UCRT64 terminalinde bu klasörde çalıştır:

```bash
iverilog -g2012 -o sim.out ProgramCounter.v InstructionROM.v ControlUnit.v Register8Bit.v Decoder3to8.v Mux8to1_8bit.v RegisterFile.v ALU.v main.v main_tb.v
vvp sim.out
gtkwave mini_bilgisayar8.vcd
```

Testbench reset, PC adresi, instruction ve ALU sonucunu gözlemlemeyi sağlar. GTKWave'de iç sinyalleri de açarak register okuma, ALU işlemi ve yazma zamanlaması incelenebilir.

## Simülasyon hakkında

Register'lar reset sonrasında `0` değerindedir. Testbench başlangıçta register'lara ayrıca değer yüklemediği için ROM programı sıfır değerleriyle çalışır ve bu simülasyonda ALU sonucu sıfır kalır. Bu, tek başına devrenin hatalı olduğu anlamına gelmez; anlamlı sayısal sonuçları görmek için test senaryosunda register başlangıç değerlerini ayarlamak gerekir.

Testbench simülasyon içindir ve FPGA'ya yüklenmez. Bu çalışma Logisim devresinin birebir fiziksel üretim akışı veya FPGA kartında çalışan bir tasarım olduğunu iddia etmez.

## Bu projede öğrendiklerim

- Komutun ROM'dan başlayıp kontrol sinyallerine ve veri yoluna nasıl dağıldığını takip etmek.
- Register File içinde decoder, register enable ve mux ilişkisini görmek.
- Kombinasyonel işlemler ile clock kenarında güncellenen durumları ayırt etmek.
- Icarus Verilog ile derleme ve simülasyon yapmak.
- GTKWave ile sinyal değişimlerini inceleyerek hata ayıklamak.

