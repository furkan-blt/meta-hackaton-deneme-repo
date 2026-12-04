# YTU Startup House & Meta Student Hackathon: araştırma ve ön hazırlık

Hazırlanma: 1 Aralık 2026 (Salı). Etkinlik: 4-6 Aralık 2026 (Cuma-Pazar).

Etiketler: **[Resmi]** organizatörün veya Meta'nın kendi sayfası/belgesi · **[Emsal]** aynı programın önceki hackathon'u, bu etkinlik için bağlayıcı değil · **[Çıkarım]** benim yorumum.

## 0. Kural kitapçığı (3 Aralık, resmi)

Bu bölüm aşağıdaki tahminlerin önüne geçer.

| Konu | Kural |
|---|---|
| Tema | "Learn it. Build it. Ship it." 48 saatte çalışan bir AI ürünü |
| Alt temalar | Education & Learning · Health & Wellbeing · Economy & Productivity · Martech & AI |
| Ölçek | 50 öğrenci takımı |
| Yer | YTU Startup House, A1 Blok, 1. kat |
| Ana model | **Muse Glimmer** ağırlıklı kullanılmalı; başka araç ve modeller de serbest |
| Görseller | Konsept görselleri ve mockup'lar **Muse Image** ile yapılmalı |
| Teknik belge | Etkinlik günü verilecek |
| Alanda kalma | 48 saat kesintisiz; alandan ve takım masasından ayrılmak yasak, konaklama yok |
| Takım | Etkinlik başladıktan sonra üye değişikliği yok |
| Getirilecekler | Kendi laptop ve şarj aletleri |
| Teslim (Pazar 13.00) | Public GitHub reposu · 8-15 slaytlık sunum · mockup'lı kısa konsept bölümü |
| Sunum | Takımdan **tek kişi** sunar · 5 dk sunum + 5 dk jüri soru-cevap · Türkçe veya İngilizce |

**Akış**

- **Cuma 4 Aralık:** 17.30 kayıt · 18.00 açılış · 18.30 teknik brifing · **19.00 başlangıç**
- **Cumartesi 5 Aralık:** 11.00-12.00 1. kontrol · **14.30-17.30 mentorluk (tek oturum)** · 20.00-21.00 2. kontrol
- **Pazar 6 Aralık:** 10.00-13.00 son kontrol · **13.00 teslim** · 13.00-14.00 prova · 14.00-17.00 sunumlar · 17.30 ödül

**Hâlâ yazmayanlar:** değerlendirme kriterleri ve ağırlıkları, jüri isimleri, önceden yazılmış kod kuralı.

### Muse Glimmer'ı nasıl çalıştırırsınız

| Yol | Durum |
|---|---|
| **OpenRouter API** | `meta/muse-glimmer-30b`, 131K bağlam; yaklaşık 0,25 $ giriş / 1,10 $ çıkış (1M token). OpenAI uyumlu. **En kolay yol.** |
| Yerelde (llama.cpp / Ollama) | En küçük dosya 16,8 GB; Meta 24 GB bellek öneriyor. **16 GB'lık bir Mac'te yetmez.** |
| Etkinliğin teknik belgesi | Organizatör erişim verebilir, Cuma'ya kadar belli değil |

- Glimmer akıl yürütmesi kapatılamıyor ve `max_tokens`'tan yiyor. Cevap kesilirse `max_tokens` değerini artırın.
- Görsel girdi destekliyor. Ses girdisi yok.
- **Muse Image** yalnızca Meta Model API'de var: `muse-image-1.0`, görsel başına 0,01 $. Türkiye'den erişim hâlâ doğrulanmadı, bugün deneyin.

Kaynaklar: Rulebook PDF, [Muse Glimmer belgeleri](https://dev.meta.ai/docs/muse-glimmer), [OpenRouter model listesi](https://openrouter.ai/api/v1/models).

## 1. Kesin bilinenler

| Konu | Bilgi | Kaynak |
|---|---|---|
| Çatı program | AI Builders Türkiye; serinin ikinci hackathon'u | [1], [5] |
| Slogan | "Learn. Build. Pitch." | [1] |
| Tarih | 4-6 Aralık 2026 | [1], [2], [3] |
| Süre / çıktı | 48 saatte fikri "çalışan ürüne" dönüştürmek | [2] |
| Yer | YTU Startup House, Yıldız Teknopark, YTÜ Davutpaşa Kampüsü, yüz yüze | [2] |
| Takım | 3-4 kişi, multidisipliner | [2] |
| Katılımcı | 18-26 yaş, ön lisans/lisans öğrencisi, her bölüm | [1] |
| Takım başvurusu | Son tarih 15 Kasım 2026; form bugün kapalı görünüyor | [1], [2] |
| 1. / 2. / 3. ödül | 3.000 $ / 2.000 $ / 1.000 $ | [1], [2] |
| Ek ödül | İlk üçe sertifika ve Ön Kuluçka Programı'na kabul | [1] |
| İletişim | info@ytustartuphouse.com.tr | [1] |

Eğitim modülleri [1]: AI Essentials (27 Ekim), Founders Advantages (30 Ekim), Create and Communicate (3 Kasım), Build the Future (5 Kasım). Ayrıca bir **teknik eğitim programı** var: ayrıntıları onaylanan adaylara ayrıca gönderilecekti. Geldiyse bu belgeden daha önemli.

## 2. Bulunamayanlar

Okuduğum kaynaklarda Student Hackathon için şunlar **yok**:

- Tema veya problem listesi
- Değerlendirme kriterleri ve ağırlıkları
- Jüri ve mentor isimleri
- Zorunlu Meta araçları, diğer modellerin serbest olup olmadığı, API kredisi
- Saatlik program, gece kalma kuralı, kabul edilen takım sayısı
- Önceden yazılmış kod kuralı, teslim biçimi, pitch süresi

Aşağıdaki tahminlerin yerini kabul e-postası veya kural kitabı alır.

## 3. En iyi ipucu: önceki hackathon (Founders Create, 22-23 Ağustos 2026)

Kaynak: organizatörün herkese açık etkinlik raporu [5] ve program sayfası [4].

**Ölçek [Emsal]:** 111 başvuru, 28 seçilen takım, 86 katılımcı, final sunumu yapan 24 takım.

**Kriterler [Emsal]:** AI ve Meta araçlarının entegrasyonu · marka ve kimlik · iletişim ve sosyal medya · pazara giriş stratejisi · startup potansiyeli ve pitch. Ağırlıklar yayımlanmamış. Program sayfası asıl puanlananın süre işlerken AI ile ne kadar iyi üretildiği olduğunu söylüyor.

**Zorunlu araçlar [Emsal]:** Meta AI (isim, konumlandırma, metin, pazar araştırması), Meta AI Imagine (logo, görseller), Instagram Reels AI (iki video).

**Akış [Emsal]:**

- Açılış, hemen ardından çalışma; ilk gün 1. kontrol noktası (konsept) ve birebir mentorluk
- Ertesi gün öğlene doğru 2. kontrol noktası, 14.30'da kesin teslim
- **5 dk pitch + 5 dk jüri soru-cevap**, Türkçe veya İngilizce
- Alanda kesintisiz bulunma zorunluydu

**Jüri [Emsal]:** Meta kamu politikası (Naz Değirmenci), YTU Startup House girişimcilik başkanı (Büşra Kamış), YTÜ akademisyeni (Hayat Ayar Şentürk), Karaca strateji/iş geliştirme (Buğra Turhan), THY ürün yöneticisi (İzzet Sancaklı), marka/patent avukatı (Şevval Şen Çolak). Son ikisi **aynı zamanda mentordu**.

**Kazananlar [Emsal]:**

| Derece | Proje | Ne yapıyor |
|---|---|---|
| 1 | Synclens | İşitme kaybı olan çalışanlar için gerçek zamanlı konuşma takibi; B2B SaaS + donanım |
| 2 | StuMap | Liseliler için AI ile kariyer keşfi |
| 3 | Memento | E-posta/bildirimleri eyleme çeviren Llama tabanlı asistan |
| Ön kuluçka | Dresskit | Renk analiziyle kişisel kombin |
| Ön kuluçka | kervansar.ai | Zanaatkâr-proje eşleştirme, Llama tabanlı |

**Okumam [Çıkarım]:**

1. Beş projenin hepsinde tek cümlede anlatılan, belirli bir kullanıcı var.
2. Synclens kendini tıbbi cihaz değil kurumsal erişilebilirlik ürünü olarak konumladı. Kimin ödeyeceğini netleştirmek önemli görünüyor.
3. O jüri ağırlıkla iş, ürün, hukuk ve politika kökenliydi. Benzer bir jüri gelirse model mimarisi değil canlı demo ve iş değeri ikna eder.
4. Meta aracı ürünün merkezinde olmalı: çıkarılınca ürün çalışmamalı.
5. Mentorla konuşmak jüriyle konuşmak olabilir. Veri gizliliği ve fikri mülkiyet sorusuna hazır olun.

**Fark:** Founders Create marka odaklıydı. Student Hackathon "çalışan ürün" istiyor ve basında "gerçek ticari problemler" vurgusuyla anıldı [7]. Çalışan demonun ağırlığı daha yüksek olabilir **[Çıkarım]**.

**2025 Llama Hackathon [Emsal]:** 24-26 Ekim 2025, 48 saat, 2-4 kişilik takımlar, 2.500/1.500/1.000 $, Meta'nın açık Llama modelleri [8], [9]. Kazananlarını ve kriterlerini bulamadım.

## 4. Meta teknoloji haritası

Basının saydığı müfredat: Llama, AI Studio, SAM, NLLB, Code Llama, Advantage+, WhatsApp Business ve Instagram AI entegrasyonları [7]. Resmi sayfa yalnızca "Meta's AI model families" ve "AI at Meta product suite" diyor [1].

Meta'nın güncel geliştirici ürünü ise Muse ailesi ve Model API [10]:

| İhtiyaç | Model | Fiyat |
|---|---|---|
| Ana model (metin, görsel, video, ses, PDF girdisi) | `muse-spark-1.3` | 1,25 $ giriş / 4,25 $ çıkış, 1M token |
| Ucuz ve yüksek hacim | `muse-ember-1.0` | 0,10 $ / 0,50 $ (200K girdi tokenına kadar) |
| Görsel üretimi | `muse-image-1.0` | 0,01 $ / görsel |
| Konuşmadan metne (konuşmacı ayrımı, gerçek zamanlı) | `muse-voice-transcribe-1.0` | 0,18 $ / saat |
| Nesne bulma ve maskeleme | `sam-3.1` | 2,50 $ / 1.000 görsel |
| Yerelde çalışan model | Muse Glimmer 30B, Apache 2.0 | Yaklaşık 4-bit dosya 16,8 GB |

Bilinmesi gerekenler [10], [11], [12]:

- Uç nokta `https://api.meta.ai/v1`; OpenAI ve Anthropic SDK'larıyla uyumlu.
- Araç çağırma ve JSON şemalı çıktı var. `tool_choice` yalnızca `"auto"` kabul ediyor.
- Muse Voice Transcribe metinden sese çevirmiyor.
- `-contributor` modelleri çok ucuz ama içeriğiniz gelecekteki modellerin eğitiminde kullanılabiliyor. Gerçek kullanıcı verisi göndermeyin.
- Llama, Model API kataloğunda yok; indirilip çalıştırılıyor veya başka sağlayıcıdan kullanılıyor.
- Ücretsiz kredi bilgisi bulamadım; faturalama kart istiyor.

### En büyük teknik risk: Türkiye'den erişim

Türkiye, Meta'nın kısıtlı bölgeler listesinde **yok** [12]. Ama Meta etkin ülke listesi yayımlamıyor ve API'nin her ülkede açık olmadığını yazıyor. Türkiye'de çalıştığını doğrulayamadım. **Bugün hesap açıp deneyin.** Anahtarı kendiniz terminale girin:

```bash
curl https://api.meta.ai/v1/models -H "Authorization: Bearer $MODEL_API_KEY"
```

Model listesi dönerse erişim var. Dönmezse yedek sıra: organizatörün verdiği erişim, Llama sunan bir sağlayıcı, donanım yeterse yerel Muse Glimmer.

Üçüncü taraf modeller ve kodlama asistanları serbest mi bilinmiyor; kullanmadan önce sorun.

## 5. Kaynaklar arası çelişkiler

| Konu | Çelişki | Değerlendirme |
|---|---|---|
| Hackathon tarihi | Temmuz-Ağustos kaynakları 13-15 Kasım; Eylül sonrası resmi sayfalar 4-6 Aralık | 4-6 Aralık geçerli |
| Eğitim başlangıcı | Blog 23 Ekim, program sayfası 27 Ekim | Modül tablosu 27 Ekim'i destekliyor |
| Founders Create eğitimi | Haber 20+ saat, rapor 4+ saat | Kesinleşmedi |
| Kimler başvurabilir | Program sayfası "AI 101 participants"; Teknopark duyurusu zaten iyi olanlara da sesleniyor | Kabulünüzü e-postayla teyit edin |

## 6. Organizatöre sorulacaklar

1. Takımımızın kabulü onaylandı mı, kayıt saati ve getirilecek belgeler neler?
2. Tema veya problem listesi önceden açıklanacak mı?
3. Değerlendirme matrisi ve ağırlıklar paylaşılacak mı?
4. Hangi Meta araçları zorunlu? Diğer modeller, kodlama asistanları ve hazır şablonlar serbest mi?
5. API anahtarı veya kredi verilecek mi?
6. Önceden kod yazılabilir mi, hazır repo kullanılabilir mi?
7. Teslim ne: repo, canlı bağlantı, video, sunum? Pitch kaç dakika?
8. Gece alanda kalma zorunlu mu?

## 7. Cuma'ya kadar plan

**Salı (bugün)**
- Kabul e-postasını, kural kitabını ve teknik eğitim notlarını bulun; eksikleri organizatöre sorun.
- Meta Model API erişimini deneyin.
- Rolleri dağıtın: geliştirme, AI/veri, tasarım/demo, iş/pitch.

**Çarşamba**
- Modül kayıtlarını izleyin; öncelik 1 ve 4.
- Seçtiğiniz modelle üç küçük deneme: JSON çıktı, araç çağırma, görsel veya ses girdisi.
- 8-10 fikir çıkarın, aşağıdaki puanlamayla 2'ye indirin.

**Perşembe**
- İki fikir için üçer potansiyel kullanıcıyla konuşun.
- Boş bir uygulamayı uçtan uca yayına alma provası yapın (kural izin vermiyorsa şablonu etkinliğe taşımayın).
- 5 dakikalık pitch iskeleti ve soru-cevap provası.

### Fikir puanlama (1-5) [Çıkarım]

| Soru | Çarpan |
|---|---|
| 48 saatte canlı demo çalışır mı? | x3 |
| Meta modeli çıkarılınca ürün çöker mi? | x3 |
| Kullanıcı ve ödeyen tek cümlede belli mi? | x2 |
| Meta kanalı (WhatsApp/Instagram) doğal dağıtım mı? | x1 |
| Gizlilik/hukuk sorusuna cevabımız var mı? | x1 |

### 48 saat taslağı [Çıkarım]

- 0-4: problem, tek kullanıcı, tek demo senaryosu
- 4-16: uçtan uca en ince sürüm, yayında
- 16-30: kalite, gerçek verili test, mentor geri bildirimi
- 30-40: yalnızca demo yolundaki hatalar; yeni özellik yok
- 40-48: yedek demo videosu, pitch, en az üç prova

### Pitch iskeleti (5 dk varsayımı)

Problem ve kişi (40 sn) → canlı demo (2 dk) → Meta modeli neyi mümkün kıldı (40 sn) → pazar, ödeyen, ilk kanal (60 sn) → takım ve sonraki adım (40 sn)

## Kaynaklar

1. [Resmi program sayfası](https://ytustartuphouse.notion.site/meta-student-hackathon)
2. [Yıldız Teknopark takım başvurusu duyurusu](https://www.yildizteknopark.com.tr/duyurular/student-hackathon-takim-basvurulari-acildi.html)
3. [YTU Startup House blog duyurusu](https://ytustartuphouse.com.tr/en/blog/free-ai-training-for-undergraduates-ytu-startup-house-and-meta-open-applications-for-the-student-hackathon-training-series)
4. [Founders Create program sayfası](https://ytustartuphouse.notion.site/ytu-startup-house-meta-founders-create)
5. [Founders Create etkinlik raporu](https://docs.google.com/document/d/1yBrp8IOjtzZINn-ofXNIoYkoFDtB6-2z)
6. [Founders Create sonuç haberi](https://www.yildizteknopark.com.tr/haberler/meta-ve-ytu-startup-houseun-founders-create-hackathonunda-oduller-sahiplerini-buldu.html)
7. [TeknoTalk: AI Builders Türkiye](https://www.teknotalk.com/meta-ve-yildiz-teknik-universitesi-ai-builders-turkiyeyi-hayata-geciriyor-207816/)
8. [2025 Llama Hackathon duyurusu](https://www.yildizteknopark.com.tr/haberler/meta-ve-ytuden-ogrenciler-icin-yapay-zeka-hackathonu.html)
9. [2025 Llama Hackathon başlangıç haberi](https://www.yildizteknopark.com.tr/haberler/meta-ve-ytu-tarafindan-duzenlenen-yapay-zeka-hackathonu-basladi.html)
10. [Meta Model API: modeller](https://dev.meta.ai/docs/models) ve [fiyatlar](https://dev.meta.ai/docs/pricing-rate-limits)
11. [Muse Glimmer](https://dev.meta.ai/docs/muse-glimmer) ve [Llama](https://dev.meta.ai/llama)
12. [Coğrafi kullanım politikası](https://dev.meta.ai/legal/geographic-use-policy)

Okunamayanlar: 2025 Llama Hackathon Notion sayfası, DHA haberi, YTÜ'nün sonuç haberi, Kariyer Pusulan. Instagram ve LinkedIn gönderilerine bakılmadı.
