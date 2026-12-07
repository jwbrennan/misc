Clear[FourColorPlot];
FourColorPlot[] :=
DynamicModule[
	{pts = {}},
	Column[{
		EventHandler[
			Graphics[
			{
				{Red, Rectangle[{-1, 0}, {0, 1}]},
				{Yellow, Rectangle[{0, 0}, {1, 1}]},
				{Green, Rectangle[{0, 0}, {1, -1}]},
				{Blue, Rectangle[{-1, -1}, {0, 0}]},
				Dynamic[{
					{Thick, Black, 
			If[Length[pts] == 2, Line[pts], Nothing]},
					{Black, PointSize[Large], Point[pts]}
					}]
				} 
			],
			{"MouseDown" :> (
				If[Length[pts] < 1,
					AppendTo[pts, MousePosition["Graphics"]]
				]
				)}
		],
		Button["Clear", pts = {}, Method -> "Queued"],
		Dynamic[
			If[Length[pts] > 0,
			Column[
				Table[
					
		Row[{Style["Point " <> ToString[i] <> ": " <> ToString[pts[[i]]]]}],
					{i, Length[pts]}
				]
				],
			Style["Click to place a point!", 16, FontFamily -> "Arial"]
			]
		]
	}
	]
];