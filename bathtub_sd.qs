{
  "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
  "qs_model": "1.0",
  "id": "bathtub-sd",
  "title": "Bathtub: when is it full?",
  "version": 1,
  "data": {
    "equations": {
      "title": "Equations",
      "description": "One row per variable of the stock-and-flow model (ADR-0024).",
      "licence": "CC0-1.0",
      "attribution": "Quopt Studio example (made-up numbers)",
      "embedded": {
        "columns": [
          "name",
          "kind",
          "equation",
          "inflows",
          "outflows",
          "table",
          "group",
          "units",
          "doc"
        ],
        "rows": [
          [
            "water",
            "stock",
            "0",
            "tap",
            "drain",
            "",
            "Bath",
            "litre",
            "Water in the bath"
          ],
          [
            "tap",
            "flow",
            "tap_flow",
            "",
            "",
            "",
            "Bath",
            "litre/minute",
            "Water from the tap"
          ],
          [
            "drain",
            "flow",
            "drain_rate * water",
            "",
            "",
            "",
            "Bath",
            "litre/minute",
            "Water down the drain: more pressure when the bath is fuller"
          ],
          [
            "room_left",
            "aux",
            "capacity - water",
            "",
            "",
            "",
            "Bath",
            "litre",
            "How much still fits before the bath overflows"
          ]
        ]
      }
    },
    "constants": {
      "title": "Constants",
      "licence": "CC0-1.0",
      "attribution": "Quopt Studio example (made-up numbers)",
      "embedded": {
        "columns": [
          "name",
          "value",
          "doc"
        ],
        "rows": [
          [
            "tap_flow",
            12,
            "Litres per minute from the tap"
          ],
          [
            "drain_rate",
            0.05,
            "Share of the water that drains away per minute"
          ],
          [
            "capacity",
            150,
            "Litres the bath holds"
          ]
        ]
      }
    },
    "tables": {
      "title": "Graphical functions",
      "licence": "CC0-1.0",
      "attribution": "Quopt Studio example (made-up numbers)",
      "embedded": {
        "columns": [
          "table",
          "x",
          "y"
        ],
        "rows": []
      }
    }
  },
  "variants": {
    "slow_tap": {
      "of": "constants",
      "title": "Tap half open",
      "key": [
        "name"
      ],
      "changes": [
        {
          "match": {
            "name": "tap_flow"
          },
          "column": "value",
          "value": 6,
          "was": 12
        }
      ]
    }
  },
  "scenarios": {
    "slow_tap": {
      "title": "tap half open",
      "variants": [
        "slow_tap"
      ]
    }
  },
  "pipeline": {
    "schema_version": "1.0",
    "id": "bathtub",
    "title": "Bathtub: when is it full?",
    "steps": [
      {
        "id": "eq",
        "module": "io.embedded_source",
        "version": "1.0.0",
        "params": {
          "data": "equations"
        }
      },
      {
        "id": "k",
        "module": "io.embedded_source",
        "version": "1.0.0",
        "params": {
          "data": "constants"
        }
      },
      {
        "id": "lk",
        "module": "io.embedded_source",
        "version": "1.0.0",
        "params": {
          "data": "tables"
        }
      },
      {
        "id": "sim",
        "module": "sim.system_dynamics",
        "version": "1.1.0",
        "inputs": {
          "equations": "eq.data",
          "constants": "k.data",
          "tables": "lk.data"
        },
        "params": {
          "start": 0,
          "stop": 60,
          "dt": 0.0625,
          "save_every": 16
        }
      },
      {
        "id": "chart",
        "module": "viz.chart",
        "version": "1.0.0",
        "inputs": {
          "data": "sim.data",
          "labels": "sim.structure"
        },
        "params": {
          "x": "time",
          "primary": [
            "water",
            "room_left"
          ],
          "title": "Water in the bath"
        }
      }
    ]
  },
  "analyses": [],
  "provenance": {
    "notes": "The first stock and flow (STEP_CATALOGUE §9.1). Water runs in from the tap at a fixed rate and out through the drain faster as the bath fills, so the level rises towards tap / drain_rate. Written for Quopt Studio; numbers are illustrative."
  }
}
