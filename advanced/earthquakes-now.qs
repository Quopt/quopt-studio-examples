{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "earthquakes-now",
 "title": "Earthquakes right now",
 "version": 1,
 "field": "advanced",
 "description": "A dashboard that refreshes itself: the earthquakes of the last 7 days in the world, read again every 5 minutes. Made with AI, for educational purposes only.",
 "data": {
  "quakes": {
   "title": "Earthquakes of magnitude 2.5 and more, last 7 days",
   "source": "https://earthquake.usgs.gov/earthquakes/feed/v1.0/summary/2.5_week.csv",
   "read_only": true,
   "licence": "Public domain (US government)",
   "attribution": "Source: U.S. Geological Survey",
   "description": "One row per event, newest first. time: UTC. mag: magnitude. depth: km. The list is made again every minute. The list is complete from about magnitude 4.5; weaker earthquakes are mostly found in and around the United States."
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "earthquakes-now",
  "title": "Earthquakes right now",
  "steps": [
   {
    "id": "read_quakes",
    "module": "io.csv_source",
    "version": "1.0.1",
    "title": "Read the earthquakes of the last 7 days",
    "params": {
     "data": "quakes"
    }
   },
   {
    "id": "quakes",
    "module": "data.sql",
    "version": "1.0.0",
    "title": "Earthquakes only, with their time",
    "inputs": {
     "data": "read_quakes.data"
    },
    "params": {
     "query": "SELECT replace(substr(CAST(\"time\" AS VARCHAR),1,19),'T',' ') AS moment, mag AS magnitude, depth AS depth_km, latitude, longitude, place, nst AS stations, dmin*111.2 AS nearest_station_km, \"horizontalError\" AS location_error_km, net AS network, status FROM a WHERE \"type\"='earthquake' AND mag>=2.5"
    }
   },
   {
    "id": "now",
    "module": "data.sql",
    "version": "1.0.0",
    "title": "The figures of now",
    "inputs": {
     "data": "quakes.data"
    },
    "params": {
     "query": "WITH e AS (SELECT max(CAST(moment AS TIMESTAMP)) AS last FROM a), d AS (SELECT a.* FROM a, e WHERE CAST(moment AS TIMESTAMP)>last-INTERVAL 24 HOUR)\nSELECT 'now' AS row, (SELECT count(*) FROM d) AS last_day, (SELECT count(*) FROM a) AS last_week, (SELECT max(magnitude) FROM d) AS strongest,\n (SELECT place FROM d ORDER BY magnitude DESC, moment DESC LIMIT 1) AS strongest_place,\n (SELECT magnitude FROM a ORDER BY moment DESC LIMIT 1) AS newest, (SELECT place FROM a ORDER BY moment DESC LIMIT 1) AS newest_place, (SELECT strftime(last,'%-d %B, %H:%M') FROM e) AS newest_time"
    }
   },
   {
    "id": "per_day",
    "module": "data.sql",
    "version": "1.0.0",
    "title": "Earthquakes per day",
    "inputs": {
     "data": "quakes.data"
    },
    "params": {
     "query": "SELECT strftime(CAST(moment AS TIMESTAMP),'%Y-%m-%d') AS day, count(*) AS earthquakes, max(magnitude) AS strongest FROM a GROUP BY 1 ORDER BY 1"
    }
   },
   {
    "id": "c_day",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Chart: per day",
    "inputs": {
     "data": "per_day.data"
    },
    "params": {
     "x": "day",
     "primary": [
      "earthquakes"
     ],
     "type": "column",
     "title": "Earthquakes of magnitude 2.5 or more per day (UTC)",
     "names": [
      {
       "column": "day",
       "name": "Day"
      },
      {
       "column": "earthquakes",
       "name": "Earthquakes"
      }
     ],
     "chart_size": "medium"
    }
   },
   {
    "id": "dots",
    "module": "data.sql",
    "version": "1.0.0",
    "title": "Where they were",
    "inputs": {
     "data": "quakes.data"
    },
    "params": {
     "query": "SELECT place, latitude, longitude, magnitude,\n strftime(CAST(moment AS TIMESTAMP),'%-d %B %Y, %H:%M:%S')||' UTC'\n ||'\n'||CAST(round(abs(latitude),2) AS VARCHAR)||'° '||CASE WHEN latitude<0 THEN 'S' ELSE 'N' END||', '||CAST(round(abs(longitude),2) AS VARCHAR)||'° '||CASE WHEN longitude<0 THEN 'W' ELSE 'E' END\n ||coalesce('\n'||'Depth: '||CAST(round(depth_km,1) AS VARCHAR)||' km','')\n ||coalesce('\n'||'Location uncertain by '||CAST(round(location_error_km,1) AS VARCHAR)||' km','')\n ||CASE WHEN stations>0 THEN '\n'||'Measured with '||CAST(CAST(stations AS INTEGER) AS VARCHAR)||' stations' ELSE '' END\n ||CASE WHEN nearest_station_km>0 THEN '\n'||'Nearest station: '||CAST(CAST(round(nearest_station_km) AS INTEGER) AS VARCHAR)||' km away' ELSE '' END\n ||coalesce('\n'||'Reported by: '||CASE network WHEN 'us' THEN 'USGS National Earthquake Information Center' WHEN 'ak' THEN 'Alaska Earthquake Center' WHEN 'av' THEN 'Alaska Volcano Observatory' WHEN 'at' THEN 'National Tsunami Warning Center' WHEN 'ci' THEN 'Southern California Seismic Network' WHEN 'nc' THEN 'Northern California Seismic System' WHEN 'hv' THEN 'Hawaiian Volcano Observatory' WHEN 'mb' THEN 'Montana Bureau of Mines and Geology' WHEN 'nm' THEN 'New Madrid Seismic Network' WHEN 'nn' THEN 'Nevada Seismological Laboratory' WHEN 'pr' THEN 'Puerto Rico Seismic Network' WHEN 'pt' THEN 'Pacific Tsunami Warning Center' WHEN 'se' THEN 'Center for Earthquake Research and Information' WHEN 'uu' THEN 'University of Utah Seismograph Stations' WHEN 'uw' THEN 'Pacific Northwest Seismic Network' ELSE 'network '||network END,'')\n ||CASE status WHEN 'reviewed' THEN '\n'||'Checked by a person' WHEN 'automatic' THEN '\n'||'Calculated by a computer, not checked yet' ELSE '' END AS details\nFROM a ORDER BY magnitude DESC, moment DESC"
    }
   },
   {
    "id": "c_where",
    "module": "viz.map",
    "version": "1.0.0",
    "title": "Map: where and how strong",
    "inputs": {
     "data": "dots.data"
    },
    "params": {
     "region": "place",
     "value": "magnitude",
     "level": "country",
     "area": "world",
     "latitude": "latitude",
     "longitude": "longitude",
     "hint": "details",
     "sizes": "even",
     "title": "Where and how strong: a larger circle is a higher magnitude",
     "chart_size": "medium"
    }
   },
   {
    "id": "sizes",
    "module": "data.sql",
    "version": "1.0.0",
    "title": "Earthquakes per magnitude",
    "inputs": {
     "data": "quakes.data"
    },
    "params": {
     "query": "SELECT CAST(floor(magnitude*2)/2 AS DOUBLE) AS magnitude, count(*) AS earthquakes FROM a GROUP BY 1 ORDER BY 1"
    }
   },
   {
    "id": "c_size",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Chart: how strong",
    "inputs": {
     "data": "sizes.data"
    },
    "params": {
     "x": "magnitude",
     "primary": [
      "earthquakes"
     ],
     "type": "column",
     "title": "How strong: most earthquakes are weak",
     "names": [
      {
       "column": "magnitude",
       "name": "Magnitude, from"
      },
      {
       "column": "earthquakes",
       "name": "Earthquakes"
      }
     ],
     "chart_size": "medium"
    }
   },
   {
    "id": "depths",
    "module": "data.sql",
    "version": "1.0.0",
    "title": "Earthquakes per depth",
    "inputs": {
     "data": "quakes.data"
    },
    "params": {
     "query": "SELECT CASE WHEN depth_km<70 THEN '1. shallow, up to 70 km' WHEN depth_km<300 THEN '2. 70 to 300 km' ELSE '3. deeper than 300 km' END AS depth, count(*) AS earthquakes FROM a GROUP BY 1 ORDER BY 1"
    }
   },
   {
    "id": "c_depth",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Chart: how deep",
    "inputs": {
     "data": "depths.data"
    },
    "params": {
     "x": "depth",
     "primary": [
      "earthquakes"
     ],
     "type": "column",
     "title": "How deep they were",
     "names": [
      {
       "column": "depth",
       "name": "Depth"
      },
      {
       "column": "earthquakes",
       "name": "Earthquakes"
      }
     ],
     "chart_size": "medium"
    }
   }
  ]
 },
 "notebook": {
  "view": {
   "open": true,
   "calculate": true,
   "refresh": 5,
   "dashboard": true,
   "ask": true
  },
  "story": [
   {
    "type": "text",
    "text": "# Earthquakes right now\n\n*This example was made with AI. It is for educational purposes only: do not base decisions on it. For warnings, follow your own authorities.*\n\nThis page reads the list of the U.S. Geological Survey again every 5 minutes and calculates it in your browser. Choose **Dashboard** to see only the figures and charts, for example on a screen on the wall."
   },
   {
    "type": "text",
    "text": "### Last 24 hours\n\n**{{now.last_day | row = now}}** earthquakes of magnitude 2.5 or more"
   },
   {
    "type": "text",
    "text": "### Strongest in 24 hours\n\n**{{now.strongest | row = now | decimals 1}}** {{now.strongest_place | row = now}}"
   },
   {
    "type": "text",
    "text": "### Newest\n\n**{{now.newest | row = now | decimals 1}}** {{now.newest_place | row = now}}, {{now.newest_time | row = now}} UTC"
   },
   {
    "type": "chart",
    "step": "c_day"
   },
   {
    "type": "chart",
    "step": "c_where"
   },
   {
    "type": "chart",
    "step": "c_size"
   },
   {
    "type": "chart",
    "step": "c_depth"
   },
   {
    "type": "text",
    "text": "## What you see\n\nThe circles draw lines: the edges of the plates of the earth's crust. Most earthquakes happen there. Each circle is an earthquake, and a larger circle is a higher magnitude: the scale that Richter began. Point at a circle, or tap it, to see when it was, where exactly, how deep, and how many stations measured it. One step higher in magnitude means ten times as much movement of the ground, and about ten times fewer earthquakes, a rule found by Gutenberg and Richter.\n\nThe list is not equally complete everywhere. Weak earthquakes are found mostly in and around the United States, where the network is dense. So do not compare countries with it. The first and the last day of the chart are not whole days."
   },
   {
    "type": "text",
    "text": "## Make your own dashboard\n\nOpen **Full view**, go to the **Model** page and look at *For the reader*. There you choose after how many minutes a model refreshes, and whether it opens as a dashboard. Any story with charts can be one."
   },
   {
    "type": "questions"
   },
   {
    "type": "text",
    "text": "## Read more\n\n- US Geological Survey, [Earthquake feeds](https://earthquake.usgs.gov/earthquakes/feed/v1.0/csv.php): the data and how often they are made again.\n- US Geological Survey, [All earthquake feeds](https://earthquake.usgs.gov/earthquakes/feed/): other periods and magnitudes."
   },
   {
    "type": "calculation"
   }
  ],
  "questions": [
   {
    "question": "Why is the newest earthquake not from this minute?",
    "answer": "An earthquake of this size does not happen every minute, and it takes some time before its place and magnitude are calculated. The line at the top says when this page last asked for the list."
   },
   {
    "question": "Can a magnitude change later?",
    "answer": "Yes. The first figure is calculated by a computer; a seismologist checks it later. A next refresh then shows the new figure."
   }
  ]
 }
}
