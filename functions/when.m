%=============================================================================
function output = when(condition, trueResult, varargin)
  narginchk(2, 4);
  if ~(isnumeric(condition) || islogical(condition)) || ~isreal(condition)
    error('calculator:Ti:whenCondition', 'The condition must be a real numeric or logical value.');
  end
  falseResult = [];
  unknownResult = [];
  if ~isempty(varargin)
    falseResult = varargin{1};
  end
  if numel(varargin) > 1
    unknownResult = varargin{2};
  end
  if isscalar(condition)
    output = ti92ScalarConditional(condition, trueResult, ...
    falseResult, unknownResult, numel(varargin));
    return
  end
  trueValues = ti92ConditionalValues(trueResult, size(condition), 'true');
  falseValues = ti92ConditionalFallback(falseResult, size(condition), ...
  numel(varargin) >= 1, 'false');
  unknownValues = ti92ConditionalFallback(unknownResult, size(condition), ...
  numel(varargin) >= 2, 'unknown');
  output = falseValues;
  trueMask = ~isnan(condition) & condition ~= 0;
  unknownMask = isnan(condition);
  output(trueMask) = trueValues(trueMask);
  output(unknownMask) = unknownValues(unknownMask);
end

function output = ti92ScalarConditional(condition, trueResult, ...
    falseResult, unknownResult, optionalCount)
  if isnan(condition)
    if optionalCount >= 2
      output = unknownResult;
    else
      output = NaN;
    end
  elseif condition ~= 0
    output = trueResult;
  elseif optionalCount >= 1
    output = falseResult;
  else
    output = NaN;
  end
end

function values = ti92ConditionalFallback(value, targetSize, supplied, label)
  if supplied
    values = ti92ConditionalValues(value, targetSize, label);
  else
    values = NaN(targetSize);
  end
end

function values = ti92ConditionalValues(value, targetSize, label)
  if ~(isnumeric(value) || islogical(value))
    error('calculator:Ti:whenResult', 'Array %s results must be numeric or logical.', label);
  elseif isscalar(value)
    values = repmat(value, targetSize);
  elseif isequal(size(value), targetSize)
    values = value;
  else
    error('calculator:Ti:whenSize', 'Array %s results must be scalar or match the condition size.', label);
  end
end
%=============================================================================
