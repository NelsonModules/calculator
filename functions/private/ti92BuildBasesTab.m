%=============================================================================
function state = ti92BuildBasesTab(state, tabs)
  tab = uitab(tabs, 'Title', '');
  state.controls.basesTab = tab;
  uilabel(tab, 'Text', 'Number bases and bit operations', 'FontWeight', 'bold', ...
  'Position', [16 474 250 22]);
  uilabel(tab, 'Text', 'A', 'Position', [16 450 20 22]);
  state.controls.baseA = uieditfield(tab, 'numeric', ...
  'Value', 255, 'Position', [40 450 110 24]);
  uilabel(tab, 'Text', 'B', 'Position', [172 450 20 22]);
  state.controls.baseB = uieditfield(tab, 'numeric', ...
  'Value', 15, 'Position', [196 450 110 24]);
  commands = {'Convert', 'AND', 'OR', 'XOR'};
  tokens = {'convert', 'and', 'or', 'xor'};
  for k = 1:4
    uibutton(tab, 'Text', commands{k}, 'Position', [16 + (k - 1) * 76 408 68 30], ...
    'ButtonPushedFcn', @(src, event) ti92BaseCommand(src, tokens{k}));
  end
  uilabel(tab, 'Text', 'Word', 'Position', [16 372 42 22]);
  state.controls.baseBits = uidropdown(tab, ...
  'Items', {'8', '16', '32'}, 'Value', '32', 'Position', [60 372 68 24]);
  commands = {'NOT A', 'A << B', 'A >> B'};
  tokens = {'not', 'shiftleft', 'shiftright'};
  for k = 1:3
    uibutton(tab, 'Text', commands{k}, 'Position', [140 + (k - 1) * 58 370 54 28], ...
    'FontSize', 8, 'ButtonPushedFcn', ...
    @(src, event) ti92BaseCommand(src, tokens{k}));
  end
  state.controls.baseOutput = uitextarea(tab, 'Editable', 'off', ...
  'FontName', 'Consolas', 'Position', [16 48 296 306]);
end
%=============================================================================
