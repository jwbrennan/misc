(* 
Go to this site: https://geoportal.statistics.gov.uk/search?q=BDY_ICB%20APR_2023 and click on 
Integrated Care Boards (April 2023) Boundaries EN BFE 
*)
(* Click "Download" and download as a .geojson file. *)


Clear[importICBNames];
importICBNames[fileName_String] := 
Module[
	{fc},
	fc = ImportString[Import[FileNameJoin[{"RegionData", fileName}], "String"], "RawJSON"];
	fc["features"][[All, "properties", "ICB23NM"]]
];

Clear[ICBPolygonAssoc];
ICBPolygonAssoc[fileName_String] :=
Module[
	{fc, coordAssoc, polygonAssoc},
	fc = ImportString[Import[FileNameJoin[{"RegionData", fileName}], "String"], "RawJSON"];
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
ICBBoundaryData[fileName_String, assoc_] := 
Module[
	{polygonAssoc, plotData},
	polygonAssoc = ICBPolygonAssoc[fileName];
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