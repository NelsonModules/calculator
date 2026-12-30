%=============================================================================
function [ok, text] = ti92SymbolicCylindricalVector(values, angleMode)
  [ok, planar] = ti92SymbolicAngleEvaluate(values{1}, values{2}, ...
  'r4pr', angleMode);
  if ~ok, text = planar; return; end
  [ok, theta] = ti92SymbolicAngleEvaluate(values{1}, values{2}, ...
  'r4pq', angleMode);
  if ~ok, text = theta; return; end
  text = ['[', planar, ' ', theta, ' ', values{3}, '] ', ...
    ti92DisplayAngleUnit(angleMode)];
end
%=============================================================================
