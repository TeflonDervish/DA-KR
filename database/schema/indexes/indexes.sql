CREATE INDEX idx_fabric_city ON fabric (city);
CREATE INDEX idx_point_of_sale_address ON point_of_sale (address);
CREATE INDEX idx_individual_last_name ON individual_person (surname);
CREATE INDEX idx_legal_name ON legal_person (name);

CREATE INDEX idx_fabric_manager_fabric ON fabric_manager (fabric_id);
CREATE INDEX idx_point_manager_point ON point_manager (point_id);

CREATE INDEX idx_order_for_fabric_point ON order_for_fabric (point_id);
CREATE INDEX idx_order_for_fabric_fabric ON order_for_fabric (fabric_id);
CREATE INDEX idx_order_for_fabric_manager ON order_for_fabric (fabric_manager_id);
CREATE INDEX idx_order_for_fabric_date ON order_for_fabric (order_date);
CREATE INDEX idx_order_for_fabric_status ON order_for_fabric (status);

CREATE INDEX idx_order_for_individual_person ON order_for_individual (person_id);
CREATE INDEX idx_order_for_individual_point ON order_for_individual (point_id);
CREATE INDEX idx_order_for_individual_manager ON order_for_individual (point_manager_id);
CREATE INDEX idx_order_for_individual_date ON order_for_individual (order_date);
CREATE INDEX idx_order_for_individual_status ON order_for_individual (status);

CREATE INDEX idx_order_for_legal_legal ON order_for_legal (legal_id);
CREATE INDEX idx_order_for_legal_fabric ON order_for_legal (fabric_id);
CREATE INDEX idx_order_for_legal_manager ON order_for_legal (fabric_manager_order_id);
CREATE INDEX idx_order_for_legal_date ON order_for_legal (order_date);
CREATE INDEX idx_order_for_legal_status ON order_for_legal (status);

CREATE INDEX idx_feedback_fabric ON feedback_on_fabric (fabric_id);
CREATE INDEX idx_feedback_point ON feedback_on_point (point_id);
CREATE INDEX idx_feedback_product_ind ON feedback_on_product_for_individual (product_id);
CREATE INDEX idx_feedback_product_legal ON feedback_on_product_for_legal (product_id);

CREATE INDEX idx_otchet_fabric_period ON otchet_for_fabric (fabric_id, year, month);
CREATE INDEX idx_otchet_point_period ON otchet_for_point (point_id, year, month);
