{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "eurostat-leaving-home",
 "title": "Eurostat: when do young Europeans leave home?",
 "version": 1,
 "field": "institutes",
 "description": "Two Eurostat tables: the average age at which young people leave their parents' home, and youth unemployment. In the north they are out at 21 to 23, in parts of the south and east after thirty. See it on the map, over the years, for women and men, and next to the chance of finding work. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_result": "latest.data"
 },
 "data": {
  "leaving": {
   "title": "Average age of leaving the parental home, Eurostat (yth_demo_030)",
   "sdmx": {
    "provider": "ESTAT",
    "flow": "yth_demo_030",
    "key": "A.AVG.T+F+M.",
    "start": "2005",
    "keep": [
     "sex"
    ]
   },
   "source": "https://ec.europa.eu/eurostat/api/dissemination/sdmx/2.1/data/yth_demo_030/A.AVG.T+F+M.?format=SDMX-CSV&startPeriod=2005#sdmx-csv",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: Eurostat",
   "description": "Estimated average age at which young people leave the parental household, total, women and men, all countries.",
   "definition": {
    "measure": "Estimated average age of leaving the parental household",
    "unit": "years",
    "sex": "total, women, men",
    "method": "Estimated from the EU Labour Force Survey",
    "frequency": "annual",
    "coverage": "EU, candidate and some other countries"
   }
  },
  "jobless": {
   "title": "Youth unemployment, Eurostat (une_rt_a)",
   "sdmx": {
    "provider": "ESTAT",
    "flow": "une_rt_a",
    "key": "A.Y15-24.PC_ACT.T.",
    "start": "2005"
   },
   "source": "https://ec.europa.eu/eurostat/api/dissemination/sdmx/2.1/data/une_rt_a/A.Y15-24.PC_ACT.T.?format=SDMX-CSV&startPeriod=2005#sdmx-csv",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: Eurostat",
   "description": "Unemployment rate of people aged 15 to 24, percentage of the labour force of that age, all countries.",
   "definition": {
    "measure": "Unemployment rate (ILO definition)",
    "unit": "% of labour force",
    "age": "15-24",
    "sex": "total",
    "method": "EU Labour Force Survey",
    "frequency": "annual",
    "coverage": "EU and EFTA countries, candidates"
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "Your own plan.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "start",
      20
     ],
     [
      "income",
      1600
     ],
     [
      "idle",
      0
     ],
     [
      "rent",
      700
     ],
     [
      "other",
      700
     ],
     [
      "needed",
      5000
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
  "id": "eurostat-leaving-home",
  "title": "Eurostat: when do young Europeans leave home?",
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
    "id": "own_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your plan",
    "inputs": {
     "data": "choice_row.data"
    },
    "params": {
     "name": "earned",
     "expr": "income * (12 - idle) / 12"
    }
   },
   {
    "id": "own_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your plan",
    "inputs": {
     "data": "own_1.data"
    },
    "params": {
     "name": "saving",
     "expr": "max(earned - other, 0)"
    }
   },
   {
    "id": "own_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your plan",
    "inputs": {
     "data": "own_2.data"
    },
    "params": {
     "name": "left",
     "expr": "earned - rent - other"
    }
   },
   {
    "id": "own_4",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your plan",
    "inputs": {
     "data": "own_3.data"
    },
    "params": {
     "name": "months",
     "expr": "needed / max(saving, 1)"
    }
   },
   {
    "id": "own_5",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your plan",
    "inputs": {
     "data": "own_4.data"
    },
    "params": {
     "name": "age",
     "expr": "start + months / 12"
    }
   },
   {
    "id": "own",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your plan",
    "inputs": {
     "data": "own_5.data"
    },
    "params": {
     "name": "verdict",
     "expr": "'you cannot make ends meet yet' if left < 0 else concat('when you are ', text(round(age, 1)))"
    }
   },
   {
    "id": "leaving",
    "module": "io.sdmx_source",
    "version": "1.0.0",
    "title": "Age of leaving home",
    "params": {
     "data": "leaving",
     "value": "age",
     "keep": [
      "sex"
     ]
    }
   },
   {
    "id": "jobless",
    "module": "io.sdmx_source",
    "version": "1.0.0",
    "title": "Youth unemployment",
    "params": {
     "data": "jobless",
     "value": "youth_unemployment"
    }
   },
   {
    "id": "named",
    "module": "data.recode",
    "version": "1.0.0",
    "title": "Country names",
    "inputs": {
     "data": "leaving.data"
    },
    "params": {
     "column": "ref_area",
     "into": "country",
     "mapping": [
      {
       "from": "AUT",
       "to": "Austria"
      },
      {
       "from": "BEL",
       "to": "Belgium"
      },
      {
       "from": "BGR",
       "to": "Bulgaria"
      },
      {
       "from": "HRV",
       "to": "Croatia"
      },
      {
       "from": "CYP",
       "to": "Cyprus"
      },
      {
       "from": "CZE",
       "to": "Czechia"
      },
      {
       "from": "DNK",
       "to": "Denmark"
      },
      {
       "from": "EST",
       "to": "Estonia"
      },
      {
       "from": "FIN",
       "to": "Finland"
      },
      {
       "from": "FRA",
       "to": "France"
      },
      {
       "from": "DEU",
       "to": "Germany"
      },
      {
       "from": "GRC",
       "to": "Greece"
      },
      {
       "from": "HUN",
       "to": "Hungary"
      },
      {
       "from": "ISL",
       "to": "Iceland"
      },
      {
       "from": "IRL",
       "to": "Ireland"
      },
      {
       "from": "ITA",
       "to": "Italy"
      },
      {
       "from": "LVA",
       "to": "Latvia"
      },
      {
       "from": "LTU",
       "to": "Lithuania"
      },
      {
       "from": "LUX",
       "to": "Luxembourg"
      },
      {
       "from": "MLT",
       "to": "Malta"
      },
      {
       "from": "NLD",
       "to": "Netherlands"
      },
      {
       "from": "NOR",
       "to": "Norway"
      },
      {
       "from": "POL",
       "to": "Poland"
      },
      {
       "from": "PRT",
       "to": "Portugal"
      },
      {
       "from": "ROU",
       "to": "Romania"
      },
      {
       "from": "SVK",
       "to": "Slovakia"
      },
      {
       "from": "SVN",
       "to": "Slovenia"
      },
      {
       "from": "ESP",
       "to": "Spain"
      },
      {
       "from": "SWE",
       "to": "Sweden"
      },
      {
       "from": "CHE",
       "to": "Switzerland"
      },
      {
       "from": "GBR",
       "to": "United Kingdom"
      },
      {
       "from": "MKD",
       "to": "North Macedonia"
      },
      {
       "from": "SRB",
       "to": "Serbia"
      },
      {
       "from": "MNE",
       "to": "Montenegro"
      },
      {
       "from": "ALB",
       "to": "Albania"
      },
      {
       "from": "BIH",
       "to": "Bosnia and Herzegovina"
      },
      {
       "from": "TUR",
       "to": "Türkiye"
      },
      {
       "from": "XKX",
       "to": "Kosovo"
      }
     ]
    }
   },
   {
    "id": "total",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Women and men together",
    "inputs": {
     "data": "named.data"
    },
    "params": {
     "where": [
      {
       "column": "sex",
       "op": "==",
       "value": "T"
      }
     ],
     "columns": []
    }
   },
   {
    "id": "latest",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "2025, countries only",
    "inputs": {
     "data": "total.data"
    },
    "params": {
     "where": [
      {
       "column": "year",
       "op": "==",
       "value": 2025
      },
      {
       "column": "age",
       "op": "not_missing"
      },
      {
       "column": "ref_area",
       "op": "not_in",
       "value": [
        "EU27_2020",
        "EA20",
        "EA21"
       ]
      }
     ],
     "columns": []
    }
   },
   {
    "id": "map_a",
    "module": "viz.map",
    "version": "1.0.0",
    "title": "Age of leaving home",
    "inputs": {
     "data": "latest.data"
    },
    "params": {
     "region": "ref_area",
     "value": "age",
     "level": "country",
     "area": "europe",
     "classes": "natural_breaks",
     "n_classes": 6,
     "chart_size": "medium",
     "title": "Average age at which people leave home"
    }
   },
   {
    "id": "late",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The latest",
    "inputs": {
     "data": "latest.data"
    },
    "params": {
     "order_by": "age",
     "n": 1
    }
   },
   {
    "id": "early",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The earliest",
    "inputs": {
     "data": "latest.data"
    },
    "params": {
     "order_by": "age",
     "n": 1,
     "largest": false
    }
   },
   {
    "id": "map",
    "module": "viz.map",
    "version": "1.0.0",
    "title": "Map of Europe",
    "inputs": {
     "data": "latest.data"
    },
    "params": {
     "region": "ref_area",
     "value": "age",
     "level": "country",
     "area": "europe",
     "classes": "natural_breaks",
     "n_classes": 6,
     "title": "Average age of leaving the parental home, 2025"
    }
   },
   {
    "id": "some",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Seven countries",
    "inputs": {
     "data": "total.data"
    },
    "params": {
     "where": [
      {
       "column": "country",
       "op": "in",
       "value": [
        "Sweden",
        "Netherlands",
        "Germany",
        "Poland",
        "Italy",
        "Spain",
        "Croatia"
       ]
      }
     ],
     "columns": []
    }
   },
   {
    "id": "wide",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "A column per country",
    "inputs": {
     "data": "some.data"
    },
    "params": {
     "rows": [
      "year"
     ],
     "key": "country",
     "values": "age",
     "fn": "first"
    }
   },
   {
    "id": "c_when",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Over time",
    "inputs": {
     "data": "wide.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "Sweden",
      "Netherlands",
      "Germany",
      "Poland",
      "Spain",
      "Italy",
      "Croatia"
     ],
     "type": "lines",
     "names": [
      {
       "column": "Sweden",
       "name": "Sweden"
      },
      {
       "column": "Netherlands",
       "name": "Netherlands"
      },
      {
       "column": "Germany",
       "name": "Germany"
      },
      {
       "column": "Poland",
       "name": "Poland"
      },
      {
       "column": "Spain",
       "name": "Spain"
      },
      {
       "column": "Italy",
       "name": "Italy"
      },
      {
       "column": "Croatia",
       "name": "Croatia"
      }
     ],
     "colours": [
      {
       "name": "Sweden",
       "colour": "blue"
      },
      {
       "name": "Netherlands",
       "colour": "orange"
      },
      {
       "name": "Germany",
       "colour": "green"
      },
      {
       "name": "Poland",
       "colour": "purple"
      },
      {
       "name": "Spain",
       "colour": "pink"
      },
      {
       "name": "Italy",
       "colour": "teal"
      },
      {
       "name": "Croatia",
       "colour": "brown"
      }
     ],
     "chart_size": "medium",
     "title": "Average age at which people leave home"
    }
   },
   {
    "id": "c_time",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Since 2005",
    "inputs": {
     "data": "wide.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "Sweden",
      "Netherlands",
      "Germany",
      "Poland",
      "Italy",
      "Spain",
      "Croatia"
     ],
     "type": "lines",
     "title": "Average age of leaving the parental home, 2005–2025"
    }
   },
   {
    "id": "sexes",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Women and men, 2025",
    "inputs": {
     "data": "named.data"
    },
    "params": {
     "where": [
      {
       "column": "year",
       "op": "==",
       "value": 2025
      },
      {
       "column": "sex",
       "op": "in",
       "value": [
        "F",
        "M"
       ]
      },
      {
       "column": "ref_area",
       "op": "not_in",
       "value": [
        "EU27_2020",
        "EA20",
        "EA21"
       ]
      }
     ],
     "columns": []
    }
   },
   {
    "id": "fm",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Women next to men",
    "inputs": {
     "data": "sexes.data"
    },
    "params": {
     "rows": [
      "country"
     ],
     "key": "sex",
     "values": "age",
     "fn": "first"
    }
   },
   {
    "id": "gap",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "How much later men leave",
    "inputs": {
     "data": "fm.data"
    },
    "params": {
     "name": "men_later",
     "expr": "round(M - F, 1)"
    }
   },
   {
    "id": "gap_1",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The largest gap",
    "inputs": {
     "data": "gap.data"
    },
    "params": {
     "order_by": "men_later",
     "n": 1
    }
   },
   {
    "id": "gap_sorted",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "Largest gaps",
    "inputs": {
     "data": "gap.data"
    },
    "params": {
     "order_by": "men_later",
     "n": 12,
     "largest": true
    }
   },
   {
    "id": "c_men",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Years",
    "inputs": {
     "data": "gap_sorted.data"
    },
    "params": {
     "x": "country",
     "primary": [
      "men_later"
     ],
     "type": "bar",
     "names": [
      {
       "column": "men_later",
       "name": "Years"
      }
     ],
     "colours": [
      {
       "name": "men_later",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "How many years later men leave than women"
    }
   },
   {
    "id": "c_gap",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Men leave later",
    "inputs": {
     "data": "gap_sorted.data"
    },
    "params": {
     "x": "country",
     "primary": [
      "men_later"
     ],
     "type": "bar",
     "title": "Years that men leave home later than women, 2025: the twelve largest gaps"
    }
   },
   {
    "id": "both",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With youth unemployment",
    "inputs": {
     "left": "latest.data",
     "right": "jobless.data"
    },
    "params": {
     "how": "inner",
     "on": [
      "ref_area",
      "year"
     ],
     "suffix": "_u"
    }
   },
   {
    "id": "c_dots",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Age of leaving home",
    "inputs": {
     "data": "both.data"
    },
    "params": {
     "x": "youth_unemployment",
     "primary": [
      "age"
     ],
     "type": "scatter",
     "names": [
      {
       "column": "age",
       "name": "Age of leaving home"
      }
     ],
     "colours": [
      {
       "name": "age",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "Each dot is a country: youth unemployment in %, and the age of leaving"
    }
   },
   {
    "id": "c_scatter",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Work and leaving home",
    "inputs": {
     "data": "both.data"
    },
    "params": {
     "x": "youth_unemployment",
     "primary": [
      "age"
     ],
     "type": "scatter",
     "title": "Youth unemployment (%, across) and the age of leaving home (years, up), 2025"
    }
   },
   {
    "id": "relation",
    "module": "stats.linear_regression",
    "version": "1.0.0",
    "title": "How strong is the relation?",
    "inputs": {
     "data": "both.data"
    },
    "params": {
     "dependent": "age",
     "predictors": [
      "youth_unemployment"
     ]
    }
   },
   {
    "id": "r2",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "How much is explained",
    "inputs": {
     "data": "relation.fit"
    },
    "params": {
     "where": [
      {
       "column": "statistic",
       "op": "==",
       "value": "R²"
      }
     ]
    }
   },
   {
    "id": "page",
    "module": "viz.dashboard",
    "version": "1.0.0",
    "title": "All on one page",
    "params": {
     "items": [
      {
       "step": "map",
       "width": 1,
       "caption": "Average age of leaving the parental home, 2025"
      },
      {
       "step": "c_time",
       "width": 1,
       "caption": "Average age of leaving the parental home, 2005–2025"
      },
      {
       "step": "c_gap",
       "width": 1,
       "caption": "Years that men leave home later than women, 2025: the twelve largest gaps"
      },
      {
       "step": "c_scatter",
       "width": 1,
       "caption": "Youth unemployment (%, across) and the age of leaving home (years, up), 2025"
      }
     ],
     "columns": 2,
     "title": "When do young Europeans leave home?"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "The age of leaving home is one of the sharpest divides in Europe. Explanations compete: work and income (you leave when you can pay for it), housing (renting is easy in one country and rare in another), study grants and student rooms, and family ties, where living together until marriage is normal.\n\nThe scatter chart sets the age against youth unemployment and the regression gives the size of the relation. It compares countries, not persons: a relation between countries does not prove that a young person without work stays home longer (the ecological fallacy), and both can follow from a third cause.\n\nReferences: Eurostat, dataset yth_demo_030, Estimated average age of young people leaving the parental household by sex; Eurostat, dataset une_rt_a, Unemployment by sex and age, annual data; Billari, F. C., & Liefbroer, A. C. (2010). Towards a new pattern of transition to adulthood? Advances in Life Course Research, 15(2–3), 59–75\n\nData: Read live from Eurostat when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. Both tables: CC BY 4.0, source Eurostat. Map: Natural Earth (public domain).",
  "theory": "The age of leaving home is one of the sharpest divides in Europe. Explanations compete: work and income (you leave when you can pay for it), housing (renting is easy in one country and rare in another), study grants and student rooms, and family ties, where living together until marriage is normal.\n\nThe scatter chart sets the age against youth unemployment and the regression gives the size of the relation. It compares countries, not persons: a relation between countries does not prove that a young person without work stays home longer (the ecological fallacy), and both can follow from a third cause.",
  "references": [
   "Eurostat, dataset yth_demo_030, Estimated average age of young people leaving the parental household by sex",
   "Eurostat, dataset une_rt_a, Unemployment by sex and age, annual data",
   "Billari, F. C., & Liefbroer, A. C. (2010). Towards a new pattern of transition to adulthood? Advances in Life Course Research, 15(2–3), 59–75"
  ],
  "exercises": [
   "Which countries leave home late although youth unemployment is low?",
   "Change the seven countries in the line chart to your own choice.",
   "Is the gap between women and men larger where people leave late?"
  ],
  "data": "Read live from Eurostat when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. Both tables: CC BY 4.0, source Eurostat. Map: Natural Earth (public domain)."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "start",
    "label": "You start working at",
    "cell": {
     "data": "choices",
     "row": {
      "name": "start"
     },
     "column": "value"
    },
    "min": 16,
    "max": 28,
    "step": 1,
    "unit": "years old",
    "note": "Start value 20."
   },
   {
    "id": "income",
    "label": "You earn per month, after tax",
    "cell": {
     "data": "choices",
     "row": {
      "name": "income"
     },
     "column": "value"
    },
    "min": 500,
    "max": 3500,
    "step": 50,
    "unit": "euros",
    "note": "Start value 1,600."
   },
   {
    "id": "idle",
    "label": "Months without work, per year",
    "cell": {
     "data": "choices",
     "row": {
      "name": "idle"
     },
     "column": "value"
    },
    "min": 0,
    "max": 10,
    "step": 1,
    "unit": "months",
    "note": "Start value 0."
   },
   {
    "id": "rent",
    "label": "Rent for your own place",
    "cell": {
     "data": "choices",
     "row": {
      "name": "rent"
     },
     "column": "value"
    },
    "min": 200,
    "max": 2000,
    "step": 25,
    "unit": "euros",
    "note": "Start value 700."
   },
   {
    "id": "other",
    "label": "Food, phone, insurance, going out",
    "cell": {
     "data": "choices",
     "row": {
      "name": "other"
     },
     "column": "value"
    },
    "min": 200,
    "max": 1500,
    "step": 25,
    "unit": "euros",
    "note": "Start value 700."
   },
   {
    "id": "needed",
    "label": "Needed for a deposit and furniture",
    "cell": {
     "data": "choices",
     "row": {
      "name": "needed"
     },
     "column": "value"
    },
    "min": 0,
    "max": 15000,
    "step": 500,
    "unit": "euros",
    "note": "Start value 5,000."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# When will you leave home?\n\n*This example was made with AI. It is for educational purposes only.*\n\nIn {{early.country | decimals 0 | thousands}} young people leave home when they are {{early.age | decimals 0 | thousands}}. In {{late.country | decimals 0 | thousands}} they are {{late.age | decimals 0 | thousands}}. Same continent, same music, ten years of difference. Is that because of money, of houses or of family?\n\n**What you learn here:** how to compare countries on a map, what a weak relation looks like, and what it takes to live on your own."
   },
   {
    "type": "chart",
    "step": "map_a"
   },
   {
    "type": "text",
    "text": "Light is early, dark is late. The north and the west leave early, the south and the east late."
   },
   {
    "type": "chart",
    "step": "c_when"
   },
   {
    "type": "text",
    "text": "And that hardly changes. The lines have been running next to each other for twenty years."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThe figures come from a large survey in all countries. The step takes the average age at which people no longer live with their parents.\n\n**What explains the difference?** Perhaps work: without a job you cannot pay rent. So each country becomes a dot, with youth unemployment across and the age upwards. The regression draws the best straight line. It explains only {{r2.value | percent | decimals 0 | thousands}} of the differences. Sweden and Finland have much youth unemployment, and their young people leave very early all the same.\n\nSo it is also about something else: student grants, rooms to rent, and what is normal at home."
   },
   {
    "type": "text",
    "text": "## Your own plan\n\nPredict first, then move the sliders.\n\n1. What rent does somebody pay for a room where you live? Fill it in. Can you live on your own?\n2. You are without work for three months a year. What does that do to your plan?\n3. What helps more: 200 euros less rent or 200 euros more income?"
   },
   {
    "type": "sliders",
    "text": "**You can leave home:** {{own.verdict | decimals 0 | thousands}}, with your choices **{{own.verdict | choices | decimals 0 | thousands}}**\n\n**At home you save per month:** {{own.saving | decimals 0 | thousands}} euros, with your choices **{{own.saving | choices | decimals 0 | thousands}} euros**\n\n**On your own you have left per month:** {{own.left | decimals 0 | thousands}} euros, with your choices **{{own.left | choices | decimals 0 | thousands}} euros**"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nIt takes two things: enough money **every month** and an amount to **start** with. The rent decides about the first. In a country with cheap student rooms you therefore leave early, even with little money."
   },
   {
    "type": "chart",
    "step": "c_dots"
   },
   {
    "type": "text",
    "text": "A cloud, not a line. If you knew only the unemployment of a country, you could hardly guess the age."
   },
   {
    "type": "chart",
    "step": "c_men"
   },
   {
    "type": "text",
    "text": "In almost every country men stay longer. In {{gap_1.country | decimals 0 | thousands}} it is {{gap_1.men_later | decimals 0 | thousands}} years. Women marry younger on average, and often to somebody older."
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
    "text": "## Work it out yourself\n\n1. **By hand:** you earn 1,500 euros and spend 600 at home. After how many months do you have 5,400 euros? *(6.)*\n2. **By hand:** women leave at 27.6 and men at 33.6. What is the difference in months? *(72.)*\n3. **Ask:** at what age did your parents and grandparents leave home, and why just then?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nRent allowance, student loans, sharing with others and help from parents are left out. The average also hides that some leave at 18 and others at 40."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Eurostat, tables yth_demo_030 (age of leaving home) and une_rt_a (unemployment), CC BY 4.0.\n\n**The theory**\n\n- Eurostat, [Young people: housing conditions](https://ec.europa.eu/eurostat/statistics-explained/index.php/Young_people_-_housing_conditions).\n- Diez, D., Çetinkaya-Rundel, M., & Barr, C. [OpenIntro Statistics](https://www.openintro.org/book/os/). A free textbook. Chapter 8: the straight line.\n\n**Going further**\n\n- Eurostat, [When do young people in the EU leave home?](https://ec.europa.eu/eurostat/web/products-eurostat-news/w/ddn-20250923-1) A short news item.\n- Billari, F. C., & Liefbroer, A. C. (2010). Towards a new pattern of transition to adulthood? *Advances in Life Course Research*, 15(2–3), 59–75."
   }
  ],
  "questions": [
   {
    "question": "Do young people without a job stay at home longer?",
    "answer": "Probably, but you cannot see that here. These are countries, not persons. Whoever draws conclusions about persons from countries commits the *ecological fallacy*."
   },
   {
    "question": "Is leaving early better?",
    "answer": "Not better or worse. In the south families live closely together and many people like that. It becomes a problem if you want to leave and cannot."
   },
   {
    "question": "Why does the Swedish line jump around 2020?",
    "answer": "The figures come from a survey. If the questions or the method change, a line can jump without anything having changed in real life. Always read the notes with such a figure."
   }
  ],
  "tour": {
   "title": "Eurostat: when do young Europeans leave home?: a short tour",
   "steps": [
    {
     "title": "Eurostat: when do young Europeans leave home?",
     "text": "Two Eurostat tables: the average age at which young people leave their parents' home, and youth unemployment. In the north they are out at 21 to 23, in parts of the south and east after thirty. See it on the map, over the years, for women and men, and next to the chance of finding work.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "The age of leaving home is one of the sharpest divides in Europe. Explanations compete: work and income (you leave when you can pay for it), housing (renting is easy in one country and rare in another), study grants and student rooms, and family ties, where living together until marriage is normal.",
     "action": "goto",
     "goto": "#pipeline"
    },
    {
     "title": "Run it",
     "text": "Press Run. The result lands in the notebook as a cell with tables and charts.",
     "action": "run"
    },
    {
     "title": "All on one page",
     "text": "Open the last step of the pipeline, All on one page: the charts of this example together, with the map if it has one.",
     "action": "goto",
     "goto": "#pipeline"
    },
    {
     "title": "What the main step does",
     "text": "Every step has a page with its theory (ⓘ). The assistant explains the step in this model.",
     "action": "ask",
     "ask": "What does this step do?",
     "object": {
      "type": "step",
      "id": "relation"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. Which countries leave home late although youth unemployment is low?\n2. Change the seven countries in the line chart to your own choice.\n3. Is the gap between women and men larger where people leave late?"
    }
   ]
  }
 }
}
