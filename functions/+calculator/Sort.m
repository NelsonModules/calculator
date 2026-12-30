%=============================================================================
function output = Sort(direction, varargin)
  narginchk(2, Inf);
  direction = lower(char(direction));
  if ~any(strcmp(direction, {'ascend', 'descend'}))
    error('calculator:Ti:sortDirection', 'Sort direction must be ascend or descend.');
  end
  count = numel(varargin{1});
  output = cell(size(varargin));
  for k = 1:numel(varargin)
    value = varargin{k};
    if ~(isnumeric(value) || islogical(value) || ischar(value) || isstring(value)) || ...
        ~isvector(value) || numel(value) ~= count
      error('calculator:Ti:sortDimensions', 'Sort arguments must be vectors with equal dimensions.');
    end
  end
  [~, order] = sort(varargin{1}, direction);
  for k = 1:numel(varargin)
    output{k} = varargin{k}(order);
  end
end
%=============================================================================
