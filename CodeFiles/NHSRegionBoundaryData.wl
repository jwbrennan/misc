(* ::Package:: *)

(* 
Download data as a .geojson file from this site: 
https://www.data.gov.uk/dataset/3664f211-2655-45e1-9a9b-e21d5b76ba6c/nhs-england-regions-january-2024-boundaries-en-bgc
*)
Clear[$NHSRegionNames];
$NHSRegionNames =
Module[
	{fc},
	fc =
	ImportString[
		Import[
			"NHS_England_Regions_January_2024_EN_BGC_-2250146019062849510.geojson",
			"String"
		],
		"RawJSON"
	];
	fc["features"][[All, "properties", "NHSER24NM"]]
]

Clear[NHSRegionBoundaryAssoc];
NHSRegionBoundaryAssoc[] :=
Module[
	{fc, proj, polygonAssoc},
	fc =
	ImportString[
		Import[
			"NHS_England_Regions_January_2024_EN_BGC_-2250146019062849510.geojson",
			"String"
		],
		"RawJSON"
	];
	proj = 
	{
		"TransverseMercator",
		"Centering"->{49.,-2.},
		"GridOrigin"->{400000,-100000},
		"CentralScaleFactor"->0.9996012717,
		"ReferenceModel"->"Airy1830"
	};
	polygonAssoc = 
	Map[
		#["properties", "NHSER24NM"] -> 
		GeoPolygon[
			Map[
				GeoPosition[
					GeoGridPosition[#, proj, "OGB7"],
					"WGS84Original"
				] &,
				#geometry["coordinates"],
				{2}
			]
		] &,
		fc["features"]
	]
];

Clear[NHSRegionBoundaryData];
NHSRegionBoundaryData[assoc_]:= 
Module[
	{polygonAssoc, plotData},	
	polygonAssoc = Association[NHSRegionBoundaryAssoc[]];
	plotData = 
	KeyValueMap[
		{name, geometry} |-> 
		(
		geometry -> assoc[name]
		),
		polygonAssoc
	]
];
