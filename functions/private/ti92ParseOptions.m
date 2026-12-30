%=============================================================================
function opts = ti92ParseOptions(varargin)
  opts = struct();
  opts.Visible = 'on';
  opts.Position = [80 60 1020 680];

  if rem(nargin, 2) ~= 0
    error('calculator:Ti:invalidArguments', 'Name-value arguments expected.');
  end

  for k = 1:2:nargin
    name = varargin{k};
    value = varargin{k + 1};
    if ~(ischar(name) || (isstring(name) && isscalar(name)))
      error('calculator:Ti:invalidOptionName', 'Option names must be text.');
    end
    name = lower(char(name));
    if strcmp(name, 'visible')
      opts.Visible = char(value);
    elseif strcmp(name, 'position')
      opts.Position = value;
    else
      error('calculator:Ti:unknownOption', 'Unknown option: %s', name);
    end
  end
end
%=============================================================================
