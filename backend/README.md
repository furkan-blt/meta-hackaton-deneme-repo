# backend/

**Sahibi: batu.** Bu klasördeki dosyaları değiştirmeden önce batu'ya haber verin.

Frontend'in çağırdığı API uçları ve Muse modelleriyle konuşan her şey burada.

## Ne konur

- API uçları (ör. `POST /api/analiz`)
- İstemler (prompt), ayrı dosyalarda: `prompts/`
- Muse Glimmer (OpenRouter) ve Muse Image (Meta Model API) istemcisi
- Girdi kontrolü, kişisel bilgi maskeleme (#43), hata yönetimi, demo yedeği

## Kurallar

- API anahtarları yalnızca `.env` dosyasında. `.env` git'e girmez; değişken adları için `.env.example`'a bakın.
- Cevap biçimi [`shared/api-sozlesmesi.md`](../shared/api-sozlesmesi.md)'ye uyar. Sözleşmeyi frontend'le konuşmadan değiştirmeyin.

Dil ve çatı (framework) fikir netleşince seçilecek.
