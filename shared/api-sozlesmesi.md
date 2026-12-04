# API sözleşmesi

Frontend ile backend'in konuştuğu tek yer. **Sahibi: batu + furkan, birlikte.**
Değişiklik gerekiyorsa önce ikiniz anlaşın, sonra bu dosyayı PR ile güncelleyin.

Fikir netleşince doldurulacak. Her uç için aşağıdaki kalıbı kopyalayın.

---

## `POST /api/ornek`

Ne yapar: …

**İstek**

```json
{ "metin": "..." }
```

**Cevap (200)**

```json
{ "ozet": "...", "oneriler": ["...", "..."] }
```

**Hata**

```json
{ "hata": "Kullanıcıya gösterilecek kısa mesaj" }
```

Not: Model cevabı uzun sürebilir; frontend bekleme durumu göstermeli.
