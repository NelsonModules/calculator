%=============================================================================
function output = Format(value, varargin)
  narginchk(1, 2);
  if nargin == 1
    output = calculator.String(value);
    return
  end
  output = string(ti92BasicFormatValue(value, varargin{1}));
end
%=============================================================================
