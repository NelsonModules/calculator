%=============================================================================
function state = ti92BuildNumberTheoryTab(state, tabs)
  tab = uitab(tabs, 'Title', '');
  state.controls.numberTheoryTab = tab;
  uilabel(tab, 'Text', 'Number theory', 'FontWeight', 'bold', ...
  'Position', [16 474 180 22]);
  uilabel(tab, 'Text', 'A', 'Position', [16 450 20 22]);
  state.controls.numberTheoryA = uieditfield(tab, ...
  'Value', '84', 'FontName', 'Consolas', 'Position', [40 450 272 26]);
  uilabel(tab, 'Text', 'B', 'Position', [16 414 20 22]);
  state.controls.numberTheoryB = uieditfield(tab, ...
  'Value', '30', 'FontName', 'Consolas', 'Position', [40 414 272 26]);
  labels = {'gcd', 'lcm', 'factor', 'prime?', 'nCr', 'nPr', ...
  'mod', 'quotient', 'divisors', 'next prime', 'previous', 'totient'};
  commands = {'gcd', 'lcm', 'factor', 'isprime', 'nchoosek', 'permutations', ...
  'mod', 'quotient', 'divisors', 'nextprime', 'prevprime', 'totient'};
  for k = 1:numel(labels)
    row = floor((k - 1) / 3);
    column = rem(k - 1, 3);
    uibutton(tab, 'Text', labels{k}, 'FontSize', 9, ...
    'Position', [16 + column * 100 370 - row * 36 92 28], ...
    'ButtonPushedFcn', @(src, event) ti92NumberTheoryCallback(src, commands{k}));
  end
  state.controls.numberTheoryOutput = uitextarea(tab, 'Editable', 'off', ...
  'FontName', 'Consolas', 'Position', [16 48 296 164]);
end
%=============================================================================
