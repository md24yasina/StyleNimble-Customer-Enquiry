# Customer Enquiry Portal — Option C

This starter includes a customer-facing submission page and a login-protected internal enquiry dashboard. It follows the sections and field names in the supplied `Customer_Printing_Requirement_Form.xlsx` (Customer Requirement, How to Fill, Lists tabs).

## Important before going live
GitHub Pages is static hosting. It cannot store shared submissions or uploaded files by itself. This version uses Supabase for a shared database, team authentication and private file storage. **Do not publish the portal as a live customer form until Supabase is configured and tested.**

## 1. Create the backend
1. Create a Supabase project at https://supabase.com.
2. Open **SQL Editor** → New query. Paste all of `schema.sql` and run it.
3. In **Project Settings → API**, copy the Project URL and the anon/public key.
4. The supplied connected ZIP has the Project URL and publishable key already entered in `app.js`. If you use a different Supabase project later, replace those two values. The anon key is designed for browser use; never put a service-role key in this file.
5. In Supabase **Authentication → Users**, add the internal Marketing / Design / Planning users. Keep public sign-up disabled. Team members sign in from the Team Login button.
6. In Supabase **Authentication → URL Configuration**, add your final GitHub Pages URL to Site URL and Redirect URLs.

## 2. Publish on GitHub Pages
1. Create a repository, for example `Customer-Enquiry-Portal`.
2. Upload `index.html`, `styles.css`, `app.js`, `schema.sql`, `manifest.json`, and `sw.js` to the repository root. `SETUP-GUIDE.md` is for your reference and can also be uploaded.
3. In repository **Settings → Pages**, select **Deploy from a branch**, branch `main`, folder `/ (root)`, and save.
4. Open the generated Pages URL on mobile and desktop. Add that URL to Supabase Auth URL Configuration.
5. Test a customer submission, file upload, team login, status update, internal note and signed file download before sharing with customers.

## 3. Workflow
- Customer: submits the enquiry and uploads artwork / references. Customer receives an enquiry reference on screen.
- Marketing: verifies customer details and completeness; changes status or records clarification needed.
- Design: checks artwork, print technique, print size, repeat, placement and panel mapping.
- Planning: records planning review status. Feasibility, costing, process selection and scheduling remain internal.
- Team: can assign an owner, update status, add internal notes and download uploaded files through a time-limited private link.

## 4. Security / operating notes
- Customer form has public insert access only; customers cannot read or edit other submissions.
- Internal dashboard requires a Supabase Auth user. Never share the anon key as a secret (it is public by design); never expose the service-role key.
- The starter schema grants dashboard access to any authenticated user in this Supabase project. Only create accounts for approved employees. If external users are later added, implement role-based access before doing so.
- File uploads are limited to 20 MB each in the UI and private bucket. Check file types and size limits against the actual customer file types used by your business.
- Public upload policy allows a file to be uploaded to the private bucket, but only team users can list/download. Add server-side rate limiting, CAPTCHA and stricter per-enquiry upload authorization before large-scale public launch.
- This first version does not send automatic email/SMS notifications, generate PDFs, or support customer login/editing after submission. Those can be added after the workflow is validated.
- Keep a backup/export process for the Supabase database and uploaded files.

## 5. Current status
The portal is a deployable starter, not yet connected to your live database. It will show a setup message until you configure Supabase. Do not collect real customer data until the setup and security checks are completed.
