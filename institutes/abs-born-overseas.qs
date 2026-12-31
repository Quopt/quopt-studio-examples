{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "abs-born-overseas",
 "title": "Australia: a nation of newcomers",
 "version": 1,
 "field": "institutes",
 "description": "Two tables of the Australian Bureau of Statistics: the population by country of birth since 1996, and the people who arrive and leave each year. Who are the newcomers, and how did the closed border of 2020 show? This example was made with AI. It is for educational purposes only.",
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
  },
  "equations": {
   "title": "Equations",
   "description": "The model: a stock with what flows in and out.",
   "embedded": {
    "columns": [
     "name",
     "kind",
     "equation",
     "inflows",
     "outflows",
     "units",
     "doc"
    ],
    "rows": [
     [
      "overseas",
      "stock",
      "overseas_start",
      "coming",
      "dying_overseas",
      "million",
      "Born overseas"
     ],
     [
      "here",
      "stock",
      "here_start",
      "born",
      "dying_here",
      "million",
      "Born in Australia"
     ],
     [
      "coming",
      "flow",
      "migrants / 1000",
      "",
      "",
      "million/year",
      "More arrivals than departures"
     ],
     [
      "born",
      "flow",
      "births / 1000 * (overseas + here)",
      "",
      "",
      "million/year",
      "Births"
     ],
     [
      "dying_overseas",
      "flow",
      "0.009 * overseas",
      "",
      "",
      "million/year",
      "Deaths of people born overseas"
     ],
     [
      "dying_here",
      "flow",
      "0.006 * here",
      "",
      "",
      "million/year",
      "Deaths of people born in Australia"
     ],
     [
      "share",
      "aux",
      "100 * overseas / (overseas + here)",
      "",
      "",
      "%",
      "Share born overseas"
     ],
     [
      "people",
      "aux",
      "overseas + here",
      "",
      "",
      "million",
      "Population"
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "constants": {
   "title": "Constants",
   "description": "The numbers of the model, moved by the sliders.",
   "embedded": {
    "columns": [
     "name",
     "value",
     "doc"
    ],
    "rows": [
     [
      "overseas_start",
      8.8,
      "Born overseas in 2025, million"
     ],
     [
      "here_start",
      18.8,
      "Born in Australia in 2025, million"
     ],
     [
      "migrants",
      300,
      "More arrivals than departures, thousands a year"
     ],
     [
      "births",
      10.5,
      "Births per 1,000 inhabitants per year"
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
  "id": "abs-born-overseas",
  "title": "Australia: a nation of newcomers",
  "steps": [
   {
    "id": "eq",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Equations",
    "params": {
     "data": "equations"
    }
   },
   {
    "id": "k",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Constants",
    "params": {
     "data": "constants"
    }
   },
   {
    "id": "sim",
    "module": "sim.system_dynamics",
    "version": "1.1.0",
    "title": "Fifty years ahead",
    "inputs": {
     "equations": "eq.data",
     "constants": "k.data"
    },
    "params": {
     "start": 2025,
     "stop": 2075,
     "dt": 0.25,
     "save_every": 4
    }
   },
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
    "id": "now_s",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The last year",
    "inputs": {
     "data": "share.data"
    },
    "params": {
     "order_by": "year",
     "n": 1
    }
   },
   {
    "id": "s96",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "In 1996",
    "inputs": {
     "data": "share.data"
    },
    "params": {
     "where": [
      {
       "column": "year",
       "op": "==",
       "value": 1996
      }
     ]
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
    "id": "c_people",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Population, million",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "people"
     ],
     "type": "line",
     "names": [
      {
       "column": "people",
       "name": "Population, million"
      }
     ],
     "colours": [
      {
       "name": "people",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Your future: population, million"
    }
   },
   {
    "id": "c_share_sim",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Born overseas, %",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "share"
     ],
     "type": "line",
     "names": [
      {
       "column": "share",
       "name": "Born overseas, %"
      }
     ],
     "colours": [
      {
       "name": "share",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Your future: share born overseas, %"
    }
   },
   {
    "id": "c_pct",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Born overseas, %",
    "inputs": {
     "data": "share.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "born_overseas_pct"
     ],
     "type": "line",
     "names": [
      {
       "column": "born_overseas_pct",
       "name": "Born overseas, %"
      }
     ],
     "colours": [
      {
       "name": "born_overseas_pct",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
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
    "id": "top_k",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In thousands",
    "inputs": {
     "data": "top.data"
    },
    "params": {
     "name": "thousands",
     "expr": "people / 1000"
    }
   },
   {
    "id": "top_r",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Rounded",
    "inputs": {
     "data": "top_k.data"
    },
    "params": {
     "name": "shown",
     "expr": "round(thousands)"
    }
   },
   {
    "id": "c_groups",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Thousands of people",
    "inputs": {
     "data": "top_r.data"
    },
    "params": {
     "x": "born_in",
     "primary": [
      "shown"
     ],
     "type": "bar",
     "names": [
      {
       "column": "shown",
       "name": "Thousands of people"
      }
     ],
     "colours": [
      {
       "name": "shown",
       "colour": "teal"
      }
     ],
     "chart_size": "medium",
     "title": "The largest groups born overseas, thousands"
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
    "id": "flow_k_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In thousands",
    "inputs": {
     "data": "flows.data"
    },
    "params": {
     "name": "come",
     "expr": "arrivals / 1000"
    }
   },
   {
    "id": "flow_k_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In thousands",
    "inputs": {
     "data": "flow_k_1.data"
    },
    "params": {
     "name": "leave",
     "expr": "departures / 1000"
    }
   },
   {
    "id": "flow_k",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In thousands",
    "inputs": {
     "data": "flow_k_2.data"
    },
    "params": {
     "name": "net",
     "expr": "net_migration / 1000"
    }
   },
   {
    "id": "c_move",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Arrivals and departures",
    "inputs": {
     "data": "flow_k.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "come",
      "leave"
     ],
     "type": "lines",
     "names": [
      {
       "column": "come",
       "name": "Arrive"
      },
      {
       "column": "leave",
       "name": "Leave"
      }
     ],
     "colours": [
      {
       "name": "come",
       "colour": "blue"
      },
      {
       "name": "leave",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "People who arrive and leave, thousands a year"
    }
   },
   {
    "id": "f_top",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The busiest year",
    "inputs": {
     "data": "flow_k.data"
    },
    "params": {
     "order_by": "net",
     "n": 1
    }
   },
   {
    "id": "f20",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "In 2020",
    "inputs": {
     "data": "flow_k.data"
    },
    "params": {
     "where": [
      {
       "column": "year",
       "op": "==",
       "value": 2020
      }
     ]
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
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "migrants",
    "label": "More arrivals than departures, per year",
    "cell": {
     "data": "constants",
     "row": {
      "name": "migrants"
     },
     "column": "value"
    },
    "min": 0,
    "max": 800,
    "step": 10,
    "unit": "thousand",
    "note": "Start value 300: about the average of recent years."
   },
   {
    "id": "births",
    "label": "Births per 1,000 inhabitants",
    "cell": {
     "data": "constants",
     "row": {
      "name": "births"
     },
     "column": "value"
    },
    "min": 5,
    "max": 20,
    "step": 0.5,
    "unit": "",
    "note": "Start value 10.5: about as many as now."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# One in three was born somewhere else\n\n*This example was made with AI. It is for educational purposes only.*\n\nAsk three Australians where they were born, and one of them says: abroad. The share was {{s96.born_overseas_pct | decimals 0 | thousands}}% in 1996 and is {{now_s.born_overseas_pct | decimals 0 | thousands}}% now. In 2020 the border closed, and you can see it in the figures. What would happen if it stayed closed?\n\n**What you learn here:** the difference between a stock and a flow, and why a population changes slowly even if migration turns around in a year."
   },
   {
    "type": "chart",
    "step": "c_pct"
   },
   {
    "type": "text",
    "text": "A calm line. Except around 2020, where it dips for a moment."
   },
   {
    "type": "chart",
    "step": "c_move"
   },
   {
    "type": "text",
    "text": "The arrivals tell why. In 2020 more people left than arrived: {{f20.net | decimals 0 | thousands}} thousand. In {{f_top.year | decimals 0}} there were {{f_top.net | decimals 0 | thousands}} thousand more arrivals than departures."
   },
   {
    "type": "chart",
    "step": "c_groups"
   },
   {
    "type": "text",
    "text": "Many English people came long ago. The Indians came mostly in the last twenty years."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThink of a bath. The people who live there are the water: the **stock**. Those who come and go are the tap and the drain: the **flow**. A flow can turn within a year, a stock cannot.\n\nThe model for the future has two baths: people born overseas and people born in Australia.\n\n- Migrants flow into the first bath.\n- Children flow into the second, **also the children of migrants**. They were born in Australia.\n- People die in both. That goes faster in the first bath, because migrants are older on average.\n\nIt starts with 2025: 8.8 and 18.8 million people."
   },
   {
    "type": "text",
    "text": "## Open or close the border\n\nPredict first, then move the sliders.\n\n1. Close the border for ever: 0 migrants. How long does it take before the share is below 20%?\n2. What must migration be for the share to stay at about 32%?\n3. Leave migration alone and double the births. Does the share rise or fall? Why?"
   },
   {
    "type": "sliders",
    "text": "**Born overseas in 2075:** {{sim.data.share | time = last | decimals 0 | thousands}}%, with your choices **{{sim.data.share | time = last | choices | decimals 0 | thousands}}%**\n\n**Population in 2075:** {{sim.data.people | time = last | decimals 0 | thousands}} million, with your choices **{{sim.data.people | time = last | choices | decimals 0 | thousands}} million**"
   },
   {
    "type": "chart",
    "step": "c_share_sim"
   },
   {
    "type": "chart",
    "step": "c_people"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nEven with a closed border, one in five or six people is still from abroad after many years. The bath empties slowly. That is also why the English remain such a large group: they came long ago and grow old there. If a group shrinks, it need not have left."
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
    "text": "## Work it out yourself\n\n1. **By hand:** 30 million people, 9 million born abroad. What share is that? *(30%.)*\n2. **By hand:** 700 thousand arrive and 400 thousand leave. What is the flow per day? *(300,000 ÷ 365: about 820 people.)*\n3. **Ask around:** where were your grandparents born? Make a table for the whole class."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nIn the model everybody has the same chance of a child and of dying, whatever their age. Migrants are often young, so in reality they add more children at first. It is an experiment, not a forecast."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Australian Bureau of Statistics, population by country of birth (ERP_COB) and overseas migration (NOM_CY), CC BY 4.0.\n\n**The theory**\n\n- Australian Bureau of Statistics, [Australia's population by country of birth](https://www.abs.gov.au/statistics/people/population/australias-population-country-birth).\n- Meadows, D. H. (2008). *Thinking in Systems*. Chelsea Green. Chapter 1: stocks and flows.\n\n**Going further**\n\n- Australian Bureau of Statistics, [Overseas migration](https://www.abs.gov.au/statistics/people/population/overseas-migration/latest-release). The latest figures.\n- The example 'When does the bath overflow?', if you want to build such a model yourself."
   }
  ],
  "questions": [
   {
    "question": "Do you count as an Australian if you were born abroad?",
    "answer": "This is about the country of birth, not about the passport. Many people born overseas are Australian citizens."
   },
   {
    "question": "What about a student who stays for two years?",
    "answer": "They count. Whoever stays for 12 of the 16 months after arrival is part of the population."
   },
   {
    "question": "Why do the Italians decline?",
    "answer": "They came after the Second World War. Hardly any came later, and those from that time are now very old. Their children count as born in Australia."
   }
  ],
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
