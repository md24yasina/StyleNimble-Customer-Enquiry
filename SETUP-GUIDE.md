# StyleNimble Connect – Customer Enquiry, Artwork & Approval Management (V2)

## Included
- Customer wizard: Customer Details → Fabric → Artwork & Print → Quality & Quantity → Review.
- Billing/delivery address same-as checkbox.
- Fabric supply choices exactly: To be sourced by StyleNimble / We (Customer) will provide fabric. Expected dispatch date is required only for customer-provided fabric.
- Artwork share-link field (paste Drive/Dropbox/OneDrive/WeTransfer links) plus optional file uploads.
- Internal login, enquiry list, per-enquiry PDS field, status, hold/cancel reason, completed date, bulk conversion status and mandatory not-converted reason.

## Deploy
1. Backup existing GitHub repository files and Supabase data.
2. In Supabase SQL Editor, run `migration_v2.sql` once. It is additive and does not delete existing rows.
3. Upload `index.html`, `styles.css`, `app.js` to the ROOT of the existing `StyleNimble-Customer-Enquiry` repository, replacing files with the same names. Keep your existing `manifest.json` and `sw.js` if present.
4. Commit changes and wait for GitHub Pages deployment.
5. Open the portal in a private/incognito browser or clear the site cache; hard refresh to avoid old service-worker assets.

## Important limitations before customer launch
- The app currently creates one enquiry record per submission and Marketing enters one PDS number on that enquiry. If customers need multiple independent designs within one enquiry, the next schema/UI iteration should add a dedicated `enquiry_designs` child table and assign a PDS to each design. Do not treat one enquiry-level PDS as per-design tracking.
- The customer form uses the existing public INSERT policy. Public customer edits after submission are NOT enabled. Secure customer confirmation/edit links need a server-side Edge Function with one-time/random tokens; never enable unrestricted public UPDATE on enquiries.
- The current dashboard saves status/PDS/bulk fields. Email notifications, To/CC email sending, customer confirmation link workflow and audit/change-diff emails are NOT active yet. These require a server-side email provider (e.g. Resend) and Supabase Edge Functions; API secrets must be stored as Supabase function secrets, never in browser JS.
- File links are customer-provided URLs; your team must verify that the share permissions allow download. Direct uploads remain constrained by your Supabase bucket limit. For very large GB files, use a supported external file-sharing service link.
- The existing public upload policy is for the private `enquiry-files` bucket. Upload errors may occur if the bucket file size/type limits reject a file.
- The publishable key in `app.js` is intended for browser use. Never add a service-role/secret key to frontend files.

## Recommended test
Submit a dummy enquiry, confirm it appears in the team dashboard, assign a PDS number, set Hold and reason, then set Completed and date. Test Not Converted and verify reason is required. Check an artwork link from a separate browser/device.


## Branding
The website title, customer-facing header, internal dashboard heading and footer use the brand name **StyleNimble Connect**. The GitHub Pages address still contains the GitHub account name; changing the visible brand does not change the URL. A custom company domain (for example, enquiry.yourcompanydomain) can be connected separately if you own the domain.
