# ÖZELLİK TAMAMLAMA RAPORU — v1.0.0

**Durum anahtarı**
- ✅ **Tamamlandı + test edildi** — oyunda var ve otomatik testlerle doğrulandı
- ✅ **Tamamlandı** — oyunda var, elle/görsel olarak kontrol edildi, ayrı otomatik testi yok
- 🟡 **Kısmen** — çalışıyor ama istenenin sadeleştirilmiş hâli
- ⛔ **Engellendi** — bu ortamda yapılamadı
- 📋 **Planlandı** — bu sürümde yok

## Teknik / platform
| Özellik | Durum | Not |
|---|---|---|
| Godot 4.5.1, Windows 64-bit dışa aktarım | ✅ | exe + pck, simge, sürüm bilgisi |
| Taşınabilir sürüm (zip) | ✅ | |
| Setup.exe kurulum programı | ✅ | NSIS, Türkçe, kısayollar, kaldırıcı; Windows'ta kurulum denenmedi |
| Windows'ta gerçek çalıştırma | ⛔ | Ortamda Windows yok, Wine çöktü (Linux dışa aktarımı test edildi) |
| GTX 1650'de FPS ölçümü | ⛔ | Ortamda GPU yok; `Performans Testi.bat` eklendi |
| Grafik ön ayarları (Çok Düşük/Düşük/Orta/Yüksek) | ✅ + test | |
| Çözünürlük, görüntü modu, VSync, FPS sınırı, FSR ölçek, AA, gölge, doku, görüş mesafesi, SSAO, efekt, FOV | ✅ | |
| Türkçe arayüz ve diyaloglar (tamamı) | ✅ | |
| Geliştirici "Furkan" (açılış, jenerik, hakkında, exe bilgisi) | ✅ | |
| Güvenli kayıt (sürümlü, sağlama, yedek, taşıma) | ✅ + test | Tek yuva + otomatik yedek |

## Dünya
| Özellik | Durum | Not |
|---|---|---|
| ~2×2 km açık dünya, 13 bölge | ✅ + test | Şehir, banliyö, sanayi, liman, kasaba, orman, dağ, göl, nehir, çöl, kumsal, kıyı, otoyol |
| Arazi LOD + akış, iş parçacıklı yükleme | ✅ | |
| Yollar, kavşaklar, yaya geçitleri, kaldırımlar, köprüler | ✅ | |
| Gün/gece, 4 mevsim, 6 hava durumu (açık, bulutlu, yağmur, fırtına, sis, kar) | ✅ + test | Kar birikimi görsel |
| İç mekânlar (11): ev, Emre'nin dairesi, silahçı, kıyafet mağazası, lokanta, hastane, karakol, gece kulübü, Siyah Çapa ofisi, göl kulübesi, avcı kulübesi | ✅ + test | Kapıdan geçişle yüklenir |
| Kesintisiz (yüklemesiz) iç mekân | 📋 | |

## Oyuncu
| Özellik | Durum | Not |
|---|---|---|
| Yürü / koş / depar / zıpla / çömel / kay | ✅ + test | |
| Tırmanma (kenar aşma), merdiven | ✅ + test | |
| Yüzme, dalış, oksijen | ✅ + test | |
| Dayanıklılık, sağlık, zırh, düşme hasarı | ✅ + test | |
| Paraşüt | ✅ + test | |
| Karakter oluşturucu | 🟡 | Hazır ayar tabanlı (yüz, saç, sakal, ten, boy, yapı, kıyafet) |
| Tuş atama | ✅ + test | |

## Araçlar
| Özellik | Durum | Not |
|---|---|---|
| 13 araç türü | ✅ + test | |
| Hasar: görsel deformasyon, cam, lastik patlaması, motor dumanı/yangın/patlama | 🟡 | Deformasyon fiziksel simülasyon değil |
| Motosiklet / bisiklet | 🟡 + test | Atari tarzı denge |
| Tekne / helikopter | 🟡 + test | Atari fiziği |
| Kişisel araç, Lena'dan araç getirme, garajda tamir/boya | ✅ | |
| Radyo (3 istasyon) | ✅ | |

## Savaş ve polis
| Özellik | Durum | Not |
|---|---|---|
| 9 silah, veri tabanlı (JSON), eklentiler | ✅ + test | |
| İsabet, yayılma, geri tepme, şarjör, yakın dövüş | ✅ + test | |
| 5 yıldız aranma, tanıklar, görüş hattı, arama alanı | ✅ + test | |
| Polis araçları, yaya polis, barikat (3★+), helikopter (4★+) | ✅ + test | |
| Tutuklanma / ölüm ve hastane/karakolda yeniden doğma | ✅ + test | |

## Yaşayan dünya
| Özellik | Durum | Not |
|---|---|---|
| Trafik (şeritler, trafik ışıkları, yoğunluk) | ✅ + test | Kinematik, çarpışmada fizik araca döner |
| Yayalar (kaldırım, panik, tanıklık, kavga) | ✅ + test | Navmesh yok |
| Rastgele olaylar (4 tür) | ✅ | |

## Hikâye ve aktiviteler
| Özellik | Durum | Not |
|---|---|---|
| 8 ana görev (özgün karanlık hikâye) + final | ✅ + test | |
| 4 yan görev (1 tekrarlanabilir) | ✅ + test | |
| Kontrol noktaları, görev başarısızlığı/yeniden deneme | ✅ + test | |
| Seslendirme | 🟡 | Altyapı hazır, kayıt yok; tüm diyaloglar altyazılı |
| Sokak / arazi yarışı | ✅ + test | |
| Balık, av, basketbol, dart, dans, paraşüt | ✅ + test | |
| 20 hatıra kartı, 10 batık sandık, bölge keşfi | ✅ | |
| Beceriler (sürüş, atış, dayanıklılık) ve ekonomi | ✅ | |
| Mülk satın alma | 📋 | |

## Arayüz ve ses
| Özellik | Durum | Not |
|---|---|---|
| Açılış, ana menü, duraklatma, ayarlar, harita, telefon, envanter, görev listesi, dükkanlar, jenerik | ✅ + test | |
| HUD: mini harita (GPS rotası), sağlık/zırh/dayanıklılık, yıldızlar, para, saat, silah, hız | ✅ | |
| Müzik (durumlara göre), ortam sesleri, hava sesleri, efektler, ses kanalları | ✅ | Prosedürel sentez |
| Çok oyunculu | 📋 | Kapsam dışı |
