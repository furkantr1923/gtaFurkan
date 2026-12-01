# BİLİNEN SORUNLAR VE SINIRLAMALAR

Bu belge, oyunun bilinçli tasarım sınırlamalarını ve bilinen sorunlarını dürüstçe listeler.

## Doğrulama sınırlamaları
1. **Windows'ta gerçek çalıştırma yapılmadı.** Oyun Linux tabanlı bir geliştirme ortamında üretildi. `AdvancedGodotGame.exe`, resmî Godot 4.5.1 Windows dışa aktarma şablonuyla oluşturuldu (64-bit PE, simge ve sürüm bilgisi doğrulandı). Windows çalıştırmasını taklit etmek için denenen Wine, bu ortamda kendi başına çöktüğü için kullanılamadı. Aynı oyun paketi (`.pck`) Linux dışa aktarımında **37/37 duman testini** geçti. Kendi bilgisayarında doğrulamak için `Kendi Kendini Test Et.bat` dosyasını çalıştırabilirsin.
2. **GTX 1650 üzerinde FPS ölçülmedi.** Geliştirme ortamında GPU yoktu (yazılım oluşturucu llvmpipe ile ekran görüntüleri alındı; bu FPS değerleri anlamsızdır ve rapora konmadı). Gerçek ölçüm için `Performans Testi.bat` kullanılmalı.
3. **Kurulum programı dijital imzalı değil** — Windows SmartScreen uyarı gösterebilir.

## Görsel ve içerik
4. Tüm 3B modeller (binalar, araçlar, karakterler, silahlar) kod ile prosedürel üretildi; **Blender modeli kullanılmadı**. Görsel stil düşük poligonlu ve stilize; AAA seviyesinde gerçekçilik iddia edilmez.
5. Karakterlerde iskelet animasyonu yoktur; uzuvlar kodla (prosedürel) hareket ettirilir.
6. Karakter oluşturucu hazır ayar tabanlıdır (yüz, saç, sakal, ten, boy, yapı, kıyafet); serbest yüz şekillendirme yoktur.
7. Ayna gerçek düzlemsel yansıma değil; aynanın önündeki sabit bir kameranın yatay çevrilmiş görüntüsüdür.
8. **Seslendirme kaydı yoktur.** Seslendirme altyapısı hazırdır (`assets/audio/vo/<id>.ogg` dosyaları otomatik çalınır); tüm diyaloglar Türkçe altyazılıdır.
9. Müzik ve efektler prosedürel sentezle üretildi; profesyonel stüdyo kalitesinde değildir.

## Fizik ve yapay zekâ
10. Araç hasarı **görsel** köşe deformasyonu + mekanik etkiler (motor gücü, lastik, cam) ile yapılır; fiziksel olarak doğru şekil değiştirme simülasyonu değildir.
11. Motosiklet ve bisiklet, dar izli 4 ışın tekerleği + denge torku ile simüle edilir (atari tarzı).
12. Tekne ve helikopter fiziği atari tarzıdır (yüzerlik noktaları, stabilizasyon yardımı).
13. Yayalar kaldırım ağı üzerinde yürür; navmesh kullanılmaz. Kalabalık/engebeli yerlerde nadiren takılabilirler.
14. Yaya polisler ve düşmanlar doğrudan takip yapar; karmaşık bina içi rota bulma yoktur.
15. Trafik araçları performans için kinematiktir; çarpışma/ateş durumunda tam fizik aracına dönüşür. Kavşaklarda nadiren üst üste binme görülebilir.
16. Polis aracı yapay zekâsı yüksek hızda keskin virajlarda duvara sürtünebilir.

## Dünya ve sistemler
17. Harita yaklaşık 2 × 2 km'dir; büyük ama boş bir dünya yerine daha küçük ve dolu bir dünya tercih edildi.
18. İç mekânlar kapıdan geçişle yüklenen ayrı alanlardır (dışarıdan kesintisiz görünmez).
19. Kar birikimi shader ile görseldir (fiziksel kar yok). Mevsimler 4 oyun gününde bir değişir.
20. Tek kayıt yuvası vardır (+ otomatik yedek). Görev sırasında elle kayıt yapılamaz; görevler kontrol noktalarından devam eder.
21. Gece kulübü 21:00–04:00, kıyafet mağazası 09:00–21:00 arasında açıktır.
22. Bazı çok uzak binaların gölgeleri performans için çizilmez (gölge mesafesi ayara bağlı).
