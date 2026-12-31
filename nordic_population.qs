{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "nordic-population",
 "title": "Norway and Sweden: population from two statistical offices",
 "version": 1,
 "assistant": {
  "notes": [
   "Norway counts on 1 January (Statistics Norway, table 07459); Sweden at 31 December (Statistics Sweden, table TAB638). Say so when comparing a year."
  ],
  "main_result": "both.data"
 },
 "data": {
  "population_norway": {
   "title": "Population of Norway by sex and age, Statistics Norway (07459)",
   "jsonstat": {
    "office": "SSB",
    "table": "07459",
    "filter": {
     "Region": [
      "0"
     ],
     "Kjonn": [
      "*"
     ],
     "Alder": [
      "*"
     ],
     "ContentsCode": [
      "Personer1"
     ],
     "Tid": [
      "*"
     ]
    }
   },
   "source": "https://data.ssb.no/api/pxwebapi/v2/tables/07459/data?lang=en&outputFormat=json-stat2&valueCodes[Region]=0&valueCodes[Kjonn]=*&valueCodes[Alder]=*&valueCodes[ContentsCode]=Personer1&valueCodes[Tid]=*#json-stat",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: Statistics Norway",
   "description": "Persons living in Norway on 1 January, by sex and one-year age group, the whole country.",
   "definition": {
    "measure": "Population",
    "unit": "persons",
    "age": "all ages (one-year groups)",
    "sex": "both, by sex",
    "method": "Population register",
    "frequency": "annual (1 January)",
    "coverage": "Norway"
   }
  },
  "population_sweden": {
   "title": "Population of Sweden by marital status and sex, Statistics Sweden (TAB638)",
   "jsonstat": {
    "office": "SCB",
    "table": "TAB638",
    "filter": {
     "Region": [
      "00"
     ],
     "Civilstand": [
      "*"
     ],
     "Alder": [
      "tot"
     ],
     "Kon": [
      "*"
     ],
     "ContentsCode": [
      "BE0101N1"
     ],
     "Tid": [
      "*"
     ]
    }
   },
   "source": "https://statistikdatabasen.scb.se/api/v2/tables/TAB638/data?lang=en&outputFormat=json-stat2&valueCodes[Region]=00&valueCodes[Civilstand]=*&valueCodes[Alder]=tot&valueCodes[Kon]=*&valueCodes[ContentsCode]=BE0101N1&valueCodes[Tid]=*#json-stat",
   "read_only": true,
   "licence": "CC0",
   "attribution": "Source: Statistics Sweden",
   "description": "Persons registered in Sweden on 31 December, all ages, by marital status and sex, the whole country.",
   "definition": {
    "measure": "Population",
    "unit": "persons",
    "age": "all ages",
    "sex": "both, by sex",
    "method": "Population register",
    "frequency": "annual (31 December)",
    "coverage": "Sweden"
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "Growth per year, in percent.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "norway_pct",
      0.8
     ],
     [
      "sweden_pct",
      0.6
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "ahead": {
   "title": "Years ahead",
   "description": "Years after the last figure.",
   "embedded": {
    "columns": [
     "n"
    ],
    "rows": [
     [
      0
     ],
     [
      1
     ],
     [
      2
     ],
     [
      3
     ],
     [
      4
     ],
     [
      5
     ],
     [
      6
     ],
     [
      7
     ],
     [
      8
     ],
     [
      9
     ],
     [
      10
     ],
     [
      11
     ],
     [
      12
     ],
     [
      13
     ],
     [
      14
     ],
     [
      15
     ],
     [
      16
     ],
     [
      17
     ],
     [
      18
     ],
     [
      19
     ],
     [
      20
     ],
     [
      21
     ],
     [
      22
     ],
     [
      23
     ],
     [
      24
     ],
     [
      25
     ],
     [
      26
     ],
     [
      27
     ],
     [
      28
     ],
     [
      29
     ],
     [
      30
     ],
     [
      31
     ],
     [
      32
     ],
     [
      33
     ],
     [
      34
     ],
     [
      35
     ],
     [
      36
     ],
     [
      37
     ],
     [
      38
     ],
     [
      39
     ],
     [
      40
     ],
     [
      41
     ],
     [
      42
     ],
     [
      43
     ],
     [
      44
     ],
     [
      45
     ],
     [
      46
     ],
     [
      47
     ],
     [
      48
     ],
     [
      49
     ],
     [
      50
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "nordic-population",
  "title": "Population of Norway and Sweden",
  "steps": [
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
    "id": "double",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Time to double",
    "inputs": {
     "data": "choice_row.data"
    },
    "params": {
     "name": "years",
     "expr": "log(2) / log(1 + norway_pct / 100) if norway_pct > 0 else 0 / 0"
    }
   },
   {
    "id": "norway",
    "module": "io.csv_source",
    "version": "1.0.1",
    "params": {
     "data": "population_norway",
     "columns": [
      "Tid",
      "value"
     ]
    }
   },
   {
    "id": "norway_total",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "inputs": {
     "data": "norway.data"
    },
    "params": {
     "group_by": [
      "Tid"
     ],
     "aggregates": [
      {
       "fn": "sum",
       "column": "value",
       "name": "persons"
      }
     ]
    }
   },
   {
    "id": "norway_m",
    "module": "data.compute",
    "version": "1.0.0",
    "inputs": {
     "data": "norway_total.data"
    },
    "params": {
     "name": "norway",
     "expr": "persons / 1000000"
    }
   },
   {
    "id": "sweden",
    "module": "io.csv_source",
    "version": "1.0.1",
    "params": {
     "data": "population_sweden",
     "columns": [
      "Tid",
      "value"
     ]
    }
   },
   {
    "id": "sweden_total",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "inputs": {
     "data": "sweden.data"
    },
    "params": {
     "group_by": [
      "Tid"
     ],
     "aggregates": [
      {
       "fn": "sum",
       "column": "value",
       "name": "persons"
      }
     ]
    }
   },
   {
    "id": "sweden_m",
    "module": "data.compute",
    "version": "1.0.0",
    "inputs": {
     "data": "sweden_total.data"
    },
    "params": {
     "name": "sweden",
     "expr": "persons / 1000000"
    }
   },
   {
    "id": "both",
    "module": "data.join",
    "version": "1.0.0",
    "inputs": {
     "left": "norway_m.data",
     "right": "sweden_m.data"
    },
    "params": {
     "how": "full",
     "on": [
      "Tid"
     ],
     "suffix": "_se"
    }
   },
   {
    "id": "known",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Years with figures of both",
    "inputs": {
     "data": "both.data"
    },
    "params": {
     "where": [
      {
       "column": "norway",
       "op": "not_missing"
      },
      {
       "column": "sweden",
       "op": "not_missing"
      }
     ]
    }
   },
   {
    "id": "ends",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The last figures",
    "inputs": {
     "data": "known.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "max",
       "column": "norway",
       "name": "norway"
      },
      {
       "fn": "max",
       "column": "sweden",
       "name": "sweden"
      },
      {
       "fn": "max",
       "column": "Tid",
       "name": "year"
      },
      {
       "fn": "min",
       "column": "norway",
       "name": "norway_0"
      },
      {
       "fn": "min",
       "column": "sweden",
       "name": "sweden_0"
      },
      {
       "fn": "min",
       "column": "Tid",
       "name": "year_0"
      }
     ]
    }
   },
   {
    "id": "index_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Next to the first year",
    "inputs": {
     "left": "known.data",
     "right": "ends.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "index_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "First year is 100",
    "inputs": {
     "data": "index_c.data"
    },
    "params": {
     "name": "n_index",
     "expr": "100 * norway / norway_0"
    }
   },
   {
    "id": "index",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "First year is 100",
    "inputs": {
     "data": "index_1.data"
    },
    "params": {
     "name": "s_index",
     "expr": "100 * sweden / sweden_0"
    }
   },
   {
    "id": "pace_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Average growth",
    "inputs": {
     "data": "ends.data"
    },
    "params": {
     "name": "years",
     "expr": "number(year) - number(year_0)"
    }
   },
   {
    "id": "pace_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Average growth",
    "inputs": {
     "data": "pace_1.data"
    },
    "params": {
     "name": "norway_pace",
     "expr": "100 * ((norway / norway_0) ** (1 / years) - 1)"
    }
   },
   {
    "id": "pace",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Average growth",
    "inputs": {
     "data": "pace_2.data"
    },
    "params": {
     "name": "sweden_pace",
     "expr": "100 * ((sweden / sweden_0) ** (1 / years) - 1)"
    }
   },
   {
    "id": "ahead",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Years ahead",
    "params": {
     "data": "ahead"
    }
   },
   {
    "id": "on_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With your choices",
    "inputs": {
     "left": "ahead.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "on_e",
    "module": "data.join",
    "version": "1.0.0",
    "title": "From the last figures",
    "inputs": {
     "left": "on_c.data",
     "right": "pace.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "on_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "If it goes on like this",
    "inputs": {
     "data": "on_e.data"
    },
    "params": {
     "name": "year_then",
     "expr": "number(year) + n"
    }
   },
   {
    "id": "on_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "If it goes on like this",
    "inputs": {
     "data": "on_1.data"
    },
    "params": {
     "name": "norway_then",
     "expr": "norway * (1 + norway_pct / 100) ** n"
    }
   },
   {
    "id": "on",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "If it goes on like this",
    "inputs": {
     "data": "on_2.data"
    },
    "params": {
     "name": "sweden_then",
     "expr": "sweden * (1 + sweden_pct / 100) ** n"
    }
   },
   {
    "id": "later",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "Fifty years on",
    "inputs": {
     "data": "on.data"
    },
    "params": {
     "order_by": "n",
     "n": 1
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "inputs": {
     "data": "both.data"
    },
    "params": {
     "x": "Tid",
     "primary": [
      "norway",
      "sweden"
     ],
     "title": "Population, millions (Norway: 1 January; Sweden: 31 December)"
    }
   },
   {
    "id": "c_people",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Population",
    "inputs": {
     "data": "known.data"
    },
    "params": {
     "x": "Tid",
     "primary": [
      "sweden",
      "norway"
     ],
     "type": "lines",
     "names": [
      {
       "column": "sweden",
       "name": "Sweden, 31 December"
      },
      {
       "column": "norway",
       "name": "Norway, 1 January"
      }
     ],
     "colours": [
      {
       "name": "sweden",
       "colour": "blue"
      },
      {
       "name": "norway",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Population, millions"
    }
   },
   {
    "id": "c_index",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "On one scale",
    "inputs": {
     "data": "index.data"
    },
    "params": {
     "x": "Tid",
     "primary": [
      "n_index",
      "s_index"
     ],
     "type": "lines",
     "names": [
      {
       "column": "n_index",
       "name": "Norway"
      },
      {
       "column": "s_index",
       "name": "Sweden"
      }
     ],
     "colours": [
      {
       "name": "n_index",
       "colour": "orange"
      },
      {
       "name": "s_index",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Population if you set the first year to 100"
    }
   },
   {
    "id": "c_sweden",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Sweden, millions",
    "inputs": {
     "data": "on.data"
    },
    "params": {
     "x": "year_then",
     "primary": [
      "sweden_then"
     ],
     "type": "line",
     "names": [
      {
       "column": "sweden_then",
       "name": "Sweden, millions"
      }
     ],
     "colours": [
      {
       "name": "sweden_then",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Sweden, millions, if it goes on like this"
    }
   },
   {
    "id": "c_norway",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Norway, millions",
    "inputs": {
     "data": "on.data"
    },
    "params": {
     "x": "year_then",
     "primary": [
      "norway_then"
     ],
     "type": "line",
     "names": [
      {
       "column": "norway_then",
       "name": "Norway, millions"
      }
     ],
     "colours": [
      {
       "name": "norway_then",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Norway, millions, if it goes on like this"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Example of A10: two offices that publish JSON-stat under open licences (Statistics Norway CC BY 4.0, Statistics Sweden CC0). Codes checked against the live tables on 2026-12-18."
 },
 "description": "The population of Norway and Sweden, straight from both statistical offices. How fast do they grow, and where does that lead? This example was made with AI. It is for educational purposes only.",
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "norway_pct",
    "label": "Growth of Norway per year",
    "cell": {
     "data": "choices",
     "row": {
      "name": "norway_pct"
     },
     "column": "value"
    },
    "min": -1,
    "max": 2.5,
    "step": 0.1,
    "unit": "%",
    "note": "Start value 0.8."
   },
   {
    "id": "sweden_pct",
    "label": "Growth of Sweden per year",
    "cell": {
     "data": "choices",
     "row": {
      "name": "sweden_pct"
     },
     "column": "value"
    },
    "min": -1,
    "max": 2.5,
    "step": 0.1,
    "unit": "%",
    "note": "Start value 0.6."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Two neighbours that keep growing\n\n*This example was made with AI. It is for educational purposes only.*\n\nNorway and Sweden share a border of 1,600 kilometres. Sweden has {{ends.sweden | decimals 1 | thousands}} million people, Norway {{ends.norway | decimals 1 | thousands}} million. But which one is growing faster? In a chart with both lines you do not see that. You have to put them on the same scale.\n\n**What you learn here:** how to compare countries of different size, and what one percent of growth does in fifty years."
   },
   {
    "type": "chart",
    "step": "c_people"
   },
   {
    "type": "text",
    "text": "Two lines that both go up a bit. Sweden is about twice as large all the time, and so you hardly see what Norway is doing."
   },
   {
    "type": "chart",
    "step": "c_index"
   },
   {
    "type": "text",
    "text": "The same figures, but both start at 100. Now you see it: Norway has grown more in proportion, above all since 2005."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThe figures come straight from Statistics Norway and Statistics Sweden, each in its own table. The model:\n\n1. adds up men, women and all ages,\n2. divides by a million,\n3. puts the two next to each other per year.\n\n**Watch out:** Norway counts on 1 January and Sweden on 31 December. So 'the same year' is nearly a year apart. For growth that does not matter much, but always check it.\n\nSetting the first year to 100 is called an **index**. Then you can read the growth: 125 means 25% more. On average Norway grew {{pace.norway_pace | decimals 1 | thousands}}% a year and Sweden {{pace.sweden_pace | decimals 1 | thousands}}%."
   },
   {
    "type": "text",
    "text": "## Fifty years from now\n\nPredict first, then move the sliders.\n\n1. Predict: with 1% per year, how much larger is a country after 50 years? 50% or more? Check it.\n2. How fast must Norway grow to overtake Sweden within 50 years, if Sweden stands still?\n3. Many European countries shrink. Set Sweden to −0.5%. How many people are left after 50 years?"
   },
   {
    "type": "sliders",
    "text": "**Norway after 50 years:** {{later.norway_then | decimals 1 | thousands}} million, with your choices **{{later.norway_then | choices | decimals 1 | thousands}} million**\n\n**Sweden after 50 years:** {{later.sweden_then | decimals 1 | thousands}} million, with your choices **{{later.sweden_then | choices | decimals 1 | thousands}} million**\n\n**Norway has doubled after:** {{double.years | decimals 0 | thousands}} years, with your choices **{{double.years | choices | decimals 0 | thousands}} years**"
   },
   {
    "type": "chart",
    "step": "c_norway"
   },
   {
    "type": "chart",
    "step": "c_sweden"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nGrowth in percent is growth on growth. With 1% a year you have 64% more after 50 years, not 50%. A handy rule: divide **70** by the percentage and you know in how many years something doubles."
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
    "text": "## Work it out yourself\n\n1. **By hand:** 5 million people, 1% growth. How many are there after one year? And after two? *(5.05 and 5.10 million.)*\n2. **By hand:** 2% growth a year. When has it doubled? *(70 ÷ 2 = 35 years.)*\n3. **Look it up:** what is the growth of your own country? Put it in one of the sliders."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nOne fixed percentage says nothing about who is born, dies or moves. Ageing alone changes growth in every country."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Statistics Norway (SSB), [table 07459](https://www.ssb.no/en/statbank1/table/07459/), CC BY 4.0.\n- Statistics Sweden (SCB), population by sex and marital status, table TAB638, CC0.\n\n**The theory**\n\n- Eurostat, [Population projections: methodology](https://ec.europa.eu/eurostat/statistics-explained/index.php/Population_projections_in_the_EU_-_methodology). How it is done with ages, births and moves.\n\n**Going further**\n\n- Statistics Norway, [Approaching 5.3 million](https://www.ssb.no/en/befolkning/artikler-og-publikasjoner/approaching-5.3-million). Where the growth comes from."
   }
  ],
  "questions": [
   {
    "question": "Why does Norway grow faster?",
    "answer": "Mainly through immigration. After 2004 many people came from Poland and Lithuania to work. In both countries fewer children are born than needed to keep the population the same."
   },
   {
    "question": "Is this a forecast?",
    "answer": "No. It is a sum: 'what if it goes on like this'. Real forecasts look at the ages, births, deaths and moves separately. The example on population pyramids shows how."
   },
   {
    "question": "Why is there a jump in some years?",
    "answer": "In 2015 and 2016 many refugees came to Sweden. In 2020 the borders were largely closed, and you see that as well."
   }
  ]
 }
}
