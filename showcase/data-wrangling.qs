{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "data-wrangling",
 "title": "Data steps: from a messy export to a tidy table",
 "version": 1,
 "field": "showcase",
 "description": "An export of 60 orders with untidy names, amounts written with a decimal comma, missing quantities and region codes. Ten data steps clean it, check it, join the region names, and end in a tidy table per region and month with a running total.",
 "data": {
  "orders": {
   "title": "Order export",
   "description": "As it comes out of an old system: names with extra spaces and odd capitals, amounts as text with a decimal comma, empty quantities.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "order",
     "customer",
     "region_code",
     "amount",
     "date",
     "quantity"
    ],
    "rows": [
     [
      1,
      "Eva  smit",
      "W",
      "345,61",
      "2026-08-15",
      2
     ],
     [
      2,
      "Eva  smit",
      "S",
      "200,79",
      "2026-10-26",
      2
     ],
     [
      3,
      "dana Visser",
      "N",
      "135,29",
      "2026-02-18",
      1
     ],
     [
      4,
      "dana Visser",
      "W",
      "268,49",
      "2026-10-21",
      2
     ],
     [
      5,
      "Eva  smit",
      "N",
      "44,0",
      "2026-01-07",
      2
     ],
     [
      6,
      "dana Visser",
      "N",
      "143,99",
      "2026-10-27",
      2
     ],
     [
      7,
      "Frank de Boer",
      "S",
      "131,78",
      "2026-01-22",
      1
     ],
     [
      8,
      "Frank de Boer",
      "W",
      "125,7",
      "2026-09-27",
      1
     ],
     [
      9,
      "CHRIS bakker ",
      "E",
      "308,04",
      "2026-09-10",
      null
     ],
     [
      10,
      "  anna de vries",
      "N",
      "233,99",
      "2026-02-13",
      1
     ],
     [
      11,
      "dana Visser",
      "E",
      "45,39",
      "2026-01-28",
      1
     ],
     [
      12,
      "Bram  Jansen",
      "S",
      "372,28",
      "2026-01-16",
      null
     ],
     [
      13,
      "dana Visser",
      "W",
      "47,75",
      "2026-11-07",
      3
     ],
     [
      14,
      "  anna de vries",
      "E",
      "138,26",
      "2026-01-14",
      1
     ],
     [
      15,
      "Bram  Jansen",
      "S",
      "288,67",
      "2026-01-02",
      null
     ],
     [
      16,
      "Bram  Jansen",
      "W",
      "279,19",
      "2026-04-15",
      2
     ],
     [
      17,
      "dana Visser",
      "S",
      "264,61",
      "2026-02-13",
      null
     ],
     [
      18,
      "  anna de vries",
      "S",
      "122,52",
      "2026-10-10",
      null
     ],
     [
      19,
      "Bram  Jansen",
      "N",
      "91,18",
      "2026-10-21",
      1
     ],
     [
      20,
      "Bram  Jansen",
      "N",
      "101,03",
      "2026-05-01",
      3
     ],
     [
      21,
      "dana Visser",
      "E",
      "47,89",
      "2026-02-07",
      2
     ],
     [
      22,
      "Eva  smit",
      "N",
      "160,1",
      "2026-10-15",
      2
     ],
     [
      23,
      "Eva  smit",
      "W",
      "71,58",
      "2026-07-06",
      2
     ],
     [
      24,
      "Bram  Jansen",
      "E",
      "330,76",
      "2026-04-24",
      2
     ],
     [
      25,
      "Frank de Boer",
      "S",
      "259,01",
      "2026-09-07",
      null
     ],
     [
      26,
      "Eva  smit",
      "W",
      "49,83",
      "2026-01-04",
      1
     ],
     [
      27,
      "Eva  smit",
      "N",
      "385,82",
      "2026-04-24",
      null
     ],
     [
      28,
      "CHRIS bakker ",
      "W",
      "179,91",
      "2026-10-16",
      3
     ],
     [
      29,
      "Frank de Boer",
      "S",
      "391,33",
      "2026-03-08",
      null
     ],
     [
      30,
      "CHRIS bakker ",
      "N",
      "100,71",
      "2026-04-24",
      1
     ],
     [
      31,
      "CHRIS bakker ",
      "N",
      "176,34",
      "2026-04-02",
      1
     ],
     [
      32,
      "CHRIS bakker ",
      "S",
      "160,14",
      "2026-10-05",
      1
     ],
     [
      33,
      "Bram  Jansen",
      "E",
      "358,56",
      "2026-06-22",
      2
     ],
     [
      34,
      "  anna de vries",
      "N",
      "200,42",
      "2026-06-23",
      3
     ],
     [
      35,
      "  anna de vries",
      "N",
      "247,38",
      "2026-02-16",
      1
     ],
     [
      36,
      "CHRIS bakker ",
      "E",
      "71,91",
      "2026-02-03",
      null
     ],
     [
      37,
      "Eva  smit",
      "W",
      "159,75",
      "2026-01-24",
      2
     ],
     [
      38,
      "CHRIS bakker ",
      "E",
      "52,27",
      "2026-08-03",
      null
     ],
     [
      39,
      "dana Visser",
      "N",
      "237,67",
      "2026-10-22",
      null
     ],
     [
      40,
      "Eva  smit",
      "W",
      "24,73",
      "2026-02-03",
      1
     ],
     [
      41,
      "CHRIS bakker ",
      "N",
      "354,32",
      "2026-12-11",
      null
     ],
     [
      42,
      "dana Visser",
      "W",
      "195,8",
      "2026-09-03",
      1
     ],
     [
      43,
      "Eva  smit",
      "E",
      "53,34",
      "2026-01-08",
      1
     ],
     [
      44,
      "Eva  smit",
      "W",
      "270,85",
      "2026-08-09",
      1
     ],
     [
      45,
      "CHRIS bakker ",
      "E",
      "74,42",
      "2026-10-07",
      null
     ],
     [
      46,
      "CHRIS bakker ",
      "S",
      "270,8",
      "2026-08-16",
      2
     ],
     [
      47,
      "dana Visser",
      "E",
      "273,04",
      "2026-04-21",
      null
     ],
     [
      48,
      "Bram  Jansen",
      "S",
      "166,08",
      "2026-10-11",
      2
     ],
     [
      49,
      "Bram  Jansen",
      "S",
      "208,66",
      "2026-01-23",
      1
     ],
     [
      50,
      "Bram  Jansen",
      "E",
      "62,88",
      "2026-08-09",
      2
     ],
     [
      51,
      "dana Visser",
      "W",
      "257,78",
      "2026-08-22",
      3
     ],
     [
      52,
      "CHRIS bakker ",
      "W",
      "48,38",
      "2026-01-09",
      1
     ],
     [
      53,
      "Eva  smit",
      "E",
      "154,6",
      "2026-11-26",
      1
     ],
     [
      54,
      "dana Visser",
      "S",
      "192,84",
      "2026-01-25",
      null
     ],
     [
      55,
      "Bram  Jansen",
      "E",
      "316,12",
      "2026-01-21",
      1
     ],
     [
      56,
      "  anna de vries",
      "W",
      "259,39",
      "2026-11-21",
      3
     ],
     [
      57,
      "Frank de Boer",
      "N",
      "95,26",
      "2026-08-09",
      2
     ],
     [
      58,
      "dana Visser",
      "N",
      "223,24",
      "2026-01-06",
      2
     ],
     [
      59,
      "CHRIS bakker ",
      "E",
      "225,08",
      "2026-09-17",
      2
     ],
     [
      60,
      "Frank de Boer",
      "W",
      "364,37",
      "2026-02-14",
      null
     ]
    ]
   }
  },
  "regions": {
   "title": "Regions",
   "description": "The lookup table of region codes.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "region_code",
     "region"
    ],
    "rows": [
     [
      "N",
      "North"
     ],
     [
      "S",
      "South"
     ],
     [
      "E",
      "East"
     ],
     [
      "W",
      "West"
     ]
    ]
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "data-wrangling",
  "title": "Data steps: from a messy export to a tidy table",
  "steps": [
   {
    "id": "orders",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "orders"
    },
    "title": "Orders"
   },
   {
    "id": "regions",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "regions"
    },
    "title": "Regions"
   },
   {
    "id": "trim",
    "module": "data.text",
    "version": "1.0.0",
    "title": "Clean names",
    "inputs": {
     "data": "orders.data"
    },
    "params": {
     "column": "customer",
     "operation": "trim"
    }
   },
   {
    "id": "names",
    "module": "data.text",
    "version": "1.0.0",
    "title": "Capitalise",
    "inputs": {
     "data": "trim.data"
    },
    "params": {
     "column": "customer",
     "operation": "title"
    }
   },
   {
    "id": "cast",
    "module": "data.cast",
    "version": "1.0.0",
    "title": "Amount to number",
    "inputs": {
     "data": "names.data"
    },
    "params": {
     "columns": [
      "amount"
     ],
     "to": "number",
     "decimal": ","
    }
   },
   {
    "id": "check",
    "module": "data.validate",
    "version": "1.0.0",
    "title": "Check rules",
    "inputs": {
     "data": "cast.data"
    },
    "params": {
     "rules": [
      {
       "column": "amount",
       "rule": "range",
       "value": "0-1000"
      },
      {
       "column": "quantity",
       "rule": "not_empty"
      },
      {
       "column": "order",
       "rule": "unique"
      }
     ]
    }
   },
   {
    "id": "fill",
    "module": "data.missing",
    "version": "1.0.0",
    "title": "Fill quantity",
    "inputs": {
     "data": "cast.data"
    },
    "params": {
     "columns": [
      "quantity"
     ],
     "action": "constant",
     "value": 1
    }
   },
   {
    "id": "join",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Add region names",
    "inputs": {
     "left": "fill.data",
     "right": "regions.data"
    },
    "params": {
     "how": "left",
     "on": [
      "region_code"
     ]
    }
   },
   {
    "id": "dates",
    "module": "data.dates",
    "version": "1.0.0",
    "title": "Month of the order",
    "inputs": {
     "data": "join.data"
    },
    "params": {
     "column": "date",
     "parts": [
      "month"
     ]
    }
   },
   {
    "id": "value",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Order value",
    "inputs": {
     "data": "dates.data"
    },
    "params": {
     "name": "value",
     "expr": "amount * quantity"
    }
   },
   {
    "id": "size",
    "module": "data.recode",
    "version": "1.0.0",
    "title": "Size class",
    "inputs": {
     "data": "value.data"
    },
    "params": {
     "column": "value",
     "into": "size",
     "ranges": [
      {
       "max": 200,
       "to": "small"
      },
      {
       "min": 200,
       "max": 600,
       "to": "medium"
      },
      {
       "min": 600,
       "to": "large"
      }
     ]
    }
   },
   {
    "id": "pivot",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Value per month and region",
    "inputs": {
     "data": "size.data"
    },
    "params": {
     "rows": [
      "date_month"
     ],
     "key": "region",
     "values": "value",
     "fn": "sum"
    }
   },
   {
    "id": "sorted",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "By month",
    "inputs": {
     "data": "pivot.data"
    },
    "params": {
     "by": [
      {
       "column": "date_month"
      }
     ]
    }
   },
   {
    "id": "running",
    "module": "data.window",
    "version": "1.0.0",
    "title": "Running total North",
    "inputs": {
     "data": "sorted.data"
    },
    "params": {
     "order_by": "date_month",
     "column": "North",
     "function": "running_total",
     "into": "north_so_far"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Stacked bar chart",
    "inputs": {
     "data": "running.data"
    },
    "params": {
     "x": "date_month",
     "primary": [
      "North",
      "South",
      "East",
      "West"
     ],
     "type": "stacked_bar",
     "title": "Chart"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Most of an analysis is getting the data right. A tidy table has one row per observation, one column per variable and one table per kind of thing (Wickham 2014). The steps here each do one thing, so every change can be seen and undone: clean text (trim, capitals), change types (a decimal comma becomes a number), fill missing values, check rules (Check data quality reports what breaks a rule instead of hiding it), recode codes into names, take the parts of a date, compute new columns, join a lookup table, pivot to a table per month, and calculate over time (a running total).\n\nBecause every step keeps its input, you can see the effect of each one by clicking its result; a filter that silently drops rows is the usual cause of a wrong total.\n\nReferences: Wickham, H. (2014). Tidy data. Journal of Statistical Software, 59(10), 1–23; Dasu, T., & Johnson, T. (2003). Exploratory Data Mining and Data Cleaning. Wiley\n\nData: Made-up data of a realistic order, generated with a fixed seed to show what these steps are for; they describe no real people or firms.",
  "theory": "Most of an analysis is getting the data right. A tidy table has one row per observation, one column per variable and one table per kind of thing (Wickham 2014). The steps here each do one thing, so every change can be seen and undone: clean text (trim, capitals), change types (a decimal comma becomes a number), fill missing values, check rules (Check data quality reports what breaks a rule instead of hiding it), recode codes into names, take the parts of a date, compute new columns, join a lookup table, pivot to a table per month, and calculate over time (a running total).\n\nBecause every step keeps its input, you can see the effect of each one by clicking its result; a filter that silently drops rows is the usual cause of a wrong total.",
  "references": [
   "Wickham, H. (2014). Tidy data. Journal of Statistical Software, 59(10), 1–23",
   "Dasu, T., & Johnson, T. (2003). Exploratory Data Mining and Data Cleaning. Wiley"
  ],
  "exercises": [
   "Click the result of Check rules: which rule breaks, and in how many rows?",
   "Remove the step Fill quantity: what happens to the order value of those rows?",
   "Change the size classes so that 'large' starts at 400."
  ],
  "data": "Made-up data of a realistic order, generated with a fixed seed to show what these steps are for; they describe no real people or firms."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Data steps: from a messy export to a tidy table: a short tour",
   "steps": [
    {
     "title": "Data steps: from a messy export to a tidy table",
     "text": "An export of 60 orders with untidy names, amounts written with a decimal comma, missing quantities and region codes. Ten data steps clean it, check it, join the region names, and end in a tidy table per region and month with a running total.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Most of an analysis is getting the data right. A tidy table has one row per observation, one column per variable and one table per kind of thing (Wickham 2014). The steps here each do one thing, so every change can be seen and undone: clean text (trim, capitals), change types (a decimal comma becomes a number), fill missing values, check rules (Check data quality reports what breaks a rule instead of hiding it), recode codes into names, take the parts of a date, compute new columns, join a lookup table, pivot to a table per month, and calculate over time (a running total).",
     "action": "goto",
     "goto": "#pipeline"
    },
    {
     "title": "Run it",
     "text": "Press Run. The result lands in the notebook as a cell with tables and charts.",
     "action": "run"
    },
    {
     "title": "What the main step does",
     "text": "Every step has a page with its theory (ⓘ). The assistant explains the step in this model.",
     "action": "ask",
     "ask": "What does this step do?",
     "object": {
      "type": "step",
      "id": "running"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. Click the result of Check rules: which rule breaks, and in how many rows?\n2. Remove the step Fill quantity: what happens to the order value of those rows?\n3. Change the size classes so that 'large' starts at 400."
    }
   ]
  }
 }
}
