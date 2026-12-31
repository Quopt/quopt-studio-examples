{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "cso-ireland-famine",
 "title": "Ireland: the country that lost half its people",
 "version": 1,
 "field": "institutes",
 "description": "Two tables of the Central Statistics Office: every census since 1841 for each county, and births, deaths and migration since 1951. Ireland has fewer inhabitants today than before the Great Famine. Which counties recovered, and which never did? This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_result": "back.data"
 },
 "data": {
  "census": {
   "title": "Population at each census since 1841 by county, CSO (FY001)",
   "jsonstat": {
    "office": "CSO",
    "table": "FY001"
   },
   "source": "https://ws.cso.ie/public/api.restful/PxStat.Data.Cube_API.ReadDataset/FY001/JSON-stat/2.0/en#json-stat",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: CSO Ireland",
   "description": "Population at each census from 1841 to 2022, the State and the 26 counties, by sex.",
   "definition": {
    "measure": "Population",
    "unit": "persons",
    "sex": "total, men, women",
    "method": "Census",
    "frequency": "per census",
    "coverage": "Republic of Ireland, 26 counties"
   }
  },
  "change": {
   "title": "Births, deaths and migration since 1951, CSO (PEA15)",
   "jsonstat": {
    "office": "CSO",
    "table": "PEA15"
   },
   "source": "https://ws.cso.ie/public/api.restful/PxStat.Data.Cube_API.ReadDataset/PEA15/JSON-stat/2.0/en#json-stat",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: CSO Ireland",
   "description": "Components of the annual population change, thousands, years to April.",
   "definition": {
    "measure": "Births, deaths, immigrants, emigrants, population change",
    "unit": "1,000 persons",
    "method": "Registers and estimates",
    "frequency": "annual, year to April",
    "coverage": "Republic of Ireland"
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "Ireland after the famine.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "natural",
      0.8
     ],
     [
      "leaving",
      45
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
  "id": "cso-ireland-famine",
  "title": "Ireland: the country that lost half its people",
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
    "id": "tip",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Balance in 1851",
    "inputs": {
     "data": "choice_row.data"
    },
    "params": {
     "name": "balance",
     "expr": "5111.6 * natural / 100"
    }
   },
   {
    "id": "census",
    "module": "io.csv_source",
    "version": "1.0.1",
    "title": "Every census since 1841",
    "params": {
     "data": "census",
     "columns": [
      "TLIST(A1)",
      "C02779V03348_title",
      "C02199V02655_title",
      "value"
     ]
    }
   },
   {
    "id": "named",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Readable names",
    "inputs": {
     "data": "census.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "TLIST(A1)",
       "rename": "year"
      },
      {
       "column": "C02779V03348_title",
       "rename": "county"
      },
      {
       "column": "C02199V02655_title",
       "rename": "sex"
      },
      {
       "column": "value",
       "rename": "population"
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
       "value": "Both sexes"
      }
     ],
     "columns": []
    }
   },
   {
    "id": "state",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The whole country",
    "inputs": {
     "data": "total.data"
    },
    "params": {
     "where": [
      {
       "column": "county",
       "op": "==",
       "value": "State"
      }
     ],
     "columns": []
    }
   },
   {
    "id": "millions",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In millions",
    "inputs": {
     "data": "state.data"
    },
    "params": {
     "name": "millions",
     "expr": "round(population / 1000000, 2)"
    }
   },
   {
    "id": "c_all",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Million people",
    "inputs": {
     "data": "millions.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "millions"
     ],
     "type": "line",
     "names": [
      {
       "column": "millions",
       "name": "Million people"
      }
     ],
     "colours": [
      {
       "name": "millions",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "People in Ireland (26 counties), million"
    }
   },
   {
    "id": "own_j",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With your choices",
    "inputs": {
     "left": "millions.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "own_f",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "After the famine",
    "inputs": {
     "data": "own_j.data"
    },
    "params": {
     "where": [
      {
       "column": "year",
       "op": ">=",
       "value": 1851
      }
     ]
    }
   },
   {
    "id": "own_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your Ireland",
    "inputs": {
     "data": "own_f.data"
    },
    "params": {
     "name": "g",
     "expr": "log(1 + natural / 100)"
    }
   },
   {
    "id": "own",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your Ireland",
    "inputs": {
     "data": "own_1.data"
    },
    "params": {
     "name": "yours",
     "expr": "round(max((5.1116 - leaving / 1000 / g) * exp(g * (year - 1851)) + leaving / 1000 / g, 0), 3)"
    }
   },
   {
    "id": "c_yours",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Your Ireland, million",
    "inputs": {
     "data": "own.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "yours"
     ],
     "type": "line",
     "names": [
      {
       "column": "yours",
       "name": "Your Ireland, million"
      }
     ],
     "colours": [
      {
       "name": "yours",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "Your Ireland after 1851, million"
    }
   },
   {
    "id": "own_l",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The last year",
    "inputs": {
     "data": "own.data"
    },
    "params": {
     "order_by": "year",
     "n": 1
    }
   },
   {
    "id": "low",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The lowest point",
    "inputs": {
     "data": "millions.data"
    },
    "params": {
     "order_by": "millions",
     "n": 1,
     "largest": false
    }
   },
   {
    "id": "now_c",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The last census",
    "inputs": {
     "data": "millions.data"
    },
    "params": {
     "order_by": "year",
     "n": 1
    }
   },
   {
    "id": "first",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The first census",
    "inputs": {
     "data": "millions.data"
    },
    "params": {
     "order_by": "year",
     "n": 1,
     "largest": false
    }
   },
   {
    "id": "c_state",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Since 1841",
    "inputs": {
     "data": "millions.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "millions"
     ],
     "type": "column",
     "title": "Population of Ireland (the 26 counties) at each census, millions"
    }
   },
   {
    "id": "ends",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "1841 and 2022, counties",
    "inputs": {
     "data": "total.data"
    },
    "params": {
     "where": [
      {
       "column": "year",
       "op": "in",
       "value": [
        1841,
        2022
       ]
      },
      {
       "column": "county",
       "op": "!=",
       "value": "State"
      }
     ],
     "columns": []
    }
   },
   {
    "id": "ends_wide",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Then and now",
    "inputs": {
     "data": "ends.data"
    },
    "params": {
     "rows": [
      "county"
     ],
     "key": "year",
     "values": "population",
     "fn": "first"
    }
   },
   {
    "id": "back",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Today as % of 1841",
    "inputs": {
     "data": "ends_wide.data"
    },
    "params": {
     "name": "pct_of_1841",
     "expr": "round(100 * `2022` / `1841`, 0)"
    }
   },
   {
    "id": "dub",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Dublin",
    "inputs": {
     "data": "back.data"
    },
    "params": {
     "where": [
      {
       "column": "county",
       "op": "==",
       "value": "Dublin"
      }
     ]
    }
   },
   {
    "id": "lei",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Leitrim",
    "inputs": {
     "data": "back.data"
    },
    "params": {
     "where": [
      {
       "column": "county",
       "op": "==",
       "value": "Leitrim"
      }
     ]
    }
   },
   {
    "id": "sorted",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "From high to low",
    "inputs": {
     "data": "back.data"
    },
    "params": {
     "order_by": "pct_of_1841",
     "n": 26,
     "largest": true
    }
   },
   {
    "id": "c_back",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "% of 1841",
    "inputs": {
     "data": "sorted.data"
    },
    "params": {
     "x": "county",
     "primary": [
      "pct_of_1841"
     ],
     "type": "bar",
     "names": [
      {
       "column": "pct_of_1841",
       "name": "% of 1841"
      }
     ],
     "colours": [
      {
       "name": "pct_of_1841",
       "colour": "teal"
      }
     ],
     "chart_size": "medium",
     "title": "People in 2022, as a percentage of 1841"
    }
   },
   {
    "id": "c_counties",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Which counties recovered",
    "inputs": {
     "data": "sorted.data"
    },
    "params": {
     "x": "county",
     "primary": [
      "pct_of_1841"
     ],
     "type": "bar",
     "title": "Population in 2022 as % of 1841, per county (100 = as many people as before the famine)"
    }
   },
   {
    "id": "change",
    "module": "io.csv_source",
    "version": "1.0.1",
    "title": "Births, deaths, migration",
    "params": {
     "data": "change",
     "columns": [
      "TLIST(A1)",
      "C02541V03076_title",
      "value"
     ]
    }
   },
   {
    "id": "change_named",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Readable names",
    "inputs": {
     "data": "change.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "TLIST(A1)",
       "rename": "year"
      },
      {
       "column": "C02541V03076_title",
       "rename": "part"
      },
      {
       "column": "value",
       "rename": "thousands"
      }
     ]
    }
   },
   {
    "id": "change_wide",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "A column per part",
    "inputs": {
     "data": "change_named.data"
    },
    "params": {
     "rows": [
      "year"
     ],
     "key": "part",
     "values": "thousands",
     "fn": "first"
    }
   },
   {
    "id": "c_why",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Two sources of change",
    "inputs": {
     "data": "change_wide.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "Natural increase",
      "Net migration"
     ],
     "type": "lines",
     "names": [
      {
       "column": "Natural increase",
       "name": "Births minus deaths"
      },
      {
       "column": "Net migration",
       "name": "Arrivals minus departures"
      }
     ],
     "colours": [
      {
       "name": "Natural increase",
       "colour": "green"
      },
      {
       "name": "Net migration",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Why the population changes, thousands a year"
    }
   },
   {
    "id": "c_parts",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Two causes of growth",
    "inputs": {
     "data": "change_wide.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "Natural increase",
      "Net migration"
     ],
     "type": "lines",
     "title": "Natural increase and net migration, thousands of people per year"
    }
   },
   {
    "id": "flows",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Years with both flows",
    "inputs": {
     "data": "change_wide.data"
    },
    "params": {
     "where": [
      {
       "column": "Immigrants",
       "op": "not_missing"
      }
     ],
     "columns": []
    }
   },
   {
    "id": "c_flows",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Coming and going",
    "inputs": {
     "data": "flows.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "Immigrants",
      "Emigrants"
     ],
     "type": "lines",
     "title": "Immigrants and emigrants, thousands per year"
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
       "step": "c_state",
       "width": 2,
       "caption": "Population of Ireland (the 26 counties) at each census, millions"
      },
      {
       "step": "c_counties",
       "width": 1,
       "caption": "Population in 2022 as % of 1841, per county (100 = as many people as before the famine)"
      },
      {
       "step": "c_parts",
       "width": 1,
       "caption": "Natural increase and net migration, thousands of people per year"
      },
      {
       "step": "c_flows",
       "width": 2,
       "caption": "Immigrants and emigrants, thousands per year"
      }
     ],
     "columns": 2,
     "title": "The country that lost half its people"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "In 1841 more than six and a half million people lived in what is now the Republic of Ireland. The potato blight of 1845 to 1849 killed about a million people on the whole island and drove a million more away, and emigration went on for more than a century. The lowest point came as late as 1961.\n\nPopulation change has two parts: natural increase (births minus deaths) and net migration (arrivals minus departures). Until 1961 Ireland had many births and still shrank, because the young left. The second table shows the turn. In the 1970s more people came than left for the first time, but not for long; from 1996, and again a few years after the crisis of 2008, the country of emigrants was a country of immigrants.\n\nThe county figures show that recovery is local. The change from 1841 to today is a percentage of the old number, so it says how much of the lost population came back, not how large a county is.\n\nReferences: Central Statistics Office, FY001, Population at each census 1841 to 2022; Central Statistics Office, PEA15, Annual population change; Ó Gráda, C. (1999). Black '47 and beyond: The Great Irish Famine in history, economy, and memory. Princeton University Press\n\nData: Read live from the CSO when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. Both tables: CC BY 4.0, source CSO Ireland.",
  "theory": "In 1841 more than six and a half million people lived in what is now the Republic of Ireland. The potato blight of 1845 to 1849 killed about a million people on the whole island and drove a million more away, and emigration went on for more than a century. The lowest point came as late as 1961.\n\nPopulation change has two parts: natural increase (births minus deaths) and net migration (arrivals minus departures). Until 1961 Ireland had many births and still shrank, because the young left. The second table shows the turn. In the 1970s more people came than left for the first time, but not for long; from 1996, and again a few years after the crisis of 2008, the country of emigrants was a country of immigrants.\n\nThe county figures show that recovery is local. The change from 1841 to today is a percentage of the old number, so it says how much of the lost population came back, not how large a county is.",
  "references": [
   "Central Statistics Office, FY001, Population at each census 1841 to 2022",
   "Central Statistics Office, PEA15, Annual population change",
   "Ó Gráda, C. (1999). Black '47 and beyond: The Great Irish Famine in history, economy, and memory. Princeton University Press"
  ],
  "exercises": [
   "Which counties have more people today than in 1841, and what do they have in common?",
   "In which years did more people leave than were added by natural increase?",
   "Use women and men separately in 1901: are there more men or more women in the west, and why?"
  ],
  "data": "Read live from the CSO when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. Both tables: CC BY 4.0, source CSO Ireland."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "natural",
    "label": "More births than deaths, per year",
    "cell": {
     "data": "choices",
     "row": {
      "name": "natural"
     },
     "column": "value"
    },
    "min": 0.2,
    "max": 1.5,
    "step": 0.05,
    "unit": "%",
    "note": "Start value 0.8."
   },
   {
    "id": "leaving",
    "label": "People who leave, per year",
    "cell": {
     "data": "choices",
     "row": {
      "name": "leaving"
     },
     "column": "value"
    },
    "min": 0,
    "max": 80,
    "step": 1,
    "unit": "thousand",
    "note": "Start value 45."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# The country that lost half its people\n\n*This example was made with AI. It is for educational purposes only.*\n\nIn 1841 {{first.millions | decimals 1 | thousands}} million people lived in what is now the Republic of Ireland. Then the potato harvest failed, year after year. A hundred and twenty years later {{low.millions | decimals 1 | thousands}} million were left. Even now, with {{now_c.millions | decimals 1 | thousands}} million, there are fewer than before the famine. How can a disaster last that long?\n\n**What you learn here:** how births and migration together decide the size of a country, and why a small difference per year becomes a large one."
   },
   {
    "type": "chart",
    "step": "c_all"
   },
   {
    "type": "text",
    "text": "The famine itself lasted from 1845 to about 1850. The decline went on until **{{low.year | decimals 0}}**."
   },
   {
    "type": "chart",
    "step": "c_why"
   },
   {
    "type": "text",
    "text": "Even in the 1950s many more people were born than died. And still the country shrank, because the young left for Britain and America."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nPopulation change has only two parts:\n\n**change = (births − deaths) + (arrivals − departures)**\n\nThe famine killed about a million people on the whole island, and at least a million fled. Whoever arrived in America sent for brothers and sisters. So leaving became normal.\n\nYour own Ireland below starts in 1851 with 5.1 million people. Each year a fixed **percentage** is added by births, and a fixed **number** leaves. The more people, the more births. That makes it unstable: above the balance it grows ever faster, below it shrinks ever faster."
   },
   {
    "type": "text",
    "text": "## Ireland after the famine, but different\n\nPredict first, then move the sliders.\n\n1. What if nobody had left? How many people would live in Ireland now?\n2. Look for the number of leavers at which the population stays about the same. How precise must you be?\n3. Set the leavers one thousand higher, and one thousand lower. What is the difference after 170 years?"
   },
   {
    "type": "sliders",
    "text": "**Your Ireland in 2022:** {{own_l.yours | decimals 1 | thousands}} million, with your choices **{{own_l.yours | choices | decimals 1 | thousands}} million**\n\n**In reality:** {{now_c.millions | decimals 1 | thousands}} million\n\n**In 1851 there was balance with:** {{tip.balance | decimals 0 | thousands}} thousand leavers a year, with your choices **{{tip.balance | choices | decimals 0 | thousands}} thousand leavers a year**"
   },
   {
    "type": "chart",
    "step": "c_yours"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nWithout emigration there would be some 20 million Irish people now, more than in the Netherlands. The number that leaves seems small, less than 1 in 100 per year. But year after year it decides between growth and an empty country."
   },
   {
    "type": "chart",
    "step": "c_back"
   },
   {
    "type": "text",
    "text": "The recovery is very uneven. Dublin has {{dub.pct_of_1841 | decimals 0 | thousands}}% of the people of 1841. In Leitrim, in the west, only {{lei.pct_of_1841 | decimals 0 | thousands}}% are left. The counties around Dublin are the only ones that have more people than then."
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
    "text": "## Work it out yourself\n\n1. **By hand:** 5 million people, 0.8% more births than deaths. How many extra people is that a year? *(40,000.)*\n2. **By hand:** Leitrim had 155,000 people in 1841 and has 35,000 now. What percentage is that? *(23%.)*\n3. **Look it up:** from which country did many people leave for the city or abroad in your grandparents' time?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nIn reality the birth rate and the number of leavers differed from year to year: far more left just after the famine than in 1950. The model with two fixed numbers only shows how strongly they work through."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Central Statistics Office Ireland, tables FY001 (census since 1841) and PEA15 (population change since 1951), CC BY 4.0.\n\n**The theory**\n\n- Ó Gráda, C. (1999). *Black '47 and Beyond: The Great Irish Famine*. Princeton University Press.\n- RTÉ and University College Cork, [The Great Irish Famine](https://www.rte.ie/history/the-great-irish-famine/2020/0629/1150367-the-great-irish-famine). Stories, sources and maps.\n\n**Going further**\n\n- RTÉ, [Before and after the famine: an interactive map](https://www.rte.ie/history/post-famine/2020/1116/1178465-before-and-after-the-famine-an-interactive-map). Look up a village.\n- The example 'Who will pay for all those pensions?': a population with ages."
   }
  ],
  "questions": [
   {
    "question": "Was the potato the only cause?",
    "answer": "No. Millions of poor people lived on potatoes alone because they had little land and paid high rents. During the famine grain was still exported. Historians still discuss how much help the British government could have given."
   },
   {
    "question": "When did it turn?",
    "answer": "In the 1970s more people came than left for the first time. From 1996 on Ireland grew fast. After the crisis of 2008 people left again, for some years."
   },
   {
    "question": "Why do the figures not cover the whole island?",
    "answer": "The six counties of Northern Ireland belong to the United Kingdom. They have their own census."
   }
  ],
  "tour": {
   "title": "Ireland: the country that lost half its people: a short tour",
   "steps": [
    {
     "title": "Ireland: the country that lost half its people",
     "text": "Two tables of the Central Statistics Office: every census since 1841 for each county, and births, deaths and migration since 1951. Ireland has fewer inhabitants today than before the Great Famine. Which counties recovered, and which never did?\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "In 1841 more than six and a half million people lived in what is now the Republic of Ireland. The potato blight of 1845 to 1849 killed about a million people on the whole island and drove a million more away, and emigration went on for more than a century. The lowest point came as late as 1961.",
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
      "id": "back"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. Which counties have more people today than in 1841, and what do they have in common?\n2. In which years did more people leave than were added by natural increase?\n3. Use women and men separately in 1901: are there more men or more women in the west, and why?"
    }
   ]
  }
 }
}
