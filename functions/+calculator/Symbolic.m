%=============================================================================
% Symbolic runtime used by calculator-style Home and program expressions.
%=============================================================================
function output = Symbolic(operation, expression, varargin)
  narginchk(2, 5);
  if ~(ischar(expression) || (isstring(expression) && isscalar(expression)))
    if isnumeric(expression) || islogical(expression)
      expression = mat2str(expression, 17);
    else
      error('calculator:Ti:symbolicExpression', 'Symbolic operations require expression text or numeric values.');
    end
  end
  variable = '';
  point = '0';
  secondary = '0';
  if ~isempty(varargin)
    variable = char(varargin{1});
  end
  if numel(varargin) > 1
    point = char(string(varargin{2}));
  end
  if numel(varargin) > 2
    secondary = char(string(varargin{3}));
  end
  variableListAllowed = any(strcmpi(char(operation), {'solvereal', 'zerosreal'}));
  if ~isempty(variable) && ~isvarname(variable) && ~variableListAllowed
    error('calculator:Ti:symbolicVariable', 'Symbolic operations require a valid variable name.');
  end
  [ok, text] = ti92SymbolicEvaluate(char(expression), char(operation), ...
  variable, point, secondary);
  if ~ok
    error('calculator:Ti:symbolicEvaluation', text);
  end
  numeric = any(strcmpi(char(operation), ...
  {'nsolve', 'nint', 'arclen', 'with', 'approxdirect'}));
  number = str2double(text);
  if numeric && ~isnan(number)
    output = number;
  elseif strcmpi(char(operation), 'nsolve')
    if isnan(number)
      error('calculator:Ti:nSolveResult', 'nSolve did not return a real number.');
    end
  else
    output = text;
  end
end
%=============================================================================
