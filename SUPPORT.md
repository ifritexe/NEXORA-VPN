[🏠 NEXORA VPN](./README.md) · [🇬🇧 English](#-english) · [🚀 v2.2](https://github.com/ifritexe/NEXORA-VPN/releases/tag/v2.2)

# 🛠️ Bağlantı yardımı

**“VPN bağlı” yazıyor ama dış IPv4 görünmüyor.** Uygulama, bağlantı durumunu Windows’tan alır. Dış IPv4 için ayrı bir internet sorgusu yapar. Biri başarılı olduğunda diğeri başarısız olabilir.

1. 🔍 **IP kontrolü** düğmesine bas. Sonuç gelmezse bağlantıyı kes.
2. 🔌 VPN kapalıyken **IP kontrolü** ile başlangıç adresinin göründüğünü doğrula.
3. 🌍 Farklı bir sunucuya bağlanıp tekrar kontrol et. Adres aynıysa veya hâlâ görünmüyorsa trafiğin VPN üzerinden geçtiğini varsayma.

| Belirti | İlk adım |
| --- | --- |
| 📡 Sunucu listesi boş | **Listeyi yenile** düğmesine bas. [VPN Gate](https://www.vpngate.net/) açılıyor mu kontrol et. |
| 🌎 İstediğim ülke yok | Liste gönüllü sunuculara bağlı. Daha sonra yenile. |
| ⚡ Otomatik mod bağlanamadı | Listeden farklı bir sunucu seç. Tekrar hata alırsan Windows hata kodunu kaydet. |
| 🔌 Pencereyi kapattım, VPN hâlâ bağlı | Windows Ayarları → Ağ ve İnternet → VPN bölümünde **Nexora-Gate-2** bağlantısını kes. |
| 📦 ZIP içinde yalnızca kaynak dosyaları var | [Sürüm sayfasında](https://github.com/ifritexe/NEXORA-VPN/releases/tag/v2.2) **Assets** altında **NEXORA-VPN-22.zip** dosyasını seç. |

## 🇬🇧 English

**Connected but no public IPv4?** The app reads tunnel status from Windows and checks the public IPv4 address separately. Either check can fail independently.

1. 🔍 Click **IP kontrolü**. If no address appears, disconnect.
2. 🔌 Run **IP kontrolü** while disconnected to establish a baseline.
3. 🌍 Connect to a different server and check again. If the address stays the same or is unavailable, do not assume the VPN is carrying your traffic.

| Symptom | First step |
| --- | --- |
| 📡 No servers | Click **Listeyi yenile** and check whether [VPN Gate](https://www.vpngate.net/) loads. |
| 🌎 Country missing | Volunteer server availability varies. Refresh later. |
| ⚡ Automatic connection failed | Pick another server manually. Note the Windows error code if it fails again. |
| 🔌 Still connected after closing the app | Open Windows Settings → Network & Internet → VPN and disconnect **Nexora-Gate-2**. |
| 📦 ZIP contains only source files | Under **Assets** on the [release page](https://github.com/ifritexe/NEXORA-VPN/releases/tag/v2.2), select **NEXORA-VPN-22.zip**. |

---

🐞 **[Hata bildirimleri / Issues](https://github.com/ifritexe/NEXORA-VPN/issues)**

Bildirimler herkese açıktır. Windows sürümünü, hata kodunu ve sorunu tekrarlama adımlarını yaz. IP adreslerini, kişisel bilgileri ve ham günlükleri paylaşma.

Reports are public. Include your Windows version, error code and steps to reproduce. Omit IP addresses, personal details and raw logs.
