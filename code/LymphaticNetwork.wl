Clear[LymphaticNetwork];
LymphaticNetwork[] :=
Module[
	{g, coords, graph},
	g = ResourceData["The Human Lymphatic System"];
	coords = ResourceData["The Human Lymphatic System", "Position"];
	Graph3D[
		g, 
		VertexCoordinates -> coords, 
		EdgeShapeFunction -> "Line",
		VertexSize -> 200
	]
];