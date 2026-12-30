%=============================================================================
function result = System(operation, varargin)
  narginchk(1, 3);
  operation = lower(char(operation));
  if strcmp(operation, 'assertwrite')
    ti92AssertProgramWrite(varargin{:});
    result = [];
    return
  elseif strcmp(operation, 'syncwrite')
    result = ti92SyncProgramWrite(varargin{:});
    return
  end
  fig = ti92ActiveProgramFigure();
  state = fig.UserData;
  if strcmp(operation, 'getgraphvar')
    [state, result] = ti92GetProgramGraphVariable(state, varargin);
  elseif strcmp(operation, 'setgraphvar')
    [state, result] = ti92SetProgramGraphVariable(state, varargin);
  elseif any(strcmp(operation, {'execute', 'query'}))
    [state, result] = ti92RunApplicationCommand(state, varargin);
  elseif strcmp(operation, 'newprob')
    if ~isempty(varargin)
      error('calculator:Ti:systemArgumentsNewprobDoesNotAccept', 'NewProb does not accept arguments.');
    end
    [state, unused] = ti92NewProblem(state);
    result = 'Done';
  elseif strcmp(operation, 'clearhome')
    if ~isempty(varargin)
      error('calculator:Ti:systemArgumentsClrhomeDoesNotAccept', 'ClrHome does not accept arguments.');
    end
    state = ti92ClearHomeState(state);
    result = 'Done';
  else
    [command, arguments] = ti92SystemOperation(operation, varargin);
    [state, text, value] = ...
    ti92ExecuteVariableCommand(state, command, arguments);
    if isempty(value)
      result = text;
    else
      result = value;
    end
  end
  fig.UserData = state;
end
%=============================================================================
