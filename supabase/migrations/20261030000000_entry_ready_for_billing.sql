-- Coding work can stretch over months, so a Coding entry stays out of the
-- invoice picker until it is explicitly marked ready for billing. Other
-- categories ignore this flag and are always billable.
alter table public.entries
  add column if not exists ready_for_billing boolean not null default false;

-- Keep existing entries invoiceable exactly as before this column existed.
update public.entries set ready_for_billing = true;
