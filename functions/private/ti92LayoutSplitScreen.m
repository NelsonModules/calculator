%=============================================================================
function state = ti92LayoutSplitScreen(state)
  if ~state.splitOpen
    return
  end
  fig = ancestor(state.controls.input, 'figure');
  size = fig.Position(3:4);
  x = min(620, max(10, size(1) - 430));
  if strcmp(state.splitMode, 'LEFT-RIGHT')
    available = max(240, size(1) - x - 20);
    [firstSize, secondSize] = splitSizes(available - 10, state.splitRatio);
    height = max(260, size(2) - 80);
    state = placePane(state, 1, [x 40 firstSize height]);
    state = placePane(state, 2, [x + firstSize + 10 40 secondSize height]);
  else
    available = max(520, size(2) - 40);
    [firstSize, secondSize] = splitSizes(available - 10, state.splitRatio);
    width = max(300, size(1) - x - 20);
    state = placePane(state, 1, [x 20 + secondSize + 10 width firstSize]);
    state = placePane(state, 2, [x 20 width secondSize]);
  end
  state = ti92ScaleSplitPage(state, 1);
  state = ti92ScaleSplitPage(state, 2);
end

function [first, second] = splitSizes(total, ratio)
  if strcmp(ratio, '1:2')
    first = floor(total / 3);
  elseif strcmp(ratio, '2:1')
    first = floor(2 * total / 3);
  else
    first = floor(total / 2);
  end
  second = total - first;
end

function state = placePane(state, pane, position)
  panel = state.controls.(['splitPanel', int2str(pane)]);
  tabs = state.controls.(['splitTabs', int2str(pane)]);
  button = state.controls.(['splitActivate', int2str(pane)]);
  panel.Position = position;
  button.Position = [8 position(4) - 32 max(40, position(3) - 16) 26];
  tabs.Position = [8 8 max(40, position(3) - 16) max(40, position(4) - 48)];
end
%=============================================================================
