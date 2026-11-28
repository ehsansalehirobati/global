# SOCIAL_MEDIA_PLATFORM_MATRIX

**Status:** DOCUMENTED — NOT VERIFIED AT RUNTIME
**Source of truth (machine-readable):** `social/registry/platforms.json`
**Basis:** official platform API documentation (knowledge as of 2026-11). No live API call was
made; every platform's `runtime_status` is `BLOCKED_NO_CREDENTIALS`.

> **Rule:** a platform that can *publish* does not automatically support *DMs*. Only rows with a
> DM entry support messaging, and only after the listed approvals. Never advertise a capability
> as working until it is tested against the live API with real credentials.

---

## 1. Master matrix

Legend — Publish: Y/documented · L/limited · R/requires app review · –/unsupported · ?/verify.
DM: only where the official messaging API exists.

| Platform | Auth | Publish | Media | Reels/Shorts | Comments | DM | Analytics | Webhooks | Approval |
|----------|------|---------|-------|--------------|----------|----|-----------|----------|----------|
| Instagram (Professional) | Meta OAuth (IG Graph) | Y (img/video/reel/carousel) | Y | Reels Y · Stories ? | Y | R (Messaging API) | Y | Y | App Review + Business Verification |
| WhatsApp Business (Cloud) | Meta System User + WABA | – (messaging only) | Y | – | – | Y (24h window + templates) | L | Y | Business Verification + templates |
| Telegram | Bot token | Y (channels/groups) | Y | – | L (discussion groups) | Y (users who started bot) | L | Y | None (bot must be admin) |
| Facebook Pages | Meta OAuth (Page token) | Y (text/photo/video/reel) | Y | Reels Y · Stories L | Y | Y (Messenger) | Y | Y | App Review |
| Facebook Messenger | Meta OAuth + Messenger | – (messaging) | Y | – | – | Y | L | Y | pages_messaging review |
| YouTube / Shorts | Google OAuth2 | Y (resumable upload) | Y | Shorts Y (vertical ≤60s) | Y | – | Y (Analytics API) | L (PubSub) | OAuth + quota |
| TikTok | TikTok OAuth2 | Y (video/photo) | Y | Y | L | – | L | L | App audit |
| LinkedIn | LinkedIn OAuth2 | Y (text/img/video/doc) | Y | L · Stories – | Y | L (partner) | L (org) | L | Marketing Dev Platform |
| X (Twitter) | OAuth2 / OAuth1.0a | Y (text/img/video/thread) | Y | – | Y | L (paid) | L | L (paid) | Paid API tier |
| Pinterest | Pinterest OAuth2 (v5) | Y (pin/carousel) | Y | Idea pins L | L | – | Y | – | Standard + review |
| Threads | Threads OAuth | Y (text/img/video/carousel) | Y | – | Y (replies) | – | Y | Y | App Review |
| Reddit | Reddit OAuth2 | Y (link/text/image) | Y | – | Y | L | L | – | App + commercial approval |
| Discord | Bot token | Y (channel/embed/webhook) | Y | – | L (replies) | Y (shared guild) | – | Y (Gateway) | Bot + privileged intents |
| Bluesky | App password / AT OAuth | Y (text/img/link) | Y | – | Y (replies) | L | – | – | None (open protocol) |
| Mastodon | OAuth2 per instance | Y (status/img/video) | Y | – | Y (replies/mentions) | L (direct) | – | L (streaming) | Per-instance app |
| Google Business Profile | Google OAuth2 | Y (local posts/media) | Y | – | L (reviews/Q&A) | – | L | L (Pub/Sub) | Access request |

---

## 2. Per-platform detail

Full structured fields per platform (required scopes, token lifecycle, rate limits, geo
restrictions, known limitations) live in `social/registry/platforms.json`. Highlights:

- **Instagram** — professional accounts only; personal accounts unsupported. Stories publishing
  is marked `verify` (rolling out / limited). DM requires `instagram_manage_messages` + review.
- **WhatsApp** — messaging, not publishing. Mandatory 24-hour customer-service window; outside
  it only pre-approved templates; strict opt-in. Cloud API only — no unofficial WhatsApp Web.
- **Telegram** — bot must be a channel/group admin; no official analytics; cannot DM users who
  never started the bot.
- **YouTube** — daily quota (10,000 units; upload = 1,600) is the binding constraint; Shorts =
  vertical ≤60s upload; scheduling via `status.publishAt`.
- **TikTok** — strict app audit; minimal comment management; no DM.
- **LinkedIn** — versioned API (`LinkedIn-Version` header); org posting needs Marketing Dev
  Platform; DM is partner-gated.
- **X** — cost/tier is the constraint; meaningful volume is paid.
- **Threads** — no DM; rate limited.
- **Reddit** — subreddit rules + ~100 QPM; commercial API terms.
- **Discord** — no official analytics; privileged intents need approval.
- **Bluesky / Mastodon** — no official cross-account analytics; Mastodon is per-instance.
- **Google Business Profile** — access approval required; limited metrics; no DM.

---

## 3. Capability status vocabulary

| Status | Meaning |
|--------|---------|
| `documented` | Official docs describe it; **not tested here** |
| `requires_app_review` | Needs platform review / business verification / audit |
| `limited` | Works with significant restrictions |
| `unsupported` | Not offered by the official API |
| `verify` | Ambiguous or rolling out — re-check current docs |

`runtime_status` is `BLOCKED_NO_CREDENTIALS` for every platform in this repository because no
platform credentials/app approvals are available in this environment.
