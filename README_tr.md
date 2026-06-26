# Personal Document Wallet

Proje adı: Personal Document Wallet

Repository slug: personal-document-wallet

Personal Document Wallet; pasaport, vize, sigorta, garanti belgesi, abonelik sözleşmesi, fatura ve kontrat gibi kişisel belgelerin son geçerlilik tarihlerini, açıklamalarını, güvenli notlarını ve hatırlatmalarını takip etmek için geliştirilen native iOS odaklı mobil uygulamadır.

Bu proje şu anda mock giriş kullanır ve gerçek backend gerektirmez.

## Ürün Fazları

- Faz 1: Swift, SwiftUI, Xcode, iOS 17+, MVVM, mock auth, mock subscription ve local demo veri ile native iOS uygulama.
- Faz 2: Ayrı geliştirilecek native Android uygulama.
- Faz 3: Auth, profil, abonelik durumu, belge senkronizasyonu, güvenli notlar, hatırlatma tercihleri ve cihaz kaydı için PHP backend.

## Mevcut iOS Kapsamı

Uygulama local-first çalışan bir SwiftUI uygulaması olarak ilerliyor. Mevcut uygulama temelinde şu alanlar bulunur:

- Onboarding, login, register ve forgot password mock akışları.
- Belge istatistikleri, Free / Pro rozeti, yaklaşan belgeler ve upgrade yönlendirmeleri içeren Dashboard.
- Validasyon planı ve dosya eki placeholder alanı olan belge ekleme formu.
- Belge listesi ve belge detay ekranları.
- Süresi geçmiş ve yaklaşan belgeleri gösteren Expiring Soon ekranı.
- Kategori özeti ve belge arama ekranları.
- Free / Pro kilit davranışı olan Secure Notes ekranı.
- Mock upgrade davranışı olan Subscription / paywall ekranı.
- Güvenlik ve bildirim ayarları placeholder ekranları.

## Demo Giriş Bilgisi

- E-posta: demo@example.com
- Şifre: password123

Mock login akışında geçerli e-posta formatı ve en az 6 karakterli herhangi bir şifre kullanılabilir.

## Mock Servisler

İlk faz üretim servisi olmadan çalışır:

- `MockAuthService` login, register ve forgot password davranışını yönetir.
- `MockUserSession` local demo oturum durumunu tutar.
- `MockSubscriptionService` Free / Pro durumunu ve mock upgrade akışını yönetir.
- `MockDocumentRepository` local demo belgeleri sağlar.

Demo kullanıcı `Demo User`, e-posta `demo@example.com`, varsayılan plan ise Free olarak planlanır.

## Local-First / Gizlilik Notu

İlk faz local-first ve mock servislerle çalışacak şekilde planlanır. Belge kayıtları, demo kullanıcı durumu ve üyelik durumu gelecekteki PHP API fazına kadar yerel/demo veriyle yönetilecektir.

Güvenli notlar ve dosya ekleri bu fazda dikkatli konumlandırılır. Şifreli senkronizasyon veya güvenli dosya kasası iddiası, bu özellikler açıkça tasarlanıp uygulanmadan yapılmayacaktır.

## Gelecek Backend Planı

Gelecek backend planı `docs/backend-plan.md` içinde tutulur. Bu doküman PHP API modüllerini, mock servislerden gerçek servislere geçişi, veritabanı tablo adaylarını, token/session yaklaşımını ve API güvenlik notlarını backend kodu oluşturmadan açıklar.

Planlanan gelecek API alanları:

- Auth API
- User profile API
- Subscription status API
- Document sync API
- Secure notes API
- Reminder preferences API
- Device registration API

## Gereksinimler

- macOS
- iOS Simulator destekli Xcode
- iOS 17+ hedefi

Bu proje React Native, Expo veya web tabanlı hibrit yapı kullanmaz.

## Xcode İle Çalıştırma

1. `PersonalDocumentWallet.xcodeproj` dosyasını Xcode ile açın.
2. `PersonalDocumentWallet` scheme'ini seçin.
3. Bir iOS Simulator seçin.
4. Uygulamayı çalıştırın.

## Build Kontrolü

Terminalden build kontrolü şu komutla yapılabilir:

```sh
xcodebuild -project PersonalDocumentWallet.xcodeproj -scheme PersonalDocumentWallet -configuration Debug -destination 'generic/platform=iOS Simulator' -derivedDataPath /private/tmp/personal-document-wallet-derived CODE_SIGNING_ALLOWED=NO build
```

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
- docs/screenshots/notification-settings.png

Gerçek ekran görüntüleri native iOS ekranları simulator üzerinde görsel olarak kontrol edildikten sonra alınacaktır.

## Dokümantasyon

- `README.md`: İngilizce proje dokümantasyonu.
- `docs/backend-plan.md`: Gelecek PHP backend planı.
- `docs/screenshots/README.md`: Ekran görüntüsü placeholder listesi.
- `docs/store-listing/app-description-en.md`: İngilizce store açıklaması taslağı.
- `docs/store-listing/app-description-tr.md`: Türkçe store açıklaması taslağı.
- `docs/store-listing/app-store-assets.md`: Store screenshot, ikon, launch ve mağaza iddiası kontrol planı.
- `steps/`: Adım adım geliştirme notları.

## Docker Desteği

Docker native iOS build akışında kullanılmayacak. Gelecekte PHP backend fazında local API, veritabanı, queue ve mail testleri için anlamlı olacaktır.

## Linkler

- LinkedIn: https://www.linkedin.com/in/mmucahityilmazz/
