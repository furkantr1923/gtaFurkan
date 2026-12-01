# TEST RAPORU — ADVANCED GODOT GAME v1.0.0

Bu raporda yalnızca **gerçekten çalıştırılmış** testler ve **gerçek çıktıları** yer alır. Çalıştırılmayan şeyler açıkça "yapılmadı" olarak işaretlenmiştir.

## Test ortamı
- Geliştirme ortamı: Linux x86_64 (bulut sanal makine), **GPU yok**
- Motor: Godot 4.5.1 stable (resmî sürüm)
- Görsel testler: Xvfb sanal ekran + Mesa llvmpipe (yazılım Vulkan) — 1600×900
- Başsız (headless) testler: `--headless`

## 1. Birim testleri — `tests/test_runner.tscn`
**Sonuç: 17 / 17 başarılı**

| Test | Kapsam |
|---|---|
| save_roundtrip | Kaydet → oku → veriler aynı |
| save_backup_and_corruption | Bozuk ana kayıtta `.bak` yedeğinden kurtarma, sağlama (SHA-256) hatası tespiti |
| save_migration | v1 kaydın v2'ye yükseltilmesi |
| save_future_version_rejected | Daha yeni sürümün kaydı güvenle reddedilir |
| settings_persistence | Ayarlar diske yazılıp geri okunur |
| settings_presets | Çok Düşük / Düşük / Orta / Yüksek ön ayarları |
| input_actions | Tüm eylemlerin tuş ataması, yeniden atama |
| weapon_db | 9 silah verisi geçerli |
| inventory | Eşya / cephane / silah ekleme-çıkarma |
| world_data | Yükseklik haritası, bölgeler, konumlar |
| road_graph | Yol ağı bağlantıları, en yakın yol, rota bulma |
| mission_definitions | 12 görevin tüm hedef türleri ve konum referansları geçerli |
| mission_progression_logic | Ön koşullar ve kilit açma sırası |
| appearance | Karakter görünüm verisi |
| money_format | Para biçimlendirme |
| weather_and_time | Saat, gün, mevsim, hava geçişleri |
| vehicle_data | 13 araç türünün verisi |

## 2. Duman testi (oyunu otomatik oynatır) — `-- --smoke-test`
**Sonuç: 37 / 37 başarılı** — üç ayrı koşulda çalıştırıldı:
1. Editör sürümü, başsız
2. Editör sürümü, görüntü oluşturmalı (Xvfb + llvmpipe)
3. **Dışa aktarılmış Linux sürümü** (aynı oyun içeriği) başsız

Denenen adımlar: ana menü, karakter oluşturucu, yeni oyun, zemin teması, yürüme, depar (dayanıklılık), zıplama, görev başlatma, görev tamamlama (Eve Dönüş), görev başarısızlığı, araca binme, sürüş, direksiyon yönü, araçtan inme, araç hasarı, ateş etme, silah değiştirme, isabet ve NPC hasarı, aranma seviyesi, polis birimlerinin çıkması, aranmanın temizlenmesi, trafik, yayalar, eve giriş/çıkış, gece ve fırtına, tüm menü ekranlarının açılması (harita, telefon, envanter, görev listesi, ayarlar, duraklatma, jenerik), kayıt, kayıt okuma doğrulaması, görev ilerlemesinin kayıtta olması, aktivite (dart), ana menüye dönüş, Devam Et ile kayıttan yükleme.

Ölçülen: **yeni oyun yükleme süresi ≈ 1,3 – 1,5 sn** (başsız; GPU'lu sistemde gölgelendirici derleme nedeniyle ilk açılışta daha uzun olabilir).

## 3. Görev testi — `-- --mission-test`
**Sonuç: 12 / 12 başarılı.** Her görev baştan sona otomatik oynatıldı (oyuncu hedeflere ışınlanır, düşmanlar etkisiz hale getirilir, kovalamaca/teslimat hedefleri gerçekten simüle edilir).

| Görev | Hedef zinciri |
|---|---|
| m01 Eve Dönüş | diyalog, git, konuş, git, konuş |
| m02 Eski Dostlar | diyalog, araca bin, sür, konuş |
| m03 İzler | silah ver, diyalog, incele, öldür, diyalog |
| m04 Takip | diyalog, araca bin, takip, diyalog, topla, diyalog |
| m05 Depo 7 | zaman, diyalog, git, öldür, incele, aranmadan kurtul |
| m06 Gazeteci | doğur, konuş, öldür (koruma), araca bin, sür, diyalog |
| m07 Göl Kulübesi | git, konuş, öldür, diyalog |
| m08 Kırık Liman | zaman, diyalog, git, öldür, diyalog, takip (teslim olma seçeneği), diyalog |
| s01 Lena'nın Teslimatı | diyalog, araca bin, sür |
| s02 Rahim'in Dertleri | diyalog, öldür, diyalog |
| s03 Şehrin Fotoğrafları | diyalog + 3 noktada fotoğraf |
| s04 Kaçak Motor | diyalog, motosiklete bin, sür |

## 4. Sistem testi — `-- --systems-test`
**Sonuç: 14 / 14 başarılı** (gerçek değerler):

| Sistem | Ölçüm |
|---|---|
| Motosiklet sürüşü ve denge | hız 26,4 m/sn (≈95 km/sa), diklik 1,00 |
| Tekne yüzer ve ilerler | 22,0 m yol, su çizgisi y = −0,66 |
| Yüzme durumu | geçiş başarılı |
| Dalış (su altı + oksijen) | oksijen değeri 29,2 (su altında azalıyor) |
| Helikopter kalkışı | irtifa 15,9 m |
| Helikopter ileri uçuş | 22,1 m yol, 13,5 m/sn ileri hız |
| Paraşüt açma / iniş | güvenli iniş, sağlık 100 |
| Merdiven tırmanma | y 4,5 → 12,2 m |
| Balık tutma, basketbol | başlatıldı |
| Avcılık | 5 geyik doğdu |
| Sokak yarışı | 3 rakip yarışıyor |
| Polis aracı kovalaması | 3 birim, en yakın 138 m'de yaklaşıyor |

## 5. Görsel tur — `-- --tour`
Yazılım oluşturucuyla 15 ekran görüntüsü alınıp elle incelendi (şehir merkezi, banliyö, liman, köprü, Pine Creek, çöl, dağ/göl, kumsal, gece, kar, araç kokpiti, silahçı, lokanta, duraklatma, ayarlar).
Bulunan ve düzeltilen sorunlar: hız göstergesinin ekran dışına taşması, "km/s" → "km/sa", arayüz öğelerinin yanlış yerleşimi, mini harita okunun gizlenmesi, iç mekânda sis kaynaklı beyazlama, tur kamerasının yüksekten düşüp ölmesi (test betiği).

## 6. Windows derlemesi
- `AdvancedGodotGame.exe` resmî Godot 4.5.1 Windows şablonuyla üretildi. Doğrulanan: 64-bit PE (GUI), simge (6 boyut), sürüm bilgisi (Şirket: Furkan, Ürün: ADVANCED GODOT GAME, 1.0.0).
- **Windows üzerinde çalıştırma testi YAPILAMADI** — Wine bu ortamda kendi başına çöktü. Windows ve Linux dışa aktarımlarının `AdvancedGodotGame.pck` oyun paketleri **bayt bayt aynıdır** (`cmp` ile doğrulandı); bu paket Linux'ta 37/37 geçti. Yani oyun içeriği aynıdır, farklı olan yalnızca Godot'un platform çalıştırıcısıdır.
- Setup.exe NSIS 3 ile derlendi (Türkçe arayüz). Gerçek bir Windows'ta kurulum **denenmedi**.

## 7. Performans
- **GTX 1650 / i7-10750H üzerinde FPS ölçülmedi** (ortamda GPU yok).
- Yazılım oluşturucudaki (CPU) FPS değerleri gerçek GPU performansını yansıtmadığı için rapora konmadı.
- Performansı kendin ölçmek için: `Performans Testi.bat` → `%APPDATA%\AdvancedGodotGame\benchmark.txt` (ortalama ve en düşük %5 FPS).
- Performans için yapılanlar: 3 seviyeli arazi LOD'u + iş parçacıklı yükleme, MultiMesh binalar/ağaçlar/props, yakın mesafeli çarpışma akışı, kinematik trafik, NPC'lerde mesafeye göre güncelleme sıklığı, ayara bağlı gölge/görüş mesafesi, FSR ölçekleme.

## Kendi bilgisayarında doğrulama
`Kendi Kendini Test Et.bat` aynı 37 adımlı duman testini Windows'ta çalıştırır ve `smoke_report.json` üretir. Gerçek kayıt dosyana dokunmaz.
