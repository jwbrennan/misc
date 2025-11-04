(* 
Go to this site: https://geoportal.statistics.gov.uk/datasets/ons::lower-layer-super-output-areas-december-2021-boundaries-ew-bsc-v4-2/explore.
Choose some filters and  download as a .geojson file. 
*)

Clear[importLSOANames];
importLSOANames[fileName_String] := 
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
	Sort[DeleteDuplicates[fc["features"][[All, "properties", "LSOA21CD"]]]]
];

(* Generate an association of LSOAs to GeoPolygons. *)
Clear[LSOAPolygonAssoc];
LSOAPolygonAssoc[fileName_String] :=
Module[
	{fc, coordAssoc, polygonAssoc},
	fc =
	ImportString[
		Import[
			FileNameJoin[{"RegionData", fileName}],
			"String"
		],
		"RawJSON"
	];
	coordAssoc =
	Association[
		Map[
			#properties["LSOA21CD"] ->
			If[
				NumberQ[#geometry["coordinates"][[1, 1, 1]]],
				Map[Reverse, #geometry["coordinates"], {2}],
				Map[Reverse, #geometry["coordinates"], {3}]
			] &,
			fc["features"]
		]
	];
	polygonAssoc = 
	Map[
		If[
			NumberQ[#[[1, 1, 1]]], GeoPolygon[#[[1]]], 
			Map[GeoPolygon[#[[1]]] &, #]
		] &, 
		coordAssoc
	]
];


Clear[LSOABoundaryData];
LSOABoundaryData[fileName_, assoc_] := 
Module[
	{polygonAssoc, plotData},
	polygonAssoc = LSOAPolygonAssoc[fileName];
	plotData = 
	KeyValueMap[
		{name, geometry} |-> 
		(
		If[
			Head[geometry] === GeoPolygon,
			geometry -> assoc[name],
			GeoPolygon[geometry] -> assoc[name]
		]
		),
		polygonAssoc
	]
];