{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "eurostat-leaving-home",
 "title": "Eurostat: when do young Europeans leave home?",
 "version": 1,
 "field": "institutes",
 "description": "Two Eurostat tables: the average age at which young people leave their parents' home, and youth unemployment. In the north they are out at 21 to 23, in parts of the south and east after thirty. See it on the map, over the years, for women and men, and next to the chance of finding work.",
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
