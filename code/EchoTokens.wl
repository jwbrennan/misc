Unprotect[LLMSynthesize]
LLMSynthesize[x_String, opts___] /; Not[TrueQ[someFlag]] :=
 Block[
  {someFlag = True, output},
  output = LLMSynthesize[x, All, opts];
  Echo[output["Usage"], "No. of Tokens"];
  output["CompletionText"]
  ]
DownValues[LLMSynthesize] = Reverse[DownValues[LLMSynthesize]]