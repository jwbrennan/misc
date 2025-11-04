(* 
Go to this site: https://geoportal.statistics.gov.uk/datasets/ons::lower-layer-super-output-areas-december-2021-boundaries-ew-bsc-v4-2/explore.
Choose some filters and  download as a .geojson file. 
*)

Clear[$LSOANames];
$LSOANames = 
Module[
	{fc}, 
	fc = 
	ImportString[
		Import[
			"Lower_layer_Super_Output_Areas_December_2021_Boundaries_EW_BFC_V10_8887955849382242326.geojson", 
			"String"
		],
		"RawJSON"
	];
	Sort[DeleteDuplicates[fc["features"][[All, "properties", "LSOA21CD"]]]]
];

(* Generate an association of LSOAs to GeoPolygons. *)
Clear[LSOAPolygonAssoc];
LSOAPolygonAssoc[] :=
Module[
	{fc, coordAssoc, polygonAssoc},
	fc =
	ImportString[
		Import[
			"Lower_layer_Super_Output_Areas_December_2021_Boundaries_EW_BFC_V10_8887955849382242326.geojson",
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
LSOABoundaryData[assoc_] := 
Module[
	{polygonAssoc, plotData},
	polygonAssoc = LSOAPolygonAssoc[];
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