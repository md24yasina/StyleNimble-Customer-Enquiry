-- Run this entire script in Supabase SQL Editor.
create extension if not exists pgcrypto;
create table if not exists public.enquiries (
 id uuid primary key default gen_random_uuid(), enquiry_no text unique not null,
 company text not null, enquiry_date date, contact_person text not null, email text not null, phone text,
 style_name text, season text, enquiry_type text, order_type text, product_category text, mode text,
 sample_date date, delivery_date date, fabric_type text, base_fabric text, composition text, gsm text,
 fabric_width text, base_shade text, fabric_provider text, fabric_quantity text,
 artwork_name text, artwork_status text, print_type text, print_technique text, print_application text,
 print_colours text, print_on text, print_side text, print_width text, print_height text,
 repeat_direction text, repeat_details text, print_placement text, placement_tolerance text,
 panel_mapping text, measurement_sheet text, gap_allowance text, border_details text,
 embroidery_over_print text, logo_text_details text, hand_feel text, wash_after_print text,
 sustainability text, strikeoff text, shrinkage text, testing_report text, shade_reference text,
 shade_tolerance text, special_process text, special_instructions text, order_quantity numeric,
 uom text, size_range text, size_wise_qty text, expected_order_date date, required_delivery_date date,
 bulk_confirmation text, additional_notes text, doc_artwork text, doc_shade text, doc_fabric text,
 doc_measurement text, doc_layout text, doc_testing text, doc_logo text, doc_print_details text,
 confirm_name text not null, designation text, confirmation_date date,
 status text not null default 'New', assigned_to text, planning_status text default 'Pending',
 internal_notes text, submitted_at timestamptz default now(), updated_at timestamptz default now()
);
create table if not exists public.enquiry_attachments (
 id uuid primary key default gen_random_uuid(), enquiry_id uuid not null references public.enquiries(id) on delete cascade,
 file_name text not null, storage_path text not null, mime_type text, size_bytes bigint, created_at timestamptz default now()
);
alter table public.enquiries enable row level security;
alter table public.enquiry_attachments enable row level security;
-- Public customer form can submit enquiries only. No public read/update/delete.
create policy "public can submit enquiry" on public.enquiries for insert to anon with check (status='New' and internal_notes is null and assigned_to is null);
-- Logged-in team members can view and manage submissions. Create team users only in Supabase Auth.
create policy "team can read enquiries" on public.enquiries for select to authenticated using (true);
create policy "team can update enquiries" on public.enquiries for update to authenticated using (true) with check (true);
create policy "team can read attachments" on public.enquiry_attachments for select to authenticated using (true);
create policy "public can attach submission files" on public.enquiry_attachments for insert to anon with check (true);
create policy "team can manage attachments" on public.enquiry_attachments for all to authenticated using (true) with check (true);
-- Create a private bucket. File downloads are delivered through short-lived signed URLs after team login.
insert into storage.buckets (id,name,public,file_size_limit,allowed_mime_types)
values ('enquiry-files','enquiry-files',false,20971520,array['application/pdf','image/jpeg','image/png','application/illustrator','application/zip','application/vnd.openxmlformats-officedocument.spreadsheetml.sheet','application/vnd.ms-excel','application/msword','application/vnd.openxmlformats-officedocument.wordprocessingml.document','application/octet-stream'])
on conflict (id) do nothing;
create policy "public can upload enquiry files" on storage.objects for insert to anon with check (bucket_id='enquiry-files');
create policy "team can read enquiry files" on storage.objects for select to authenticated using (bucket_id='enquiry-files');
create policy "team can delete enquiry files" on storage.objects for delete to authenticated using (bucket_id='enquiry-files');
