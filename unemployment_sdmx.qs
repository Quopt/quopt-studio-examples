{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "unemployment-three-sources",
 "title": "Unemployment: Eurostat, OECD, ILO and CBS compared",
 "version": 1,
 "assistant": {
  "notes": [
   "The four sources measure unemployment with different age bands and methods; always name the source and the relation between them (Exact, Convertible, Approximate, Incompatible, Unknown) when comparing values. A relation counts only when a person confirmed it."
  ]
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
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Three open SDMX sources (CC BY 4.0) in one model, to test combining them despite differences in definition (owner, 2026-12-17). Built overnight without access to the three hosts: the dataflow keys follow the published dimension order but were not run against the live APIs yet. If a source answers 404 or 400, open it on the Data page and check its key (ADR-0032). CBS 80590ned and the concept mappings added 2026-12-18 (A10b); the relations are proposals until a person confirms them."
 }
}
