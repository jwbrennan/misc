Clear[CorrectWorkflow];
CorrectWorkflow =
LLMGraph[
	<|
		"Decide" -> (* Initial error check. *)
		"Decide if the following contains errors. Respond with either 'Correct' or 'Errors':\n\n `Input`",
		"Review" ->(* Check if errors were detected, and if they are, list them. *)
		<|
			"LLMFunction" -> "List any errors in the following:\n\n`Input`",
			"TestFunction" -> Function[StringContainsQ[#Decide, "Errors"]]
		|>,
		"Rewrite" -> (* If errors were detected and listed, attempt to rewrite input. *)
		<|
			"LLMFunction" -> "Rewrite \"Text\" to fix any issues specified in the \"Critique\":\n\n=== Text ===\n`Input`\n\n=== Critique ===\n`Review`\n", 
			"TestFunction" -> Function[StringQ[#"Review"]]
		|>,
	"Restart" -> (* If a rewrite happened, output on the "Restart" interface. *)
		<|
			"EvaluationFunction" -> Function[#Rewrite],
			"TestFunction" -> Function[StringQ[#Rewrite]]
		|>,
	"Output" -> (* If no errors were detected, output on the "Output" interface. *)
		<|
			"EvaluationFunction" -> Function[#Input],
			"TestFunction" -> Function[! StringQ[#Rewrite]]
		|>
	|>
];

Clear[CorrectWorkflowLoop];
(* Entry Point *)
CorrectWorkflowLoop[input_String] := 
  CorrectWorkflowLoop[CorrectWorkflow[input]];
(*Re-run the rewrite through the error checking LLM. *)
CorrectWorkflowLoop[<|"Restart" -> rewrite_String, 
    "Output" -> _Missing|>] := CorrectWorkflowLoop[rewrite];
(*Return the corrected output were no errors were detected. *)
CorrectWorkflowLoop[<|"Restart" -> _Missing, 
    "Output" -> out_String|>] := out;