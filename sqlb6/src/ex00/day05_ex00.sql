-- Please create a simple BTree index for each foreign key in our database. The name pattern should match the next rule "idx_{table_name}_{column_name}". For example, the name of the BTree index for the pizzeria_id column in the menu table is idx_menu_pizzeria_id.

CREATE INDEX idx_menu_pizzeria_id
ON menu USING BTREE (pizzeria_id);

CREATE INDEX idx_person_visits_person_id
ON person_visits USING BTREE (person_id);

CREATE INDEX idx_person_visits_pizzeria_id
ON person_visits USING BTREE (pizzeria_id);

CREATE INDEX idx_person_order_person_id
ON person_order USING BTREE (person_id);

CREATE INDEX idx_person_order_menu_id
ON person_order USING BTREE (menu_id);

-- General pattern 
-- CREATE INDEX idx_table_column
-- ON table USING BTREE (column);