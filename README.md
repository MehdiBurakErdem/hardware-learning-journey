# Mini CPU ve Sayısal Tasarım Öğrenme Projeleri

Bu depo, bilgisayar mühendisliği son sınıfta donanım ve çip tasarımına yönelirken yaptığım küçük çalışmaları ve öğrendiklerimi içeriyor. Her klasörde kodu yalnızca çalıştırmakla kalmayıp, ne yaptığını anlamaya ve test etmeye çalıştım.

## Proje sırası

- `01_BasicSetupChecks`: Icarus Verilog ile ilk toplama modülü ve simülasyon ortamı.
- `02_LogicalGates_And`: AND kapısı.
- `03_LogicalGates_XOR`: XOR kapısı.
- `05_DFlipFlop`: Saat kenarında bir bit saklayan D flip-flop.
- `06_Register8Bit`: Reset ve enable girişli 8-bit register.
- `07_RegisterFile`: 8 adet 8-bit register, decoder ve iki okuma portu.
- `08_mini_bilgisayar8`: Logisim'de daha önce hazırladığım mini bilgisayarın Verilog eğitim aktarımı.

## Mini bilgisayar

[Mini bilgisayar projesinin README'si](08_mini_bilgisayar8/README.txt) mimariyi, komut biçimini, ROM programını ve simülasyon adımlarını anlatıyor.

Bu projeler simülasyon ve öğrenme amaçlıdır. Mini bilgisayar çalışması bir FPGA kartına aktarılmış veya ASIC olarak üretilmiş bir tasarım değildir.

## Araçlar

- Icarus Verilog
- GTKWave
- Logisim Evolution
- Visual Studio Code

## Kişisel çalışma notum

İlk üç çalışmanın kodlarını kendim yazıp test ettim. Sonraki modüllerde yapay zekâdan destek aldım; amacım kod bloklarını, bağlantıları ve test sonuçlarını anlayarak ilerlemekti. Bir modüle geçmeden önce ne yaptığını ve neden gerektiğini açıklamaya çalışıyorum.
