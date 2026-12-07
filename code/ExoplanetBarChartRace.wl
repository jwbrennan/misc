Clear[PlanetsDetectedOverTime];
PlanetsDetectedOverTime[assoc_, method_] := 
Module[
	{dateAssoc, padDateAssoc, sortedAssoc},
    dateAssoc = 
	CountsBy[
		assoc[method],
        #["DiscoveryDate"] &
    ];
	padDateAssoc = 
	Table[
		DateObject[{year}] -> Lookup[dateAssoc, DateObject[{year}], 0],
    	{year, 1989, 2020}
    ];
	AssociationThread[
		Keys[padDateAssoc],
		Accumulate[Lookup[padDateAssoc, Keys[padDateAssoc]]]
   ]
];

Clear[ExoplanetBarChartRace];
ExoplanetBarChartRace[] :=
Module[
	{discoveryMethodAssoc, accumDiscovery},
	discoveryMethodAssoc = GroupBy[EntityList["Exoplanet"], #["DiscoveryMethod"] &];
	accumDiscovery = 
	AssociationMap[
		PlanetsDetectedOverTime[discoveryMethodAssoc, #] &,
		{"transit", "radial velocity", "microlensing", "imaging"}
	];
	ListAnimate[
		ResourceFunction["BarChartRace"][
			Transpose[Values[Values[accumDiscovery]]],
			Keys[accumDiscovery],
			"InterpolatingFrames" -> 0
		],
		AnimationRate -> 1, AnimationRepetitions -> 1,
		AnimationRunning -> False, AppearanceElements -> "ResetButton"
	]
];