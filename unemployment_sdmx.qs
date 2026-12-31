{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "unemployment-three-sources",
 "title": "Unemployment: Eurostat, OECD, ILO and CBS compared",
 "version": 1,
 "assistant": {
  "notes": [
   "The four sources measure unemployment with different age bands and methods; always name the source and the relation between them (Exact, Convertible, Approximate, Incompatible, Unknown) when comparing values. A relation counts only when a person confirmed it."
  ],
  "main_result": "all_cbs.data"
 },
 "data": {
  "unemployment_eurostat": {
   "title": "Unemployment rate, Eurostat (une_rt_a)",
   "sdmx": {
    "provider": "ESTAT",
    "flow": "une_rt_a",
    "key": "A.Y15-74.PC_ACT.T.NL+DE+FR+EL+ES+IT",
    "start": "2010"
   },
   "source": "https://ec.europa.eu/eurostat/api/dissemination/sdmx/2.1/data/une_rt_a/A.Y15-74.PC_ACT.T.NL+DE+FR+EL+ES+IT?format=SDMX-CSV&startPeriod=2010#sdmx-csv",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: Eurostat",
   "description": "Annual unemployment rate from the EU Labour Force Survey, total, age 15-74, percentage of the labour force.",
   "definition": {
    "measure": "Unemployment rate (ILO definition)",
    "unit": "% of labour force",
    "age": "15-74",
    "sex": "total",
    "method": "EU Labour Force Survey (harmonised)",
    "adjustment": "none (annual average)",
    "frequency": "annual",
    "coverage": "EU and EFTA countries, candidates"
   }
  },
  "unemployment_oecd": {
   "title": "Unemployment rate, OECD (infra-annual labour statistics)",
   "sdmx": {
    "provider": "OECD",
    "flow": "OECD.SDD.TPS,DSD_LFS@DF_IALFS_UNE_M,1.0",
    "key": "NLD+DEU+FRA+GRC+ESP+ITA.UNE_LF_M.PT_LF_SUB._Z.N._T.Y_GE15._Z.A",
    "start": "2010"
   },
   "source": "https://sdmx.oecd.org/public/rest/data/OECD.SDD.TPS,DSD_LFS@DF_IALFS_UNE_M,1.0/NLD+DEU+FRA+GRC+ESP+ITA.UNE_LF_M.PT_LF_SUB._Z.N._T.Y_GE15._Z.A?startPeriod=2010#sdmx-csv",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: OECD",
   "description": "Harmonised unemployment rate of the OECD, annual, total, age 15 and over.",
   "definition": {
    "measure": "Harmonised unemployment rate (ILO definition)",
    "unit": "% of labour force",
    "age": "15 and over",
    "sex": "total",
    "method": "National labour force surveys, harmonised by the OECD",
    "adjustment": "as published (annual)",
    "frequency": "annual",
    "coverage": "OECD members and partners"
   }
  },
  "unemployment_ilo": {
   "title": "Unemployment rate, ILO modelled estimates",
   "sdmx": {
    "provider": "ILO",
    "flow": "DF_UNE_2EAP_SEX_AGE_RT",
    "key": "NLD+DEU+FRA+GRC+ESP+ITA.A..SEX_T.AGE_YTHADULT_YGE15",
    "start": "2010"
   },
   "source": "https://sdmx.ilo.org/rest/data/ILO,DF_UNE_2EAP_SEX_AGE_RT,1.0/NLD+DEU+FRA+GRC+ESP+ITA.A..SEX_T.AGE_YTHADULT_YGE15?startPeriod=2010#sdmx-csv",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: ILOSTAT",
   "description": "ILO modelled estimates of the unemployment rate, total, age 15 and over.",
   "definition": {
    "measure": "Unemployment rate (ILO definition)",
    "unit": "% of labour force",
    "age": "15 and over",
    "sex": "total",
    "method": "ILO modelled estimates (imputed where surveys are missing)",
    "adjustment": "none (annual)",
    "frequency": "annual",
    "coverage": "all countries"
   }
  },
  "unemployment_cbs": {
   "title": "Unemployment rate, CBS (80590ned), the Netherlands",
   "cbs": {
    "table": "80590ned",
    "filter": {
     "Geslacht": [
      "T001038"
     ],
     "Leeftijd": [
      "52052"
     ],
     "Perioden": [
      "2010JJ00",
      "2011JJ00",
      "2012JJ00",
      "2013JJ00",
      "2014JJ00",
      "2015JJ00",
      "2016JJ00",
      "2017JJ00",
      "2018JJ00",
      "2019JJ00",
      "2020JJ00",
      "2021JJ00",
      "2022JJ00",
      "2023JJ00",
      "2024JJ00",
      "2025JJ00"
     ]
    },
    "measures": [
     "M001906_2"
    ]
   },
   "source": "https://datasets.cbs.nl/odata/v1/CBS/80590ned/Observations?$filter=Geslacht%20eq%20'T001038'%20and%20Leeftijd%20eq%20'52052'%20and%20(Perioden%20eq%20'2010JJ00'%20or%20Perioden%20eq%20'2011JJ00'%20or%20Perioden%20eq%20'2012JJ00'%20or%20Perioden%20eq%20'2013JJ00'%20or%20Perioden%20eq%20'2014JJ00'%20or%20Perioden%20eq%20'2015JJ00'%20or%20Perioden%20eq%20'2016JJ00'%20or%20Perioden%20eq%20'2017JJ00'%20or%20Perioden%20eq%20'2018JJ00'%20or%20Perioden%20eq%20'2019JJ00'%20or%20Perioden%20eq%20'2020JJ00'%20or%20Perioden%20eq%20'2021JJ00'%20or%20Perioden%20eq%20'2022JJ00'%20or%20Perioden%20eq%20'2023JJ00'%20or%20Perioden%20eq%20'2024JJ00'%20or%20Perioden%20eq%20'2025JJ00')%20and%20Measure%20eq%20'M001906_2'#cbs-odata",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: CBS",
   "description": "Werkloosheidspercentage from CBS's Labour Force Survey (EBB), not seasonally adjusted, yearly figures, age 15 to 75, both sexes.",
   "definition": {
    "measure": "Unemployment rate (ILO definition)",
    "unit": "% of labour force",
    "age": "15-74",
    "sex": "total",
    "method": "Dutch Labour Force Survey (EBB) by CBS",
    "adjustment": "none (annual average)",
    "frequency": "annual",
    "coverage": "the Netherlands"
   }
  },
  "labels": {
   "title": "Chart titles",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (chart titles)",
   "embedded": {
    "columns": [
     "name",
     "title"
    ],
    "rows": [
     [
      "u_eurostat",
      "Unemployment rate, Eurostat, age 15-74 [%]"
     ],
     [
      "u_oecd",
      "Unemployment rate, OECD, age 15+ [%]"
     ],
     [
      "u_ilo",
      "Unemployment rate, ILO modelled, age 15+ [%]"
     ],
     [
      "u_cbs",
      "Unemployment rate, CBS, age 15-74 [%]"
     ]
    ]
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "Out of 100 adults in a village.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "hidden",
      0
     ],
     [
      "small",
      0
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "village": {
   "title": "A village",
   "description": "100 adults, made up.",
   "embedded": {
    "columns": [
     "who",
     "people"
    ],
    "rows": [
     [
      "At work",
      63
     ],
     [
      "Without work, looking and available",
      3
     ],
     [
      "Wants to work, but does not look",
      4
     ],
     [
      "Does not want or cannot work",
      30
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  }
 },
 "catalogues": {
  "eurostat": {
   "title": "Eurostat dataflows",
   "sdmx": {
    "provider": "ESTAT"
   },
   "url": "https://ec.europa.eu/eurostat/api/dissemination/sdmx/2.1/dataflow/ESTAT/all/latest"
  },
  "oecd": {
   "title": "OECD dataflows",
   "sdmx": {
    "provider": "OECD"
   },
   "url": "https://sdmx.oecd.org/public/rest/dataflow/all"
  },
  "ilo": {
   "title": "ILOSTAT dataflows",
   "sdmx": {
    "provider": "ILO"
   },
   "url": "https://sdmx.ilo.org/rest/dataflow/ILO/all/latest"
  }
 },
 "mappings": {
  "series": {
   "unemployment_eurostat": {
    "concept": "unemployment_rate"
   },
   "unemployment_oecd": {
    "concept": "unemployment_rate"
   },
   "unemployment_ilo": {
    "concept": "unemployment_rate"
   },
   "unemployment_cbs": {
    "concept": "unemployment_rate"
   }
  },
  "relations": [
   {
    "a": "unemployment_eurostat",
    "b": "unemployment_oecd",
    "proposed": "Approximate",
    "differs": [],
    "reason": "same definition; differs in age (15-74 / 15 and over), method (EU Labour Force Survey (harmonised) / National labour force surveys, harmonised by the OECD), adjustment (none (annual average) / as published (annual))",
    "relation": "Exact",
    "confirmed_by": "Bart (owner), on the assistant’s proposal",
    "confirmed_at": "2026-12-19",
    "note": "For EU members the OECD harmonised rate is taken from the EU Labour Force Survey, the same figures Eurostat publishes. The age label differs (15 and over against 15-74), but the survey covers 15-74 and unemployment above 74 is nil."
   },
   {
    "a": "unemployment_eurostat",
    "b": "unemployment_ilo",
    "proposed": "Approximate",
    "differs": [
     "method"
    ],
    "reason": "same definition; differs in age (15-74 / 15 and over), method (EU Labour Force Survey (harmonised) / ILO modelled estimates (imputed where surveys are missing)), adjustment (none (annual average) / none (annual))",
    "relation": "Approximate",
    "confirmed_by": "Bart (owner), on the assistant’s proposal",
    "confirmed_at": "2026-12-19",
    "note": "ILO’s modelled estimates start from the same surveys for EU countries but are modelled and imputed, so they can differ by a few tenths."
   },
   {
    "a": "unemployment_oecd",
    "b": "unemployment_ilo",
    "proposed": "Approximate",
    "differs": [
     "method"
    ],
    "reason": "same definition; differs in method (National labour force surveys, harmonised by the OECD / ILO modelled estimates (imputed where surveys are missing)), adjustment (as published (annual) / none (annual))",
    "relation": "Approximate",
    "confirmed_by": "Bart (owner), on the assistant’s proposal",
    "confirmed_at": "2026-12-19",
    "note": "Survey figures against ILO’s modelled estimates."
   },
   {
    "a": "unemployment_cbs",
    "b": "unemployment_eurostat",
    "proposed": "Approximate",
    "differs": [],
    "reason": "same definition; differs in method (Dutch Labour Force Survey (EBB) by CBS / EU Labour Force Survey (harmonised))",
    "relation": "Exact",
    "confirmed_by": "Bart (owner), on the assistant’s proposal",
    "confirmed_at": "2026-12-19",
    "note": "Eurostat’s figure for the Netherlands comes from CBS’s Labour Force Survey (EBB), with the same ILO definition and ages 15-74. A later revision by either can make them differ slightly for a while."
   },
   {
    "a": "unemployment_cbs",
    "b": "unemployment_oecd",
    "proposed": "Approximate",
    "differs": [],
    "reason": "same definition; differs in age (15-74 / 15 and over), method (Dutch Labour Force Survey (EBB) by CBS / National labour force surveys, harmonised by the OECD), adjustment (none (annual average) / as published (annual))",
    "relation": "Exact",
    "confirmed_by": "Bart (owner), on the assistant’s proposal",
    "confirmed_at": "2026-12-19",
    "note": "Follows from the two above: the OECD takes the EU Labour Force Survey figure for the Netherlands, which is CBS’s."
   },
   {
    "a": "unemployment_cbs",
    "b": "unemployment_ilo",
    "proposed": "Approximate",
    "differs": [
     "method"
    ],
    "reason": "same definition; differs in age (15-74 / 15 and over), method (Dutch Labour Force Survey (EBB) by CBS / ILO modelled estimates (imputed where surveys are missing)), adjustment (none (annual average) / none (annual))",
    "relation": "Approximate",
    "confirmed_by": "Bart (owner), on the assistant’s proposal",
    "confirmed_at": "2026-12-19",
    "note": "Survey figures against ILO’s modelled estimates."
   }
  ]
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "unemployment-compare",
  "title": "Unemployment in six countries from three institutes",
  "steps": [
   {
    "id": "village",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "A village of 100 adults",
    "params": {
     "data": "village"
    }
   },
   {
    "id": "nr",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Short names",
    "inputs": {
     "data": "village.data"
    },
    "params": {
     "name": "group",
     "expr": "'At work' if people == 63 else ('Looking' if people == 3 else ('Would like' if people == 4 else 'Not'))"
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
    "id": "count_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The village counted your way",
    "inputs": {
     "data": "choice_row.data"
    },
    "params": {
     "name": "looking",
     "expr": "3 + hidden * 4 / 100 + small * 0.08"
    }
   },
   {
    "id": "count_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The village counted your way",
    "inputs": {
     "data": "count_1.data"
    },
    "params": {
     "name": "working",
     "expr": "63 - small * 0.08"
    }
   },
   {
    "id": "count_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The village counted your way",
    "inputs": {
     "data": "count_2.data"
    },
    "params": {
     "name": "rate",
     "expr": "100 * looking / (looking + working)"
    }
   },
   {
    "id": "count",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The village counted your way",
    "inputs": {
     "data": "count_3.data"
    },
    "params": {
     "name": "outside",
     "expr": "4 * (1 - hidden / 100) + 30"
    }
   },
   {
    "id": "eurostat",
    "module": "io.sdmx_source",
    "version": "1.0.0",
    "params": {
     "data": "unemployment_eurostat",
     "value": "u_eurostat"
    }
   },
   {
    "id": "oecd",
    "module": "io.sdmx_source",
    "version": "1.0.0",
    "params": {
     "data": "unemployment_oecd",
     "value": "u_oecd"
    }
   },
   {
    "id": "ilo",
    "module": "io.sdmx_source",
    "version": "1.0.0",
    "params": {
     "data": "unemployment_ilo",
     "value": "u_ilo"
    }
   },
   {
    "id": "eu_oecd",
    "module": "data.join",
    "version": "1.0.0",
    "inputs": {
     "left": "eurostat.data",
     "right": "oecd.data"
    },
    "params": {
     "how": "full",
     "on": [
      "ref_area",
      "year"
     ],
     "suffix": "_oecd"
    }
   },
   {
    "id": "all",
    "module": "data.join",
    "version": "1.0.0",
    "inputs": {
     "left": "eu_oecd.data",
     "right": "ilo.data"
    },
    "params": {
     "how": "full",
     "on": [
      "ref_area",
      "year"
     ],
     "suffix": "_ilo"
    }
   },
   {
    "id": "cbs",
    "module": "io.csv_source",
    "version": "1.0.1",
    "params": {
     "data": "unemployment_cbs",
     "columns": [
      "Perioden",
      "Value"
     ]
    }
   },
   {
    "id": "cbs_year",
    "module": "data.compute",
    "version": "1.0.0",
    "inputs": {
     "data": "cbs.data"
    },
    "params": {
     "name": "year",
     "expr": "number(substr(Perioden, 1, 4))"
    }
   },
   {
    "id": "cbs_rate",
    "module": "data.compute",
    "version": "1.0.0",
    "inputs": {
     "data": "cbs_year.data"
    },
    "params": {
     "name": "u_cbs",
     "expr": "Value"
    }
   },
   {
    "id": "cbs_area",
    "module": "data.compute",
    "version": "1.0.0",
    "inputs": {
     "data": "cbs_rate.data"
    },
    "params": {
     "name": "ref_area",
     "expr": "\"NLD\"",
     "type": "text"
    }
   },
   {
    "id": "cbs_cols",
    "module": "data.filter",
    "version": "1.0.1",
    "inputs": {
     "data": "cbs_area.data"
    },
    "params": {
     "columns": [
      "ref_area",
      "year",
      "u_cbs"
     ]
    }
   },
   {
    "id": "all_cbs",
    "module": "data.join",
    "version": "1.0.0",
    "inputs": {
     "left": "all.data",
     "right": "cbs_cols.data"
    },
    "params": {
     "how": "left",
     "on": [
      "ref_area",
      "year"
     ],
     "suffix": "_cbs"
    }
   },
   {
    "id": "nl",
    "module": "data.filter",
    "version": "1.0.1",
    "inputs": {
     "data": "all_cbs.data"
    },
    "params": {
     "where": [
      {
       "column": "ref_area",
       "op": "==",
       "value": "NLD"
      }
     ],
     "columns": [
      "year",
      "u_eurostat",
      "u_oecd",
      "u_ilo",
      "u_cbs"
     ]
    }
   },
   {
    "id": "titles",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "labels"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "inputs": {
     "data": "nl.data",
     "labels": "titles.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "u_eurostat",
      "u_oecd",
      "u_ilo",
      "u_cbs"
     ],
     "title": "Netherlands: unemployment rate by source"
    }
   },
   {
    "id": "c_village",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "People",
    "inputs": {
     "data": "nr.data"
    },
    "params": {
     "x": "group",
     "primary": [
      "people"
     ],
     "type": "column",
     "names": [
      {
       "column": "people",
       "name": "People"
      }
     ],
     "colours": [
      {
       "name": "people",
       "colour": "teal"
      }
     ],
     "chart_size": "medium",
     "title": "100 adults in a village"
    }
   },
   {
    "id": "c_nl",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "The Netherlands",
    "inputs": {
     "data": "nl.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "u_eurostat",
      "u_oecd",
      "u_ilo",
      "u_cbs"
     ],
     "type": "lines",
     "names": [
      {
       "column": "u_eurostat",
       "name": "Eurostat, 15 to 74"
      },
      {
       "column": "u_oecd",
       "name": "OECD, 15 and over"
      },
      {
       "column": "u_ilo",
       "name": "ILO, estimate"
      },
      {
       "column": "u_cbs",
       "name": "CBS, 15 to 74"
      }
     ],
     "colours": [
      {
       "name": "u_eurostat",
       "colour": "blue"
      },
      {
       "name": "u_oecd",
       "colour": "orange"
      },
      {
       "name": "u_ilo",
       "colour": "green"
      },
      {
       "name": "u_cbs",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "Unemployment in the Netherlands, % of the labour force"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Three open SDMX sources (CC BY 4.0) in one model, to test combining them despite differences in definition (owner, 2026-12-17). Built overnight without access to the three hosts: the dataflow keys follow the published dimension order but were not run against the live APIs yet. If a source answers 404 or 400, open it on the Data page and check its key (ADR-0032). CBS 80590ned and the concept mappings added 2026-12-18 (A10b); the relations are proposals until a person confirms them."
 },
 "description": "The unemployment rate of the Netherlands according to Eurostat, the OECD, the ILO and Statistics Netherlands. Why do they differ, and who is right? This example was made with AI. It is for educational purposes only.",
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "hidden",
    "label": "People who want to work but do not look: count them as unemployed",
    "cell": {
     "data": "choices",
     "row": {
      "name": "hidden"
     },
     "column": "value"
    },
    "min": 0,
    "max": 100,
    "step": 5,
    "unit": "%",
    "note": "Start value 0, as in the official figure."
   },
   {
    "id": "small",
    "label": "People with a small job who want more hours: count them as well",
    "cell": {
     "data": "choices",
     "row": {
      "name": "small"
     },
     "column": "value"
    },
    "min": 0,
    "max": 50,
    "step": 5,
    "unit": "%",
    "note": "Start value 0. In this village 8 of the 63 workers would like more hours."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Four offices, one country, four figures\n\n*This example was made with AI. It is for educational purposes only.*\n\nHow many people are unemployed in the Netherlands? Ask four offices: Eurostat, the OECD, the ILO in Geneva and the Dutch office CBS. You get up to four answers for the same year. Nobody has made a mistake. They have each counted something slightly different.\n\n**What you learn here:** that every figure rests on a definition, and how you find out which one."
   },
   {
    "type": "chart",
    "step": "c_nl"
   },
   {
    "type": "text",
    "text": "Four lines that go up and down together: a crisis around 2013, a dip before corona. They tell the same story, but at a slightly different height."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nNearly all offices follow the same rule, of the International Labour Organization (**ILO**). You are unemployed if you\n\n1. have no paid work, not even one hour a week,\n2. have looked for it in the past four weeks, and\n3. can start within two weeks.\n\n**unemployment rate = unemployed ÷ (unemployed + people at work)**\n\nSo people who do not look are in neither. Still the figures differ: one office takes ages 15 to 74 and the other everybody over 15, one revises old years after a new survey and the other does not yet, and the ILO fills in gaps with a model.\n\nThis example fetches the figures live from the four offices and puts them next to each other per country and year."
   },
   {
    "type": "text",
    "text": "## Change the definition\n\nPredict first, then move the sliders.\n\n1. In the village 3 of the 100 adults are unemployed. Why is the rate not 3%?\n2. Count everybody who would like to work. How high does the rate become?\n3. A minister wants a low figure and the opposition a high one. Which definition does each choose? Who is lying?"
   },
   {
    "type": "sliders",
    "text": "**Unemployment in the village:** {{count.rate | decimals 1 | thousands}}%, with your choices **{{count.rate | choices | decimals 1 | thousands}}%**\n\n**Counted as unemployed:** {{count.looking | decimals 1 | thousands}}, with your choices **{{count.looking | choices | decimals 1 | thousands}}** of the 100\n\n**Outside the labour force:** {{count.outside | decimals 1 | thousands}}, with your choices **{{count.outside | choices | decimals 1 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_village"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nWithout a single person getting or losing a job, unemployment more than doubles. Only the definition has changed. That is why a comparison is fair only if everything was counted in the same way. Compare one office with itself, not one with another."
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
    "text": "## Work it out yourself\n\n1. **By hand:** 450 at work, 50 unemployed, 200 outside the labour force. What is the unemployment rate? *(50 ÷ 500 = 10%.)*\n2. **By hand:** 20 of those unemployed stop looking. What is the rate now? *(30 ÷ 480 = 6.3%.)*\n3. **Look it up:** find two news items with a different unemployment figure for the same month. Can you find the definitions?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe village is made up. The real figures come from surveys: a sample of households, so with a margin."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Eurostat (une_rt_a), OECD (Infra-annual labour statistics), ILO (modelled estimates) and Statistics Netherlands (80590ned), all CC BY 4.0.\n\n**The theory**\n\n- Eurostat, [Glossary: unemployment](https://ec.europa.eu/eurostat/statistics-explained/index.php/Glossary:Unemployment). The definition that nearly all countries use.\n\n**Going further**\n\n- Eurostat, [Labour market flow statistics in the EU](https://ec.europa.eu/eurostat/statistics-explained/index.php/Labour_market_flow_statistics_in_the_EU). Who moves from one group to another."
   }
  ],
  "questions": [
   {
    "question": "Which one is right?",
    "answer": "All four, for their own question. To compare countries in Europe, take Eurostat. For the whole world, the ILO. For the finest detail about the Netherlands, CBS."
   },
   {
    "question": "Why does an old figure sometimes change?",
    "answer": "In 2021 the survey was renewed throughout Europe, with other questions. Offices then calculate the old years again, so that you can compare. If one has done that and another has not yet, their lines drift apart."
   },
   {
    "question": "Is somebody with one hour of work really employed?",
    "answer": "By the rule, yes. That makes countries comparable. But it also shows that one figure is not enough: look at the number of hours and at who would like more."
   }
  ]
 }
}
