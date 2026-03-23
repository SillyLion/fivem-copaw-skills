# FiveM Log Analyzer

Analyze FiveM server logs to identify errors, warnings, and performance issues.

## Description

This skill analyzes FiveM server log files to identify patterns, errors, warnings, and performance issues, providing detailed reports with actionable recommendations.

## Department Assignment

- **Department**: 门下省 (Menxia - Review Department)
- **Ministry**: 刑部 (Justice Ministry)
- **Recommended Agent**: reviewer, justice_minister

## Parameters

- `log_file` (required): Path to log file
- `analysis_type` (optional): Type - "errors", "warnings", "performance", "security", or "full". Default: "full"
- `time_range` (optional): Time range - "last_hour", "last_24h", or "custom". Default: "last_hour"

## Instructions

When analyzing FiveM logs:

1. **Parse Log File**
   - Extract timestamps and messages
   - Identify log levels (ERROR, WARNING, INFO)
   - Group related entries

2. **Categorize Entries**
   - Script errors
   - Resource issues
   - Database problems
   - Network errors
   - Performance warnings

3. **Identify Patterns**
   - Repeated errors
   - Error frequency
   - Affected resources
   - Time-based patterns

4. **Generate Report**
   - Summary statistics
   - Critical issues
   - Recommendations
   - Trend analysis

## Error Patterns

### SCRIPT ERROR
```
SCRIPT ERROR in resource_name: @resource_name/file.lua:42: attempt to index a nil value
```
**Severity**: High
**Action**: Check variable initialization at line 42

### Failed to load resource
```
Failed to load resource resource_name
```
**Severity**: High
**Action**: Check fxmanifest.lua and file paths

### MySQL connection failed
```
[mysql-async] MySQL connection failed
```
**Severity**: Critical
**Action**: Check database configuration

### Hitch warning
```
Hitch warning: frame time of 150 ms
```
**Severity**: Medium
**Action**: Optimize resource code

## Analysis Commands

```bash
# View recent errors
tail -f server.log | grep -i error

# Count errors
grep -c "SCRIPT ERROR" server.log

# Filter by resource
grep "resource_name" server.log

# Show last 100 lines
tail -n 100 server.log
```

## Report Format

```
📊 Log Analysis Report

⏰ Time Range: Last 24 hours
📁 Log File: server.log

📈 Summary:
- Total Errors: 45
- Total Warnings: 120
- Critical Issues: 3
- Affected Resources: 8

🚨 Critical Issues:

1. MySQL Connection Failures (15 occurrences)
   First: 2026-03-07 14:30:15
   Last: 2026-03-07 15:45:22
   Resource: esx_shops
   Solution: Check database credentials

2. Script Error in esx_vehicleshop (8 occurrences)
   Error: attempt to index a nil value
   Location: server/main.lua:156
   Solution: Add nil check for PlayerData

[... more issues ...]

💡 Recommendations:
1. Fix database connection immediately
2. Update esx_vehicleshop to latest version
3. Add error handling in custom resources
4. Monitor performance metrics
```

## Example Usage

```
User: "Analyze my server logs for errors"

Agent Response:
🔍 Analyzing FiveM Server Logs...

📊 Analysis Results:

🚨 Critical (2):
1. Database connection failures - 15 times
   → Check MySQL credentials in server.cfg

2. Resource crash: esx_shops
   → Script error at line 45, nil value access

⚠️ High Priority (5):
1. Performance hitch warnings - 8 times
   → Resource 'custom_hud' taking 150ms per tick
   → Optimize main loop, add Citizen.Wait()

2. Missing dependency warnings - 3 resources
   → Install mysql-async for esx_shops

📈 Performance Issues:
- custom_hud: 150ms avg tick time (optimize!)
- esx_vehicleshop: 45ms avg tick time (acceptable)

✅ Recommendations:
1. Fix database connection (URGENT)
2. Optimize custom_hud resource
3. Install missing dependencies
4. Add error handling in custom scripts

Would you like detailed analysis of any specific issue?
```

## Related Skills

- error_debugger - Debug specific errors
- performance_monitor - Monitor performance
- security_audit - Security log analysis

## Tags

troubleshooting, logs, analysis, fivem, monitoring, 门下省, 刑部
