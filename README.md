<img src="logo.png" width="96" alt="NEXORA">
# NEXORA VPN 2.2

Windows 10/11 x64 için Türkçe SSTP istemcisi. Deneme sürümü. 2.2 için Windows üzerinde canlı bağlantı testi henüz yapılmadı.

[Windows ZIP paketini indir](./NEXORA-VPN-22.zip?raw=true)

1. ZIP dosyasını çıkar. EXE dijital imza taşımıyor. Kaynağı ve SHA256SUMS dosyasını kontrol et.
2. Uygulamayı aç ve ilk dış IPv4 sorgusunu bekle.
3. Bir ülke ve sunucu seç veya otomatik modla VPN Gate puanı en yüksek üç adayı sırayla dene. **Bağlan** düğmesine bas.
4. **IP kontrolü** ile dış IPv4 adresini karşılaştır. Çıkmak için **Bağlantıyı kes** düğmesini kullan. Pencereyi kapatınca bağlantı açık kalabilir.

## Gizlilik ve sınırlar

[VPN Gate](https://www.vpngate.net/) gönüllü sunucuları [kayıt tutar](https://www.vpngate.net/en/about_abuse.aspx). Hassas işlemler için kullanma. IP sorguları ipify ve gerekirse AWS üzerinden yapılır. Ping değerleri VPN Gate tarafından sağlanır. Her aday SSTP bağlantısı kabul etmeyebilir. IPv4 kontrolü DNS veya IPv6 trafiğini doğrulamaz. Bağlantı kesilirse internet trafiğini durduran bir özellik yoktur.

Windows PowerShell ile çalışan uygulama Nexora-Gate-2 adlı kullanıcı VPN profilini oluşturur veya günceller. Kaldırmak için bağlantıyı kes, Windows VPN ayarlarından bu profili kaldır ve dosyaları sil.

## Derleme

Linux x86-64 üzerinde Python 3 ve i386pep destekli GNU binutils ile proje dizininde `python3 build.py` çalıştır. app.s başlatıcıyı, vpn.ps1 arayüz ve bağlantı işlemlerini içerir. Derleme zaman damgası nedeniyle yeniden üretilen EXE özeti farklı olabilir.
