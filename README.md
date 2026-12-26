# CraftlimeNetwork SS Tools · Yerel paket

**Craftlime Menu.exe** — ZIP’i tamamen çıkarın. Ana klasörden menüyü açın. Windows yönetici yetkisi gerekir. Onay verilmezse menü açılmaz. Menüden çalıştırılan programlar da yönetici yetkisini devralabilir.

Kontrolü bitirdiğiniz araçların solundaki kutuları işaretleyin. Kontrol edilenler düğmesi işaretlenen araçları listeler. İşaretleri kaldırabilirsiniz. Bir aracı açmak kontrolü tamamlamaz. Menü kapanınca işaretler sıfırlanır. Ctrl+F arama alanına gider. Rehber için ilgili satırdaki kitap simgesine tıklayın. Esc rehberi kapatır. Menü yerel çalışır ve hiçbir aracı kendiliğinden başlatmaz. Windows x64 ve .NET Framework 4.8 önerilir. Menü imzasızdır. Mevcut araçlar kendi lisans ve gereksinimlerine tabidir.

F5 ile dosyaları yeniden doğrulayabilirsiniz. Menü, yerel programları açmadan önce ilgili dosyaların SHA-256 özetlerini tekrar karşılaştırır. Hazır durumu yerel dosya kontrolünü ifade eder. Yönetici etiketi yükseltilmiş izin gerektirebilen adımları, Web ise harici bağlantıyı gösterir. Ocean internet gerektirir. Eksik dosya için aynı sürümün yedeğini kullanın. Windows imza doğrulaması çevrimiçi erişim gerektirebilir.

Java araçları ilk hazırlamada %LOCALAPPDATA%\Craftlime\Java altında sürüme özel bir klasör kullanır. Kaynak ZIP'leri silmeyin. Birleşik paket sadece yerel kullanım içindir.

[Craftlime Mod Analyzer](Craftlime%20Mod%20Analyzer/REHBER.txt)

ZIP’i Windows x64 üzerinde kısa ve yazılabilir bir dizine tamamen çıkarın. Örnek — C:\SS.
İki araç kategorisinde de numaralar 01’den başlar. Z zorunlu, E ise zorunlu olmayan araçları belirtir. Cikti ortak rapor klasörüdür.

- Kategori sırası yetkilinin kontrol listesidir. Her adım açık izin gerektirir. İzin verilmemiş incelemeyi başlatmayın. Tek bulgu veya boş kayıt üzerinden ceza kararı vermeyin.
- Craftlime Mod Analyzer ana dizinde çalışır. [Özel lisansı](Craftlime%20Mod%20Analyzer/LICENSE) koruyun. Birleşik ZIP’i paylaşmayın.
- E09 ve E10 kendi arşivlerinden açılır. x64 JDK 21 önerilir. E04–E08 için .NET 10 x64, E03 için .NET 10 Desktop x64 gerekir.
- E11, E12, E14, E15 ve E16 için Microsoft arşivleri yerel olarak hazır. E03 yerel başlar ve CET ayarlarını değiştirmez. SHA-256 ve imza kontrolü başarısızsa işlem durur. E13 DriverView imzasızdır. Orijinal üç dosyanın özeti denetlenir.
- E03 ve E07–E16 başlatıcıları Windows PowerShell 5.1 kullanır. RemoteSigned işlem kapsamındadır. Her başlatıcı kendi klasöründeki Baslat.ps1 dosyasını kullanır.
- E04–E06 için sonuç dosyalarının o oturuma ait olduğunu kontrol edin. E07 ve E08 raporları ayrı zaman damgalı dizinlerdedir.
- [Microsoft dağıtım koşulları](https://learn.microsoft.com/en-us/sysinternals/license-faq)

| Kod | Rehber | Amaç |
|---|---|---|
| Z01 | [Ocean Anti-Cheat](ZORUNLU_KONTROLLER/01_Ocean_AntiCheat/REHBER.txt) | Ocean panelindeki izinli tarama oturumu |
| Z02 | [AnyDesk](ZORUNLU_KONTROLLER/02_AnyDesk/REHBER.txt) | Gerektiğinde onaylı uzaktan bağlantı |
| Z03 | [Everything](ZORUNLU_KONTROLLER/03_Everything/REHBER.txt) | Oyun dizininde dosya arama |
| Z04 | [Process Hacker 2](ZORUNLU_KONTROLLER/04_Process_Hacker_2/REHBER.txt) | Oyun süreci |
| Z05 | [Hollows Hunter](ZORUNLU_KONTROLLER/05_Hollows_Hunter/REHBER.txt) | Bellek anomalisi incelemesi |
| Z06 | [BrowsingHistoryView](ZORUNLU_KONTROLLER/06_BrowsingHistoryView/REHBER.txt) | Yalnızca ilgili site ve zaman aralığı |
| Z07 | [BrowserDownloadsView](ZORUNLU_KONTROLLER/07_BrowserDownloadsView/REHBER.txt) | İlgili dosyanın indirme kaydı |
| Z08 | [USBDriveLog](ZORUNLU_KONTROLLER/08_USBDriveLog/REHBER.txt) | USB depolama bağlantı saatleri |
| Z09 | [LastActivityView](ZORUNLU_KONTROLLER/09_LastActivityView/REHBER.txt) | Olay zaman çizelgesi |
| Z10 | [Journal Tool](ZORUNLU_KONTROLLER/10_Journal_Tool/REHBER.txt) | NTFS dosya değişiklikleri |
| Z11 | [PrivaZer Shellbag Analyzer](ZORUNLU_KONTROLLER/11_PrivaZer_Shellbag/REHBER.txt) | Klasör geçmişi • yalnız Analyze |
| E01 | [WinPrefetchView](ZORUNLU_OLMAYAN_KONTROLLER/01_WinPrefetchView/REHBER.txt) | Prefetch kayıtları |
| E02 | [Event Viewer](ZORUNLU_OLMAYAN_KONTROLLER/02_Event_Viewer/REHBER.txt) | Windows olayları |
| E03 | [Timeline Explorer](ZORUNLU_OLMAYAN_KONTROLLER/03_Timeline_Explorer/REHBER.txt) | CSV rapor görüntüleme |
| E04 | [AmcacheParser ve BAM](ZORUNLU_OLMAYAN_KONTROLLER/04_AmcacheParser_ve_BAM/REHBER.txt) | Uygulama kimliği ve BAM kayıtları |
| E05 | [RawCopy64 ve SrumECmd](ZORUNLU_OLMAYAN_KONTROLLER/05_RawCopy_ve_SrumECmd/REHBER.txt) | Uygulama kaynak kullanımı |
| E06 | [MFTECmd](ZORUNLU_OLMAYAN_KONTROLLER/06_MFTECmd_MFT/REHBER.txt) | NTFS dosya tablosu |
| E07 | [AppCompatCacheParser](ZORUNLU_OLMAYAN_KONTROLLER/07_AppCompatCacheParser/REHBER.txt) | ShimCache kaydı |
| E08 | [JLECmd](ZORUNLU_OLMAYAN_KONTROLLER/08_JLECmd/REHBER.txt) | Tek Jump List dosyası |
| E09 | [VisualVM](ZORUNLU_OLMAYAN_KONTROLLER/09_VisualVM/REHBER.txt) | Canlı Java oturumu |
| E10 | [JDK Mission Control](ZORUNLU_OLMAYAN_KONTROLLER/10_JDK_Mission_Control/REHBER.txt) | Java Flight Recorder kayıtları |
| E11 | [Process Monitor](ZORUNLU_OLMAYAN_KONTROLLER/11_ProcessMonitor/REHBER.txt) | İzinli kısa olay kaydı |
| E12 | [VMMap](ZORUNLU_OLMAYAN_KONTROLLER/12_VMMap/REHBER.txt) | Süreç bellek haritası |
| E13 | [DriverView](ZORUNLU_OLMAYAN_KONTROLLER/13_DriverView/REHBER.txt) | Yüklü sürücüler |
| E14 | [Autoruns](ZORUNLU_OLMAYAN_KONTROLLER/14_Autoruns/REHBER.txt) | Başlangıç girdileri |
| E15 | [Sigcheck](ZORUNLU_OLMAYAN_KONTROLLER/15_Sigcheck/REHBER.txt) | Tek dosyanın yayıncısı ve özeti |
| E16 | [WinObj](ZORUNLU_OLMAYAN_KONTROLLER/16_WinObj/REHBER.txt) | Windows nesne adları |

## Lisans ve Telif Hakkı

Aşağıdaki paylaşım koşulları özgün SS Tools paketi içindir. Z04 kodlu araç kendi LICENSE koşullarına tabidir.

**Telif Hakkı (c) 2026 Omar Yiğitcan Mengü & CraftlimeNetwork** — [github.com/CmdSuv](https://github.com/CmdSuv)

- **Kullanılabilir:** Kişisel, eğitim ve Minecraft sunucu yetkili (SS) kontrolleri için ücretsiz kullanılabilir ve orijinal hali bozulmadan paylaşılabilir.
- **Değiştirilemez:** İçerik değiştirilemez, düzenlenemez, türev çalışma oluşturulamaz ve başka bir isimle sahiplenilemez.
- **Satılamaz:** Ticari amaçla kullanılamaz, ücretli satılamaz.
- **Lisans Çıkarılamaz:** [LISANS.txt](LISANS.txt) ve rehber dosyalarındaki lisans/telif bildirimi hiçbir koşulda çıkarılamaz.
- *Üçüncü taraf yazılımlar kendi orijinal geliştiricilerinin lisanslarına tabidir.*

