Clear[DataVisualizationTabView];
DataVisualizationTabView[] :=
Module[
	{
		quantilePlot, boxWhiskerChart, probabilityPlot, probabilityScalePlot, 
		distributionChart, listPolarPlot, histogram3D, smoothHistogram3D, 
		smoothDensityHistogram, sectorChart, radialAxisPlot, listStreamPlot,
		listVectorPlot, listStreamDensityPlot, listSurfacePlot3D,
		listPointPlot3D, bubbleChart, listVectorPlot3D, listPlot3D,
		listContourPlot, listDensityPlot, sectorChart3D,
		listDensityPlot3D, listContourPlot3D, listSliceDensityPlot3D,
		listSliceContourPlot3D
	},
	(*1D*)
	quantilePlot = QuantilePlot[RandomVariate[UniformDistribution[{0, 1}], 100]];
	boxWhiskerChart = BoxWhiskerChart[RandomVariate[NormalDistribution[0, 1], 100]];
	probabilityPlot = ProbabilityPlot[RandomVariate[NormalDistribution[1, 2], 100], NormalDistribution[0, 1]];
	probabilityScalePlot = ProbabilityScalePlot[RandomVariate[WeibullDistribution[2, 3], 100], "Weibull"];
	distributionChart = DistributionChart[RandomReal[BetaDistribution[2, 1/4], {6, 100}]];
	(*2D*)
	listPolarPlot = ListPolarPlot[Table[{n, Log[n]}, {n, 500}]];
	histogram3D = Histogram3D[RandomVariate[NormalDistribution[0, 1], {500, 2}]];
	smoothHistogram3D = SmoothHistogram3D[RandomVariate[NormalDistribution[0, 1], {500, 2}]];
	smoothDensityHistogram = SmoothDensityHistogram[RandomVariate[NormalDistribution[0, 1], {500, 2}]];
	sectorChart = SectorChart[{{1, 1}, {1, 2}, {1, 3}}];
	data = {50, 30, 60, 40, 30};
	radialAxisPlot = RadialAxisPlot[data];
	listStreamPlot = ListStreamPlot[Table[{-1 - x^2 + y, 1 + x - y^2}, {x, -3, 3, .2}, {y, -3, 3, .2}]];
	listVectorPlot = ListVectorPlot[Table[{-1 - x^2 + y, 1 + x - y^2}, {x, -3, 3, .2}, {y, -3, 3, .2}]];
	listStreamDensityPlot = ListStreamDensityPlot[Table[{-1 - x^2 + y, 1 + x - y^2}, {x, -3, 3, .2}, {y, -3, 3, .2}]];
	listSurfacePlot3D = ListSurfacePlot3D[ExampleData[{"Geometry3D", "StanfordBunny"}, "VertexData"], MaxPlotPoints -> 50];
	(*3D*)
	listPointPlot3D = ListPointPlot3D[Flatten[Table[{x, y, Sin[x y]}, {x, 0, \[Pi], 0.1}, {y, 0, \[Pi], 0.1}], 1]];
	bubbleChart = BubbleChart[RandomReal[1, {10, 3}]];
	listVectorPlot3D = ListVectorPlot3D[ Table[{{x, y, z}, {y, x - x^3, z}}, {x, -1.5, 1.5, 0.2}, {y, -2, 2, 0.2}, {z, -1, 1, 0.1}]];
	listPlot3D = ListPlot3D[Flatten[Table[{x, y, Sin[x y]}, {x, 0, \[Pi], 0.1}, {y, 0, \[Pi], 0.1}], 1]];
	listContourPlot = ListContourPlot[Flatten[Table[{x, y, Sin[x y]}, {x, 0, \[Pi], 0.1}, {y, 0, \[Pi], 0.1}], 1]];
	listDensityPlot = ListDensityPlot[Flatten[Table[{x, y, Sin[x y]}, {x, 0, \[Pi], 0.1}, {y, 0, \[Pi], 0.1}], 1]];
	listPlot3D = ListPlot3D[Flatten[Table[{v Sin[u], v Cos[u], u}, {u, 0, 2 Pi, 0.1}, {v, 0, 1, .2}], 1]];
	sectorChart3D = SectorChart3D[{{2, 2, 3}, {2, 1, 2}, {1, 2, 1}}];
	(*4D*)
	listDensityPlot3D = ListDensityPlot3D[Table[x y z, {z, -1, 1, 2/40.}, {y, -1, 1, 2/40.}, {x, -1, 1, 2/40.}]];
	listContourPlot3D = ListContourPlot3D[Table[x^2 + y^2 - z^2 + RandomReal[0.1], {x, -2, 2, 0.2}, {y, -2,  2, 0.2}, {z, -2, 2, 0.2}], Contours -> 3, Mesh -> None];
	listSliceDensityPlot3D = ListSliceDensityPlot3D[Table[Sqrt[x^2 + y^2 + z^2], {z, 0, 3, 0.1}, {y, 0, 3, 0.1}, {x, 0, 3, 0.1}], "CenterPlanes"];
	listSliceContourPlot3D = ListSliceContourPlot3D[Table[Sqrt[x^2 + y^2 + z^2], {z, 0, 3, 0.1}, {y, 0, 3, 0.1}, {x, 0, 3, 0.1}], "CenterPlanes"];
	TabView[
   {
    "1D" ->
     Grid[
      {
       Map[
        Style[#, Bold] &,
        {"Data Point", "Data Description", "Function", "Description"}
        ],
       {"\!\(\*SubscriptBox[\(x\), \(i\)]\)", 
        "List of many single values", 
        Tooltip["QuantilePlot", quantilePlot], 
        "Quantile distribution of data"},
       {"\!\(\*SubscriptBox[\(x\), \(i\)]\)", 
        "List of many single values", 
        Tooltip["ProbabilityPlot", probabilityPlot], 
        "Plot of the CDF of the data against the CDF of a normal \
distribution"},
       {"\!\(\*SubscriptBox[\(x\), \(i\)]\)", 
        "List of many single values", 
        Tooltip["ProbabilityScalePlot", probabilityScalePlot], 
        "ProbabilityPlot using distribution-specific scales"}, {"\!\(\
\*SubscriptBox[\(x\), \(i\)]\)", "List of many single values", 
        Tooltip["BoxWhiskerChart", boxWhiskerChart], 
        "Box-Whisker chart of distribution of data"},
       {"{\!\(\*SubscriptBox[\(x\), \
\(1\)]\),\!\(\*SubscriptBox[\(x\), \
\(2\)]\),...,\!\(\*SubscriptBox[\(x\), \(N\)]\)}", 
        "List of lists of many single values", 
        Tooltip["DistributionChart", distributionChart], 
        "Representation of the distribution of values in each \
\!\(\*SubscriptBox[
StyleBox[\"data\", \"TI\"], 
StyleBox[\"i\", \"TI\"]]\)."}
       },
      Alignment -> Left, Spacings -> {{1, 1, 4, 4, 1, 1}, 0.5}, 
      BaseStyle -> Directive[FontSize -> 16, FontFamily -> "Arial"], 
      Background -> White
      ],
    "2D" ->
     Grid[
      {
       Map[
        Style[#, Bold] &,
        {"Data Point", "Data Description", "Function", "Description"}
        ],
       {"{\[Theta],r}", "Point on plane in polar coordinates", 
        Tooltip["ListPolarPlot", listPolarPlot], "Points in 2D"},
       {"{x,y}", "Point on plane", 
        Tooltip["SmoothDensityHistogram", smoothDensityHistogram], 
        "Heat map distribution of points on a plane"},
       {"{x,y}", "Point on plane", Tooltip["Histogram3D", histogram3D],
         "3D distribution of points on a plane"},
       {"{x,y}", "Point on plane", 
        Tooltip["SmoothHistogram3D", smoothHistogram3D], 
        "Smooth 3D distribution of points on a plane"},
       {"{\[Theta],r}", "Slice of sector chart", 
        Tooltip["SectorChart", sectorChart], 
        "Pie chart with radial information"},
       {"{1,r}", "Equal spaced radii values", 
        Tooltip["RadialAxisPlot", radialAxisPlot], 
        "Project multi-dimensional data to 2D"},
       {"{{x,y},{vx,vy}}", "Point and velocity vector on plane", 
        Tooltip["ListStreamPlot", listStreamPlot], 
        "Draws vector magnitudes as streams in 2D"},
       {"{{x,y},{vx,vy}}", "Point and velocity vector on plane", 
        Tooltip["ListVectorPlot", listVectorPlot], 
        "Draws vectors proportional to magnitudes in 2D"},
       {"{{x,y},{{vx,vy},s}}", "Point, velocity, and scalar on plane",
         Tooltip["ListStreamDensityPlot", listStreamDensityPlot], 
        "Heat map distribution of vector streams in 2D"}
       },
      Alignment -> Left, Spacings -> {{1, 1, 4, 4, 1, 1}, 0.5}, 
      BaseStyle -> Directive[FontSize -> 16, FontFamily -> "Arial"], 
      Background -> White
      ],
    "3D" -> Grid[{
       Map[
        Style[#, Bold] &,
        {"Data Point", "Data Description", "Function", "Description"}
        ],
       {"{x,y,z}", "List of points in space", 
        Tooltip["ListPointPlot3D", listPointPlot3D], "Points in 3D"},
       {"{x,y,z}", "List of x-y positions with values z", 
        Tooltip["BubbleChart", bubbleChart], "Bubbles in 2D"},
       {"{{x,y,z},{vx,vy,vz}}", "List of points and velocity vectors",
         Tooltip["ListVectorPlot3D", listVectorPlot3D], 
        "Draws vectors proportional to magnitudes in 3D"},
       {"{x,y,z}", "List of x-y positions with height z", 
        Tooltip["ListPlot3D", listPlot3D], 
        "Interpolates a surface through the 3D points"},
       {"{x,y,z}", "List of x-y positions with values z", 
        Tooltip["ListContourPlot", listContourPlot], 
        "Interpolated contour map in 2D"},
       {"{x,y,z}", "List of x-y positions with values z", 
        Tooltip["ListDensityPlot", listDensityPlot], 
        "Interpolated heat map in 2D"},
       {"{x[u,v],y[u,v],z[u,v]}", "List of parametric surface points",
         Tooltip["ListSurfacePlot3D", listSurfacePlot3D], 
        "Interpolates a surface from parametric surface data"},
       {"{\[Theta],r,h}", "List of 3D slices", 
        Tooltip["SectorChart3D", sectorChart3D], 
        "PieChart with height and radius information"}
       },
      Alignment -> Left, Spacings -> {{1, 1, 4, 4, 1, 1}, 0.5}, 
      BaseStyle -> Directive[FontSize -> 16, FontFamily -> "Arial"], 
      Background -> White
      ],
    "4D" ->
     Grid[
      {
       Map[
        Style[#, Bold] &,
        {"Data Point", "Data Description", "Function", "Description"}
        ],
       {"{x,y,z,f}", "List of x-y-z positions with values f", 
        Tooltip["ListDensityPlot3D", listDensityPlot3D], 
        "3D heat map with transparencies"},
       {"{x,y,z,f}", "List of x-y-z positions with values f", 
        Tooltip["ListContourPlot3D", listContourPlot3D], 
        "Surface contours of 3D objects"},
       {"{x,y,z,f}", "List of x-y-z positions with values f", 
        Tooltip["ListSliceDensityPlot3D", listSliceDensityPlot3D], 
        "Slice of 3D heat map"},
       {"{x,y,z,f}", "List of x-y-z positions with values f", 
        Tooltip["ListSliceContourPlot3D", listSliceContourPlot3D], 
        "Slice of 3D object as contour plot"}
       },
      Alignment -> Left, Spacings -> {{1, 1, 4, 4, 1, 1}, 0.5}, 
      BaseStyle -> Directive[FontSize -> 16, FontFamily -> "Arial"], 
      Background -> White
      ]
    }
 ]
];