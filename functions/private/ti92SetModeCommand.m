%=============================================================================
function [state, previous] = ti92SetModeCommand(state, arguments)
  if numel(arguments) == 2
    pairs = {ti92GraphDrawingTextArgument(arguments{1}), ...
      ti92GraphDrawingTextArgument(arguments{2})};
  elseif numel(arguments) == 1
    pairs = ti92EvaluateModePairs(arguments{1});
  else
    error('calculator:Ti:setModeSetmodeExpectsPairList', 'setMode expects a pair or a list of pairs.');
  end
  previous = cell(size(pairs, 1), 2);
  splitChanged = false;
  for k = 1:size(pairs, 1)
    mode = char(pairs{k, 1});
    setting = char(pairs{k, 2});
    key = ti92ModeKey(mode);
    previous(k, :) = {mode, ti92ModeValue(state, key)};
    [state, changed] = ti92SetModeValue(state, key, setting);
    splitChanged = splitChanged || changed;
  end
  if splitChanged
    state = ti92ApplyModeSplit(state);
  end
  if size(previous, 1) == 1
    previous = previous{1, 2};
  end
end

function pairs = ti92EvaluateModePairs(expression)
  try
    pairs = evalin('base', char(expression));
  catch
    error('calculator:Ti:setModeUnableEvaluateModeList', 'Unable to evaluate the mode list.');
  end
  if ~iscell(pairs)
    error('calculator:Ti:setModeModeListCellArray', 'The mode list must be a cell array.');
  end
  if size(pairs, 2) ~= 2
    flat = pairs(:).';
    if rem(numel(flat), 2) ~= 0
      error('calculator:Ti:setModeModeListContainPairs', 'The mode list must contain pairs.');
    end
    pairs = reshape(flat, 2, []).';
  end
  for k = 1:numel(pairs)
    if ~(ischar(pairs{k}) || (isstring(pairs{k}) && isscalar(pairs{k})))
      error('calculator:Ti:setModeModePairsContainText', 'Mode pairs must contain text values.');
    end
  end
end
%=============================================================================
