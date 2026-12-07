Clear[TabularDateSpeedImprovement];
TabularDateSpeedImprovement[] :=
Module[
	{dates, tabDates, time1, time2},
	dates = RandomDate[10^5];
	time1 = AbsoluteTiming[Max[dates]];
	tabDates = TabularColumn[RandomDate[10^5]];
	time2 = AbsoluteTiming[Max[tabDates]];
	<|"WithoutTabular" -> time1, "WithTabular" -> time2|>
];