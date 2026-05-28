locals {
  cpu_alert     = var.alerts.cpu
  memory_alert  = var.alerts.memory
  storage_alert = var.alerts.storage
  active_connections_alert = var.alerts.active_connections
  active_sessions_alert    = var.alerts.active_sessions
  longest_query_alert      = var.alerts.longest_query

  metric_alerts = {
    high_cpu = {
      enabled     = local.cpu_alert.enabled
      name        = "${var.name}-postgres-high-cpu"
      description = "PostgreSQL Flexible Server CPU usage is above ${local.cpu_alert.threshold}%."
      metric_name = "cpu_percent"
      aggregation = local.cpu_alert.aggregation
      operator    = "GreaterThan"
      threshold   = local.cpu_alert.threshold
      severity    = local.cpu_alert.severity
      frequency   = local.cpu_alert.frequency
      window_size = local.cpu_alert.window_size
    }

    high_memory = {
      enabled     = local.memory_alert.enabled
      name        = "${var.name}-postgres-high-memory"
      description = "PostgreSQL Flexible Server memory usage is above ${local.memory_alert.threshold}%."
      metric_name = "memory_percent"
      aggregation = local.memory_alert.aggregation
      operator    = "GreaterThan"
      threshold   = local.memory_alert.threshold
      severity    = local.memory_alert.severity
      frequency   = local.memory_alert.frequency
      window_size = local.memory_alert.window_size
    }

    high_storage = {
      enabled     = local.storage_alert.enabled
      name        = "${var.name}-postgres-high-storage"
      description = "PostgreSQL Flexible Server storage usage is above ${local.storage_alert.threshold}%."
      metric_name = "storage_percent"
      aggregation = local.storage_alert.aggregation
      operator    = "GreaterThan"
      threshold   = local.storage_alert.threshold
      severity    = local.storage_alert.severity
      frequency   = local.storage_alert.frequency
      window_size = local.storage_alert.window_size
    }

    active_connections = {
      enabled     = local.active_connections_alert.enabled
      name        = "${var.name}-postgres-active-connections"
      description = "PostgreSQL Flexible Server active connections are above ${local.active_connections_alert.threshold}."
      metric_name = "active_connections"
      aggregation = local.active_connections_alert.aggregation
      operator    = "GreaterThan"
      threshold   = local.active_connections_alert.threshold
      severity    = local.active_connections_alert.severity
      frequency   = local.active_connections_alert.frequency
      window_size = local.active_connections_alert.window_size
      dimensions  = []
    }

    active_sessions = {
      enabled     = local.active_sessions_alert.enabled
      name        = "${var.name}-postgres-active-sessions"
      description = "PostgreSQL Flexible Server active sessions are above ${local.active_sessions_alert.threshold}."
      metric_name = "sessions_by_state"
      aggregation = local.active_sessions_alert.aggregation
      operator    = "GreaterThan"
      threshold   = local.active_sessions_alert.threshold
      severity    = local.active_sessions_alert.severity
      frequency   = local.active_sessions_alert.frequency
      window_size = local.active_sessions_alert.window_size

      dimensions = [
        {
          name     = "State"
          operator = "Include"
          values   = ["active"]
        }
      ]
    }

    longest_query = {
      enabled     = local.longest_query_alert.enabled
      name        = "${var.name}-postgres-longest-query"
      description = "PostgreSQL Flexible Server has a currently running query older than ${local.longest_query_alert.threshold_seconds} seconds."
      metric_name = "longest_query_time_sec"
      aggregation = local.longest_query_alert.aggregation
      operator    = "GreaterThan"
      threshold   = local.longest_query_alert.threshold_seconds
      severity    = local.longest_query_alert.severity
      frequency   = local.longest_query_alert.frequency
      window_size = local.longest_query_alert.window_size
      dimensions  = []
    }
  }


  enabled_metric_alerts = {
    for k, v in local.metric_alerts : k => v
    if v.enabled
  }
}