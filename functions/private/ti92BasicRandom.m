%=============================================================================
function output = ti92BasicRandom(varargin)
  if numel(varargin) > 1
    error('calculator:Ti:numberArgumentsRandAcceptsAtMost', 'rand accepts at most one integer.');
  end
  if isempty(varargin)
    output = rand();
    return
  end
  limit = varargin{1};
  if ~isnumeric(limit) || ~isscalar(limit) || ~isfinite(limit) || ...
      limit ~= fix(limit) || limit == 0
    error('calculator:Ti:randomLimit', 'rand limit must be a nonzero integer.');
  end
  if limit > 0
    output = floor(double(limit) * rand()) + 1;
  else
    output = -floor(abs(double(limit)) * rand()) - 1;
  end
end
%=============================================================================
