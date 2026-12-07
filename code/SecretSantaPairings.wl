Clear[SecretSantaPairings]
SecretSantaPairings[list_List /; Length[list] > 1] :=
Module[
	{perm},
	perm =
	With[
		{
			ints = Range[Length[list]], 
			partitions = RandomChoice[IntegerPartitions[Length[list], All, Range[2, Length[list]]]]
        },
        PermutationReplace[
			ints,
			Cycles[TakeList[RandomSample[ints], partitions]]
		]
    ];
    Thread[list -> list[[perm]]]
];