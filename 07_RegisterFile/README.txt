REGISTER FILE - 8 adet 8-bit register

Dosyalar:
- Register8Bit.v       : Enable ve senkron reset girisli 8-bit register
- Decoder3to8.v        : 3-bit adresi 8 adet one-hot enable sinyaline cevirir
- Mux8to1_8bit.v       : 8 adet 8-bit veri arasindan birini secer
- RegisterFile.v       : 8 register, 1 yazma portu ve 2 okuma portunu birlestirir
- RegisterFile_tb.v    : Register File icin testbench

MSYS2 UCRT64 terminalinde bu klasore girip:

Derleme:
iverilog -g2012 -o sim.out Register8Bit.v Decoder3to8.v Mux8to1_8bit.v RegisterFile.v RegisterFile_tb.v

Simulasyon:
vvp sim.out

Dalga sekli:
gtkwave RegisterFile.vcd

Tasarim ozeti:
- Yazma adresi Decoder3to8 tarafindan cozulur.
- write_enable aktifse yalnizca secilen register'in enable girisi 1 olur.
- Sekiz register'in D girisine ortak write_data baglidir.
- Yazma, clock'un yukselen kenarinda gerceklesir.
- reset aktifse register'lar yukselen clock kenarinda sifirlanir.
- Iki adet 8:1 MUX, iki bagimsiz okuma adresine gore veri secer.
- Okuma kombinasyonel olarak gerceklesir; yeni adres secilince cikis da degisir.

Not:
Bu tasarimda reset, enable sinyalinden onceliklidir.
