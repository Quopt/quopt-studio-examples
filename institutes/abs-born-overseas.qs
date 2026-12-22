{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "abs-born-overseas",
 "title": "Australia: a nation of newcomers",
 "version": 1,
 "field": "institutes",
 "description": "Two tables of the Australian Bureau of Statistics: the population by country of birth since 1996, and the people who arrive and leave each year. Who are the newcomers, and how did the closed border of 2020 show?",
 "assistant": {
  "main_result": "share.data"
 },
 "data": {
  "birth": {
   "title": "Population by country of birth, ABS (ERP_COB)",
   "sdmx": {
    "provider": "ABS",
    "flow": "ERP_COB",
    "key": "TOT.3.TOT+1101+7103+2102+6101+1201+5204+5105+9225+7105+7107+5203+3104+7106.AUS.A",
    "start": "1996",
    "keep": [
     "country_birth"
    ]
   },
   "source": "https://data.api.abs.gov.au/rest/data/ABS,ERP_COB/TOT.3.TOT+1101+7103+2102+6101+1201+5204+5105+9225+7105+7107+5203+3104+7106.AUS.A?startPeriod=1996#sdmx-csv",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: ABS",
   "description": "Estimated resident population on 30 June by country of birth, all ages, women and men, Australia.",
   "definition": {
    "measure": "Estimated resident population",
    "unit": "persons",
    "sex": "total",
    "method": "Census-based estimates",
    "frequency": "annual, 30 June",
    "coverage": "Australia"
   }
  },
  "migration": {
   "title": "Overseas arrivals, departures and net migration, ABS (NOM_CY)",
   "sdmx": {
    "provider": "ABS",
    "flow": "NOM_CY",
    "key": "1+2+3.TOT.3.AUS.A",
    "start": "2004",
    "keep": [
     "measure"
    ]
   },
   "source": "https://data.api.abs.gov.au/rest/data/ABS,NOM_CY/1+2+3.TOT.3.AUS.A?startPeriod=2004#sdmx-csv",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: ABS",
   "description": "People who arrive for, or leave for, a stay of twelve months or more, and the difference, per calendar year.",
   "definition": {
    "measure": "Overseas migrant arrivals, departures, net overseas migration",
    "unit": "persons",
    "method": "Travel records, 12 months in a period of 16",
    "frequency": "annual",
    "coverage": "Australia"
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "abs-born-overseas",
  "title": "Australia: a nation of newcomers",
  "steps": [
   {
    "id": "birth",
    "module": "io.sdmx_source",
    "version": "1.0.0",
    "title": "Population by country of birth",
    "params": {
     "data": "birth",
     "value": "people",
     "keep": [
      "country_birth"
     ]
    }
   },
   {
    "id": "named",
    "module": "data.recode",
    "version": "1.0.0",
    "title": "Names of the countries",
    "inputs": {
     "data": "birth.data"
    },
    "params": {
     "column": "country_birth",
     "into": "born_in",
     "mapping": [
      {
       "from": "1101",
       "to": "Australia"
      },
      {
       "from": "7103",
       "to": "India"
      },
      {
       "from": "2102",
       "to": "England"
      },
      {
       "from": "6101",
       "to": "China"
      },
      {
       "from": "1201",
       "to": "New Zealand"
      },
      {
       "from": "5204",
       "to": "Philippines"
      },
      {
       "from": "5105",
       "to": "Vietnam"
      },
      {
       "from": "9225",
       "to": "South Africa"
      },
      {
       "from": "7105",
       "to": "Nepal"
      },
      {
       "from": "7107",
       "to": "Sri Lanka"
      },
      {
       "from": "5203",
       "to": "Malaysia"
      },
      {
       "from": "3104",
       "to": "Italy"
      },
      {
       "from": "7106",
       "to": "Pakistan"
      },
      {
       "from": "TOT",
       "to": "Total"
      }
     ]
    }
   },
   {
    "id": "wide",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "A column per country of birth",
    "inputs": {
     "data": "named.data"
    },
    "params": {
     "rows": [
      "year"
     ],
     "key": "born_in",
     "values": "people",
     "fn": "first"
    }
   },
   {
    "id": "sorted",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "In order of time",
    "inputs": {
     "data": "wide.data"
    },
    "params": {
     "by": [
      {
       "column": "year"
      }
     ]
    }
   },
   {
    "id": "share",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Share born overseas",
    "inputs": {
     "data": "sorted.data"
    },
    "params": {
     "name": "born_overseas_pct",
     "expr": "round(100 * (Total - Australia) / Total, 1)"
    }
   },
   {
    "id": "c_share",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Born overseas",
    "inputs": {
     "data": "share.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "born_overseas_pct"
     ],
     "type": "line",
     "title": "People born outside Australia, % of the population"
    }
   },
   {
    "id": "c_lines",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Six countries",
    "inputs": {
     "data": "share.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "England",
      "Italy",
      "New Zealand",
      "China",
      "India",
      "Philippines"
     ],
     "type": "lines",
     "title": "People living in Australia by country of birth"
    }
   },
   {
    "id": "now",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "2025, without Australia",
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
       "column": "born_in",
       "op": "not_in",
       "value": [
        "Total",
        "Australia"
       ]
      }
     ],
     "columns": []
    }
   },
   {
    "id": "top",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "From large to small",
    "inputs": {
     "data": "now.data"
    },
    "params": {
     "order_by": "people",
     "n": 12,
     "largest": true
    }
   },
   {
    "id": "c_top",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Largest groups",
    "inputs": {
     "data": "top.data"
    },
    "params": {
     "x": "born_in",
     "primary": [
      "people"
     ],
     "type": "bar",
     "title": "The largest groups born overseas, persons, 2025"
    }
   },
   {
    "id": "migration",
    "module": "io.sdmx_source",
    "version": "1.0.0",
    "title": "Arrivals and departures",
    "params": {
     "data": "migration",
     "value": "people",
     "keep": [
      "measure"
     ]
    }
   },
   {
    "id": "flows_named",
    "module": "data.recode",
    "version": "1.0.0",
    "title": "What is counted",
    "inputs": {
     "data": "migration.data"
    },
    "params": {
     "column": "measure",
     "into": "flow",
     "mapping": [
      {
       "from": "1",
       "to": "arrivals"
      },
      {
       "from": "2",
       "to": "departures"
      },
      {
       "from": "3",
       "to": "net_migration"
      }
     ]
    }
   },
   {
    "id": "flows",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "A row per year",
    "inputs": {
     "data": "flows_named.data"
    },
    "params": {
     "rows": [
      "year"
     ],
     "key": "flow",
     "values": "people",
     "fn": "first"
    }
   },
   {
    "id": "c_flows",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "In and out",
    "inputs": {
     "data": "flows.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "net_migration",
      "arrivals",
      "departures"
     ],
     "type": "combo",
     "bars": [
      "net_migration"
     ],
     "title": "Overseas arrivals and departures (lines) and the difference (bars), persons per year"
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
       "step": "c_share",
       "width": 1,
       "caption": "People born outside Australia, % of the population"
      },
      {
       "step": "c_top",
       "width": 1,
       "caption": "The largest groups born overseas, persons, 2025"
      },
      {
       "step": "c_lines",
       "width": 1,
       "caption": "People living in Australia by country of birth"
      },
      {
       "step": "c_flows",
       "width": 1,
       "caption": "Overseas arrivals and departures (lines) and the difference (bars), persons per year"
      }
     ],
     "columns": 2,
     "title": "A nation of newcomers"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Few rich countries have as many people born elsewhere as Australia. The population by country of birth is a stock: everybody who lives there, wherever they came from and however long ago. Migration is a flow: who came and who left this year. A stock changes slowly, because it holds generations; a flow can turn within a year.\n\nThat is why the English are still among the largest groups although their number hardly grows, and why the number of Italians falls: they came after the war, and they are growing old. Age and the end of immigration shrink a group without anybody leaving.\n\nNet overseas migration counts a person who stays for twelve months out of sixteen, students and temporary workers included. Children of migrants who are born in Australia count as born in Australia.\n\nReferences: Australian Bureau of Statistics, Estimated resident population, country of birth (ERP_COB); Australian Bureau of Statistics, Net overseas migration, calendar years (NOM_CY)\n\nData: Read live from the ABS when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. Both tables: CC BY 4.0. Based on ABS data.",
  "theory": "Few rich countries have as many people born elsewhere as Australia. The population by country of birth is a stock: everybody who lives there, wherever they came from and however long ago. Migration is a flow: who came and who left this year. A stock changes slowly, because it holds generations; a flow can turn within a year.\n\nThat is why the English are still among the largest groups although their number hardly grows, and why the number of Italians falls: they came after the war, and they are growing old. Age and the end of immigration shrink a group without anybody leaving.\n\nNet overseas migration counts a person who stays for twelve months out of sixteen, students and temporary workers included. Children of migrants who are born in Australia count as born in Australia.",
  "references": [
   "Australian Bureau of Statistics, Estimated resident population, country of birth (ERP_COB)",
   "Australian Bureau of Statistics, Net overseas migration, calendar years (NOM_CY)"
  ],
  "exercises": [
   "In which year did India overtake China? And England, by a hair's breadth?",
   "Net migration was negative in one year: which, and why?",
   "Give each country an index with 1996 = 100 (step Reference period): which group grew fastest?"
  ],
  "data": "Read live from the ABS when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. Both tables: CC BY 4.0. Based on ABS data."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Australia: a nation of newcomers: a short tour",
   "steps": [
    {
     "title": "Australia: a nation of newcomers",
     "text": "Two tables of the Australian Bureau of Statistics: the population by country of birth since 1996, and the people who arrive and leave each year. Who are the newcomers, and how did the closed border of 2020 show?\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Few rich countries have as many people born elsewhere as Australia. The population by country of birth is a stock: everybody who lives there, wherever they came from and however long ago. Migration is a flow: who came and who left this year. A stock changes slowly, because it holds generations; a flow can turn within a year.",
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
      "id": "share"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. In which year did India overtake China? And England, by a hair's breadth?\n2. Net migration was negative in one year: which, and why?\n3. Give each country an index with 1996 = 100 (step Reference period): which group grew fastest?"
    }
   ]
  }
 }
}
