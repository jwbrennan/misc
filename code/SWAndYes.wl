Module[
	{
		index = ResourceData["Semantic Index of Stephen Wolfram's Writings Website"],
		relevantWritings, andYesSentences, lookup
	},
	relevantWritings = Select[index["Items"], StringContainsQ[#, "and, yes,"] &];
	andYesSentences =
	Select[
		Flatten[TextSentences[Flatten[relevantWritings]]],
		StringContainsQ[#, "and, yes,"] &
	];
	lookup =
	Association[
		Table[
			i -> andYesSentences[[i]],
			{i, Length[andYesSentences]}
		]
	];
	Dataset[RandomSample[lookup]]
 ]