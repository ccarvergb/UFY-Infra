{
  "node_type_id": {
    "type": "fixed",
    "value": "${node_type}"
  },
  "driver_node_type_id": {
    "type": "fixed",
    "value": "${node_type}"
  },
  "num_workers": {
    "type": "range",
    "minValue": ${min_workers},
    "maxValue": ${max_workers},
    "defaultValue": ${default_workers}
  },
  "autotermination_minutes": {
    "type": "fixed",
    "value": 30
  },
  "enable_elastic_disk": {
    "type": "fixed",
    "value": true
  }
}