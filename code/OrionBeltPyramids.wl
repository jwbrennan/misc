Clear[proc]
proc[pts_, \[Theta]_, l_] :=
  With[
   {chm = ConvexHullMesh[pts]},
   {c = RegionCentroid[chm]},
   {rms = RootMeanSquare[EuclideanDistance[#, c] & /@ pts]},
   RegionPlot[
    TransformedRegion[
        chm,
       RotationTransform[\[Theta]]@*ScalingTransform[{1/rms, 1/rms}]@*
      TranslationTransform[-RegionCentroid[chm]]
     ],
    Axes -> True, PlotLabel -> l
    ]
   ];
Manipulate[
 With[
  {
   s = AstroPosition[#, "GCRS"]["Data"][[1 ;; 2]] & /@ {Entity["Star",
        "Alnitak"], Entity["Star", "Alnilam"], 
      Entity["Star", "Mintaka"]},
   p = #["Coordinates"] & /@ {Entity["Building", 
       "GreatPyramidOfGiza::jbm66"], 
      Entity["HistoricalSite", "PyramidOfKhafre::rfz98"], 
      Entity["Building", "ThePyramidOfMenkaure::km522"]}
   },
  Row[
   {
    proc[s, \[Theta], "Orion's Belt"],
    proc[p, 0, "Pyramids"]
    }
   ]
  ],
 {\[Theta], 0, 2*\[Pi]},
 SaveDefinitions -> True
 ]