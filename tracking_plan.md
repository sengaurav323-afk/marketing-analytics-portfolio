# Tracking plan (test site, GTM + GA4)

| Event | Trigger | Parameters | Why it matters |
|---|---|---|---|
| view_item | Product page view | item_id, price | Product interest |
| add_to_cart | Add button click | item_id, value, currency | Purchase intent |
| begin_checkout | Checkout page view | value, currency | Funnel drop-off |
| purchase | Order confirmation | transaction_id, value, currency | Revenue |
| generate_lead | Form submitted | form_id | Lead volume |
| sign_up | Account created | method | New users |

## Checks for each event
1. Tag fires once in GTM Preview mode.
2. Event and parameters appear in GA4 DebugView.
3. No personal data (name, email, phone) is sent.
