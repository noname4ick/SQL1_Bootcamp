COMMENT ON TABLE person_discounts IS
'This table stores personal discount percentages that each person receives in specific pizzerias based on their order history.';

COMMENT ON COLUMN person_discounts.id IS
'Primary key identifier for each discount record.';

COMMENT ON COLUMN person_discounts.person_id IS
'Reference to the person who receives the discount.';

COMMENT ON COLUMN person_discounts.pizzeria_id IS
'Reference to the pizzeria where the discount applies.';

COMMENT ON COLUMN person_discounts.discount IS
'Discount value in percent applied to the person''s orders in the specified pizzeria.';