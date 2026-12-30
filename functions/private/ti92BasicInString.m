%=============================================================================
function position = ti92BasicInString(source, substring, varargin)
  if nargin < 2 || nargin > 3 || numel(varargin) > 1
    error('calculator:Ti:textArgumentsInstringRequiresSourceSubstring', 'inString requires source, substring, and an optional start.');
  end
  source = ti92RequiredText(source);
  substring = ti92RequiredText(substring);
  first = 1;
  if ~isempty(varargin)
    first = ti92InStringStart(varargin{1});
  end
  position = 0;
  if first > length(source)
    return
  end
  found = strfind(source(first:end), substring);
  if ~isempty(found)
    position = first + found(1) - 1;
  end
end

function text = ti92RequiredText(value)
  if ischar(value) && (isrow(value) || isempty(value))
    text = value;
  elseif isstring(value) && isscalar(value)
    text = char(value);
  else
    error('calculator:Ti:textValueScalarStringRequired', 'A scalar string is required.');
  end
end

function value = ti92InStringStart(inputValue)
  if ~isnumeric(inputValue) || ~isscalar(inputValue) || ~isfinite(inputValue) || ...
      inputValue ~= fix(inputValue) || inputValue < 1
    error('calculator:Ti:textIndexStartPositiveInteger', 'start must be a positive integer.');
  end
  value = double(inputValue);
end
%=============================================================================
