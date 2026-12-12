# KuTu

# KuTu
Windows bilgisayarınızı daha kolay yönetmenize yardımcı olan küçük komut dosyaları.
## Araçlar
| Dosya | Ne yapar? |
| --- | --- |
| `PC_Hazırdabeklet.bat` | `shutdown.exe /h` komutuyla bilgisayarı hazırda bekletme moduna geçirir. |
| `PC_Kapat.bat` | `shutdown.exe /s /t 0` komutuyla Windows'un hemen kapanmasını başlatır. |
| `WiFi-Onar.bat` | Aynı klasördeki `WiFi-Onar.ps1` PowerShell betiğini çalıştırır. |
| `WiFi-Onar.ps1` | Yönetici yetkisi ister; tek fiziksel Wi-Fi bağdaştırıcısını bulur. Bağdaştırıcı kapalıysa etkinleştirir, değilse yeniden başlatır ve durumunu gösterir. |
## Kullanım
İlgili `.bat` dosyasına çift tıklayın. Wi-Fi betiği için Windows'un yönetici izni penceresi açıldığında devam etmek için onay verin. Birden fazla Wi-Fi bağdaştırıcısı algılanırsa betik seçim yapmadan işlemi durdurur.
Bilgisayarı kapatma veya hazırda bekletme işleminden önce açık dosyalarınızı kaydedin ve bekleyen işleri tamamlayın.
### Hazırda bekletme ve kapatma
Hazırda bekletme, açık oturumu diske kaydeder ve bilgisayarı düşük güç tüketen bir duruma geçirir. Bilgisayar tekrar açıldığında önceki oturuma dönülebilir; bu özellik sistemde hazırda bekletme desteğinin etkin olmasına bağlıdır.
Kapatma, Windows oturumunu sonlandırıp bilgisayarı kapatır. Sonraki açılışta önceki oturum ve uygulamalar geri yüklenmez. Windows veya uygulamalar kapanış sırasında açık dosyalar için uyarı gösterebilir; kaydedilmemiş değişikliklerin korunacağı varsayılmamalıdır.
## Yeni araç ekleme
- Dosya adlarını kısa, açıklayıcı ve tutarlı seçin. Örneğin bilgisayar işlemleri için `PC_`, ağ işlemleri için `WiFi_` ön eki kullanılabilir.
- `.bat` dosyasını kolay başlatıcı, `.ps1` dosyasını ise daha kapsamlı PowerShell işlemlerini tutmak için kullanabilirsiniz.
- Her yeni aracı bu tablodaki biçimde; dosya adı, ne yaptığı ve gerekli izinler/kullanım notlarıyla açıklayın.
- Betiklerin hata durumunda kullanıcıya açık bir mesaj vermesini sağlayın.
## İyileştirme önerileri
- `PC_Kapat.bat` dosyasına, hazırda bekletme betiğindeki gibi başarısızlık mesajı eklenebilir.
- `WiFi-Onar.ps1` hata mesajı gösteriyor; hata durumunda otomasyonların da anlayabilmesi için başarısız çıkış kodu döndürmesi sağlanabilir.
- Wi-Fi betiğinin farklı Windows sürümleri ve ağ bağdaştırıcısı sürücülerindeki davranışı kontrol edilebilir.
- Yeni dosyalar eklendikçe README'deki araç listesi güncel tutulabilir; gerekirse değişiklikler için kısa sürüm notları eklenebilir.
