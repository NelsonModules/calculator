%=============================================================================
function [ok, text] = ti92SymbolicPolarVector(values, angleMode)
  [ok, planar] = ti92SymbolicAngleEvaluate(values{1}, values{2}, ...
  'r4pr', angleMode);
  if ~ok, text = planar; return; end
  [ok, theta] = ti92SymbolicAngleEvaluate(values{1}, values{2}, ...
  'r4pq', angleMode);
  if ~ok, text = theta; return; end
  parts = {planar, theta};
  if numel(values) == 3
    [ok, radius] = ti92SymbolicAngleEvaluate(planar, values{3}, ...
    'r4pr', angleMode);
    if ~ok, text = radius; return; end
    [ok, phi] = ti92SymbolicAngleEvaluate(values{3}, planar, ...
    'r4pq', angleMode);
    if ~ok, text = phi; return; end
    parts = {radius, theta, phi};
  end
  text = ['[', strjoin(parts, ' '), '] ', ti92DisplayAngleUnit(angleMode)];
end
%=============================================================================
