version: 2

sources:
  # ---------------------------------------------------------
  # ORIGEN 1: GOOGLE SHEETS
  # ---------------------------------------------------------
  - name: google_sheets
    database: BRONZE
    schema: GOOGLE_SHEETS
    quoting:
      database: false
      schema: false
      identifier: false
    freshness:
      warn_after: {count: 24, period: hour}
      error_after: {count: 48, period: hour}
    tables:
      - name: BUDGET
        loaded_at_field: _fivetran_synced
        columns:
          - name: _row
          - name: quantity
          - name: month
          - name: product_id
          - name: _fivetran_synced

  # ---------------------------------------------------------
  # ORIGEN 2: POSTGRES DB (Agrupa todas tus tablas aquí)
  # ---------------------------------------------------------
  - name: postgres_db
    database: BRONZE
    schema: POSTGRE_DB
    quoting:
      database: false
      schema: false
      identifier: false
    freshness:
      warn_after: {count: 24, period: hour}
      error_after: {count: 48, period: hour}
    tables:
      - name: BUDGET
        loaded_at_field: _fivetran_synced
        columns:
          - name: _row
          - name: quantity
          - name: month
          - name: product_id
          - name: _fivetran_synced

      - name: ADDRESSES
        config:
            loaded_at_field: _fivetran_synced
        columns:
          - name: address_id
          - name: zipcode
          - name: country
          - name: address
          - name: state
          - name: _fivetran_deleted
          - name: _fivetran_synced

      - name: ORDERITEMS
        loaded_at_field: _fivetran_synced
        columns:
          - name: order_id
          - name: product_id
          - name: quantity
          - name: _fivetran_deleted
          - name: _fivetran_synced

      - name: ORDERS
        loaded_at_field: _fivetran_synced
        columns:
          - name: order_id
          - name: shipping_service
          - name: shipping_cost
          - name: address_id
          - name: created_at
          - name: promo_id
          - name: estimated_delivery_at
          - name: order_cost
          - name: user_id
          - name: order_total
          - name: delivered_at
          - name: tracking_id
          - name: status
          - name: _fivetran_deleted
          - name: _fivetran_synced

      - name: PRODUCTS
        loaded_at_field: _fivetran_synced
        columns:
          - name: product_id
          - name: price
          - name: name
          - name: inventory
          - name: _fivetran_deleted
          - name: _fivetran_synced

      - name: PROMOS
        loaded_at_field: _fivetran_synced
        columns:
          - name: promo_id
          - name: discount
          - name: status
          - name: _fivetran_deleted
          - name: _fivetran_synced

      - name: USER
        loaded_at_field: _fivetran_synced
        columns: 
          - name: user_id
          - name: updated_at
          - name: address_id
          - name: last_name
          - name: created_at
          - name: phone_number
          - name: total_orders
          - name: first_name
          - name: email
          - name: _fivetran_deleted
          - name: _fivetran_synced