%=============================================================================
% Internal Home history access for calculator expressions.
%=============================================================================
function result = History(operation, varargin)
  persistent answers entries
  if isempty(answers)
    answers = {};
  end
  if isempty(entries)
    entries = {};
  end
  operation = lower(char(operation));
  if strcmp(operation, 'set')
    narginchk(3, 3);
    if ~iscell(varargin{1}) || ~iscell(varargin{2})
      error('calculator:Ti:historyType', 'History storage must use cell arrays.');
    end
    answers = varargin{1};
    entries = varargin{2};
    result = [];
  elseif strcmp(operation, 'clear')
    narginchk(1, 1);
    answers = {};
    entries = {};
    result = [];
  elseif strcmp(operation, 'answers')
    narginchk(1, 1);
    result = answers;
  elseif strcmp(operation, 'entries')
    narginchk(1, 1);
    result = entries;
  elseif strcmp(operation, 'answer')
    index = historyIndex(varargin);
    result = historyItem(answers, index, 'answer');
    if isstruct(result) && isscalar(result) && isfield(result, 'value')
      result = result.value;
    end
  elseif strcmp(operation, 'entry')
    index = historyIndex(varargin);
    result = char(historyItem(entries, index, 'entry'));
  else
    error('calculator:Ti:historyOperation', 'Unknown Home history operation.');
  end
end

function index = historyIndex(arguments)
  if isempty(arguments)
    index = 1;
  elseif numel(arguments) == 1
    index = arguments{1};
  else
    error('calculator:Ti:historyArguments', 'History recall accepts one index.');
  end
  if ~isnumeric(index) || ~isscalar(index) || ~isfinite(index) || ...
      index ~= fix(index) || index < 1 || index > 99
    error('calculator:Ti:historyIndex', 'History index must be an integer from 1 through 99.');
  end
end

function item = historyItem(history, index, kind)
  if index > numel(history)
    error('calculator:Ti:historyRange', 'No %s exists at history index %s.', kind, int2str(index));
  end
  item = history{end - index + 1};
end
%=============================================================================
