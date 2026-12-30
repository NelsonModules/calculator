%=============================================================================
function output = ti92BasicTextSlice(operation, value, varargin)
  [textValue, isText] = ti92TextScalar(value);
  if ~isText
    if ~isvector(value)
      error('calculator:Ti:textValueStringVectorRequired', 'A string or vector is required.');
    end
    count = numel(value);
  else
    value = textValue;
    count = length(value);
  end
  if strcmp(operation, 'mid')
    if isempty(varargin) || numel(varargin) > 2
      error('calculator:Ti:textArgumentsMidRequiresStartOptional', 'mid requires a start and optional count.');
    end
    first = ti92TextIndex(varargin{1}, 'start', 1);
    selected = count - first + 1;
    if numel(varargin) == 2
      selected = ti92TextIndex(varargin{2}, 'count', 0);
    end
  else
    if numel(varargin) > 1
      error('calculator:Ti:textArgumentsSAcceptsOptionalCount', '%s accepts an optional count.', operation);
    end
    selected = count;
    if ~isempty(varargin)
      selected = ti92TextIndex(varargin{1}, 'count', 0);
    end
    first = 1;
    if strcmp(operation, 'right')
      first = max(1, count - selected + 1);
    end
  end
  last = min(count, first + selected - 1);
  if selected == 0 || first > count
    indices = [];
  else
    indices = first:last;
  end
  output = value(indices);
  if isText
    output = string(output);
  end
end

function [value, tf] = ti92TextScalar(inputValue)
  value = '';
  tf = false;
  if ischar(inputValue) && (isrow(inputValue) || isempty(inputValue))
    value = inputValue;
    tf = true;
  elseif isstring(inputValue) && isscalar(inputValue)
    value = char(inputValue);
    tf = true;
  end
end

function value = ti92TextIndex(inputValue, name, minimum)
  if ~isnumeric(inputValue) || ~isscalar(inputValue) || ~isfinite(inputValue) || ...
      inputValue ~= fix(inputValue) || inputValue < minimum
    error('calculator:Ti:textIndexSIntegerAtLeast', '%s must be an integer of at least %s.', name, num2str(minimum));
  end
  value = double(inputValue);
end
%=============================================================================
