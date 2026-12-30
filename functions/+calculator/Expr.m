%=============================================================================
function value = Expr(text)
  narginchk(1, 1);
  if ~(ischar(text) || (isstring(text) && isscalar(text)))
    error('calculator:Ti:exprInput', 'expr requires a character vector or scalar string.');
  end
  value = evalin('base', char(text));
end
%=============================================================================
