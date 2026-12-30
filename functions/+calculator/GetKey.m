%=============================================================================
function code = GetKey(varargin)
  persistent queuedCode
  narginchk(0, 1);
  if nargin == 1
    value = varargin{1};
    if ~isnumeric(value) || ~isscalar(value) || ~isfinite(value)
      error('calculator:Ti:keyCode', 'The key code must be a finite numeric scalar.');
    end
    queuedCode = double(value);
    code = queuedCode;
  elseif isempty(queuedCode)
    code = 0;
  else
    code = queuedCode;
    queuedCode = [];
  end
end
%=============================================================================
