# Document Wallet

Proje adı: Document Wallet

Repository slug: personal-document-wallet

Document Wallet; pasaport, vize, sigorta, garanti belgesi, abonelik sözleşmesi, fatura ve kontrat gibi kişisel belgelerin son geçerlilik tarihlerini, açıklamalarını, güvenli notlarını ve hatırlatmalarını takip etmek için geliştirilen native iOS uygulamasıdır.

Bu proje şu anda mock giriş kullanır ve gerçek backend gerektirmez.

## Mevcut iOS Kapsamı

- Üç sayfalı görselli onboarding akışı.
- Mock login, register ve forgot password ekranları.
- Belge istatistikleri, plan rozeti, yaklaşan belge önizlemeleri ve hızlı aksiyonlar içeren Dashboard.
- Belge ekleme formu.
- Belge listesi ve belge detay ekranları.
- Expiring soon, categories ve search ekranları.
- Free / Pro kilit davranışı olan secure notes ekranı.
- Mock upgrade davranışı olan subscription ekranı.
- Güvenlik ve bildirim ayarları placeholder ekranları.
- Açık, kullanıma teşvik eden görsel stil, tekrar kullanılabilir app logosu ve animasyonlu splash screen.

## Demo Giriş Bilgisi

- E-posta: demo@example.com
- Şifre: password123

Mock login akışında geçerli e-posta formatı ve en az 6 karakterli herhangi bir şifre kullanılabilir.

## Mock Servisler

- `MockAuthService`
- `MockUserSession`
- `MockSubscriptionService`
- `MockDocumentRepository`

Demo kullanıcı `Demo User`, e-posta `demo@example.com`, varsayılan plan ise Free olarak planlanır.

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

```sh
xcodebuild -project PersonalDocumentWallet.xcodeproj -scheme PersonalDocumentWallet -configuration Debug -destination 'generic/platform=iOS Simulator' -derivedDataPath /private/tmp/personal-document-wallet-derived CODE_SIGNING_ALLOWED=NO build
```

## Ekran Görüntüleri

![Ana ekran](docs/screenshots/dashboard.png)

![Belge detay](docs/screenshots/document-detail.png)

## Kalan Ekran Görüntüsü Placeholder Yolları

- docs/screenshots/onboarding.png
- docs/screenshots/login.png
- docs/screenshots/register.png
- docs/screenshots/add-document.png
- docs/screenshots/document-list.png
- docs/screenshots/expiring-soon.png
- docs/screenshots/secure-notes.png
- docs/screenshots/subscription.png
- docs/screenshots/security-settings.png
- docs/screenshots/notification-settings.png

## Future TODO

- StoreKit subscription entegrasyonu.
- Gerçek hesap ve sync servisi.
- Native Android app.
- Production screenshot ve App Store assetleri.

## Linkler

- LinkedIn: https://www.linkedin.com/in/mmucahityilmazz/
