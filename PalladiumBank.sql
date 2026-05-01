               /* PALLADIUM BANK DIMENSIONAL MODEL
                        Star Schema Design
                          By  Ohiole
                      Date: April 28th 2026
 */

-- DATE DIMENSION
-- Stores all date related attributes for time based analysis
-- Allows MoM, QoQ and YoY comparisons as required by the bank

CREATE TABLE Dim_Date (
    date_key        SERIAL PRIMARY KEY,
    full_date       DATE NOT NULL,
    day             INT NOT NULL,
    month           INT NOT NULL,
    month_name      VARCHAR(20) NOT NULL,
    quarter         INT NOT NULL,
    year            INT NOT NULL,
    week_number     INT NOT NULL,
    is_weekend      BOOLEAN NOT NULL
);

/* CUSTOMER DIMENSION
Stores customer descriptive attributes
SCD Type 2 applied here to track changes in customer tier over time
A customer can move from Bronze to Gold tier -- we need to preserve history
*/
CREATE TABLE Dim_Customer (
    customer_key    SERIAL PRIMARY KEY,      -- Surrogate key
    customer_id     VARCHAR(20) NOT NULL,    -- Natural key from source
    customer_name   VARCHAR(100) NOT NULL,   -- Customer full name
    tier            VARCHAR(20) NOT NULL,    -- Bronze, Silver, Gold
    is_current      BOOLEAN DEFAULT TRUE,    -- SCD Type 2 current flag
    valid_from      DATE NOT NULL,           -- SCD Type 2 start date
    valid_to        DATE                     -- SCD Type 2 end date NULL means current
);