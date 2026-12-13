<p align="center">
  <img src="./nexora.png" width="100%" alt="NEXORA VPN 2.2 • Windows x64 • SSTP • VPN Gate">
</p>

<p align="center">
  <a href="https://github.com/ifritexe/NEXORA-VPN/releases"><img alt="GitHub release downloads" src="https://img.shields.io/github/downloads/ifritexe/NEXORA-VPN/total?style=for-the-badge&amp;label=Downloads&amp;color=efc574&amp;labelColor=121723"></a>
  <a href="https://github.com/ifritexe/NEXORA-VPN/stargazers"><img alt="GitHub stars" src="https://img.shields.io/github/stars/ifritexe/NEXORA-VPN?style=for-the-badge&amp;label=Stars&amp;color=efc574&amp;labelColor=121723"></a>
</p>

<p align="center">
  <strong>Ülkeni seç, bağlan ve dış IPv4 adresini aynı ekranda kontrol et.</strong><br>
  Choose a country, connect and check your public IPv4 address in one window.
</p>

<p align="center">
  <a href="https://github.com/ifritexe/NEXORA-VPN/releases/download/v2.2/NEXORA-VPN-2.2.exe"><img src="./EXE.png" alt="Windows EXE indir • Download EXE" width="205"></a>
  <a href="https://github.com/ifritexe/NEXORA-VPN/releases/download/v2.2/NEXORA-VPN-22.zip"><img src="./ZIP.png" alt="Windows ZIP indir • Download ZIP" width="205"></a>
</p>

<p align="center">
  <a href="#türkçe">Türkçe</a> · <a href="#english">English</a> · <a href="https://github.com/ifritexe/NEXORA-VPN/releases/tag/v2.2">v2.2</a> · <a href="./SHA256SUMS">SHA-256</a>
</p>

> **Deneme sürümü / Pre-release** — Windows 10/11 x64  
> EXE imzasızdır. 2.2 sürümü Windows üzerinde canlı bağlantıyla test edilmedi.  
> The EXE is unsigned. Version 2.2 has not been tested with a live connection on Windows.

## Türkçe

NEXORA, Windows’un yerleşik SSTP istemcisini Türkçe bir arayüzden yönetir. [VPN Gate](https://www.vpngate.net/) listesinden bir sunucu seçebilir veya **Otomatik** modda en yüksek puanlı üç adayı sırayla deneyebilirsin. Ülkeler ve sunucular değişir. Ping değerlerini VPN Gate ölçer.

1. **EXE** dosyasını indir veya **ZIP** paketini çıkar. Dosya özetini [SHA256SUMS](./SHA256SUMS) ile karşılaştır.
2. NEXORA’yı aç. İlk dış IPv4 adresin göründüğünde bir sunucu seç ve **Bağlan** düğmesine bas.
3. **IP kontrolü** ile adresi tekrar sorgula. İşin bitince **Bağlantıyı kes** düğmesini kullan. Pencereyi kapatmak bağlantıyı kesmez.

**Gizlilik** · Gönüllü sunucular [kayıt tutar](https://www.vpngate.net/en/about_abuse.aspx). Hassas işlemler için kullanma. IP sorguları ipify ve gerekirse AWS üzerinden yapılır. IPv4 kontrolü DNS ve IPv6 trafiğini doğrulamaz. VPN koparsa internet trafiği otomatik olarak durmaz.

**Kaldırma** · Bağlantıyı kes. Windows VPN ayarlarından uygulamanın oluşturduğu veya güncellediği `Nexora-Gate-2` profilini kaldır ve uygulama dosyasını sil.

## English

NEXORA uses the built-in Windows SSTP client with a Turkish interface. Choose a [VPN Gate](https://www.vpngate.net/) server or select **Otomatik** to try up to three top-ranked candidates in sequence. Locations vary. VPN Gate supplies the ping values.

1. Download the **EXE** or extract the **ZIP**. Compare the file hash with [SHA256SUMS](./SHA256SUMS).
2. Open NEXORA, wait for the initial public IPv4 address, select a server and click **Bağlan** (Connect).
3. Click **IP kontrolü** (Check IP) to compare addresses. Use **Bağlantıyı kes** (Disconnect) before closing the window. Closing the window leaves the connection active.

**Privacy** · Volunteer servers [keep logs](https://www.vpngate.net/en/about_abuse.aspx). Avoid sensitive activity. IP checks use ipify and, if needed, AWS. Checking IPv4 does not verify DNS or IPv6 routing. There is no kill switch.

**Uninstall** · Disconnect, remove the `Nexora-Gate-2` profile that the app creates or updates in Windows VPN settings, then delete the executable.

## Derleme / Build

Linux x86-64 · Python 3 · GNU binutils (`i386pep`)

```sh
python3 build.py
```

[app.s](./app.s) — Windows başlatıcısı / Windows launcher  
[vpn.ps1](./vpn.ps1) — PowerShell arayüzü ve bağlantı yönetimi / PowerShell interface and connection management

Derleme zamanı EXE özetini değiştirebilir. Build timestamps can change the executable hash.

---

<p align="center">
  <img src="./logo.png" width="68" alt="NEXORA"><br>
  <strong>Developed by <a href="https://github.com/ifritexe">İfrit Bey</a></strong>
</p>
