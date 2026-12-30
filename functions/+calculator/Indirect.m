%=============================================================================
function value = Indirect(operation, name, varargin)
  narginchk(2, 3);
  operation = lower(char(operation));
  name = localVariableName(name);
  if strcmp(operation, 'name')
    value = name;
  elseif strcmp(operation, 'get')
    if ~isempty(varargin)
      error('calculator:Ti:indirectionArgumentsIndirectReadsAcceptVariable', 'Indirect reads accept a variable name only.');
    end
    if evalin('base', ['exist(''', name, ''', ''var'')']) == 0
      error('calculator:Ti:variableNotFoundVariableNotFoundS2', 'Variable not found: %s.', name);
    end
    value = evalin('base', name);
  elseif strcmp(operation, 'set')
    if numel(varargin) ~= 1
      error('calculator:Ti:indirectionArgumentsIndirectWritesRequireOne', 'Indirect writes require one value.');
    end
    ti92AssertProgramWrite(name);
    value = varargin{1};
    assignin('base', name, value);
  else
    error('calculator:Ti:indirectionOperation', 'Unknown indirection operation: %s.', operation);
  end
end

function name = localVariableName(value)
  if isstring(value) && isscalar(value)
    value = char(value);
  end
  if ~ischar(value) || size(value, 1) ~= 1
    error('calculator:Ti:indirectionNameIndirectionRequiresScalarText', 'Indirection requires a scalar text variable name.');
  end
  name = strtrim(value);
  if ~isvarname(name)
    error('calculator:Ti:indirectionNameInvalidIndirectVariableName', 'Invalid indirect variable name: %s.', name);
  end
end
%=============================================================================
