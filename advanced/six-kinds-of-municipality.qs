{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "six-kinds-of-municipality",
 "title": "Six kinds of Dutch municipality: which ones look alike?",
 "version": 1,
 "description": "It sorts all Dutch municipalities into six types on nine public figures from Statistics Netherlands (CBS), without using where they are, finds the lookalike of each one in another province, and checks everything with a second method. This example was made with AI. It is for educational purposes only.",
 "data": {
  "figures": {
   "title": "Regional key figures of the Netherlands 2023, CBS (70072ned)",
   "cbs": {
    "table": "70072ned",
    "filter": {
     "Perioden": [
      "2023JJ00"
     ]
    },
    "measures": [
     "M000352_3",
     "M8413",
     "M8414",
     "M8417",
     "M8418",
     "TOD253",
     "1014800",
     "TOD285",
     "TOD255",
     "1050010_5",
     "TOD350",
     "TOD430",
     "D000128_3",
     "TOD273",
     "TOD419"
    ]
   },
   "source": "https://datasets.cbs.nl/odata/v1/CBS/70072ned/Observations?$filter=Perioden%20eq%20'2023JJ00'%20and%20(Measure%20eq%20'M000352_3'%20or%20Measure%20eq%20'M8413'%20or%20Measure%20eq%20'M8414'%20or%20Measure%20eq%20'M8417'%20or%20Measure%20eq%20'M8418'%20or%20Measure%20eq%20'TOD253'%20or%20Measure%20eq%20'1014800'%20or%20Measure%20eq%20'TOD285'%20or%20Measure%20eq%20'TOD255'%20or%20Measure%20eq%20'1050010_5'%20or%20Measure%20eq%20'TOD350'%20or%20Measure%20eq%20'TOD430'%20or%20Measure%20eq%20'D000128_3'%20or%20Measure%20eq%20'TOD273'%20or%20Measure%20eq%20'TOD419')#cbs-odata",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: CBS",
   "description": "One row per region and topic, 2023. Key: RegioS + Measure. Units are in Unit. The country (NL01), provinces, COROP areas and municipalities are mixed; the model uses GM (municipalities) and NL01."
  },
  "provinces": {
   "title": "Province of each municipality 2023, CBS (70072ned)",
   "cbs": {
    "table": "70072ned",
    "filter": {
     "Perioden": [
      "2023JJ00"
     ]
    },
    "measures": [
     "TOD473"
    ]
   },
   "source": "https://datasets.cbs.nl/odata/v1/CBS/70072ned/Observations?$filter=Perioden%20eq%20'2023JJ00'%20and%20Measure%20eq%20'TOD473'#cbs-odata",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: CBS",
   "description": "One row per municipality: the name of the province, as text with trailing spaces."
  },
  "eurostat": {
   "title": "Share of people aged 65 and over on 1 January, Eurostat (demo_pjanind)",
   "sdmx": {
    "provider": "ESTAT",
    "flow": "demo_pjanind",
    "key": "A.PC_Y65_MAX.NL",
    "start": "2023",
    "end": "2023"
   },
   "source": "https://ec.europa.eu/eurostat/api/dissemination/sdmx/2.1/data/demo_pjanind/A.PC_Y65_MAX.NL?format=SDMX-CSV&startPeriod=2023&endPeriod=2023#sdmx-csv",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: Eurostat",
   "description": "One row: share of residents aged 65 or over in the Netherlands, 1 January 2023, in percent."
  },
  "my_municipalities": {
   "title": "Whose lookalike are you looking for?",
   "description": "One row per municipality. Fill in another name, exactly as Statistics Netherlands (CBS) writes it, for example 's-Gravenhage for The Hague, and run the model again.",
   "licence": "CC0 1.0",
   "attribution": "Quopt, made up for this example",
   "embedded": {
    "columns": [
     "nr",
     "municipality"
    ],
    "rows": [
     [
      1,
      "'s-Gravenhage"
     ],
     [
      2,
      "Heerlen"
     ]
    ]
   }
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "six-kinds-of-municipality",
  "title": "Six types, checked with a second method",
  "steps": [
   {
    "id": "read_figures",
    "module": "io.csv_source",
    "version": "1.0.1",
    "title": "CBS key figures per region",
    "params": {
     "data": "figures"
    }
   },
   {
    "id": "read_provinces",
    "module": "io.csv_source",
    "version": "1.0.1",
    "title": "Province of each municipality",
    "params": {
     "data": "provinces"
    }
   },
   {
    "id": "read_eurostat",
    "module": "io.sdmx_source",
    "version": "1.0.0",
    "title": "People aged 65 and over according to Eurostat",
    "params": {
     "data": "eurostat"
    }
   },
   {
    "id": "read_choice",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Chosen municipalities",
    "params": {
     "data": "my_municipalities"
    }
   },
   {
    "id": "wide",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "One column per topic",
    "inputs": {
     "data": "read_figures.data"
    },
    "params": {
     "rows": [
      "RegioS",
      "RegioS_title"
     ],
     "key": "Measure",
     "values": "Value",
     "fn": "first"
    }
   },
   {
    "id": "municipalities",
    "module": "data.sql",
    "version": "1.0.0",
    "title": "Municipalities with nine characteristics",
    "inputs": {
     "data": "wide.data",
     "data2": "read_provinces.data"
    },
    "params": {
     "query": "SELECT a.RegioS AS code, regexp_replace(a.RegioS_title, ' \\(gemeente\\)$', '') AS municipality, trim(b.Value) AS province, \"M000352_3\" AS residents,\n 100.0*\"M8413\"/\"M000352_3\" AS children, 100.0*\"M8414\"/\"M000352_3\" AS young, 100.0*(\"M8417\"+\"M8418\")/\"M000352_3\" AS older,\n \"TOD253\" AS living_alone, \"1014800\" AS owner_occupied, \"TOD285\" AS home_value, \"TOD255\" AS higher_education, \"1050010_5\" AS income, 1000.0*\"TOD350\"/\"M000352_3\" AS social_assistance,\n \"TOD430\" AS address_density, \"D000128_3\" AS births, \"TOD273\" AS growth, 1000.0*\"TOD419\"/\"M000352_3\" AS residual_waste\nFROM a JOIN b ON a.RegioS = b.RegioS WHERE a.RegioS LIKE 'GM%' AND \"M000352_3\" IS NOT NULL ORDER BY code"
    }
   },
   {
    "id": "quality",
    "module": "data.validate",
    "version": "1.0.0",
    "title": "Empty or impossible values",
    "inputs": {
     "data": "municipalities.data"
    },
    "params": {
     "rules": [
      {
       "column": "code",
       "rule": "unique"
      },
      {
       "column": "province",
       "rule": "not_empty"
      },
      {
       "column": "children",
       "rule": "not_empty"
      },
      {
       "column": "young",
       "rule": "not_empty"
      },
      {
       "column": "older",
       "rule": "not_empty"
      },
      {
       "column": "living_alone",
       "rule": "not_empty"
      },
      {
       "column": "owner_occupied",
       "rule": "not_empty"
      },
      {
       "column": "home_value",
       "rule": "not_empty"
      },
      {
       "column": "higher_education",
       "rule": "not_empty"
      },
      {
       "column": "income",
       "rule": "not_empty"
      },
      {
       "column": "social_assistance",
       "rule": "not_empty"
      },
      {
       "column": "children",
       "rule": "range",
       "value": "0-100"
      },
      {
       "column": "young",
       "rule": "range",
       "value": "0-100"
      },
      {
       "column": "older",
       "rule": "range",
       "value": "0-100"
      },
      {
       "column": "living_alone",
       "rule": "range",
       "value": "0-100"
      },
      {
       "column": "owner_occupied",
       "rule": "range",
       "value": "0-100"
      },
      {
       "column": "higher_education",
       "rule": "range",
       "value": "0-100"
      }
     ]
    }
   },
   {
    "id": "how_many",
    "module": "ml.cluster",
    "version": "1.0.0",
    "title": "How many types fit?",
    "inputs": {
     "data": "municipalities.data"
    },
    "params": {
     "features": [
      "children",
      "young",
      "older",
      "living_alone",
      "owner_occupied",
      "home_value",
      "higher_education",
      "income",
      "social_assistance"
     ],
     "method": "kmeans",
     "k": 0,
     "seed": 1
    }
   },
   {
    "id": "c_how_many",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "How sharp are the borders?",
    "inputs": {
     "data": "how_many.choice"
    },
    "params": {
     "x": "k",
     "primary": [
      "silhouette"
     ],
     "type": "lines",
     "title": "Silhouette per number of types (higher = more clearly separated)"
    }
   },
   {
    "id": "types",
    "module": "ml.cluster",
    "version": "1.0.0",
    "title": "Method 1: six types with k-means",
    "inputs": {
     "data": "municipalities.data"
    },
    "params": {
     "features": [
      "children",
      "young",
      "older",
      "living_alone",
      "owner_occupied",
      "home_value",
      "higher_education",
      "income",
      "social_assistance"
     ],
     "method": "kmeans",
     "k": 6,
     "seed": 1
    }
   },
   {
    "id": "types_named",
    "module": "data.sql",
    "version": "1.0.0",
    "title": "Name the types with a fixed rule",
    "inputs": {
     "data": "types.data"
    },
    "params": {
     "query": "WITH g AS (SELECT cluster, avg(income) ink, avg(living_alone) living_alone, avg(higher_education) higher_education, avg(children) children, avg(social_assistance) bijst, avg(address_density) dicht FROM a WHERE cluster IS NOT NULL GROUP BY cluster),\n s1 AS (SELECT arg_max(cluster, ink) c FROM g),\n s2 AS (SELECT arg_max(cluster, living_alone) c FROM g WHERE cluster NOT IN (SELECT c FROM s1)),\n s3 AS (SELECT arg_max(cluster, higher_education) c FROM g WHERE cluster NOT IN (SELECT c FROM s1 UNION ALL SELECT c FROM s2)),\n s4 AS (SELECT arg_max(cluster, children) c FROM g WHERE cluster NOT IN (SELECT c FROM s1 UNION ALL SELECT c FROM s2 UNION ALL SELECT c FROM s3)),\n s5 AS (SELECT arg_max(cluster, bijst) c FROM g WHERE cluster NOT IN (SELECT c FROM s1 UNION ALL SELECT c FROM s2 UNION ALL SELECT c FROM s3 UNION ALL SELECT c FROM s4)),\n n AS (SELECT cluster, CASE WHEN cluster IN (SELECT c FROM s1) THEN 'Wealthy villa towns' WHEN cluster IN (SELECT c FROM s2) THEN 'Large and student cities' WHEN cluster IN (SELECT c FROM s3) THEN 'Highly educated, well-off'\n  WHEN cluster IN (SELECT c FROM s4) THEN 'Young families' WHEN cluster IN (SELECT c FROM s5) THEN 'More renting, more living alone' ELSE 'Older, mostly owners' END AS type, rank() OVER (ORDER BY dicht) AS number FROM g)\nSELECT a.*, n.type, n.number FROM a JOIN n USING (cluster) ORDER BY code"
    }
   },
   {
    "id": "map",
    "module": "viz.map",
    "version": "1.0.0",
    "title": "Map of the six types",
    "inputs": {
     "data": "types_named.data"
    },
    "params": {
     "region": "code",
     "value": "number",
     "level": "municipality",
     "year": "2025",
     "classes": "equal",
     "n_classes": 6,
     "title": "Type of municipality, 2023: from 1 (least built-up) to 6 (most built-up)",
     "chart_size": "full"
    }
   },
   {
    "id": "profile",
    "module": "data.sql",
    "version": "1.0.0",
    "title": "Profile per type",
    "inputs": {
     "data": "types_named.data"
    },
    "params": {
     "query": "SELECT type, any_value(number) AS number, count(*) AS municipalities, sum(residents) AS residents, 100.0*sum(residents)/sum(sum(residents)) OVER () AS share_of_residents,\n avg(children) AS children, avg(young) AS young, avg(older) AS older, avg(living_alone) AS living_alone, avg(owner_occupied) AS owner_occupied, avg(home_value) AS home_value, avg(higher_education) AS higher_education, avg(income) AS income, avg(social_assistance) AS social_assistance, avg(address_density) AS address_density, avg(births) AS births, avg(growth) AS growth, avg(residual_waste) AS residual_waste, arg_max(municipality, residents) AS largest FROM a GROUP BY type ORDER BY number"
    }
   },
   {
    "id": "profile_z",
    "module": "data.sql",
    "version": "1.0.0",
    "title": "Difference from the average",
    "inputs": {
     "data": "types_named.data"
    },
    "params": {
     "query": "SELECT type, round((avg(children) - (SELECT avg(children) FROM a)) / (SELECT stddev_pop(children) FROM a), 1) AS children, round((avg(young) - (SELECT avg(young) FROM a)) / (SELECT stddev_pop(young) FROM a), 1) AS young, round((avg(older) - (SELECT avg(older) FROM a)) / (SELECT stddev_pop(older) FROM a), 1) AS older, round((avg(living_alone) - (SELECT avg(living_alone) FROM a)) / (SELECT stddev_pop(living_alone) FROM a), 1) AS living_alone, round((avg(owner_occupied) - (SELECT avg(owner_occupied) FROM a)) / (SELECT stddev_pop(owner_occupied) FROM a), 1) AS owner_occupied, round((avg(home_value) - (SELECT avg(home_value) FROM a)) / (SELECT stddev_pop(home_value) FROM a), 1) AS home_value, round((avg(higher_education) - (SELECT avg(higher_education) FROM a)) / (SELECT stddev_pop(higher_education) FROM a), 1) AS higher_education, round((avg(income) - (SELECT avg(income) FROM a)) / (SELECT stddev_pop(income) FROM a), 1) AS income, round((avg(social_assistance) - (SELECT avg(social_assistance) FROM a)) / (SELECT stddev_pop(social_assistance) FROM a), 1) AS social_assistance FROM a GROUP BY type ORDER BY min(number)"
    }
   },
   {
    "id": "c_profile",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "How do the types differ?",
    "inputs": {
     "data": "profile_z.data"
    },
    "params": {
     "x": "type",
     "primary": [
      "children",
      "young",
      "older",
      "living_alone",
      "owner_occupied",
      "home_value",
      "higher_education",
      "income",
      "social_assistance"
     ],
     "type": "heatmap",
     "title": "Difference from the average municipality, in standard deviations",
     "names": [
      {
       "column": "children",
       "name": "Aged 0-14"
      },
      {
       "column": "young",
       "name": "Aged 15-24"
      },
      {
       "column": "older",
       "name": "Aged 65+"
      },
      {
       "column": "living_alone",
       "name": "Living alone"
      },
      {
       "column": "owner_occupied",
       "name": "Owner-occupied"
      },
      {
       "column": "home_value",
       "name": "Home value"
      },
      {
       "column": "higher_education",
       "name": "Higher education"
      },
      {
       "column": "income",
       "name": "Income"
      },
      {
       "column": "social_assistance",
       "name": "Social assistance"
      }
     ]
    }
   },
   {
    "id": "outcomes",
    "module": "data.sql",
    "version": "1.0.0",
    "title": "Four outcomes that were kept out",
    "inputs": {
     "data": "types_named.data"
    },
    "params": {
     "query": "SELECT code, type, province, 'Births' AS outcome, births AS value FROM a WHERE births IS NOT NULL UNION ALL SELECT code, type, province, 'Population growth' AS outcome, growth AS value FROM a WHERE growth IS NOT NULL UNION ALL SELECT code, type, province, 'Residual waste' AS outcome, residual_waste AS value FROM a WHERE residual_waste IS NOT NULL UNION ALL SELECT code, type, province, 'Address density' AS outcome, address_density AS value FROM a WHERE address_density IS NOT NULL"
    }
   },
   {
    "id": "explained",
    "module": "data.sql",
    "version": "1.0.0",
    "title": "Method 1: spread explained by type and by province",
    "inputs": {
     "data": "outcomes.data"
    },
    "params": {
     "query": "WITH t AS (SELECT outcome, type, province, value AS v FROM a),\n tot AS (SELECT outcome, count(*) n, var_pop(v)*count(*) sst FROM t GROUP BY 1),\n w AS (SELECT outcome, 'type' f, sum(ss) ssw, count(*) k FROM (SELECT outcome, type, var_pop(v)*count(*) ss FROM t GROUP BY 1,2) GROUP BY 1\n  UNION ALL SELECT outcome, 'province', sum(ss), count(*) FROM (SELECT outcome, province, var_pop(v)*count(*) ss FROM t GROUP BY 1,2) GROUP BY 1),\n r AS (SELECT outcome, f, n, 100*(1 - (ssw/(n-k))/(sst/(n-1))) AS pct FROM w JOIN tot USING (outcome))\nSELECT outcome, any_value(n) AS municipalities, max(CASE WHEN f='type' THEN pct END) AS type, max(CASE WHEN f='province' THEN pct END) AS province FROM r GROUP BY 1 ORDER BY type DESC"
    }
   },
   {
    "id": "c_explained",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Type or province?",
    "inputs": {
     "data": "explained.data"
    },
    "params": {
     "x": "outcome",
     "primary": [
      "type",
      "province"
     ],
     "type": "column",
     "title": "What percentage of the differences does the grouping explain? (adjusted for the number of groups)",
     "names": [
      {
       "column": "type",
       "name": "Six types"
      },
      {
       "column": "province",
       "name": "Twelve provinces"
      }
     ]
    }
   },
   {
    "id": "anova_births",
    "module": "stats.anova",
    "version": "1.0.0",
    "title": "Births per type, tested",
    "inputs": {
     "data": "types_named.data"
    },
    "params": {
     "value": "births",
     "factors": [
      "type"
     ],
     "posthoc": "tukey"
    }
   },
   {
    "id": "lookalikes",
    "module": "data.sql",
    "version": "1.0.0",
    "title": "Method 1: the five most similar municipalities",
    "inputs": {
     "data": "municipalities.data"
    },
    "params": {
     "query": "WITH z AS (SELECT code, municipality, province, (children-avg(children) OVER ())/stddev_pop(children) OVER () AS children, (young-avg(young) OVER ())/stddev_pop(young) OVER () AS young, (older-avg(older) OVER ())/stddev_pop(older) OVER () AS older, (living_alone-avg(living_alone) OVER ())/stddev_pop(living_alone) OVER () AS living_alone, (owner_occupied-avg(owner_occupied) OVER ())/stddev_pop(owner_occupied) OVER () AS owner_occupied, (home_value-avg(home_value) OVER ())/stddev_pop(home_value) OVER () AS home_value, (higher_education-avg(higher_education) OVER ())/stddev_pop(higher_education) OVER () AS higher_education, (income-avg(income) OVER ())/stddev_pop(income) OVER () AS income, (social_assistance-avg(social_assistance) OVER ())/stddev_pop(social_assistance) OVER () AS social_assistance FROM a WHERE children IS NOT NULL AND young IS NOT NULL AND older IS NOT NULL AND living_alone IS NOT NULL AND owner_occupied IS NOT NULL AND home_value IS NOT NULL AND higher_education IS NOT NULL AND income IS NOT NULL AND social_assistance IS NOT NULL),\n p AS (SELECT x.code, x.municipality, x.province, y.municipality AS lookalike, y.province AS lookalike_province, sqrt((x.children-y.children)^2+(x.young-y.young)^2+(x.older-y.older)^2+(x.living_alone-y.living_alone)^2+(x.owner_occupied-y.owner_occupied)^2+(x.home_value-y.home_value)^2+(x.higher_education-y.higher_education)^2+(x.income-y.income)^2+(x.social_assistance-y.social_assistance)^2) AS distance FROM z x JOIN z y ON x.province <> y.province)\nSELECT * FROM (SELECT *, row_number() OVER (PARTITION BY code ORDER BY distance, lookalike) AS place FROM p) WHERE place <= 5 ORDER BY code, place"
    }
   },
   {
    "id": "check_types",
    "module": "ml.cluster",
    "version": "1.0.0",
    "title": "Check: six types with hierarchical clustering",
    "inputs": {
     "data": "municipalities.data"
    },
    "params": {
     "features": [
      "children",
      "young",
      "older",
      "living_alone",
      "owner_occupied",
      "home_value",
      "higher_education",
      "income",
      "social_assistance"
     ],
     "method": "hierarchical",
     "k": 6
    }
   },
   {
    "id": "check_named",
    "module": "data.sql",
    "version": "1.0.0",
    "title": "Check: the same naming rule",
    "inputs": {
     "data": "check_types.data"
    },
    "params": {
     "query": "WITH g AS (SELECT cluster, avg(income) ink, avg(living_alone) living_alone, avg(higher_education) higher_education, avg(children) children, avg(social_assistance) bijst, avg(address_density) dicht FROM a WHERE cluster IS NOT NULL GROUP BY cluster),\n s1 AS (SELECT arg_max(cluster, ink) c FROM g),\n s2 AS (SELECT arg_max(cluster, living_alone) c FROM g WHERE cluster NOT IN (SELECT c FROM s1)),\n s3 AS (SELECT arg_max(cluster, higher_education) c FROM g WHERE cluster NOT IN (SELECT c FROM s1 UNION ALL SELECT c FROM s2)),\n s4 AS (SELECT arg_max(cluster, children) c FROM g WHERE cluster NOT IN (SELECT c FROM s1 UNION ALL SELECT c FROM s2 UNION ALL SELECT c FROM s3)),\n s5 AS (SELECT arg_max(cluster, bijst) c FROM g WHERE cluster NOT IN (SELECT c FROM s1 UNION ALL SELECT c FROM s2 UNION ALL SELECT c FROM s3 UNION ALL SELECT c FROM s4)),\n n AS (SELECT cluster, CASE WHEN cluster IN (SELECT c FROM s1) THEN 'Wealthy villa towns' WHEN cluster IN (SELECT c FROM s2) THEN 'Large and student cities' WHEN cluster IN (SELECT c FROM s3) THEN 'Highly educated, well-off'\n  WHEN cluster IN (SELECT c FROM s4) THEN 'Young families' WHEN cluster IN (SELECT c FROM s5) THEN 'More renting, more living alone' ELSE 'Older, mostly owners' END AS type, rank() OVER (ORDER BY dicht) AS number FROM g)\nSELECT a.*, n.type, n.number FROM a JOIN n USING (cluster) ORDER BY code"
    }
   },
   {
    "id": "side_by_side",
    "module": "data.sql",
    "version": "1.0.0",
    "title": "Both methods side by side",
    "inputs": {
     "data": "types_named.data",
     "data2": "check_named.data"
    },
    "params": {
     "query": "SELECT a.code, a.municipality, a.province, a.residents, a.type AS method1, b.type AS method2, CASE WHEN a.type=b.type THEN 1 ELSE 0 END AS same FROM a JOIN b USING (code) ORDER BY code"
    }
   },
   {
    "id": "crosstab",
    "module": "stats.crosstab",
    "version": "1.0.0",
    "title": "Cross table of the two methods",
    "inputs": {
     "data": "side_by_side.data"
    },
    "params": {
     "rows": "method1",
     "columns": "method2"
    }
   },
   {
    "id": "map_borderline",
    "module": "viz.map",
    "version": "1.0.0",
    "title": "Where do the methods disagree?",
    "inputs": {
     "data": "side_by_side.data"
    },
    "params": {
     "region": "code",
     "value": "same",
     "level": "municipality",
     "year": "2025",
     "classes": "equal",
     "n_classes": 2,
     "title": "1 = both methods give the same type, 0 = borderline case",
     "chart_size": "full"
    }
   },
   {
    "id": "check_explained",
    "module": "data.sql",
    "version": "1.0.0",
    "title": "Check: the same question on ranks",
    "inputs": {
     "data": "outcomes.data"
    },
    "params": {
     "query": "WITH t AS (SELECT outcome, type, province, CAST(rank() OVER (PARTITION BY outcome ORDER BY value) + (count(*) OVER (PARTITION BY outcome, value) - 1)/2.0 AS DOUBLE) AS v FROM a),\n tot AS (SELECT outcome, count(*) n, var_pop(v)*count(*) sst FROM t GROUP BY 1),\n w AS (SELECT outcome, 'type' f, sum(ss) ssw, count(*) k FROM (SELECT outcome, type, var_pop(v)*count(*) ss FROM t GROUP BY 1,2) GROUP BY 1\n  UNION ALL SELECT outcome, 'province', sum(ss), count(*) FROM (SELECT outcome, province, var_pop(v)*count(*) ss FROM t GROUP BY 1,2) GROUP BY 1),\n r AS (SELECT outcome, f, n, 100*(1 - (ssw/(n-k))/(sst/(n-1))) AS pct FROM w JOIN tot USING (outcome))\nSELECT outcome, any_value(n) AS municipalities, max(CASE WHEN f='type' THEN pct END) AS type, max(CASE WHEN f='province' THEN pct END) AS province FROM r GROUP BY 1 ORDER BY type DESC"
    }
   },
   {
    "id": "kw_births",
    "module": "stats.nonparametric",
    "version": "1.0.0",
    "title": "Check: Kruskal-Wallis on births",
    "inputs": {
     "data": "types_named.data"
    },
    "params": {
     "type": "kruskal_wallis",
     "value": "births",
     "group": "type"
    }
   },
   {
    "id": "check_lookalikes",
    "module": "data.sql",
    "version": "1.0.0",
    "title": "Check: lookalikes on ranks",
    "inputs": {
     "data": "municipalities.data"
    },
    "params": {
     "query": "WITH z AS (SELECT code, municipality, province, percent_rank() OVER (ORDER BY children) AS children, percent_rank() OVER (ORDER BY young) AS young, percent_rank() OVER (ORDER BY older) AS older, percent_rank() OVER (ORDER BY living_alone) AS living_alone, percent_rank() OVER (ORDER BY owner_occupied) AS owner_occupied, percent_rank() OVER (ORDER BY home_value) AS home_value, percent_rank() OVER (ORDER BY higher_education) AS higher_education, percent_rank() OVER (ORDER BY income) AS income, percent_rank() OVER (ORDER BY social_assistance) AS social_assistance FROM a WHERE children IS NOT NULL AND young IS NOT NULL AND older IS NOT NULL AND living_alone IS NOT NULL AND owner_occupied IS NOT NULL AND home_value IS NOT NULL AND higher_education IS NOT NULL AND income IS NOT NULL AND social_assistance IS NOT NULL),\n p AS (SELECT x.code, x.municipality, x.province, y.municipality AS lookalike, y.province AS lookalike_province, abs(x.children-y.children)+abs(x.young-y.young)+abs(x.older-y.older)+abs(x.living_alone-y.living_alone)+abs(x.owner_occupied-y.owner_occupied)+abs(x.home_value-y.home_value)+abs(x.higher_education-y.higher_education)+abs(x.income-y.income)+abs(x.social_assistance-y.social_assistance) AS distance FROM z x JOIN z y ON x.province <> y.province)\nSELECT * FROM (SELECT *, row_number() OVER (PARTITION BY code ORDER BY distance, lookalike) AS place FROM p) WHERE place <= 5 ORDER BY code, place"
    }
   },
   {
    "id": "lookalike_all",
    "module": "data.sql",
    "version": "1.0.0",
    "title": "Lookalike of every municipality",
    "inputs": {
     "data": "lookalikes.data",
     "data2": "check_lookalikes.data"
    },
    "params": {
     "query": "SELECT a.municipality, a.province, a.lookalike, a.lookalike_province, a.distance, b.lookalike AS check_lookalike, CASE WHEN EXISTS (SELECT 1 FROM b c WHERE c.code=a.code AND c.lookalike=a.lookalike) THEN 1 ELSE 0 END AS in_top5_check\n FROM a JOIN b ON a.code=b.code AND b.place=1 WHERE a.place=1 ORDER BY a.municipality"
    }
   },
   {
    "id": "chosen",
    "module": "data.sql",
    "version": "1.0.0",
    "title": "Lookalike of the chosen municipalities",
    "inputs": {
     "data": "read_choice.data",
     "data2": "lookalike_all.data",
     "data3": "side_by_side.data"
    },
    "params": {
     "query": "SELECT a.nr, a.municipality, coalesce(b.lookalike, 'not found: check the name') AS lookalike, b.lookalike_province, c.method1 AS type, b.check_lookalike, CASE WHEN b.in_top5_check=1 THEN 'confirmed' ELSE 'not confirmed' END AS verdict FROM a LEFT JOIN b ON a.municipality=b.municipality LEFT JOIN c ON a.municipality=c.municipality ORDER BY nr"
    }
   },
   {
    "id": "verdict",
    "module": "data.sql",
    "version": "1.0.0",
    "title": "Verdict per pattern",
    "inputs": {
     "data": "side_by_side.data",
     "data2": "explained.data",
     "data3": "check_explained.data",
     "data4": "lookalike_all.data"
    },
    "params": {
     "query": "WITH t AS (SELECT m.method1 AS type, (SELECT count(*) FROM a WHERE method1=m.method1) n1, (SELECT count(*) FROM a WHERE method2=m.method1) n2, (SELECT count(*) FROM a WHERE method1=m.method1 AND method2=m.method1) nb FROM (SELECT DISTINCT method1 FROM a) m)\nSELECT 'type: '||type AS pattern, n1::DOUBLE AS method1, n2::DOUBLE AS method2, 100.0*nb/(n1+n2-nb) AS overlap_pct, CASE WHEN 1.0*nb/(n1+n2-nb)>=0.75 THEN 'confirmed' WHEN 1.0*nb/(n1+n2-nb)>=0.5 THEN 'partly' ELSE 'not confirmed' END AS verdict FROM t\nUNION ALL SELECT 'type minus province: '||b.outcome, b.type-b.province, c.type-c.province, NULL, CASE WHEN sign(b.type-b.province)<>sign(c.type-c.province) THEN 'not confirmed' WHEN least(abs(b.type-b.province),abs(c.type-c.province))>=5 THEN 'confirmed' ELSE 'partly' END FROM b JOIN c USING (outcome)\nUNION ALL SELECT 'lookalikes', count(*)::DOUBLE, sum(in_top5_check)::DOUBLE, 100.0*avg(in_top5_check), CASE WHEN avg(in_top5_check)>=0.75 THEN 'confirmed' WHEN avg(in_top5_check)>=0.5 THEN 'partly' ELSE 'not confirmed' END FROM d"
    }
   },
   {
    "id": "totals",
    "module": "data.sql",
    "version": "1.0.0",
    "title": "Totals against CBS and Eurostat",
    "inputs": {
     "data": "read_figures.data",
     "data2": "read_eurostat.data",
     "data3": "side_by_side.data",
     "data4": "explained.data"
    },
    "params": {
     "query": "SELECT count(DISTINCT CASE WHEN RegioS LIKE 'GM%' AND Measure='M000352_3' AND Value IS NOT NULL THEN RegioS END) AS municipalities, (SELECT count(*) FROM c) AS classified,\n (SELECT 100.0*avg(same) FROM c) AS same_pct, (SELECT sum(1-same) FROM c) AS borderline,\n sum(CASE WHEN RegioS LIKE 'GM%' AND Measure='M000352_3' THEN Value END) AS sum_municipalities, sum(CASE WHEN RegioS='NL01' AND Measure='M000352_3' THEN Value END) AS netherlands,\n 100.0*sum(CASE WHEN RegioS LIKE 'GM%' AND Measure IN ('M8417','M8418') THEN Value END)/sum(CASE WHEN RegioS LIKE 'GM%' AND Measure='M000352_3' THEN Value END) AS older_cbs, (SELECT max(value) FROM b) AS older_eurostat, CAST(sum(CASE WHEN RegioS LIKE 'GM%' AND Measure='M000352_3' THEN Value END) - sum(CASE WHEN RegioS='NL01' AND Measure='M000352_3' THEN Value END) AS BIGINT) AS difference,\n count(DISTINCT CASE WHEN RegioS LIKE 'GM%' AND Measure='M000352_3' AND Value IS NOT NULL THEN RegioS END) - (SELECT count(*) FROM c) AS left_out, (SELECT count(*) FROM c) - (SELECT max(municipalities) FROM d WHERE outcome='Residual waste') AS without_waste FROM a"
    }
   }
  ]
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "story": [
   {
    "type": "text",
    "text": "# Six kinds of Dutch municipality\n\n*This example was made with AI. It is for educational purposes only.* The figures are real and public, from Statistics Netherlands (CBS) and Eurostat. The six types and their names are choices of this model, not an official classification.\n\nA computer was given nine figures about every municipality in the Netherlands for 2023, but not where the municipality is. It sorted them into six types. Look at the map: do municipalities of the same type still lie close together?\n\nA second, different method gives **{{totals.same_pct | municipalities = first | decimals 0 | unit %}}** of the municipalities the same type. The other {{totals.borderline | municipalities = first}} are borderline cases: one kind of place gradually turns into another, and there are no hard lines."
   },
   {
    "type": "chart",
    "step": "map"
   },
   {
    "type": "text",
    "text": "## The six types\n\nThe numbers on the map run from least to most built-up.\n\n| No. | Type | Municipalities | Share of all residents | Largest municipality |\n|---|---|---|---|---|\n| {{profile.number | type = Older, mostly owners}} | Older, mostly owners | {{profile.municipalities | type = Older, mostly owners | decimals 0}} | {{profile.share_of_residents | type = Older, mostly owners | decimals 1 | unit %}} | {{profile.largest | type = Older, mostly owners}} |\n| {{profile.number | type = Young families}} | Young families | {{profile.municipalities | type = Young families | decimals 0}} | {{profile.share_of_residents | type = Young families | decimals 1 | unit %}} | {{profile.largest | type = Young families}} |\n| {{profile.number | type = Wealthy villa towns}} | Wealthy villa towns | {{profile.municipalities | type = Wealthy villa towns | decimals 0}} | {{profile.share_of_residents | type = Wealthy villa towns | decimals 1 | unit %}} | {{profile.largest | type = Wealthy villa towns}} |\n| {{profile.number | type = Highly educated, well-off}} | Highly educated, well-off | {{profile.municipalities | type = Highly educated, well-off | decimals 0}} | {{profile.share_of_residents | type = Highly educated, well-off | decimals 1 | unit %}} | {{profile.largest | type = Highly educated, well-off}} |\n| {{profile.number | type = More renting, more living alone}} | More renting, more living alone | {{profile.municipalities | type = More renting, more living alone | decimals 0}} | {{profile.share_of_residents | type = More renting, more living alone | decimals 1 | unit %}} | {{profile.largest | type = More renting, more living alone}} |\n| {{profile.number | type = Large and student cities}} | Large and student cities | {{profile.municipalities | type = Large and student cities | decimals 0}} | {{profile.share_of_residents | type = Large and student cities | decimals 1 | unit %}} | {{profile.largest | type = Large and student cities}} |\n\nThe names follow from a fixed rule. For example, the type with the highest income is called Wealthy villa towns."
   },
   {
    "type": "chart",
    "step": "c_profile"
   },
   {
    "type": "text",
    "text": "## The lookalike of a municipality\n\nWhich municipality in another province looks most like this one?\n\n- **{{chosen.municipality | nr = 1}}** looks most like **{{chosen.lookalike | nr = 1}}** ({{chosen.lookalike_province | nr = 1}}). Check: {{chosen.verdict | nr = 1}}.\n- **{{chosen.municipality | nr = 2}}** looks most like **{{chosen.lookalike | nr = 2}}** ({{chosen.lookalike_province | nr = 2}}). Check: {{chosen.verdict | nr = 2}}.\n\nUnder *Data*, open the table \"Whose lookalike are you looking for?\", fill in another municipality and run the model again. The step *Lookalike of every municipality* has them all. The CBS calls The Hague 's-Gravenhage."
   },
   {
    "type": "text",
    "text": "## What says more: the type or the province?\n\nThese four figures were kept out of the sorting. The bars show which part of the differences between municipalities goes together with the type, and which part with the province. Going together does not mean that one causes the other."
   },
   {
    "type": "chart",
    "step": "c_explained"
   },
   {
    "type": "text",
    "text": "## Checked with a second method\n\nEverything was done again with a different method. The limits for the verdict were set beforehand.\n\n| Type | k-means | Hierarchical (Ward) | Overlap | Verdict |\n|---|---|---|---|---|\n| Older, mostly owners | {{verdict.method1 | pattern = type: Older, mostly owners | decimals 0}} | {{verdict.method2 | pattern = type: Older, mostly owners | decimals 0}} | {{verdict.overlap_pct | pattern = type: Older, mostly owners | decimals 0 | unit %}} | {{verdict.verdict | pattern = type: Older, mostly owners}} |\n| Young families | {{verdict.method1 | pattern = type: Young families | decimals 0}} | {{verdict.method2 | pattern = type: Young families | decimals 0}} | {{verdict.overlap_pct | pattern = type: Young families | decimals 0 | unit %}} | {{verdict.verdict | pattern = type: Young families}} |\n| Wealthy villa towns | {{verdict.method1 | pattern = type: Wealthy villa towns | decimals 0}} | {{verdict.method2 | pattern = type: Wealthy villa towns | decimals 0}} | {{verdict.overlap_pct | pattern = type: Wealthy villa towns | decimals 0 | unit %}} | {{verdict.verdict | pattern = type: Wealthy villa towns}} |\n| Highly educated, well-off | {{verdict.method1 | pattern = type: Highly educated, well-off | decimals 0}} | {{verdict.method2 | pattern = type: Highly educated, well-off | decimals 0}} | {{verdict.overlap_pct | pattern = type: Highly educated, well-off | decimals 0 | unit %}} | {{verdict.verdict | pattern = type: Highly educated, well-off}} |\n| More renting, more living alone | {{verdict.method1 | pattern = type: More renting, more living alone | decimals 0}} | {{verdict.method2 | pattern = type: More renting, more living alone | decimals 0}} | {{verdict.overlap_pct | pattern = type: More renting, more living alone | decimals 0 | unit %}} | {{verdict.verdict | pattern = type: More renting, more living alone}} |\n| Large and student cities | {{verdict.method1 | pattern = type: Large and student cities | decimals 0}} | {{verdict.method2 | pattern = type: Large and student cities | decimals 0}} | {{verdict.overlap_pct | pattern = type: Large and student cities | decimals 0 | unit %}} | {{verdict.verdict | pattern = type: Large and student cities}} |\n\n| Type minus province, in percentage points | On the values | On ranks | Verdict |\n|---|---|---|---|\n| Births | {{verdict.method1 | pattern = type minus province: Births | decimals 0 | sign}} | {{verdict.method2 | pattern = type minus province: Births | decimals 0 | sign}} | {{verdict.verdict | pattern = type minus province: Births}} |\n| Population growth | {{verdict.method1 | pattern = type minus province: Population growth | decimals 0 | sign}} | {{verdict.method2 | pattern = type minus province: Population growth | decimals 0 | sign}} | {{verdict.verdict | pattern = type minus province: Population growth}} |\n| Residual waste per resident | {{verdict.method1 | pattern = type minus province: Residual waste | decimals 0 | sign}} | {{verdict.method2 | pattern = type minus province: Residual waste | decimals 0 | sign}} | {{verdict.verdict | pattern = type minus province: Residual waste}} |\n| Address density | {{verdict.method1 | pattern = type minus province: Address density | decimals 0 | sign}} | {{verdict.method2 | pattern = type minus province: Address density | decimals 0 | sign}} | {{verdict.verdict | pattern = type minus province: Address density}} |\n\nA plus means that the type says more, a minus that the province says more.\n\nOf all lookalikes, {{verdict.overlap_pct | pattern = lookalikes | decimals 0 | unit %}} are also in the top five of the second method: {{verdict.verdict | pattern = lookalikes}}."
   },
   {
    "type": "chart",
    "step": "map_borderline"
   },
   {
    "type": "text",
    "text": "The totals were checked too. The difference between the sum of all municipalities and the national population of the CBS is {{totals.difference | municipalities = first}}. The share of people aged 65 and over is {{totals.older_cbs | municipalities = first | decimals 1 | unit %}} from the municipalities and {{totals.older_eurostat | municipalities = first | decimals 1 | unit %}} at Eurostat. Eurostat gets this figure from the CBS, so this checks our calculation and not the measurement.\n\n## What you cannot conclude from this\n\n- The borders are soft: {{totals.borderline | municipalities = first}} municipalities change type with the other method. The silhouette, which shows how clearly the groups are separated, is {{types.choice.silhouette | k = 6 | decimals 2}} with six types and {{how_many.choice.silhouette | k = 2 | decimals 2}} with two (on squared distances, so higher than with ordinary distances). Two types say less. Six is a choice.\n- This is about municipalities, not about people. Someone who lives in a wealthy villa town is not automatically rich.\n- {{totals.left_out | municipalities = first}} municipality lacks a characteristic and was not sorted. Residual waste is missing for {{totals.without_waste | municipalities = first}} of the sorted municipalities.\n- Every characteristic counts equally. Other characteristics give other types.\n\nSource: CBS, Regional key figures of the Netherlands (70072ned), and Eurostat (demo_pjanind). CC BY 4.0."
   },
   {
    "type": "chart",
    "step": "c_how_many"
   },
   {
    "type": "calculation"
   }
  ]
 },
 "field": "advanced"
}
