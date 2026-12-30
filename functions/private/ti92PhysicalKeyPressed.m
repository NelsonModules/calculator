%=============================================================================
function ti92PhysicalKeyPressed(source, event)
  if isempty(source) || ~isgraphics(source)
    return
  end
  state = source.UserData;
  key = lower(char(event.Key));
  calculator.GetKey(ti92PhysicalKeyCode(event, key));
  token = '';
  functionKeys = {'f1', 'f2', 'f3', 'f4', 'f5', 'f6', 'f7', 'f8'};
  index = find(strcmp(key, functionKeys), 1);
  if strcmp(key, 'tab') && state.splitOpen
    state.splitActivePane = 3 - state.splitActivePane;
    state = ti92UpdateSplitActive(state);
    source.UserData = state;
    return
  elseif ~isempty(index)
    ti92FunctionKeyPressed(state.controls.functionKeys{index}, event, index);
    return
  elseif strcmp(key, 'escape') || strcmp(key, 'esc')
    if state.appOpen
      token = 'HOME';
    else
      token = 'CLR';
    end
  elseif strcmp(key, 'home')
    token = 'HOME';
  elseif state.diamondMode && any(strcmp(key, {'leftarrow', 'left'}))
    token = '<';
  elseif state.diamondMode && any(strcmp(key, {'rightarrow', 'right'}))
    token = '>';
  elseif ~state.appOpen && any(strcmp(key, {'return', 'enter'}))
    token = 'ENTER';
  elseif ~state.appOpen && any(strcmp(key, {'uparrow', 'up'}))
    token = 'UP';
  elseif ~state.appOpen && any(strcmp(key, {'downarrow', 'down'}))
    token = 'DN';
  end
  if ~isempty(token)
    ti92KeyPressed(state.controls.input, event, token);
  end
end

function code = ti92PhysicalKeyCode(event, key)
  character = '';
  if isstruct(event) && isfield(event, 'Character')
    character = char(event.Character);
  elseif ~isstruct(event) && isprop(event, 'Character')
    character = char(event.Character);
  end
  if ~isempty(character)
    code = double(character(1));
    return
  end
  names = {'return', 'enter', 'escape', 'esc', 'leftarrow', 'left', ...
  'rightarrow', 'right', 'uparrow', 'up', 'downarrow', 'down'};
  codes = [13 13 27 27 28 28 29 29 30 30 31 31];
  index = find(strcmp(key, names), 1);
  if isempty(index)
    code = 0;
  else
    code = codes(index);
  end
end
%=============================================================================
