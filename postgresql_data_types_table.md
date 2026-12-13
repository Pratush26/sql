# PostgreSQL Data Types

| DATATYPE | DESCRIPTION | USAGE |
|---|---|---|
| `CHAR(n)` / `CHARACTER(n)` | Fixed-length character string. Shorter values are padded with spaces. | `CHAR(50)` |
| `VARCHAR(n)` / `CHARACTER VARYING(n)` | Variable-length string with a maximum length of `n` characters. | `VARCHAR(50)` |
| `TEXT` | Variable-length string with no declared length limit. | `TEXT` |
| `SMALLINT` | 2-byte integer; range: -32,768 to 32,767. | `SMALLINT` |
| `INTEGER` / `INT` | 4-byte integer; range: -2,147,483,648 to 2,147,483,647. | `INTEGER` |
| `BIGINT` | 8-byte integer for very large whole numbers. | `BIGINT` |
| `DECIMAL(p,s)` / `NUMERIC(p,s)` | Exact numeric value; `p` is total precision and `s` is digits after the decimal point. | `NUMERIC(10,2)` |
| `REAL` | 4-byte approximate floating-point number. | `REAL` |
| `DOUBLE PRECISION` | 8-byte approximate floating-point number. | `DOUBLE PRECISION` |
| `SMALLSERIAL` | Auto-incrementing 2-byte integer shorthand. | `SMALLSERIAL` |
| `SERIAL` | Auto-incrementing 4-byte integer shorthand. | `SERIAL` |
| `BIGSERIAL` | Auto-incrementing 8-byte integer shorthand. | `BIGSERIAL` |
| `DATE` | Stores a calendar date (year, month, and day). | `DATE` |
| `TIME` | Stores a time of day without a time zone. | `TIME` |
| `TIME(p)` | Stores a time of day with fractional-second precision `p`. | `TIME(2)` |
| `TIMETZ` / `TIME WITH TIME ZONE` | Stores a time of day with a time-zone offset. | `TIMETZ` |
| `TIMESTAMP` | Stores date and time without time-zone conversion. | `TIMESTAMP` |
| `TIMESTAMP(p)` | Timestamp with fractional-second precision `p`. | `TIMESTAMP(3)` |
| `TIMESTAMPTZ` / `TIMESTAMP WITH TIME ZONE` | Stores an instant normalized internally to UTC and displayed using the session time zone. | `TIMESTAMPTZ` |
| `INTERVAL` | Stores a duration or span of time. | `INTERVAL '2 days'` |
| `BOOLEAN` / `BOOL` | Stores `TRUE`, `FALSE`, or `NULL` (unknown). | `BOOLEAN` |
| `BYTEA` | Stores binary data, such as file contents or image data. | `BYTEA` |
| `UUID` | Stores a 128-bit universally unique identifier. | `UUID` |
| `JSON` | Stores JSON text and preserves its input text representation. | `JSON` |
| `JSONB` | Stores JSON in a decomposed binary format; useful for querying and indexing. | `JSONB` |
| `type[]` | Stores multiple values of the same data type in one column. | `INTEGER[]` |
| `ENUM` | User-defined type restricted to a predefined set of labels. | `CREATE TYPE status AS ENUM ('pending', 'active');` |
| `INT4RANGE` | Represents a range of 4-byte integer values. | `INT4RANGE` |
| `DATERANGE` | Represents a range of dates. | `DATERANGE` |
| `TSRANGE` | Represents a range of timestamps without time zone. | `TSRANGE` |
| `BIT(n)` | Fixed-length bit string. | `BIT(8)` |
| `VARBIT(n)` / `BIT VARYING(n)` | Variable-length bit string with an optional maximum length. | `VARBIT(16)` |
| `XML` | Stores XML data. | `XML` |
| `INET` | Stores an IPv4 or IPv6 host address, optionally with a network mask. | `INET` |
| `CIDR` | Stores an IPv4 or IPv6 network address. | `CIDR` |
| `MACADDR` | Stores a 6-byte MAC address. | `MACADDR` |
| `MACADDR8` | Stores an 8-byte MAC address. | `MACADDR8` |
| `POINT` | Stores a two-dimensional point. | `POINT(10,20)` |
| `LINE` | Stores an infinite line in a plane. | `LINE '{1,2,3}'` |
| `LSEG` | Stores a line segment. | `LSEG '((0,0),(1,1))'` |
| `BOX` | Stores a rectangular box. | `BOX '((1,1),(0,0))'` |
| `PATH` | Stores a geometric path. | `PATH '((0,0),(1,1),(2,0))'` |
| `POLYGON` | Stores a closed geometric area. | `POLYGON '((0,0),(1,0),(1,1))'` |
| `CIRCLE` | Stores a circle. | `CIRCLE '<(0,0),5>'` |
| `TSVECTOR` | Stores a document prepared for full-text search. | `TSVECTOR` |
| `TSQUERY` | Stores a full-text search query. | `TSQUERY` |
| `MONEY` | Stores a currency amount; formatting depends on locale. `NUMERIC` is often preferable for portable financial calculations. | `MONEY` |
| `OID` | Object identifier used by PostgreSQL system catalogs and some internal features; rarely suitable for application IDs. | `OID` |

## Important Notes

- `CHAR(n)` is fixed-length and space-padded; `VARCHAR(n)` is variable-length with a maximum length; `TEXT` has no declared length limit.
- `TEXT` and `VARCHAR` have no meaningful performance advantage over one another in typical PostgreSQL use. Choose `VARCHAR(n)` when the length limit is a real data rule.
- Use `NUMERIC(p,s)` for exact decimal values such as prices. `REAL` and `DOUBLE PRECISION` are approximate.
- `TIMESTAMP` does not store a time zone. For globally meaningful event times, `TIMESTAMPTZ` is usually the better choice.
- `SERIAL` types are shorthand. Identity columns (`GENERATED ... AS IDENTITY`) are the SQL-standard approach for new auto-generated integer keys.
