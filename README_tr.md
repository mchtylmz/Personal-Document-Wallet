# Personal Document Wallet

Proje adı: Personal Document Wallet

Repository slug: personal-document-wallet

## Proje Özeti

Personal Document Wallet; pasaport, vize, sigorta, garanti belgesi, abonelik sözleşmesi, fatura ve kontrat gibi kişisel belgelerin son geçerlilik tarihlerini, açıklamalarını, güvenli notlarını ve hatırlatmalarını takip etmek için planlanan native mobil uygulamadır.

## Ürün Fazları

- Faz 1: Swift, SwiftUI, Xcode, iOS 17+, mock auth, mock subscription ve local demo veri ile native iOS uygulama.
- Faz 2: Ayrı geliştirilecek native Android uygulama.
- Faz 3: Auth, profil, abonelik durumu, belge senkronizasyonu, güvenli notlar, hatırlatma tercihleri ve cihaz kaydı için PHP backend.

Bu proje şu anda mock giriş kullanır ve gerçek backend gerektirmez.

## Demo Giriş Bilgisi

- E-posta: demo@example.com
- Şifre: password123

## Local-First / Gizlilik Notu

İlk faz local-first ve mock servislerle çalışacak şekilde planlanır. Belge kayıtları, demo kullanıcı durumu ve üyelik durumu gelecekteki PHP API fazına kadar yerel/demo veriyle yönetilecektir.

## Xcode İle Çalıştırma

`PersonalDocumentWallet.xcodeproj` dosyasını Xcode ile açın, bir iOS Simulator seçin ve uygulamayı `PersonalDocumentWallet` scheme'i üzerinden çalıştırın.

## iOS Simulator

Native iOS geliştirme için macOS, Xcode ve iOS Simulator gerekir. Xcode ve iOS Simulator macOS gerektirdiği için Docker iOS tarafında gerçekçi bir build ortamı değildir.

## Ekran Görüntüsü Placeholder Yolları

- docs/screenshots/onboarding.png
- docs/screenshots/login.png
- docs/screenshots/register.png
- docs/screenshots/dashboard.png
- docs/screenshots/add-document.png
- docs/screenshots/document-list.png
- docs/screenshots/document-detail.png
- docs/screenshots/expiring-soon.png
- docs/screenshots/secure-notes.png
- docs/screenshots/subscription.png
- docs/screenshots/security-settings.png

## Docker Desteği

Docker native iOS build akışında kullanılmayacak. Gelecekte PHP backend fazında local API, veritabanı, queue ve mail testleri için anlamlı olacaktır.

## Linkler

- LinkedIn: https://www.linkedin.com/in/mmucahityilmazz/
