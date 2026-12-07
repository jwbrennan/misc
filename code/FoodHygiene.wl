Clear[FoodHygieneData];
FoodHygieneData[] :=
Module[
	{foodHygieneData, ratingColor, ratingLegend, tabView},
	foodHygieneData =
	RandomSample[
		ResourceFunction["FindFoodUK"][
			<|
				GeoCenter -> Entity["City", {"Oxford", "Oxfordshire", "UnitedKingdom"}], 
				GeoRange -> Quantity[5, "Miles"]|>
		]
	];
	ratingColor[rating_String] := 
	Switch[rating, "0", Darker[Red], "1", Red, "2", Orange, "3", Yellow, "4", Blend[{Yellow, Green}], "5", Darker[Green], _, White];
	ratingLegend = 
	SwatchLegend[
		Map[ratingColor, {"5", "4", "3", "2", "1", "0", "Other"}],
		Append[Range[5, 0, -1], "Other"]
	];
	TabView[
		{
			"Data" ->
			ConstructColumns[
				Tabular[
					foodHygieneData, 
					Background -> 
					<|
				"ItemValueFunction" -> {"Rating" -> (ratingColor[#] &)}|>
				],
				{"Name", "AddressLine1", "BusinessType", "PostCode", "Rating", "Coordinates"}
			],
			"Map" ->
			With[
				{data = 
				RandomSample[foodHygieneData[All, {"Coordinates", "Rating"}]]},
				Legended[
					PointValuePlot[	
						Normal[data[All, "Coordinates"]] -> 
						Map[ratingColor[#Rating] &, Normal[data]],
						PlotStyle -> AbsolutePointSize[5], GeoBackground -> "StreetMap"
					],
					ratingLegend
				]
			]
		}
	]
];