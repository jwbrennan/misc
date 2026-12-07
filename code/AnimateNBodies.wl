Clear[AnimateNBodies];
AnimateNBodies[] :=
Module[
	{
		data, nBodySim, tMax, paths, trajectories, frames
	},
	data =
	Table[
		<|"Mass" -> 1,"Position" -> RandomReal[{-1, 1}, 3],"Velocity" -> RandomReal[{-1, 1}, 3]|>,
		10
	];
	nBodySim = NBodySimulation["InverseSquare", data, 5];
	tMax = nBodySim[[-2]];
	paths = nBodySim[All, "Position", t];
	trajectories =
	ParametricPlot3D[
		Evaluate[paths],
		{t, 0, tMax},
		SphericalRegion -> True
	];
	frames =
	Table[
		Show[
			ParametricPlot3D[
				Evaluate[nBodySim[All, "Position", t]],
				{t, 0, tCurrent},
				PerformanceGoal -> "Quality",
				PlotRange -> {{-3, 3}, {-3, 3}, {-3, 3}}
			],
			Graphics3D[
				{
					PointSize[0.02],
					Point[
						Map[QuantityMagnitude, nBodySim[All, "Position", tCurrent]]
					]
				}
			]
		],
		{tCurrent, tMax/20, tMax, tMax/20}
	];
	ListAnimate[frames]
];