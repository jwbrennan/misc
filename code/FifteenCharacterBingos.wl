Clear[FifteenCharacterBingos];
FifteenCharacterBingos[] :=
Module[
	{eights, fifteens, assoc},
	eights = Select[WordList[], StringLength[#] == 8 &];
	fifteens = Select[WordList[], StringLength[#] == 15 && !StringContainsQ[#, "-"] &];
	assoc =
	Select[
		AssociationMap[
			With[
				{seven = #},
				Select[fifteens, StringContainsQ[#,	seven] &]
			] &,
			eights
		],
		Length[#] > 0 &
 	];
	assoc
];