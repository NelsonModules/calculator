%=============================================================================
function output = Number(operation, varargin)
  narginchk(1, 3);
  operation = lower(char(operation));
  unary = {'int', 'ipart', 'fpart'};
  binary = {'intdiv', 'remain', 'ncr', 'npr'};
  if any(strcmp(operation, unary))
    if numel(varargin) ~= 1
      error('calculator:Ti:numberArgumentsSRequiresOneValue', '%s requires one value.', operation);
    end
    output = ti92BasicUnaryNumber(operation, varargin{1});
  elseif any(strcmp(operation, binary))
    if numel(varargin) ~= 2
      error('calculator:Ti:numberArgumentsSRequiresTwoValues', '%s requires two values.', operation);
    end
    output = ti92BasicBinaryNumber(operation, varargin{1}, varargin{2});
  elseif strcmp(operation, 'round')
    output = ti92BasicRound(varargin{:});
  elseif strcmp(operation, 'rand')
    output = ti92BasicRandom(varargin{:});
  elseif strcmp(operation, 'randnorm')
    output = ti92BasicRandomNormal(varargin{:});
  elseif strcmp(operation, 'randpoly')
    output = ti92BasicRandomPolynomial(varargin{:});
  else
    error('calculator:Ti:numberOperation', 'Unknown numeric operation.');
  end
end
%=============================================================================
