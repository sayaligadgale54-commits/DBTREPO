select CUSTOMER_ID, CONCAT(FIRST_NAME,' ',LAST_NAME) AS FULL_NAME 
from {{ source('source1', 'customers') }}