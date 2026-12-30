%=============================================================================
function [ok, text, result] = ti92EvaluateListControls(controls)
  [ok, text, result] = ti92ListCalculate(controls.listA.Value, ...
  controls.listB.Value, controls.listOperation.Value, controls.listParameter.Value);
end
%=============================================================================
