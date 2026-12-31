{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "data-wrangling",
 "title": "Data steps: from a messy export to a tidy table",
 "version": 1,
 "field": "showcase",
 "description": "An export of 60 orders with untidy names, amounts written with a decimal comma, missing quantities and region codes. Ten data steps clean it, check it, join the region names, and end in a tidy table per region and month with a running total. This example was made with AI. It is for educational purposes only.",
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
  },
  "choices": {
   "title": "Your choices",
   "description": "What you do with missing quantities and high amounts.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "empty_is",
      1
     ],
     [
      "largest",
      400
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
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
    "id": "own_o",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Which quantities were empty",
    "inputs": {
     "data": "cast.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "order"
      },
      {
       "column": "quantity",
       "rename": "written"
      }
     ]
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
    "id": "choices",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Your choices",
    "params": {
     "data": "choices"
    }
   },
   {
    "id": "choice_row",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Your choices, in one row",
    "inputs": {
     "data": "choices.data"
    },
    "params": {
     "rows": [],
     "key": "name",
     "values": "value",
     "fn": "first"
    }
   },
   {
    "id": "own_q",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With your choices",
    "inputs": {
     "left": "join.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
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
    "id": "own_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With your choices",
    "inputs": {
     "left": "dates.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "own_j",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Next to the filled ones",
    "inputs": {
     "left": "own_c.data",
     "right": "own_o.data"
    },
    "params": {
     "on": [
      "order"
     ],
     "how": "left"
    }
   },
   {
    "id": "own_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your turnover per order",
    "inputs": {
     "data": "own_j.data"
    },
    "params": {
     "name": "was_empty",
     "expr": "1 if is_missing(written) else 0"
    }
   },
   {
    "id": "own_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your turnover per order",
    "inputs": {
     "data": "own_1.data"
    },
    "params": {
     "name": "used",
     "expr": "coalesce(written, empty_is)"
    }
   },
   {
    "id": "own_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your turnover per order",
    "inputs": {
     "data": "own_2.data"
    },
    "params": {
     "name": "counts",
     "expr": "1 if amount <= largest else 0"
    }
   },
   {
    "id": "own_4",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your turnover per order",
    "inputs": {
     "data": "own_3.data"
    },
    "params": {
     "name": "turnover",
     "expr": "amount * used * counts"
    }
   },
   {
    "id": "own",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your turnover per order",
    "inputs": {
     "data": "own_4.data"
    },
    "params": {
     "name": "guessed",
     "expr": "turnover * was_empty"
    }
   },
   {
    "id": "mon",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Per month",
    "inputs": {
     "data": "own.data"
    },
    "params": {
     "group_by": [
      "date_month"
     ],
     "aggregates": [
      {
       "fn": "sum",
       "column": "turnover",
       "name": "turnover"
      }
     ]
    }
   },
   {
    "id": "mon_s",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "In order",
    "inputs": {
     "data": "mon.data"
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
    "id": "reg",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Per region",
    "inputs": {
     "data": "own.data"
    },
    "params": {
     "group_by": [
      "region"
     ],
     "aggregates": [
      {
       "fn": "sum",
       "column": "turnover",
       "name": "turnover"
      }
     ]
    }
   },
   {
    "id": "reg_s",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "In order",
    "inputs": {
     "data": "reg.data"
    },
    "params": {
     "by": [
      {
       "column": "region"
      }
     ]
    }
   },
   {
    "id": "sums",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "All together",
    "inputs": {
     "data": "own.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "sum",
       "column": "turnover",
       "name": "turnover"
      },
      {
       "fn": "sum",
       "column": "counts",
       "name": "orders"
      },
      {
       "fn": "sum",
       "column": "was_empty",
       "name": "empty"
      },
      {
       "fn": "sum",
       "column": "guessed",
       "name": "guessed"
      }
     ]
    }
   },
   {
    "id": "sum_s",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "How much rests on your guess",
    "inputs": {
     "data": "sums.data"
    },
    "params": {
     "name": "share",
     "expr": "guessed / turnover if turnover > 0 else 0"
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
   },
   {
    "id": "c_region",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Turnover",
    "inputs": {
     "data": "reg_s.data"
    },
    "params": {
     "x": "region",
     "primary": [
      "turnover"
     ],
     "type": "column",
     "names": [
      {
       "column": "turnover",
       "name": "Turnover"
      }
     ],
     "colours": [
      {
       "name": "turnover",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Turnover per region, euros"
    }
   },
   {
    "id": "c_month",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Turnover per month",
    "inputs": {
     "data": "sorted.data"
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
     "names": [
      {
       "column": "North",
       "name": "North"
      },
      {
       "column": "South",
       "name": "South"
      },
      {
       "column": "East",
       "name": "East"
      },
      {
       "column": "West",
       "name": "West"
      }
     ],
     "colours": [
      {
       "name": "North",
       "colour": "blue"
      },
      {
       "name": "South",
       "colour": "orange"
      },
      {
       "name": "East",
       "colour": "green"
      },
      {
       "name": "West",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "Turnover per month and region, euros"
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
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "empty_is",
    "label": "An empty quantity counts as",
    "cell": {
     "data": "choices",
     "row": {
      "name": "empty_is"
     },
     "column": "value"
    },
    "min": 0,
    "max": 5,
    "step": 1,
    "unit": "pieces",
    "note": "Start value 1."
   },
   {
    "id": "largest",
    "label": "Leave out orders with a price above",
    "cell": {
     "data": "choices",
     "row": {
      "name": "largest"
     },
     "column": "value"
    },
    "min": 100,
    "max": 400,
    "step": 10,
    "unit": "euros",
    "note": "Start value 400: nothing is left out."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# First clean, then count\n\n*This example was made with AI. It is for educational purposes only.*\n\nAn export from an old system: 60 orders. The same customer is written as 'dana Visser' and with double spaces, amounts are text with a comma, and in 16 orders the quantity is missing. The boss wants to know the turnover. What do you say?\n\n**What you learn here:** how to go from a messy list to a table you can trust, and why a missing value is a choice."
   },
   {
    "type": "chart",
    "step": "c_month"
   },
   {
    "type": "text",
    "text": "The end of the road: a tidy table with a row per month and a column per region. In between lie ten small steps."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nEvery step does one thing, so you can look at each result and undo it.\n\n1. **Text:** remove spaces, and capitals where they belong. Now Dana Visser is one person.\n2. **Type:** '345,61' is text. As a number it is 345.61, and only then can you add it up.\n3. **Check:** amounts between 0 and 1,000, no order twice, no empty quantity. The check does not repair anything. It **tells** you: {{check.summary.rows_broken | rule = 2 | decimals 0 | thousands}} of the {{check.summary.rows_checked | rule = 2 | decimals 0 | thousands}} orders have no quantity.\n4. **Fill in:** an empty quantity becomes 1. That is an assumption.\n5. **Look up:** N becomes North, with a second table.\n6. **Work out:** the value is amount × quantity.\n7. **Turn:** from a row per order to a row per month.\n\nIn a **tidy** table every row is one thing (an order) and every column one property (its date)."
   },
   {
    "type": "text",
    "text": "## What do you do with the gaps?\n\nPredict first, then move the sliders.\n\n1. Set the empty quantities to 0, and then to 2. How much does the turnover differ?\n2. Which region comes first? Does that depend on your choice?\n3. Is a price of 390 euros a mistake? Leave out everything above 300. What does that do to the turnover, and may you do this?"
   },
   {
    "type": "sliders",
    "text": "**Turnover:** {{sums.turnover | decimals 0 | thousands}} euros, with your choices **{{sums.turnover | choices | decimals 0 | thousands}} euros**\n\n**Of which rests on your guess:** {{sum_s.share | percent | decimals 0 | thousands}}, with your choices **{{sum_s.share | choices | percent | decimals 0 | thousands}}**\n\n**Orders that count:** {{sums.orders | decimals 0 | thousands}} of 60, with your choices **{{sums.orders | choices | decimals 0 | thousands}} of 60**"
   },
   {
    "type": "chart",
    "step": "c_region"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nWith 0 pieces you report about 13,000 euros and with 2 pieces about 21,000. The data have not changed, only your choice. So always say how many values were missing and what you did with them. Better still: ask the person who made the list."
   },
   {
    "type": "text",
    "text": "## Questions\n\nThink of your own answer first. Then open the question."
   },
   {
    "type": "questions"
   },
   {
    "type": "text",
    "text": "## Work it out yourself\n\n1. **By hand:** prices 10, 20 and 30, quantities 2, empty and 1. What is the turnover if empty is 1? And if you leave the order out? *(70 and 50.)*\n2. **Think:** birth dates in a list are sometimes 01-01-1900. What does that mean, probably? *(Unknown.)*\n3. **Do it:** ask ten people for their height without saying how to write it. Count how many different ways you get back."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe orders are made up. A real export has more surprises: dates in two styles, the same customer spelled in two ways, and amounts in different currencies."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Made-up orders.\n\n**The theory**\n\n- Wickham, H. (2014). [Tidy data](https://vita.had.co.nz/papers/tidy-data.html). *Journal of Statistical Software*, 59(10).\n- Broman, K. W., & Woo, K. H. (2018). [Data organization in spreadsheets](https://peerj.com/preprints/3183/). How to prevent the mess.\n\n**Going further**\n\n- Wickham, H., Çetinkaya-Rundel, M., & Grolemund, G. [R for Data Science](https://r4ds.hadley.nz/intro). A free book, with chapters on tidying, missing values and joins."
   }
  ],
  "questions": [
   {
    "question": "Why not simply repair it in the spreadsheet?",
    "answer": "You can, once. But next month there is a new export, and nobody remembers what you changed. A step does the same every time, and everyone can see it."
   },
   {
    "question": "What is the most common mistake in totals?",
    "answer": "Rows that silently disappear or double when you join two tables. So count the rows before and after: here 60 orders go in and 60 come out."
   },
   {
    "question": "Is a very high amount an error?",
    "answer": "Not necessarily. Only leave it out if you have a reason that does not depend on the result, and mention it."
   }
  ],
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
 },
 "assistant": {
  "main_result": "size.data"
 }
}
