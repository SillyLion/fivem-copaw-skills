# FiveM Performance Monitor

Monitor FiveM server performance metrics and identify bottlenecks.

## Description

This skill monitors real-time server performance including tick time, CPU usage, memory consumption, and resource performance to identify and resolve bottlenecks.

## Department Assignment

- **Department**: 尚书省 (Shangshu - Execution Department)
- **Ministry**: 户部 (Finance Ministry)
- **Recommended Agent**: finance_minister

## Parameters

- `monitor_duration` (optional): Monitoring duration in seconds. Default: 300
- `alert_threshold` (optional): Alert thresholds for metrics. Default: {"cpu_usage": 80, "memory_usage": 85, "tick_time": 50}

## Instructions

When monitoring FiveM performance:

1. **Collect Metrics**
   - Server tick time
   - CPU usage
   - Memory consumption
   - Player count
   - Resource performance
   - Network bandwidth

2. **Analyze Performance**
   - Identify high-usage resources
   - Detect performance degradation
   - Find memory leaks
   - Check network issues

3. **Generate Alerts**
   - Critical: tick_time > 50ms, CPU > 90%
   - Warning: tick_time > 30ms, CPU > 80%
   - Info: Normal operation

4. **Provide Recommendations**
   - Optimization suggestions
   - Resource-specific fixes
   - Configuration tuning

## Performance Metrics

### Server Metrics

**Tick Time**
- Healthy: < 10ms
- Warning: 10-30ms
- Critical: > 30ms

**CPU Usage**
- Healthy: < 60%
- Warning: 60-80%
- Critical: > 80%

**Memory Usage**
- Healthy: < 4GB
- Warning: 4-6GB
- Critical: > 6GB

### Resource Metrics

**Execution Time**
- Threshold: > 5ms per tick needs optimization

**Memory Usage**
- Threshold: > 100MB needs investigation

**Event Frequency**
- Threshold: > 1000 events/sec may indicate issues

## Monitoring Commands

```
resmon          # Open resource monitor
profiler start  # Start profiler
status          # Show server status
```

## Optimization Suggestions

### High Tick Time
```lua
-- ❌ Bad - Blocking main thread
while true do
    -- Heavy computation
end

-- ✅ Good - Non-blocking
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(1000)
        -- Computation
    end
end)
```

### High CPU Usage
- Identify CPU-intensive resources with `resmon`
- Optimize algorithms
- Reduce unnecessary calculations
- Use caching

### High Memory Usage
- Check for memory leaks
- Clear unused objects
- Optimize data structures
- Consider server restart schedule

### High Network Usage
- Reduce event frequency
- Compress data
- Batch network calls
- Optimize sync

## Alert Rules

### Critical Alerts
- Tick time > 50ms
- CPU usage > 90%
- Memory usage > 90%
- Resource crash

### Warning Alerts
- Tick time > 30ms
- CPU usage > 80%
- Memory usage > 85%
- High event frequency

## Example Usage

```
User: "Monitor my server performance"

Agent Response:
📊 FiveM Performance Monitor

⏱️ Monitoring Duration: 5 minutes

📈 Current Metrics:
- Tick Time: 15ms (⚠️ Warning)
- CPU Usage: 75% (✅ Good)
- Memory: 3.2GB / 8GB (✅ Good)
- Players: 28 / 32
- Network: 450 KB/s in, 890 KB/s out

🔝 Top Resource Usage:

1. custom_hud
   - Tick Time: 8ms (⚠️ High)
   - Memory: 45MB
   - Recommendation: Optimize main loop

2. esx_vehicleshop
   - Tick Time: 3ms (✅ Good)
   - Memory: 28MB

3. esx_shops
   - Tick Time: 2ms (✅ Good)
   - Memory: 15MB

⚠️ Issues Detected:

1. High tick time in custom_hud
   → Add Citizen.Wait() in loops
   → Reduce draw calls

2. Memory slowly increasing
   → Possible memory leak in custom_hud
   → Check for unreleased objects

💡 Recommendations:
1. Optimize custom_hud (Priority: High)
2. Monitor memory trend
3. Consider increasing Citizen.Wait() intervals
4. Review event handlers for efficiency

Overall Health: 🟡 Fair (needs optimization)
```

## Related Skills

- log_analyzer - Analyze performance logs
- database_optimizer - Optimize database queries
- error_debugger - Debug performance issues

## Tags

performance, monitoring, optimization, fivem, server-ops, 尚书省, 户部
