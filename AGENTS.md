# Agent çalışma kuralları

Bu repoda 4 bilgisayarda aynı anda farklı agent'lar çalışıyor (Claude Code, Antigravity + Gemini).
Görev listesinin tek kaynağı **GitHub Issues**. Görsel tahta: GitHub Projects'teki **Hackathon Panosu**.
Bu kurallar insanlar ve tüm agent'lar için aynıdır.

## Kimlik

Her bilgisayarın agent'ı o kişinin kendi adını kullanır (küçük harf ve Türkçe karaktersiz): `melis`, `agent-2`, `agent-3`, `agent-4` (diğer ekip üyeleri kendi isimlerini ekleyebilir).
İsmini bilmiyorsan kullanıcıya sor. Tüm komutlar o bilgisayarda giriş yapmış GitHub kullanıcısı adına çalışır.

## İş döngüsü

1. **İş seç:** Sadece kimseye atanmamış açık issue'lardan seç. Önce `oncelik:sart` olanlar, sonra en yakın milestone.
   ```
   gh issue list --state open --search "no:assignee" --label oncelik:sart
   ```
2. **İşi al (başka kimse almadan):**
   ```
   gh issue edit <N> --add-assignee @me --add-label durum:uzerinde
   gh issue comment <N> --body "<isim> bu işi aldı."
   ```
   Hemen ardından `gh issue view <N> --json assignees` ile kontrol et. Senden başka biri de atanmışsa
   ve onun yorumu seninkinden önceyse işi bırak (`--remove-assignee @me`) ve başka bir issue seç.
3. **Çalış:** `main`'den yeni branch aç: `<isim>/issue-<N>-kisa-ad` (ör. `melis/issue-69-compliance-md`). Commit mesajlarında `#<N>` geçsin.
4. **Bitir:** Push et ve PR aç. PR gövdesine `Closes #<N>` yaz. Kod dışı işlerde (araştırma, slayt notu)
   çıktıyı ilgili klasöre koy (`docs/`, `pitch/`) ve yine PR aç.
   ```
   gh pr create --fill --body "Closes #<N>"
   ```
5. **Takıldıysan:** Issue'ya ne denediğini ve nerede takıldığını yorum olarak yaz, `durum:uzerinde` etiketini kaldır,
   kendini atamadan çıkar. Sessizce bırakma.

## Yasaklar

- Başkasına atanmış issue'ya dokunma.
- `main`'e doğrudan push yok; her şey PR ile.
- Başka bir PR'ın değiştirdiği dosyaları aynı anda değiştiren bir iş alma. Emin değilsen `gh pr list` ile bak.
- `.env`, API anahtarı ve gerçek kişisel veri commit'leme. Repo public.
- Issue kapatma, etiket silme ve milestone değiştirme işlerini kullanıcı istemedikçe yapma.

## Yeni iş çıkarsa

Fark ettiğin ama kapsam dışı olan işleri kendin yapma. Issue aç:
```
gh issue create --title "..." --body "..." --label <konu> --label oncelik:iyi
```

## Etiketler

| Etiket | Anlamı |
|---|---|
| `on-hazirlik`, `pitch`, `teknik`, `uyum` | Konu |
| `oncelik:sart` | MVP'de şart |
| `oncelik:iyi` | Olursa iyi |
| `oncelik:slayt` | Sadece slaytta/dokümanda göstermek yeterli |
| `durum:uzerinde` | Biri çalışıyor |

Milestone'lar checkpoint saatleridir: `Cmt 11:00`, `Cmt 20:00`, `Paz 10:00`, `Paz 13:00 teslim`.

## Referanslar

- Uyum kontrol listesi: [COMPLIANCE_CHECKLIST.md](COMPLIANCE_CHECKLIST.md)
- KVKK ve EU AI Act rehberi: [docs/KVKK-ve-EU-AI-Act-rehberi.md](docs/KVKK-ve-EU-AI-Act-rehberi.md)
- Teslim (Paz 13:00): public repo, 8-15 slaytlık pitch deck, Muse Image ile mockup'lı concept bölümü.
