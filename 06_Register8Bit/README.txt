8-BIT REGISTER - DERS DOSYALARI

Dosyalar:
- Register8Bit.v: Sentezlenebilir donanım modülü.
- Register8Bit_tb.v: Simülasyon testbench'i.

MSYS2 UCRT64 terminalinde bu klasöre girip çalıştır:

iverilog -g2012 -o sim.out Register8Bit.v Register8Bit_tb.v
vvp sim.out
gtkwave Register8Bit.vcd

Neye dikkat etmelisin?
1. Reset aktifken ilk yükselen clock kenarında Q sıfırlanır.
2. Clock düşükken D değiştiğinde Q aynı kalır.
3. Yükselen clock kenarında Q, D'nin 8 bitlik değerini yakalar.
4. Reset daha sonra tekrar aktif edilirse Q bir sonraki yükselen kenarda sıfırlanır.

Not:
- #5 ve initial clock üretimi yalnızca testbench içindir.
- Testbench FPGA'ya yüklenmez.
- Register8Bit.v gerçek tasarım modülüdür.
- Enable hali sonradan eklenmiştir, eklemeli kısımlar //** ile belirtilmiş ve açıklanmıştır.
