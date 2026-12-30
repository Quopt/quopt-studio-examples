{
  "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
  "qs_model": "1.0",
  "id": "supermarket-des",
  "title": "Supermarket checkout on Saturday",
  "version": 1,
  "assistant": {
    "main_variable": "till_queue"
  },
  "data": {
    "sources": {
      "title": "Arrivals",
      "licence": "CC0-1.0",
      "attribution": "Quopt Studio example (made-up numbers)",
      "embedded": {
        "columns": [
          "process",
          "interarrival",
          "first",
          "limit",
          "doc"
        ],
        "rows": [
          [
            "customer",
            "exp(1)",
            0,
            null,
            "Customers reach the tills on average one a minute"
          ]
        ]
      }
    },
    "resources": {
      "title": "Tills",
      "licence": "CC0-1.0",
      "attribution": "Quopt Studio example (made-up numbers)",
      "embedded": {
        "columns": [
          "name",
          "capacity",
          "doc"
        ],
        "rows": [
          [
            "till",
            3,
            "Tills that are open"
          ]
        ]
      }
    },
    "processes": {
      "title": "What a customer does",
      "licence": "CC0-1.0",
      "attribution": "Quopt Studio example (made-up numbers)",
      "embedded": {
        "columns": [
          "process",
          "step",
          "action",
          "resource",
          "amount",
          "duration",
          "next",
          "probability",
          "doc"
        ],
        "rows": [
          [
            "customer",
            "queue",
            "seize",
            "till",
            1,
            null,
            null,
            null,
            "Join the queue for a till"
          ],
          [
            "customer",
            "pay",
            "hold",
            null,
            null,
            "exp(2.5)",
            null,
            null,
            "Scanning and paying take 2.5 minutes on average"
          ],
          [
            "customer",
            "leave_till",
            "release",
            "till",
            1,
            null,
            null,
            null,
            "Free the till"
          ],
          [
            "customer",
            "done",
            "leave",
            null,
            null,
            null,
            null,
            null,
            "Leave the shop"
          ]
        ]
      }
    }
  },
  "variants": {
    "four_tills": {
      "of": "resources",
      "title": "Four tills open",
      "key": [
        "name"
      ],
      "changes": [
        {
          "match": {
            "name": "till"
          },
          "column": "capacity",
          "value": 4,
          "was": 3
        }
      ]
    }
  },
  "scenarios": {
    "four_tills": {
      "title": "four tills",
      "variants": [
        "four_tills"
      ]
    }
  },
  "pipeline": {
    "schema_version": "1.0",
    "id": "supermarket",
    "title": "Supermarket checkout on Saturday",
    "steps": [
      {
        "id": "src",
        "module": "io.embedded_source",
        "version": "1.0.0",
        "params": {
          "data": "sources"
        }
      },
      {
        "id": "res",
        "module": "io.embedded_source",
        "version": "1.0.0",
        "params": {
          "data": "resources"
        }
      },
      {
        "id": "proc",
        "module": "io.embedded_source",
        "version": "1.0.0",
        "params": {
          "data": "processes"
        }
      },
      {
        "id": "des",
        "module": "sim.discrete_event",
        "version": "1.0.0",
        "inputs": {
          "sources": "src.data",
          "resources": "res.data",
          "processes": "proc.data"
        },
        "params": {
          "stop": 600,
          "warmup": 60,
          "seed": 11,
          "save_every": 5,
          "entity": "customers",
          "time_unit": "minute"
        }
      },
      {
        "id": "chart",
        "module": "viz.chart",
        "version": "1.0.0",
        "inputs": {
          "data": "des.timeline",
          "labels": "des.labels"
        },
        "params": {
          "x": "time",
          "primary": [
            "in_system",
            "till_queue",
            "till_busy"
          ],
          "title": "Customers at the tills"
        }
      }
    ]
  },
  "analyses": [],
  "provenance": {
    "notes": "How many tills keep the wait short (STEP_CATALOGUE §9.2)? Random arrivals and payment times make this the textbook M/M/c queue, whose mean wait is known exactly (Erlang C). Written for Quopt Studio; numbers are illustrative."
  }
}
