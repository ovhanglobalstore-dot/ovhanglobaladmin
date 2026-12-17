-- Ovhan Global: add product subcategories
-- Run this once in Supabase SQL Editor before using the updated admin upload form.
alter table public.products
add column if not exists subcategory text;

create index if not exists products_category_subcategory_idx
on public.products (category, subcategory);
