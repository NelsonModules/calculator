%=============================================================================
function ti92BuildSystemKeys(fig)
  labels = {'2nd', 'MODE', 'APPS', 'DIAM'; ...
  'SIN', 'COS', 'TAN', '^'; 'SQRT', 'LOG', 'EXP', 'VAR'};
  tokens = {'SECOND', 'MODE', 'APPS', 'DIAM'; ...
  'sin(', 'cos(', 'tan(', '^'; 'sqrt(', 'log(', 'exp(', 'ans'};
  tokens{3, 4} = 'VARS';
  for r = 1:size(labels, 1)
    for c = 1:size(labels, 2)
      bg = [0.07 0.10 0.11];
      fg = [0.95 0.97 0.92];
      if c == 3 && r == 1
        bg = [0.34 0.48 0.70];
        fg = [0.95 0.98 1.00];
      end
      uibutton(fig, 'Text', labels{r, c}, 'FontSize', 9, 'FontWeight', 'bold', ...
      'BackgroundColor', bg, 'FontColor', fg, ...
      'Position', [746 + (c - 1) * 60 452 - (r - 1) * 38 48 26], ...
      'ButtonPushedFcn', @(src, event) ti92KeyPressed(src, event, tokens{r, c}));
    end
  end
end
%=============================================================================
