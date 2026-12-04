# Backend / AI iş kolu: araştırma notu

Hazırlanma: 3 Aralık 2026. Tartışma için başlangıç noktası; kararlar takımındır.

Etiketler: **[Belge]** resmi dokümandan · **[Ölçüm]** bugün API'den çektiğim veri · **[Öneri]** benim yorumum · **[Denenmedi]** kod örnekleri çalıştırılmadı.

## 1. Büyük resim

Bir hackathon AI ürününün backend'i genelde şu kadar basittir:

```
Kullanıcı (tarayıcı)
   │  form / yükleme
   ▼
Frontend ──► Backend API ucu (bizim sunucumuz)
                 │  API anahtarı burada saklanır
                 ├──► Muse Glimmer (OpenRouter)  → metin / JSON cevap
                 ├──► Muse Image (Meta Model API) → mockup, görsel
                 └──► (gerekirse) veritabanı: kayıtlar, geçmiş
```

**[Öneri]** Backend'in görevi üç şey: anahtarları gizlemek, modele doğru istemi göndermek, cevabı frontend'in kullanacağı düzenli bir yapıya (JSON) çevirmek. 48 saatte bundan fazlası çoğu zaman gereksiz.

## 2. Modellere erişim

### Muse Glimmer (zorunlu ana model)

| Yol | Durum |
|---|---|
| **OpenRouter** `meta/muse-glimmer-30b` | **[Ölçüm]** 4 sağlayıcı: ModelRun, DeepInfra, 2× Together. Son 24 saatte %99-100 erişilebilir. |
| Yerelde (Ollama / llama.cpp) | **[Belge]** En küçük dosya 16,8 GB, 24 GB bellek öneriliyor. 16 GB'lık Mac'lerde yetmez. |
| Organizatörün vereceği erişim | Cuma brifinginde belli olacak. |

**[Ölçüm] OpenRouter'daki sağlayıcılar**

| Sağlayıcı | Giriş / Çıkış ($ / 1M token) | En uzun cevap | JSON şeması (`response_format`) |
|---|---|---|---|
| ModelRun | 0,25 / 1,10 | 117.964 | Hayır |
| DeepInfra | 0,30 / 1,20 | 16.384 | Evet |
| Together | 0,35 / 1,50 | 117.964 | Evet |

Hepsi araç çağırma (tools), akıl yürütme ayarı ve **görsel girdi** destekliyor. Ses girdisi yok.

**[Öneri] Maliyet:** 48 saatte 2.000 istek, her biri 2K giriş + 4K çıkış (akıl yürütme dahil) olursa yaklaşık 10 $. Birkaç dolarlık krediyle başlayın.

### Muse Image (mockup'lar için istenen model)

- **[Belge]** Yalnızca Meta Model API: `https://api.meta.ai/v1`, model `muse-image-1.0`, görsel başına **0,01 $**.
- OpenAI SDK ile çalışıyor: `client.images.generate(...)` ve düzenleme için `client.images.edit(...)`.
- Parametreler: `n` 1-10, `size` (en-boy oranı, ör. `"1792x1024"`), `response_format` (`b64_json` veya `url`), `output_format` (`webp`/`png`/`jpeg`).
- `reasoning_strength: "low"` daha hızlı ve aynı fiyat.
- **Bilinmeyenler:** Görsellerdeki yazıların okunaklı olup olmadığı (UI mockup'ı için önemli), Türkiye'den erişim, hız sınırları.

## 3. Glimmer'ı tanıyalım: davranışı ve tuzakları

1. **Akıl yürütme hep açık.** **[Belge]** Model cevaptan önce "binlerce token" düşünüyor. Gecikme ve maliyetin asıl kaynağı bu. OpenRouter'da `reasoning: { effort: "low" }` ile kısılabilir. Tamamen kapanıp kapanmadığı belirsiz.
2. **`max_tokens` düşük olursa cevap boş gelir.** **[Belge]** Akıl yürütme `max_tokens`'tan yer. Limit dolarsa `finish_reason: "length"` ve boş içerik döner. Limiti 4.000-8.000 civarında tutun.
3. **JSON çıktı.** `response_format` ile JSON şeması verin ve `provider: { require_parameters: true }` ekleyin. Böylece istek yalnızca bunu destekleyen DeepInfra veya Together'a gider.
4. **Araç çağırma:** **[Belge]** Glimmer her turda tek araç çağırıyor, paralel çağrı yok. Çok adımlı ajan akışları yavaş olur.
5. **Örnekleme:** **[Belge]** Önerilen `temperature 1.0`, `top_p 0.95`. Sıfır sıcaklıkta (greedy) çalıştırmayın.
6. **Türkçe:** Belgelerde Türkçe desteği **yazmıyor**. Bugün Türkçe istemlerle mutlaka deneyin.
7. **Sistem istemi:** **[Belge]** Net rol, çıktı biçimi ve uzunluk kısıtı en başta. Modelin iç işleyişine dair talimat vermeyin.

## 4. AI özelliği için kalıplar (basitten karmaşığa)

| Kalıp | Ne zaman | 48 saatte riski |
|---|---|---|
| **Tek çağrı + JSON** | Girdiyi analiz et, öneri üret, sınıflandır | Düşük. **Varsayılan seçim bu olmalı.** |
| **Görsel girdi** | Fotoğraf/ekran görüntüsünden bilgi çıkarma | Düşük-orta. Glimmer destekliyor. |
| **Zincir (2-3 çağrı)** | Önce çıkar, sonra üret, sonra kontrol et | Orta. Gecikme toplanır. |
| **Araç çağırma (ajan)** | Model hesap yapsın, veri çeksin, işlem yapsın | Orta-yüksek. Tek araç/tur sınırı var. |
| **RAG (belge arama)** | Ürün kendi belgelerinizden cevap vermeli | Yüksek. Ancak fikir gerçekten gerektiriyorsa. |

**[Öneri]** Jüri "AI neyi mümkün kıldı?" diye soracak. Tek bir güçlü çağrının iyi tasarlanmış JSON çıktısı, yarım kalmış bir ajan sisteminden iyidir.

## 5. Teknoloji yığını seçenekleri

| | A) Tümü TypeScript | B) Python backend + ayrı frontend |
|---|---|---|
| Yapı | Next.js: arayüz ve API aynı projede | FastAPI (Python) + Next.js / React |
| Yayına alma | Tek tık Vercel | İki ayrı servis |
| AI kütüphanesi | Vercel AI SDK + `@openrouter/ai-sdk-provider`, veya `openai` paketi | `openai` Python paketi |
| Artısı | Tek repo, tek dil, ajanlar bu yığını çok iyi biliyor | Python bilen takım için rahat; veri işleme kolay |
| Eksisi | Python bilenler için yeni | Render ücretsiz katmanı 15 dk boşta kalınca uyuyor, uyanması **~1 dk** (demoda risk) |

**[Belge] Vercel ücretsiz (Hobby) sınırları:** Fonksiyon başına en fazla **300 sn**. Akış (streaming) cevapları da bu sürenin içinde. Glimmer'ın 30-90 sn'lik cevapları sığar. Next.js'te route dosyasına `export const maxDuration = 120;` gibi bir satır ekleyin. AI SDK Node.js 22+ istiyor.

**[Öneri]** Takımda güçlü bir Python bilen yoksa **A**. Python'da veri işleme gerekiyorsa FastAPI'yi de Vercel'e koymak Render'dan daha az risklidir.

**Veritabanı:** **[Öneri]** Çoğu demoda gerekmez; bir JSON dosyası veya tarayıcı belleği yeter. Gerekirse Supabase ücretsiz katmanı: 2 proje, 500 MB. **[Belge]** 1 hafta kullanılmazsa durduruluyor, yani hafta sonu sorun değil.

## 6. Güvenilirlik: demo günü bozulmasın

- **Akış (streaming):** Cevabı parça parça göstermek, uzun beklemeyi daha az hissettirir.
- **Zaman aşımı ve yeniden deneme:** Her çağrıya süre sınırı koyun. Bir kez yeniden denemek yeterli.
- **Sağlayıcı yedeği:** OpenRouter bir sağlayıcı çökerse varsayılan olarak diğerine geçer. `provider.order` ile sıra verilebilir.
- **Önceden hesaplanmış demo cevapları:** Sunumdaki örnek girdilerin cevaplarını önceden üretip saklayın. Canlı çağrı yavaşlarsa onları gösterin. Ana özelliği yine de canlı çalıştırın; yedeği yalnızca acil durum için tutun.
- **Bekleme ekranı:** Glimmer düşünürken kullanıcıya ne olduğunu gösterin.

## 7. Güvenlik ve veri

- **API anahtarları yalnızca sunucuda.** Frontend koduna asla koymayın. Repo **public** olacağı için `.env` dosyası `.gitignore`'da olmalı. Teslimden önce repoda anahtar araması yapın.
- **Uç noktayı korumak:** Public demoya kötü niyetli biri çok istek atabilir. OpenRouter'da harcama limiti koyun.
- **Kişisel veri (KVKK):** Sağlık temasında özellikle önemli. Demoda gerçek kişisel veri kullanmayın. OpenRouter'da `provider.data_collection: "deny"` seçeneği var. Jüri soru-cevabı için not alın.

## 8. Kodlama ajanlarıyla backend yazmak

1. **Önce sözleşme:** Frontend ile backend'in konuşacağı API'yi (uç adı, girdi, çıktı JSON'u) birlikte yazın. Böylece iki kişi iki ajanla paralel çalışabilir.
2. **Repoda ajan kuralları dosyası** (`AGENTS.md` / `CLAUDE.md`): yığın, klasör yapısı, "anahtarları koda yazma", "şu klasöre dokunma", demo senaryosu.
3. **İstemleri ayrı dosyada tutun** (ör. `prompts/`). Hem siz hem ajan kolayca iyileştirir.
4. **Ajandan önce plan, sonra küçük adım isteyin.** Her adımı demo yolunda deneyip commit'leyin.

## 9. Başlangıç kodu [Denenmedi]

TypeScript (Next.js API route, `openai` paketiyle):

```ts
import OpenAI from "openai";

export const maxDuration = 120; // Vercel'de saniye

const client = new OpenAI({
  baseURL: "https://openrouter.ai/api/v1",
  apiKey: process.env.OPENROUTER_API_KEY,
});

export async function POST(req: Request) {
  const { text } = await req.json();
  const res = await client.chat.completions.create({
    model: "meta/muse-glimmer-30b",
    max_tokens: 8000,
    messages: [
      { role: "system", content: "Sen ... uzmanısın. Yalnızca istenen JSON'u döndür." },
      { role: "user", content: text },
    ],
    response_format: {
      type: "json_schema",
      json_schema: {
        name: "sonuc",
        strict: true,
        schema: {
          type: "object",
          properties: { ozet: { type: "string" }, oneriler: { type: "array", items: { type: "string" } } },
          required: ["ozet", "oneriler"],
          additionalProperties: false,
        },
      },
    },
    // OpenRouter'a özel alanlar
    // @ts-expect-error
    reasoning: { effort: "low" },
    provider: { require_parameters: true },
  });
  return Response.json(JSON.parse(res.choices[0].message.content ?? "{}"));
}
```

Python'da aynı çağrı: `client.chat.completions.create(..., extra_body={"reasoning": {"effort": "low"}, "provider": {"require_parameters": True}})`.

## 10. Bugün yapılabilecek 30 dakikalık alıştırma

1. OpenRouter'da hesap açıp birkaç dolar yükleyin ve bir API anahtarı alın.
2. Yukarıdaki çağrıyı Türkçe bir istemle çalıştırın. Şunları not edin:
   - Cevap süresi
   - Türkçe kalitesi
   - JSON'un düzgün gelip gelmediği
3. `effort` değerini `"low"`, `"medium"` ve `"high"` yapıp süreleri karşılaştırın.
4. Glimmer'a bir fotoğraf verip ne çıkardığına bakın.
5. Meta Model API'de Muse Image ile bir mockup deneyin. Yazılar okunaklı mı?

Sonuçları Notion'daki Ortak pano'ya "Teknik" kategorisine yazın.

## 11. Takımla tartışılacak sorular

1. Takımda kim hangi dili rahat yazıyor: TypeScript mi, Python mı?
2. Fikriniz hangi kalıba giriyor: tek çağrı mı, görsel mi, ajan mı?
3. Veri saklamak gerekecek mi?
4. Hangi kodlama ajanını kullanacaksınız? Herkes aynısını mı kullanacak?
5. Organizatör erişim vermezse OpenRouter ve Meta Model API ödemesini kim yapacak?

## Kaynaklar

- [Muse Glimmer belgeleri](https://dev.meta.ai/docs/muse-glimmer) · [Glimmer istem rehberi](https://dev.meta.ai/docs/muse-glimmer/prompting)
- [Muse Image / görsel üretimi](https://dev.meta.ai/docs/image-generation) · [Yapılandırılmış çıktı](https://dev.meta.ai/docs/structured-output)
- [OpenRouter: Glimmer sağlayıcıları](https://openrouter.ai/api/v1/models/meta/muse-glimmer-30b/endpoints) · [Akıl yürütme](https://openrouter.ai/docs/use-cases/reasoning-tokens) · [Sağlayıcı yönlendirme](https://openrouter.ai/docs/features/provider-routing) · [Yapılandırılmış çıktı](https://openrouter.ai/docs/features/structured-outputs)
- [Vercel fonksiyon sınırları](https://vercel.com/docs/functions/limitations) · [AI SDK OpenRouter sağlayıcısı](https://ai-sdk.dev/providers/community-providers/openrouter)
- [Render ücretsiz katman](https://render.com/docs/free) · [Supabase fiyatları](https://supabase.com/pricing)
