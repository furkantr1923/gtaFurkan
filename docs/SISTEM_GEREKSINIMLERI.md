# SİSTEM GEREKSİNİMLERİ

## En düşük (Ön ayar: Çok Düşük / Düşük)
- İşletim sistemi: Windows 10 64-bit
- İşlemci: 4 çekirdekli, 2.5 GHz (ör. Intel Core i5 7. nesil)
- Bellek: 8 GB RAM
- Ekran kartı: **Vulkan 1.0** destekli, 2 GB VRAM (ör. GeForce GTX 750 Ti / Radeon RX 460 / Intel Iris Xe)
- Disk: 300 MB boş alan

## Önerilen (Ön ayar: Orta) — hedef donanım
- İşletim sistemi: Windows 11 64-bit
- İşlemci: Intel Core i7-10750H (6 çekirdek / 12 iş parçacığı)
- Bellek: 16 GB RAM
- Ekran kartı: NVIDIA GeForce GTX 1650 (4 GB) — güncel sürücü
- Çözünürlük: 1920 × 1080

## Notlar
- Oyun Godot 4.5 **Forward+** oluşturucusunu (Vulkan) kullanır. Ekran kartı sürücünüz güncel olmalıdır.
- Laptop kullanıyorsanız oyunun **yüksek performanslı GPU** (NVIDIA) ile çalıştığından emin olun:
  Windows Ayarları → Sistem → Ekran → Grafik → `AdvancedGodotGame.exe` → **Yüksek performans**.
- Işın izleme (ray tracing) **gerekmez** ve kullanılmaz.
- Performansı ölçmek için `Performans Testi.bat` aracını çalıştırın (sonuç: `%APPDATA%\AdvancedGodotGame\benchmark.txt`).
- Bu sürümün FPS değerleri hedef donanımda **henüz ölçülmemiştir** (bkz. `TEST_RAPORU.md`).
