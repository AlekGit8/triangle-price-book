-- 0029_add_wildlife_pest_category.sql
--
-- Adds the "Wildlife/Pest" category (Dec 15, 2026): wildlife
-- removal and exclusion, pest control, attic and crawl-space
-- cleanup, and sealing entry points.
--
-- Rebuilds the reports.category CHECK constraint with the new set.
-- The existing attic bat removal report is moved separately after
-- this constraint is in place.

alter table reports drop constraint if exists reports_category_check;
alter table reports add constraint reports_category_check
  check (category in (
    'HVAC','Plumbing','Electrical','Roofing',
    'Windows & Doors','Painting','Flooring','Landscaping','Fencing',
    'Tree Service','Pools','Septic Systems',
    'Garage Doors','Crawl Spaces','Gutter Guards','Chimneys','Garage Floors',
    'Concrete',
    'Cleaning','Nanny','Lawn Care',
    'Remodeling',
    'Trash/Recycling',
    'Wildlife/Pest',
    'Handyman/Other'
  ));
