-- After all our exercises, we have a couple of Virtual Tables and a Materialized View. Let's drop them!

DROP VIEW IF EXISTS v_generated_dates, v_symmetric_union,v_persons_female,v_persons_male,v_price_with_discount;
DROP MATERIALIZED VIEW IF EXISTS mv_dmitriy_visits_and_eats;