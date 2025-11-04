(* 
Go to this site: https://geoportal.statistics.gov.uk/search?q=BDY_ICB%20APR_2023 and click on 
Integrated Care Boards (April 2023) Boundaries EN BFE 
*)
(* Click "Download" and download as a .geojson file. *)


Clear[$ICBNames];
$ICBNames = 
Module[
	{fc},
	fc = ImportString[Import["Integrated_Care_Boards_April_2023_EN_BFE_-5609496246791735642.geojson", "String"], "RawJSON"];
	fc["features"][[All, "properties", "ICB23NM"]]
];

Clear[ICBPolygonAssoc];
ICBPolygonAssoc[] :=
Module[
	{fc, coordAssoc, polygonAssoc},
	fc = ImportString[Import["Integrated_Care_Boards_April_2023_EN_BFE_-5609496246791735642.geojson", "String"], "RawJSON"];
	coordAssoc =
	Association[
  		Map[
			#properties["ICB23NM"] -> 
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
				NumberQ[#[[1, 1, 1]]],
				GeoPolygon[#[[1]]],
				Map[GeoPolygon[#[[1]]]&, #]
		] &,
		coordAssoc
	]
];

Clear[ICBBoundaryData];
ICBBoundaryData[assoc_] := 
Module[
	{polygonAssoc, plotData},
	polygonAssoc = ICBPolygonAssoc[];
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