%=============================================================================
function [ok, text] = ti92SymbolicRectangularVector(values, angleMode)
  radius = values{1};
  theta = values{2};
  if numel(values) == 2
    [ok, x] = ti92SymbolicAngleEvaluate(radius, theta, 'p4rx', angleMode);
    if ~ok, text = x; return; end
    [ok, y] = ti92SymbolicAngleEvaluate(radius, theta, 'p4ry', angleMode);
    if ~ok, text = y; return; end
    text = ['[', x, ' ', y, ']'];
    return
  end
  [ok, planar] = ti92SymbolicAngleEvaluate(radius, values{3}, ...
  'p4ry', angleMode);
  if ~ok, text = planar; return; end
  [ok, x] = ti92SymbolicAngleEvaluate(planar, theta, 'p4rx', angleMode);
  if ~ok, text = x; return; end
  [ok, y] = ti92SymbolicAngleEvaluate(planar, theta, 'p4ry', angleMode);
  if ~ok, text = y; return; end
  [ok, z] = ti92SymbolicAngleEvaluate(radius, values{3}, 'p4rx', angleMode);
  if ~ok, text = z; return; end
  text = ['[', x, ' ', y, ' ', z, ']'];
end
%=============================================================================
