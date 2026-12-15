# BOSSNEX — Project Rules & Architecture Guide

## Brand & Product Overview
- **App Name:** BOSSNEX (`BUY • SELL • GROW — GLOBAL DIGITAL MARKETPLACE`)
- **Core Categories:** Free Fire IDs, YouTube Channels, Instagram Accounts, and other digital accounts.
- **User Roles:** `customer`, `dealer`, `admin`.
- **Visual Direction:** Dark background (`#0B0B12` / `#14121D`), Gold/Amber accents (`#F5B727` / `#FFD54F`), subtle violet/purple highlight accents (`#8B5CF6`), crisp cards, clear status badges, and high-contrast typography.

## Architecture Rules (Strong Basement)
1. **Separation of Concerns:** Keep UI widgets (`presentation/`) clean. Put API/database calls in `data/`, models/entities/usecases in `domain/`, and state management cleanly separated from raw widgets.
2. **No Hardcoded Magic Strings:** Put routes, status enums (`kyc_status`, `listing_status`, `order_status`, `subscription_status`), and commission rates in dedicated constants/enums.
3. **Server-Side Authority for Money & Limits:**
   - Never trust client-side price, discount, subscription expiry, or commission calculations.
   - Commission rate is **10% to 15%** (`0.10`–`0.15`) on completed sales; seller net payout = `gross_amount - discount_amount - commission_amount`.
   - Enforce daily listing limits (`customer` plan vs `dealer` plans) and active KYC + active subscription before allowing a listing to publish.
4. **KYC & Media Safety:**
   - Sellers/dealers must complete KYC (ID card image + selfie verification + review status) before publishing listings.
   - Support image galleries, proof videos, and ownership proof checklists on listings.
   - Keep loading, empty, and error states on every screen and async operation.

## Step-by-Step Build Discipline
- Build one feature at a time.
- Do not rewrite unrelated files unless required by the task.
- Always explain file changes clearly and keep code modular and readable.
