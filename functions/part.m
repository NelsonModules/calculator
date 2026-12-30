%=============================================================================
function output = part(expression, varargin)
  narginchk(1, 2);
  output = calculator.Part(expression, varargin{:});
end
%=============================================================================
