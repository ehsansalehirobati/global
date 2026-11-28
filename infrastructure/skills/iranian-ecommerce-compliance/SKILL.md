---
name: iranian-ecommerce-compliance
description: Iranian e-commerce compliance checklist — business identity, domain, contact info, policies, Enamad certification, business documentation, tax requirements, data residency, payment gateway requirements.
---

# Iranian E-Commerce Compliance

**Scope**: Checklist of compliance requirements for operating a men's fashion e-commerce store in Iran. Separates technical implementation from official business approval.

## Activation Conditions
- Launching a new storefront
- Adding/modifying business policies
- Payment gateway compliance
- Data residency / privacy requirements
- Enamad certification process

## Important
**Enamad is not a payment gateway**. It is a business certification for Iranian companies. Do not attempt to fake, bypass, or fabricate Enamad certification. Build a compliance checklist; submission requires official authorization.

## Compliance Checklist

### 1. Business Identity & Registration
- [ ] Company/enrollment code (Shobheh)
- [ ] Business license
- [ ] Trade name registration
- [ ] Owner identification (national ID, passport)

### 2. Domain & Contact Information
- [ ] Domain ownership verified (ICANN/ICAN)
- [ ] Valid contact email (owner/legal)
- [ ] Phone number (landline + mobile)
- [ ] Physical address (registered business address)

### 3. Required Policies (published on storefront)
- [ ] Return and refund policy (clear timelines, conditions)
- [ ] Shipping policy (options, costs, tracking)
- [ ] Privacy policy (data collection, storage, deletion rights)
- [ ] Terms of purchase (binding terms, liability)
- [ ] Customer support (contact method, hours)
- [ ] Cancellation policy (pre-purchase & post-purchase)

### 4. Tax & VAT
- [ ] Tax identification code (Shomareye Tamin)
- [ ] VAT registration (if applicable)
- [ ] Price display (Rial, explicit Toman conversion)
- [ ] Invoice generation (with tax ID)
- [ ] Monthly/quarterly tax filing (if applicable)

### 5. Payment Gateway Compliance
- [ ] Official SDK / verified integration only
- [ ] Merchant ID / terminal ID documented
- [ ] Transaction logging (server-side)
- [ ] Invoice issuance per transaction
- [ ] Failed transaction handling
- [ ] Refund policy aligned with return policy

### 6. Data Residency & Privacy
- [ ] PII storage location (Iranian law may require local storage)
- [ ] Encryption at rest (AES-256 recommended)
- [ ] Encryption in transit (TLS 1.3)
- [ ] User consent for data processing
- [ ] Right to deletion / data export
- [ ] Cookie consent banner

### 7. Enamad Certification Process
- [ ] Business eligibility verification
- [ ] Domain and contact verification
- [ ] Financial documentation
- [ ] Application submission via official portal
- [ ] Review period (weeks-months)
- [ ] Certificate issuance (if approved)
- [ ] Certificate display on site (if approved)

**NOTE**: Enamad status does NOT guarantee payment gateway approval. Payment gateway requirements are separate and must be verified with each provider.

### 8. Advertising & Marketing Compliance
- [ ] No false claims (stock, discounts, delivery times)
- [ ] Opt-in for marketing emails/SMS
- [ ] Easy unsubscribe / opt-out
- [ ] Anti-spam compliance (Iranian / platform-specific)

## Policy Templates (storefront text, Persian + Latin)
- Return & Refund Policy (RTL: dir="rtl", Vazirmatn, dir="ltr" for codes)
- Privacy Policy (RTL)
- Terms of Purchase (RTL)
- Shipping Policy (RTL)
- Enamad display (optional, if certified)

## Workflow
1. Owner gathers all business documents.
2. Populate policy templates (Persian + Latin, RTL/LTR).
3. Publish policies on storefront (visible footer).
4. Configure payment gateway adapters with sandbox testing.
5. Set up data residency + encryption (if applicable).
6. Submit Enamad application if desired (separate process, official portal).

## Best Practices
- Store policies update with any business practice change.
- Keep business docs in secure, backed location.
- Never fabricate stock/delivery/pricing to satisfy policy.
- Maintain envelope of all Enamad correspondence.

## Anti-Patterns
- Fabricating Enamad certificate status.
- Publishing expired/refund policies.
- Embedding payment credentials in frontend code.
- Claiming Enamad guarantees payment gateway success.
- Ignoring data residency / privacy requirements.

## License & Security
- Policy text = business documentation, no software license.
- No data collection beyond what's required for order fulfillment.
- All payment adapter keys in environment variables only.