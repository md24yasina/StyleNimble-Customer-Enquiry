-- StyleNimble Customer Enquiry Portal v2: additive migration; preserves existing enquiry records.
alter table public.enquiries add column if not exists gst_number text;
alter table public.enquiries add column if not exists billing_address text;
alter table public.enquiries add column if not exists delivery_address text;
alter table public.enquiries add column if not exists fabric_supply text;
alter table public.enquiries add column if not exists fabric_expected_date date;
alter table public.enquiries add column if not exists artwork_links text;
alter table public.enquiries add column if not exists print_size text;
alter table public.enquiries add column if not exists repeat_details text;
alter table public.enquiries add column if not exists logo_details text;
alter table public.enquiries add column if not exists pds_no text;
alter table public.enquiries add column if not exists status_reason text;
alter table public.enquiries add column if not exists completed_date date;
alter table public.enquiries add column if not exists bulk_status text default 'Awaiting Bulk Order';
alter table public.enquiries add column if not exists bulk_order_ref text;
alter table public.enquiries add column if not exists bulk_conversion_date date;
alter table public.enquiries add column if not exists bulk_quantity numeric;
alter table public.enquiries add column if not exists not_converted_reason text;
alter table public.enquiries add column if not exists customer_confirmation boolean default false;
-- Add missing policies safely only if not already present. Existing policies remain unchanged.
