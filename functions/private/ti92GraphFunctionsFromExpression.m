%=============================================================================
function data = ti92GraphFunctionsFromExpression(expression, previous, defaultStyle)
  parts = strsplit(char(expression), ';');
  count = max(6, numel(parts));
  data = cell(count, 4);
  defaults = {'Line', 'Dashed', 'Points', 'Both', 'Dotted', 'Thick'};
  for k = 1:count
    data{k, 1} = false;
    data{k, 2} = ['y', num2str(k)];
    data{k, 3} = '';
    data{k, 4} = defaults{rem(k - 1, numel(defaults)) + 1};
    if nargin >= 2 && iscell(previous) && size(previous, 1) >= k && ...
        size(previous, 2) >= 4 && ~isempty(previous{k, 4})
      data{k, 4} = char(previous{k, 4});
    end
    if nargin >= 3
      data{k, 4} = char(defaultStyle);
    end
  end
  for k = 1:numel(parts)
    value = strtrim(parts{k});
    if ~isempty(value)
      data{k, 1} = true;
      data{k, 3} = value;
    end
  end
end
%=============================================================================
