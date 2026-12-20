#!/bin/sh
set -eu

while IFS= read -r relative_file; do
    [ -n "$relative_file" ] || continue
    file="/docker-entrypoint-initdb.d/schema/$relative_file"
    echo "Applying $file"
    psql --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" --set ON_ERROR_STOP=1 --file "$file"
done <<'FILES'
catalog/fabric.sql
customers/individual_person.sql
catalog/point_of_sale.sql
customers/legal_person.sql
catalog/product_for_individual.sql
catalog/product_for_legal.sql
managers/fabric_manager.sql
managers/point_manager.sql
media/urls_for_product_for_individuals.sql
media/urls_for_product_for_legal.sql
media/urls_for_feedback_product_for_individuals.sql
media/urls_feedback_for_product_for_legal.sql
carts/korzina_for_individual.sql
carts/korzina_for_legal.sql
carts/korzina_on_point_for_fabric.sql
carts/korzina_on_point_of_sale.sql
carts/korzina_product_for_individual.sql
carts/korzina_product_for_legal.sql
carts/korzina_product_on_point_for_fabric.sql
carts/korzina_product_on_point.sql
feedback/feedback_on_fabric.sql
feedback/feedback_on_point.sql
feedback/feedback_on_product_for_individual.sql
feedback/feedback_on_product_for_legal.sql
likes/likes_for_individual.sql
likes/likes_for_legal.sql
orders/order_for_fabric.sql
orders/order_for_individual.sql
orders/order_for_legal.sql
orders/order_for_fabric_product.sql
orders/order_for_individual_product.sql
orders/order_for_legal_product.sql
reports/otchet_for_fabric.sql
reports/otchet_for_point.sql
indexes/indexes.sql
FILES
