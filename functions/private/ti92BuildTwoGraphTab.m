%=============================================================================
function state = ti92BuildTwoGraphTab(state, tabs)
  tab = uitab(tabs, 'Title', '');
  state.controls.twoGraphTab = tab;
  uilabel(tab, 'Text', 'Two Graph', 'FontWeight', 'bold', ...
  'Position', [14 474 96 22]);
  uibutton(tab, 'Text', 'Plot both', 'FontWeight', 'bold', ...
  'Position', [230 472 82 26], ...
  'ButtonPushedFcn', @(src, event) ti92TwoGraphCallback(src, event, 'plotboth'));
  state = ti92BuildTwoGraphPane(state, tab, 1, 444, 286, 'sin(x)');
  state = ti92BuildTwoGraphPane(state, tab, 2, 228, 70, 'cos(x)');
  labels = {'1 > 2', '2 > 1', 'Swap', 'From Y', 'To Y'};
  actions = {'copy12', 'copy21', 'swap', 'fromy', 'toy'};
  widths = [52 52 50 60 50];
  x = 14;
  for k = 1:numel(labels)
    uibutton(tab, 'Text', labels{k}, 'FontSize', 8, ...
    'Position', [x 14 widths(k) 26], ...
    'ButtonPushedFcn', @(src, event) ti92TwoGraphCallback(src, event, actions{k}));
    x = x + widths(k) + 6;
  end
  state.controls.twoGraphStatus = uilabel(tab, 'Text', 'Graph 1 active', ...
  'HorizontalAlignment', 'right', 'FontWeight', 'bold', ...
  'Position', [112 474 108 22]);
  state = ti92UpdateTwoGraphSelection(state, 1);
end

function state = ti92BuildTwoGraphPane(state, tab, index, editorY, canvasY, expression)
  suffix = num2str(index);
  uilabel(tab, 'Text', ['Y', suffix], 'FontWeight', 'bold', ...
  'Position', [14 editorY 22 22]);
  state.controls.(['twoGraphExpression', suffix]) = uieditfield(tab, ...
  'Value', expression, 'FontName', 'Consolas', ...
  'Position', [38 editorY 204 24]);
  uibutton(tab, 'Text', 'Plot', 'Position', [248 editorY 64 24], ...
  'ButtonPushedFcn', @(src, event) ti92TwoGraphCallback(src, event, ...
  ['plot', suffix]));
  state = ti92BuildTwoGraphBounds(state, tab, index, editorY - 30);
  canvas = uibutton(tab, 'Text', '', 'Icon', ti92TwoGraphPlaceholder(), ...
  'Position', [14 canvasY 298 130], 'Tooltip', ['Select graph ', suffix], ...
  'ButtonPushedFcn', @(src, event) ti92TwoGraphCallback(src, event, ...
  ['select', suffix]));
  state.controls.(['twoGraphCanvas', suffix]) = canvas;
end

function state = ti92BuildTwoGraphBounds(state, tab, index, y)
  suffix = num2str(index);
  labels = {'X', 'to', 'Y', 'to'};
  positions = {[14 y 14 22], [82 y 18 22], [158 y 14 22], [226 y 18 22]};
  for k = 1:numel(labels)
    uilabel(tab, 'Text', labels{k}, 'Position', positions{k});
  end
  names = {['twoGraphXMin', suffix], ['twoGraphXMax', suffix], ...
    ['twoGraphYMin', suffix], ['twoGraphYMax', suffix]};
  x = [28 100 172 244];
  values = [-10 10 -10 10];
  for k = 1:4
    state.controls.(names{k}) = uieditfield(tab, 'numeric', ...
    'Value', values(k), 'Position', [x(k) y 54 24]);
  end
end
%=============================================================================
