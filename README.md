# Nori-Phone — Premium Modern Tech Store

Arabic RTL showroom for the physical Nori-Phone store. Dark black/blue visual system, Lucide icons, glass-style navigation drawer, responsive desktop/mobile layouts, and motion effects.

## Store rules
- In-store sales only: no cart, checkout, online payment, delivery, or shipping.
- Exchange is handled in person after inspection.
- Product prices are manually entered; empty prices show an inquiry prompt, never a fabricated amount.
- Phone pages support multi-image galleries, brand/model, RAM, storage, colors, condition, availability, Apple battery health, and store notes.

## Requirements
- Node.js 20.9+ (Node.js 22 LTS recommended)
- npm
- Supabase project

## Setup
```bash
npm install
cp .env.example .env.local
```
Set `NEXT_PUBLIC_SUPABASE_URL` and `NEXT_PUBLIC_SUPABASE_ANON_KEY` in `.env.local`.

Run `supabase/schema.sql` in Supabase SQL Editor. It creates the tables and adds the product-detail fields used by this version. Create the administrator account in Supabase Authentication, then sign in at `/admin`.

## Run and build
```bash
npm run dev
npm run build
npm start
```

## Current admin scope
The current admin interface supports Supabase email/password login, product create/edit/delete, publish/hide using the Published switch, featured selection, priority, detailed product fields, multi-image URLs, and JSON export of the product catalogue. Images are currently entered as public URLs rather than uploaded directly from the device.

**Not yet implemented in this package:** complete banner scheduling/management UI, store-gallery management UI, dedicated promotion manager and expiry workflow, automatic price-history UI, and a full database restore/import screen. The schema contains banner, gallery, and price-history tables, but those alone do not constitute finished admin screens. Admin write policies must be restricted to a verified admin role before public production; do not expose service-role keys in browser code.

Real products, images, prices, and store photos must be supplied by the store owner. Do not publish sample catalogue data as actual inventory.
