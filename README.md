# CraftlimeNetwork SS Tools

[![Hemen İndir (Son Sürüm)](https://img.shields.io/badge/HEMEN_%C4%B0ND%C4%B0R-Craftlime--SS--Tools--v2.3.0.zip_(Son_S%C3%BCr%C3%BCm)-65a30d?style=for-the-badge)](https://github.com/CmdSuv/Craftlimenetwork-ss-tools/releases/latest/download/Craftlime-SS-Tools-v2.3.0.zip)

> **Tek tıkla otomatik indirme:** [Craftlime-SS-Tools-v2.3.0.zip (Son Sürüm)](https://github.com/CmdSuv/Craftlimenetwork-ss-tools/releases/latest/download/Craftlime-SS-Tools-v2.3.0.zip) · [Tüm Sürümler](https://github.com/CmdSuv/Craftlimenetwork-ss-tools/releases)

Minecraft sunucu yetkilileri için hazırlanmış **kapsamlı Screenshare (SS) ve Adli Bilişim Kontrol Araçları, `Craftlime Menu.exe`, `Craftlime Mod Analyzer v2.3.0` ve Adım Adım Türkçe Rehber Paketi**.  
Tüm araçlar **`ZORUNLU_KONTROLLER` (`Z01`–`Z11`)** ve **`ZORUNLU_OLMAYAN_KONTROLLER` (`E01`–`E16`)** olarak iki net kategoriye ayrılmıştır; her aracın kendi klasöründe aracı ve adım adım **`REHBER.txt`** dosyası bulunur.

---

## Tertemiz Klasör Yapısı

```text
Craftlimenetwork-ss-tools/
├── Craftlime Menu.exe               # Tek pencereden SHA-256 doğrulamalı başlatıcı & kontrol listesi
├── Craftlime Mod Analyzer/          # CraftlimeModAnalyzer v2.3.0 (.jar / .dll adli inceleme) + REHBER.txt
├── ZORUNLU_KONTROLLER/              # Z01'den Z11'e zorunlu SS araçları (+ REHBER.txt)
│   ├── 01_Ocean_AntiCheat/
│   ├── 02_AnyDesk/
│   ├── 03_Everything/
│   ├── 04_Process_Hacker_2/
│   ├── 05_Hollows_Hunter/
│   ├── 06_BrowsingHistoryView/
│   ├── 07_BrowserDownloadsView/
│   ├── 08_USBDriveLog/
│   ├── 09_LastActivityView/
│   ├── 10_Journal_Tool/
│   └── 11_PrivaZer_Shellbag/
├── ZORUNLU_OLMAYAN_KONTROLLER/      # E01'den E16'ya ileri adli bilişim araçları (+ REHBER.txt)
│   ├── 01_WinPrefetchView/
│   ├── 02_Event_Viewer/
│   ├── 03_Timeline_Explorer/
│   ├── 04_AmcacheParser_ve_BAM/
│   ├── 05_RawCopy_ve_SrumECmd/
│   ├── 06_MFTECmd_MFT/
│   ├── 07_AppCompatCacheParser/
│   ├── 08_JLECmd/
│   ├── 09_VisualVM/
│   ├── 10_JDK_Mission_Control/
│   ├── 11_ProcessMonitor/
│   ├── 12_VMMap/
│   ├── 13_DriverView/
│   ├── 14_Autoruns/
│   ├── 15_Sigcheck/
│   └── 16_WinObj/
├── Cikti/                           # Amcache, SRUM, MFT, ShimCache ve Jump List CSV rapor klasörü
├── VirusTotal.url                   # SHA-256 / SHA-1 parmak izi doğrulama kısayolu
├── LISANS.txt                       # Lisans ve telif hakkı bildirimi
└── README.md
```

---

## 3 Adımda Kullanım (Windows 10 / 11 x64)

1. Yukarıdaki **HEMEN İNDİR** butonuna tıklayıp `Craftlime-SS-Tools-v2.3.0.zip` dosyasını indirin ve kısa, yazılabilir bir dizine tamamen çıkarın (örnek: `C:\SS`).
2. Ana klasörden **`Craftlime Menu.exe`** dosyasını yönetici olarak açın — menü her aracı başlatmadan önce SHA-256 bütünlüğünü otomatik doğrular (`F5` yeniden doğrular, `Ctrl+F` arama yapar, kitap simgesi ilgili `REHBER.txt` dosyasını açar).
3. `Z01`–`Z11` zorunlu kontrolleri, gerekirse `E01`–`E16` ek adli araçlarını ve `.jar` / `.dll` incelemesi için **`Craftlime Mod Analyzer v2.3.0`** aracını tek tıkla çalıştırın (`E04`–`E08` CSV çıktıları otomatik olarak **`Cikti/`** klasörüne kaydedilir).

> **Gereksinimler & Notlar:**
> - **İzin & Sınır:** Her adım açık izin gerektirir; tek bulgu veya boş kayıt üzerinden ceza kararı vermeyin.
> - **Çalışma Zamanları:** `E04`–`E08` için `.NET 10 x64`, `E03 Timeline Explorer` için `.NET 10 Desktop x64`, `E09`/`E10` ve `.jar` analizi için `x64 JDK 21` önerilir.
> - **Windows Defender Notu:** Adli bilişim ve RAM tarama araçları (`Process Hacker`, `RawCopy64`, `Hollows Hunter`, `NirSoft`) güvenlik yazılımları tarafından *HackTool / PUA* olarak uyarılabilir; çıkardığınız klasörü dışlama listesine eklemeniz önerilir. (`Craftlime Menu.exe` ve `CraftlimeModAnalyzer.exe v2.3.0` Windows Defender taramasından 0 tehdit ile geçer.)

---

## Araç ve Rehber Listesi

| Kod | Rehber | Amaç |
|---|---|---|
| **CL** | [Craftlime Mod Analyzer v2.3.0](Craftlime%20Mod%20Analyzer/REHBER.txt) | `.jar` modları ve Windows `.dll` dosyalarının statik + AI adli incelemesi |
| Z01 | [Ocean Anti-Cheat](ZORUNLU_KONTROLLER/01_Ocean_AntiCheat/REHBER.txt) | Ocean panelindeki izinli tarama oturumu |
| Z02 | [AnyDesk](ZORUNLU_KONTROLLER/02_AnyDesk/REHBER.txt) | Gerektiğinde onaylı uzaktan bağlantı |
| Z03 | [Everything](ZORUNLU_KONTROLLER/03_Everything/REHBER.txt) | Oyun dizininde hızlı dosya arama |
| Z04 | [Process Hacker 2](ZORUNLU_KONTROLLER/04_Process_Hacker_2/REHBER.txt) | Oyun süreci ve yüklü modüller |
| Z05 | [Hollows Hunter](ZORUNLU_KONTROLLER/05_Hollows_Hunter/REHBER.txt) | Bellek anomalisi incelemesi |
| Z06 | [BrowsingHistoryView](ZORUNLU_KONTROLLER/06_BrowsingHistoryView/REHBER.txt) | İlgili site ve zaman aralığı |
| Z07 | [BrowserDownloadsView](ZORUNLU_KONTROLLER/07_BrowserDownloadsView/REHBER.txt) | İlgili dosyanın indirme kaydı |
| Z08 | [USBDriveLog](ZORUNLU_KONTROLLER/08_USBDriveLog/REHBER.txt) | USB depolama bağlantı saatleri |
| Z09 | [LastActivityView](ZORUNLU_KONTROLLER/09_LastActivityView/REHBER.txt) | Olay zaman çizelgesi |
| Z10 | [Journal Tool](ZORUNLU_KONTROLLER/10_Journal_Tool/REHBER.txt) | NTFS dosya değişiklikleri |
| Z11 | [PrivaZer Shellbag Analyzer](ZORUNLU_KONTROLLER/11_PrivaZer_Shellbag/REHBER.txt) | Klasör geçmişi • yalnız Analyze |
| E01 | [WinPrefetchView](ZORUNLU_OLMAYAN_KONTROLLER/01_WinPrefetchView/REHBER.txt) | Prefetch çalıştırma kayıtları |
| E02 | [Event Viewer](ZORUNLU_OLMAYAN_KONTROLLER/02_Event_Viewer/REHBER.txt) | Windows olay günlükleri |
| E03 | [Timeline Explorer](ZORUNLU_OLMAYAN_KONTROLLER/03_Timeline_Explorer/REHBER.txt) | CSV adli rapor görüntüleme |
| E04 | [AmcacheParser ve BAM](ZORUNLU_OLMAYAN_KONTROLLER/04_AmcacheParser_ve_BAM/REHBER.txt) | Uygulama kimliği ve BAM kayıtları |
| E05 | [RawCopy64 ve SrumECmd](ZORUNLU_OLMAYAN_KONTROLLER/05_RawCopy_ve_SrumECmd/REHBER.txt) | Uygulama kaynak ve ağ kullanımı |
| E06 | [MFTECmd](ZORUNLU_OLMAYAN_KONTROLLER/06_MFTECmd_MFT/REHBER.txt) | NTFS dosya tablosu (`$MFT`) |
| E07 | [AppCompatCacheParser](ZORUNLU_OLMAYAN_KONTROLLER/07_AppCompatCacheParser/REHBER.txt) | ShimCache kayıtları |
| E08 | [JLECmd](ZORUNLU_OLMAYAN_KONTROLLER/08_JLECmd/REHBER.txt) | Jump List kayıt incelemesi |
| E09 | [VisualVM](ZORUNLU_OLMAYAN_KONTROLLER/09_VisualVM/REHBER.txt) | Canlı Java oturumu incelemesi |
| E10 | [JDK Mission Control](ZORUNLU_OLMAYAN_KONTROLLER/10_JDK_Mission_Control/REHBER.txt) | Java Flight Recorder kayıtları |
| E11 | [Process Monitor](ZORUNLU_OLMAYAN_KONTROLLER/11_ProcessMonitor/REHBER.txt) | İzinli kısa olay kaydı |
| E12 | [VMMap](ZORUNLU_OLMAYAN_KONTROLLER/12_VMMap/REHBER.txt) | Süreç bellek haritası |
| E13 | [DriverView](ZORUNLU_OLMAYAN_KONTROLLER/13_DriverView/REHBER.txt) | Yüklü sürücüler |
| E14 | [Autoruns](ZORUNLU_OLMAYAN_KONTROLLER/14_Autoruns/REHBER.txt) | Başlangıç girdileri |
| E15 | [Sigcheck](ZORUNLU_OLMAYAN_KONTROLLER/15_Sigcheck/REHBER.txt) | Dosya imzası ve özet doğrulama |
| E16 | [WinObj](ZORUNLU_OLMAYAN_KONTROLLER/16_WinObj/REHBER.txt) | Windows nesne adları |

---

## Lisans ve Telif Hakkı

**Telif Hakkı (c) 2026 Omar Yiğitcan Mengü & CraftlimeNetwork** — [github.com/CmdSuv](https://github.com/CmdSuv)

- **Kullanılabilir:** Kişisel, eğitim ve Minecraft sunucu yetkili (SS) kontrolleri için ücretsiz kullanılabilir ve orijinal hali bozulmadan paylaşılabilir.
- **Değiştirilemez:** İçerik değiştirilemez, düzenlenemez, türev çalışma oluşturulamaz ve başka bir isimle sahiplenilemez.
- **Satılamaz:** Ticari amaçla kullanılamaz, ücretli satılamaz.
- **Lisans Çıkarılamaz:** [LISANS.txt](LISANS.txt) ve rehber dosyalarındaki lisans/telif bildirimi hiçbir koşulda çıkarılamaz.
- **Craftlime Mod Analyzer:** [Özel lisansı](Craftlime%20Mod%20Analyzer/LICENSE) kapsamında yalnızca kişisel kullanım ve yetkili Craftlime Network operasyonları içindir.
- *Üçüncü taraf yazılımlar kendi orijinal geliştiricilerinin lisanslarına tabidir ([Microsoft Sysinternals dağıtım koşulları](https://learn.microsoft.com/en-us/sysinternals/license-faq)).*
