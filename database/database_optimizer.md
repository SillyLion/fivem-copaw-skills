# FiveM Database Optimizer

Optimize MySQL database performance for FiveM servers.

## Description

This skill analyzes and optimizes MySQL databases used by FiveM servers, including table optimization, index management, and query performance tuning.

## Department Assignment

- **Department**: 尚书省 (Shangshu - Execution Department)
- **Ministry**: 户部 (Finance Ministry)
- **Recommended Agent**: finance_minister

## Parameters

- `optimization_type` (optional): Type - "analyze", "optimize_tables", "index_suggestions", "query_optimization", or "full". Default: "analyze"
- `database_name` (required): Database name to optimize

## Instructions

When optimizing FiveM databases:

1. **Analyze Tables**
   - Check table sizes
   - Review index usage
   - Detect fragmentation
   - Identify slow queries

2. **Optimize Structure**
   - Add missing indexes
   - Remove unused indexes
   - Optimize table structure
   - Run OPTIMIZE TABLE

3. **Tune Queries**
   - Identify slow queries
   - Rewrite inefficient queries
   - Add proper indexes
   - Use EXPLAIN to analyze

4. **Implement Best Practices**
   - Use parameterized queries
   - Limit result sets
   - Add appropriate indexes
   - Regular maintenance

## Common Optimizations

### Add Indexes

```sql
-- Users table
CREATE INDEX idx_identifier ON users(identifier);
CREATE INDEX idx_license ON users(license);

-- Owned vehicles
CREATE INDEX idx_owner ON owned_vehicles(owner);
CREATE INDEX idx_plate ON owned_vehicles(plate);

-- Inventory
CREATE INDEX idx_owner ON player_inventory(owner);
CREATE INDEX idx_item ON player_inventory(item);
```

### Optimize Queries

```sql
-- ❌ Bad - SELECT *
SELECT * FROM users WHERE identifier = 'xxx';

-- ✅ Good - Specific columns + LIMIT
SELECT id, identifier, name
FROM users
WHERE identifier = 'xxx'
LIMIT 1;

-- ❌ Bad - No index
SELECT * FROM owned_vehicles WHERE owner = 'xxx';

-- ✅ Good - With index
CREATE INDEX idx_owner ON owned_vehicles(owner);
SELECT plate, vehicle FROM owned_vehicles WHERE owner = 'xxx';
```

### Optimize Tables

```sql
-- Analyze table
ANALYZE TABLE users;

-- Optimize table (defragment)
OPTIMIZE TABLE users;

-- Check table status
SHOW TABLE STATUS LIKE 'users';
```

## SQL Commands

```sql
-- Show indexes
SHOW INDEX FROM table_name;

-- Explain query
EXPLAIN SELECT * FROM users WHERE identifier = 'xxx';

-- Enable slow query log
SET GLOBAL slow_query_log = 'ON';
SET GLOBAL long_query_time = 1;

-- Show table size
SELECT
    table_name,
    ROUND(((data_length + index_length) / 1024 / 1024), 2) AS 'Size (MB)'
FROM information_schema.TABLES
WHERE table_schema = 'database_name'
ORDER BY (data_length + index_length) DESC;
```

## Performance Metrics

### Query Time
- Excellent: < 10ms
- Good: 10-50ms
- Acceptable: 50-100ms
- Slow: 100-1000ms
- Critical: > 1000ms

### Table Size
- Small: < 10,000 rows
- Medium: 10,000-100,000 rows
- Large: 100,000-1,000,000 rows
- Very Large: > 1,000,000 rows

## Best Practices

1. **Use Parameterized Queries**
```lua
-- ❌ Bad - SQL injection risk
MySQL.Async.fetchAll("SELECT * FROM users WHERE id = " .. id)

-- ✅ Good - Safe
MySQL.Async.fetchAll('SELECT * FROM users WHERE id = @id', {
    ['@id'] = id
})
```

2. **Limit Results**
```sql
-- Always use LIMIT for single results
SELECT * FROM users WHERE identifier = 'xxx' LIMIT 1;
```

3. **Index Foreign Keys**
```sql
-- Index columns used in WHERE, JOIN, ORDER BY
CREATE INDEX idx_owner ON owned_vehicles(owner);
```

4. **Regular Maintenance**
```sql
-- Weekly optimization
OPTIMIZE TABLE users, owned_vehicles, player_inventory;

-- Monthly analysis
ANALYZE TABLE users, owned_vehicles, player_inventory;
```

## Example Usage

```
User: "Optimize my FiveM database"

Agent Response:
🔧 Database Optimization Analysis

📊 Database: essentialmode

📈 Table Analysis:

1. users (125,450 rows, 45MB)
   ✅ Properly indexed
   ⚠️ Fragmentation: 15%
   → Run: OPTIMIZE TABLE users;

2. owned_vehicles (89,320 rows, 32MB)
   ❌ Missing index on 'owner' column
   → CREATE INDEX idx_owner ON owned_vehicles(owner);

3. player_inventory (456,789 rows, 128MB)
   ⚠️ Large table, slow queries detected
   → Add composite index: (owner, item)

🐌 Slow Queries Detected:

1. Query: SELECT * FROM owned_vehicles WHERE owner = ?
   Time: 450ms (SLOW!)
   Fix: Add index on 'owner' column

2. Query: SELECT * FROM player_inventory WHERE owner = ?
   Time: 320ms (SLOW!)
   Fix: Add index + use specific columns

💡 Optimization Plan:

1. Add missing indexes (PRIORITY: HIGH)
```sql
CREATE INDEX idx_owner ON owned_vehicles(owner);
CREATE INDEX idx_owner_item ON player_inventory(owner, item);
```

2. Optimize fragmented tables
```sql
OPTIMIZE TABLE users;
OPTIMIZE TABLE owned_vehicles;
```

3. Rewrite slow queries
```lua
-- Instead of SELECT *
MySQL.Async.fetchAll('SELECT plate, vehicle FROM owned_vehicles WHERE owner = @owner', {
    ['@owner'] = identifier
})
```

📊 Expected Improvements:
- Query time: 450ms → ~15ms (96% faster)
- Table size: -12% after optimization
- Overall performance: +85%

Apply optimizations? (Y/N)
```

## Related Skills

- backup_restore - Backup before optimization
- performance_monitor - Monitor results
- log_analyzer - Analyze query logs

## Tags

database, optimization, mysql, performance, fivem, 尚书省, 户部
