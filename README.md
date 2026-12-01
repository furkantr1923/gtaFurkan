# ADVANCED GODOT GAME — KIRIK LİMAN

**Geliştirici: Furkan**  •  Sürüm 1.0.0  •  Godot Engine 4.5.1 (Forward+, Vulkan)

Harbor Vale adlı kurgusal bir Amerikan liman şehrinde geçen, tamamen **Türkçe**, **birinci şahıs** açık dünya suç-aksiyon oyunu. Altı yıl denizde çalıştıktan sonra şehre dönen Aras Demir, kardeşi Emre'nin "kaza" süsü verilmiş ölümünün arkasındaki gerçeği araştırır: liman şirketi Siyah Çapa, yozlaşmış bir polis yüzbaşısı ve sessiz kalmayı seçen bir şehir.

---

## Hızlı Başlangıç

### Kurulum (önerilen)
1. `ADVANCED_GODOT_GAME_Setup.exe` dosyasını çalıştır.
2. Windows SmartScreen "tanınmayan uygulama" uyarısı verirse **Ek bilgi → Yine de çalıştır** seç (kurulum programı dijital olarak imzalı değildir).
3. Kurulum bitince masaüstündeki **ADVANCED GODOT GAME** kısayoluyla oyunu başlat.

### Taşınabilir sürüm (kurulumsuz)
1. `Tasinabilir_Surum` klasörünü istediğin yere kopyala.
2. `AdvancedGodotGame.exe` dosyasını çalıştır. (`AdvancedGodotGame.pck` dosyası exe ile **aynı klasörde** kalmalıdır.)

### İlk ayarlar (GTX 1650 için öneri)
- **Ayarlar → Grafik → Ön ayar: Orta** (varsayılan). Akıcılık için FPS sınırını 60 bırak.
- FPS düşük gelirse önce **3B çözünürlük ölçeği**ni %85'e indir, sonra **Gölge kalitesi: Düşük** yap.
- 120 Hz ekranında **FPS sınırı: 120** ve **Ön ayar: Düşük** deneyebilirsin.

---

## Oyun İçeriği (özet)
- **Açık dünya (~2 × 2 km):** Merkez, Ticaret Bölgesi, Maple Hills banliyösü, Ironside Sanayi, Harbor Vale Limanı, Pine Creek kasabası, Kuzgun Ormanı, Granit Dağları, Ayna Gölü, nehir ve iki köprü, Kızıl Vadi çölü, Gümüş Kumsal, Güney Kıyısı, otoyollar ve kırsal yollar.
- **Hikâye:** 8 ana görev (Eve Dönüş → Kırık Liman) + 4 yan görev (biri tekrarlanabilir) + 4 tür rastgele olay.
- **Araçlar:** sedan, spor, hatchback, SUV, arazi, polis, taksi, kamyon, otobüs, motosiklet, bisiklet, sürat teknesi, helikopter.
- **Silahlar:** yumruk, beyzbol sopası, bıçak, tabanca, revolver, pompalı, saldırı tüfeği, keskin nişancı tüfeği, av tüfeği; eklentiler (susturucu, nişangâh, uzatılmış şarjör).
- **Polis:** 5 yıldızlı aranma sistemi, tanıklar, görüş hattı, arama alanı, barikatlar, polis helikopteri.
- **Yaşayan dünya:** trafik ışıkları ve şeritleri olan trafik, kaldırımda yürüyen ve tepki veren yayalar, gün/gece döngüsü, mevsimler, yağmur/fırtına/sis/kar.
- **Aktiviteler:** sokak yarışı, arazi yarışı, keşif (20 hatıra kartı), dalış (10 batık sandık), paraşüt, balık tutma, avcılık, basketbol, gece kulübünde dans, dart.
- **Ev:** uyku/kayıt, gardırop, ayna, televizyon, bilgisayar. Dükkanlar: silahçı, kıyafet mağazası, lokanta, garaj (tamir/boya), benzinlik marketleri, hastane, karakol.
- **Telefon:** harita, rehber (Lena'dan araç getirme), mesajlar, görevler, taksi (hızlı yolculuk), durum.

## Kayıt sistemi
- Oyun **otomatik kaydeder**: görev bitince, eve girince, uyuyunca, belli aralıklarla ve oyundan normal çıkışta.
- **F5**: hızlı kayıt (görev/aranma dışında). Ana menüdeki **Devam Et** son kayıttan başlatır.
- Kayıtlar güvenli yazılır (geçici dosya → doğrulama → yedekleme → değiştirme). Ana kayıt bozulursa yedek otomatik kullanılır.
- Konum: `%APPDATA%\AdvancedGodotGame\saves\` • Ayarlar: `%APPDATA%\AdvancedGodotGame\settings.cfg`

## Kendi bilgisayarında doğrulama araçları
Oyun klasöründe (veya Başlat menüsünde) iki yardımcı bulunur:
- **Performans Testi.bat** — oyunu açar, şehirde sabit bir rotada dolaşır ve ortalama / en düşük %5 FPS değerini `%APPDATA%\AdvancedGodotGame\benchmark.txt` dosyasına yazar.
- **Kendi Kendini Test Et.bat** — oyunu otomatik oynatarak 37 temel işlevi dener (menü, hareket, görev, araç, silah, polis, trafik, iç mekân, kayıt/yükleme) ve raporu `smoke_report.json` dosyasına yazar. **Gerçek kayıt dosyana dokunmaz.**

## Kaynaktan derleme
1. Godot 4.5.1 (standart sürüm) indir, `AdvancedGodotGame` klasöründeki `project.godot` dosyasını aç.
2. Editörden **Proje → Dışa Aktar → Windows Desktop** (dışa aktarma şablonları gerekir).
3. Dünya verisi `tools/` altındaki Python betikleriyle yeniden üretilebilir (`worldgen.py`, `texgen.py`, `audiogen.py`).
4. Testler: `godot --headless --path . res://tests/test_runner.tscn` (birim testleri), `-- --smoke-test`, `-- --mission-test`, `-- --systems-test`.

## Proje yapısı
```
assets/     dokular, sesler, müzik, yazı tipi, harita görseli (hepsi özgün/prosedürel)
data/       silah, araç, görev ve dünya verileri (JSON + yükseklik haritası)
scenes/     ana sahneler (açılış, ana menü, oyun, karakter oluşturucu)
scripts/    core, player, vehicles, combat, police, npc, traffic, missions, world, save, ui, audio, activities
shaders/    arazi, yol, bina, su, gökyüzü, bitki, mini harita
tests/      birim testleri, duman testi, görev testi, sistem testi, performans testi
```

## Belgeler
- `KONTROLLER.md` — tüm tuşlar
- `SISTEM_GEREKSINIMLERI.md`
- `BILINEN_SORUNLAR.md` — sınırlamalar ve dürüst notlar
- `TEST_RAPORU.md` — çalıştırılan testler ve gerçek sonuçları
- `OZELLIK_RAPORU.md` — özellik tamamlama durumu
- `LISANSLAR.txt`

---
© 2026 Furkan. Tüm karakterler, şirketler ve yerler kurgusaldır.

---

## 🔒 Kaynak kod ve lisans

Bu depo projenin **vitrin sürümüdür**. Arayüz katmanı, belgeler, ekran görüntüleri ve proje iskeleti paylaşılmıştır;
uygulamanın **çekirdek kodu** (iş mantığı, servisler, veri katmanı, algoritmalar ve testler) kapalı kaynaktır ve bu depoda yer almaz.

**© 2026 Furkan Baykal — Tüm hakları saklıdır.** İzinsiz kopyalama, dağıtım ve kullanım yasaktır ([LICENSE](LICENSE)).
Kodun tamamına erişim, kullanım izni veya iş birliği için [GitHub profilim](https://github.com/furkantr1923) üzerinden iletişime geçebilirsiniz.
