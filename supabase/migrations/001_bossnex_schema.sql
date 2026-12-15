-- BOSSNEX Database Schema (PostgreSQL / Supabase)

create type user_role as enum ('customer', 'dealer', 'admin');
create type kyc_status as enum ('not_submitted', 'pending_review', 'verified', 'rejected');
create type subscription_status as enum ('inactive', 'active', 'expired', 'cancelled');
create type listing_category as enum ('free_fire', 'youtube', 'instagram', 'other');
create type listing_status as enum ('draft', 'pending_approval', 'approved', 'rejected', 'sold', 'archived');
create type escrow_order_status as enum (
  'created',
  'payment_held_in_escrow',
  'credentials_delivered',
  'buyer_verifying',
  'completed',
  'disputed',
  'refunded'
);

create table if not exists public.users (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null,
  role user_role not null default 'customer',
  kyc_status kyc_status not null default 'not_submitted',
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.kyc_verifications (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.users(id) on delete cascade,
  id_document_url text not null,
  selfie_url text not null,
  status kyc_status not null default 'pending_review',
  rejection_reason text,
  reviewed_by uuid references public.users(id),
  reviewed_at timestamptz,
  created_at timestamptz not null default now()
);

create table if not exists public.subscriptions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.users(id) on delete cascade,
  plan_code text not null, -- 'customer_299', 'dealer_199', 'dealer_299', 'dealer_599'
  price_inr numeric(10, 2) not null check (price_inr >= 0),
  daily_listing_limit int not null check (daily_listing_limit >= 0),
  status subscription_status not null default 'inactive',
  starts_at timestamptz not null default now(),
  expires_at timestamptz not null,
  created_at timestamptz not null default now()
);

create table if not exists public.listings (
  id uuid primary key default gen_random_uuid(),
  seller_id uuid not null references public.users(id) on delete cascade,
  category listing_category not null,
  title text not null,
  description text not null,
  asking_price_inr numeric(12, 2) not null check (asking_price_inr > 0),
  proof_media_urls jsonb not null default '[]'::jsonb,
  ownership_checklist jsonb not null default '{}'::jsonb,
  status listing_status not null default 'pending_approval',
  approved_by uuid references public.users(id),
  approved_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.escrow_orders (
  id uuid primary key default gen_random_uuid(),
  listing_id uuid not null references public.listings(id),
  buyer_id uuid not null references public.users(id),
  seller_id uuid not null references public.users(id),
  gross_amount_inr numeric(12, 2) not null check (gross_amount_inr > 0),
  discount_amount_inr numeric(12, 2) not null default 0 check (discount_amount_inr >= 0),
  commission_rate numeric(4, 4) not null check (commission_rate >= 0.1000 and commission_rate <= 0.1500),
  commission_amount_inr numeric(12, 2) not null check (commission_amount_inr >= 0),
  seller_net_payout_inr numeric(12, 2) not null check (seller_net_payout_inr >= 0),
  status escrow_order_status not null default 'created',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
