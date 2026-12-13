# PostgreSQL Data Types

The following table covers the most important PostgreSQL data types
commonly used when designing databases and building applications.

## 1. Character / String Types

  ------------------------------------------------------------------------
  DATATYPE                 DESCRIPTION             USAGE
  ------------------------ ----------------------- -----------------------
  `CHAR(n)` /              Fixed-length character  `CHAR(2)`
  `CHARACTER(n)`           string. Values shorter  
                           than `n` are padded     
                           with spaces.            

  `VARCHAR(n)` /           Variable-length string  `VARCHAR(100)`
  `CHARACTER VARYING(n)`   with a maximum length   
                           of `n` characters.      

  `TEXT`                   Variable-length string  `TEXT`
                           with no declared length 
                           limit (subject to       
                           PostgreSQL's field-size 
                           limit).                 
  ------------------------------------------------------------------------

## 2. Numeric Types

  -----------------------------------------------------------------------
  DATATYPE                DESCRIPTION             USAGE
  ----------------------- ----------------------- -----------------------
  `SMALLINT`              2-byte integer; range:  `SMALLINT`
                          -32,768 to 32,767.      

  `INTEGER` / `INT`       4-byte integer; range:  `INTEGER`
                          -2,147,483,648 to       
                          2,147,483,647.          

  `BIGINT`                8-byte integer;         `BIGINT`
                          suitable for very large 
                          whole numbers.          

  `DECIMAL(p,s)` /        Exact numeric value.    `NUMERIC(10,2)`
  `NUMERIC(p,s)`          `p` is total precision  
                          and `s` is digits after 
                          the decimal point.      

  `REAL`                  4-byte approximate      `REAL`
                          floating-point number.  

  `DOUBLE PRECISION`      8-byte approximate      `DOUBLE PRECISION`
                          floating-point number   
                          with greater precision  
                          than `REAL`.            

  `SMALLSERIAL`           Auto-incrementing       `SMALLSERIAL`
                          2-byte integer          
                          shorthand.              

  `SERIAL`                Auto-incrementing       `SERIAL`
                          4-byte integer          
                          shorthand.              

  `BIGSERIAL`             Auto-incrementing       `BIGSERIAL`
                          8-byte integer          
                          shorthand.              
  -----------------------------------------------------------------------

## 3. Date and Time Types

  ----------------------------------------------------------------------------
  DATATYPE                     DESCRIPTION             USAGE
  ---------------------------- ----------------------- -----------------------
  `DATE`                       Stores a calendar date  `DATE`
                               (year, month, and day). 

  `TIME`                       Stores a time of day    `TIME`
                               without a time zone.    

  `TIME(p)`                    Stores a time of day    `TIME(2)`
                               with fractional-second  
                               precision `p`.          

  `TIME WITH TIME ZONE` /      Stores a time of day    `TIMETZ`
  `TIMETZ`                     with a time-zone        
                               offset.                 

  `TIMESTAMP`                  Stores date and time    `TIMESTAMP`
                               without time-zone       
                               conversion.             

  `TIMESTAMP(p)`               Timestamp with          `TIMESTAMP(3)`
                               fractional-second       
                               precision `p`.          

  `TIMESTAMP WITH TIME ZONE` / Stores an instant       `TIMESTAMPTZ`
  `TIMESTAMPTZ`                normalized internally   
                               to UTC; displayed using 
                               the session time zone.  

  `INTERVAL`                   Stores a duration or    `INTERVAL '2 days'`
                               span of time.           
  ----------------------------------------------------------------------------

## 4. Boolean Type

  -----------------------------------------------------------------------
  DATATYPE                DESCRIPTION             USAGE
  ----------------------- ----------------------- -----------------------
  `BOOLEAN` / `BOOL`      Stores `TRUE`, `FALSE`, `BOOLEAN`
                          or `NULL` (unknown).    

  -----------------------------------------------------------------------

## 5. Binary Type

  -----------------------------------------------------------------------
  DATATYPE                DESCRIPTION             USAGE
  ----------------------- ----------------------- -----------------------
  `BYTEA`                 Stores binary data as a `BYTEA`
                          sequence of bytes, such 
                          as file contents or     
                          image data.             

  -----------------------------------------------------------------------

## 6. UUID Type

  DATATYPE   DESCRIPTION                                       USAGE
  ---------- ------------------------------------------------- --------
  `UUID`     Stores a 128-bit universally unique identifier.   `UUID`

## 7. JSON Types

  -----------------------------------------------------------------------
  DATATYPE                DESCRIPTION             USAGE
  ----------------------- ----------------------- -----------------------
  `JSON`                  Stores JSON text and    `JSON`
                          preserves the input     
                          text representation.    

  `JSONB`                 Stores JSON in a        `JSONB`
                          decomposed binary       
                          format; generally       
                          preferred for querying  
                          and indexing JSON data. 
  -----------------------------------------------------------------------

## 8. Collection and Special Types

  -----------------------------------------------------------------------------------------------------
  DATATYPE                DESCRIPTION             USAGE
  ----------------------- ----------------------- -----------------------------------------------------
  `type[]`                An array stores         `INTEGER[]`
                          multiple values of the  
                          same element type in    
                          one column.             

  `ENUM`                  A user-defined type     `CREATE TYPE status AS ENUM ('pending', 'active');`
                          whose value must be one 
                          of a predefined set of  
                          labels.                 

  `RANGE`                 Represents a range of   `INT4RANGE`, `DATERANGE`, `TSRANGE`
                          values, such as a range 
                          of dates or numbers.    

  `BIT(n)`                Fixed-length bit        `BIT(8)`
                          string.                 

  `BIT VARYING(n)` /      Variable-length bit     `VARBIT(16)`
  `VARBIT(n)`             string with an optional 
                          maximum length.         

  `XML`                   Stores XML data.        `XML`
  -----------------------------------------------------------------------------------------------------

## 9. Network Address Types

  -----------------------------------------------------------------------
  DATATYPE                DESCRIPTION             USAGE
  ----------------------- ----------------------- -----------------------
  `INET`                  Stores an IPv4 or IPv6  `INET`
                          host address,           
                          optionally with a       
                          network mask.           

  `CIDR`                  Stores an IPv4 or IPv6  `CIDR`
                          network address.        

  `MACADDR`               Stores a 6-byte MAC     `MACADDR`
                          address.                

  `MACADDR8`              Stores an 8-byte MAC    `MACADDR8`
                          address.                
  -----------------------------------------------------------------------

## 10. Geometric Types

  ---------------------------------------------------------------------------------
  DATATYPE                DESCRIPTION             USAGE
  ----------------------- ----------------------- ---------------------------------
  `POINT`                 Stores a                `POINT(10,20)`
                          two-dimensional point.  

  `LINE`                  Stores an infinite line `LINE '{1,2,3}'`
                          in a plane.             

  `LSEG`                  Stores a line segment.  `LSEG '((0,0),(1,1))'`

  `BOX`                   Stores a rectangular    `BOX '((1,1),(0,0))'`
                          box.                    

  `PATH`                  Stores a geometric      `PATH '((0,0),(1,1),(2,0))'`
                          path.                   

  `POLYGON`               Stores a closed         `POLYGON '((0,0),(1,0),(1,1))'`
                          geometric area.         

  `CIRCLE`                Stores a circle.        `CIRCLE '<(0,0),5>'`
  ---------------------------------------------------------------------------------

## 11. Full-Text Search Types

  -----------------------------------------------------------------------
  DATATYPE                DESCRIPTION             USAGE
  ----------------------- ----------------------- -----------------------
  `TSVECTOR`              Stores a document       `TSVECTOR`
                          prepared for full-text  
                          search.                 

  `TSQUERY`               Stores a full-text      `TSQUERY`
                          search query.           
  -----------------------------------------------------------------------

## 12. Other Useful Types

  -----------------------------------------------------------------------
  DATATYPE                DESCRIPTION             USAGE
  ----------------------- ----------------------- -----------------------
  `MONEY`                 Stores a currency       `MONEY`
                          amount. Formatting and  
                          interpretation depend   
                          on the locale;          
                          `NUMERIC` is often      
                          preferable for portable 
                          financial calculations. 

  `OID`                   Stores an object        `OID`
                          identifier used         
                          internally by some      
                          PostgreSQL system       
                          catalogs and features.  
                          Usually not appropriate 
                          for ordinary            
                          application IDs.        
  -----------------------------------------------------------------------

## Important Notes

-   `CHAR(n)` is fixed-length and space-padded; `VARCHAR(n)` is
    variable-length with a maximum length; `TEXT` is variable-length
    without a declared limit.
-   For ordinary text fields, `TEXT` and `VARCHAR` have no meaningful
    performance advantage over one another in typical PostgreSQL use.
    Choose `VARCHAR(n)` when the length limit is a real data rule.
-   Use `SMALLINT`, `INTEGER`, or `BIGINT` according to the range of
    values required.
-   Use `NUMERIC(p,s)` for exact decimal values such as prices.
    Floating-point types (`REAL` and `DOUBLE PRECISION`) are
    approximate.
-   `TIMESTAMP` does not store a time zone. For event times that
    represent a real moment globally, `TIMESTAMPTZ` is usually the
    better choice.
-   `SERIAL` types are convenient shorthand, but PostgreSQL identity
    columns (`GENERATED ... AS IDENTITY`) are the SQL-standard approach
    for new auto-generated integer keys.
-   PostgreSQL also supports user-defined types, domains, composite
    types, and extension-provided types (for example, PostGIS geometry
    types).

## Identity Column Example

``` sql
CREATE TABLE users (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email TEXT NOT NULL UNIQUE
);
```
