# Personal Document Wallet Store Açıklaması Taslağı

## Uygulama Adı

Personal Document Wallet

## Alt Başlık

Belgeleri ve yenileme tarihlerini takip edin

## Kısa Açıklama

Pasaport, vize, sigorta, garanti, abonelik, fatura ve kişisel kayıtlarınızı gizlilik odaklı bir belge cüzdanında takip edin.

## Tam Açıklama

Personal Document Wallet, önemli belge tarihlerini son ana kalmadan görünür tutmanıza yardımcı olur. Pasaport, vize, sigorta poliçesi, garanti belgesi, abonelik evrakı, fatura, sözleşme ve diğer kişisel kayıtları sade bir native iOS deneyimiyle takip etmek için planlanır.

Uygulama; hangi belgenin geçerli olduğunu, hangisinin yakında süresinin dolacağını ve hangisinin dikkat istediğini hızlıca görmek isteyen kullanıcılar için tasarlanır. Belge detayları ekleyebilir, son geçerlilik tarihlerini inceleyebilir, kayıtları kategoriye göre gruplayabilir, belge listesinde arama yapabilir ve hatırlatma tercihlerini önizleyebilirsiniz.

İlk iOS fazı local-first ve mock servislerle çalışır. Native uygulama deneyimi geliştirilirken mock giriş, mock abonelik durumu ve offline demo veri kullanılır. Gelecek fazlarda güvenli hesap desteği, PHP backend senkronizasyonu, gelişmiş yedekleme seçenekleri ve ayrı native Android geliştirmesi planlanır.

Free ve Pro üyelik seçenekleri planlanır. Mevcut sürüm mock upgrade davranışı kullanır ve gerçek ödeme işlemez.

## Temel Faydalar

- Önemli belge son geçerlilik tarihlerini takip edin.
- Yaklaşan ve süresi geçmiş kayıtları inceleyin.
- Belgeleri kategoriye göre düzenleyin.
- Belge adı, kategori, not ve açıklama üzerinden arama yapın.
- Güvenli not ve hatırlatma akışlarını önizleyin.
- Gerçek ödeme eklenmeden önce Free ve Pro özellik yönünü görün.
- İlk native iOS fazında local demo veriyle çalışın.

## Kullanım Senaryoları

- Pasaport ve vize gibi seyahat belgelerini takip etme.
- Sigorta yenileme planlama.
- Garanti belgesi ve fatura takibi.
- Abonelik sözleşmesi kontrolü.
- Kişisel kayıt hatırlatmaları.

## Gizlilik Konumlandırması

Uygulama bu fazda gizlilik odaklı ve local-first olarak anlatılmalıdır. Şifreli cloud sync, güvenli bulut yedekleme, gerçek ödeme veya gerçek hesap altyapısı gibi iddialar, ilgili özellikler uygulanıp gözden geçirilmeden kullanılmamalıdır.

## Review Notları Taslağı

Bu build mock login ve mock subscription davranışı kullanır. Gerçek ödeme alınmaz. Mevcut iOS fazı için production backend gerekmez.

Demo giriş:

- E-posta: demo@example.com
- Şifre: password123

Mock login akışında geçerli e-posta formatı ve en az 6 karakterli herhangi bir şifre kullanılabilir.

## Anahtar Kelime Fikirleri

belge, pasaport, vize, sigorta, garanti, abonelik, fatura, sözleşme, hatırlatma, yenileme, cüzdan, kişisel kayıt

## Uyum Notları

- Sertifikalı kimlik saklama iddiası kullanılmamalı.
- Uygulanmadan önce şifreli cloud sync iddiası kullanılmamalı.
- StoreKit entegrasyonu yapılmadan gerçek satın alma varmış gibi anlatılmamalı.
- Backend fazı başlamadan production PHP backend varmış gibi ifade edilmemeli.
- Encryption ve storage kararları tamamlanmadan güvenli not dili temkinli tutulmalı.
