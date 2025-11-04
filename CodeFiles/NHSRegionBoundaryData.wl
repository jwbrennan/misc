(* ::Package:: *)

(* 
Download data as a .geojson file from this site: 
https://www.data.gov.uk/dataset/3664f211-2655-45e1-9a9b-e21d5b76ba6c/nhs-england-regions-january-2024-boundaries-en-bgc
*)
Clear[importNHSRegionNames];
importNHSRegionNames[fileName_String] :=
Module[
	{fc},
	fc =
	ImportString[
		Import[
			FileNameJoin[{"RegionData", fileName}],
			"String"
		],
		"RawJSON"
	];
	fc["features"][[All, "properties", "NHSER24NM"]]
]

Clear[NHSRegionBoundaryAssoc];
NHSRegionBoundaryAssoc[fileName_String] :=
Module[
	{fc, proj, polygonAssoc},
	fc =
	ImportString[
		Import[
			FileNameJoin[{"RegionData", fileName}],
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
NHSRegionBoundaryData[fileName_, assoc_]:= 
Module[
	{polygonAssoc, plotData},	
	polygonAssoc = Association[NHSRegionBoundaryAssoc[fileName]];
	plotData = 
	KeyValueMap[
		{name, geometry} |-> 
		(
		geometry -> assoc[name]
		),
		polygonAssoc
	]
];
