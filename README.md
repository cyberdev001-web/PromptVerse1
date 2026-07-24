# PromptVerse

**Learn. Prompt. Create.**

Premium AI education platform for mastering practical AI prompting.

## Quick Start

```bash
cd promptverse
npm install
cp .env.example .env.local
```

Fill in your Supabase keys in `.env.local`, then:

```bash
npm run dev
```

## Full Setup (5 minutes)

### 1. Supabase
1. Create a free project at supabase.com
2. Open **SQL Editor** → paste the entire content of `supabase-schema.sql` → Run
3. Go to **Project Settings → API**
4. Copy **Project URL** and **anon public** key into `.env.local`

### 2. (Optional) Real AI with Grok
Add to `.env.local`:
```
XAI_API_KEY=your-xai-key
```
Then open `app/api/review/route.ts` and uncomment the Grok example.

### 3. Deploy
```bash
npx vercel
```
Add the same environment variables in the Vercel dashboard.

## What’s Included

| Feature                    | Status                          |
|---------------------------|---------------------------------|
| Premium Landing Page      | ✅ Complete                     |
| Auth (Login / Signup)     | ✅ Fully wired to Supabase      |
| Protected Routes          | ✅ Middleware                   |
| Real Sign Out             | ✅ Working                      |
| Dashboard                 | ✅ Complete                     |
| AI Tutor                  | ✅ Interactive (simulated)      |
| Prompt Reviewer           | ✅ Smart analysis + API ready   |
| Prompt Library            | ✅ Searchable + categories      |
| Daily Challenge + Streak  | ✅ Complete                     |
| Certificates              | ✅ Complete                     |
| Blog                      | ✅ Complete                     |
| Profile                   | ✅ Complete                     |
| Admin                     | ✅ UI                           |
| Mobile Sidebar            | ✅ Fully responsive             |
| Database Schema + RLS     | ✅ Ready                        |
| TypeScript Types          | ✅ Complete                     |

## Design System
- Background: `#FAF8F5`
- Accent: `#7C3AED`
- Fonts: Space Grotesk + Inter
- Large whitespace, editorial, luxury feel

## Project Structure
```
app/
  (auth)/          → login + signup
  dashboard/       → home
  ai-tutor/        → chat coach
  prompt-reviewer/ → core scoring tool
  prompt-library/
  daily-challenge/
  certificates/
  blog/
  profile/
  admin/
  api/review/      → LLM endpoint
components/
lib/supabase/      → client, server, auth helpers
middleware.ts      → route protection
supabase-schema.sql
```

---

Built by [@CyberOnChain](https://x.com/CyberOnChain)  
Official account: [@PromptVerseHQ](https://x.com/PromptVerseHQ)
