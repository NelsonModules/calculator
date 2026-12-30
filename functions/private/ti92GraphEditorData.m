%=============================================================================
function [expressions, labels, styles] = ti92GraphEditorData(data, allowEmpty)
  if nargin < 2
    allowEmpty = false;
  end
  if ~iscell(data) || size(data, 2) < 4
    error('calculator:Ti:graphEditorYEditorDataContain', 'Y= editor data must contain On, Name, Expression and Style columns.');
  end
  expressions = {};
  labels = {};
  styles = {};
  supported = {'Line', 'Thick', 'Dashed', 'Dotted', 'Points', 'Both', ...
    'Square', 'Animate', 'Path', 'Above', 'Below'};
  for row = 1:size(data, 1)
    if ~ti92GraphRowEnabled(data{row, 1})
      continue
    end
    name = strtrim(char(data{row, 2}));
    expression = strtrim(char(data{row, 3}));
    style = strtrim(char(data{row, 4}));
    if isempty(name) || ~isvarname(name)
      error('calculator:Ti:graphNameEnabledFunctionsRequireValid', 'Enabled functions require valid names.');
    elseif any(strcmp(labels, name))
      error('calculator:Ti:graphNameEnabledFunctionNamesUnique', 'Enabled function names must be unique.');
    elseif isempty(expression)
      error('calculator:Ti:graphExpression', 'Enabled function %s requires an expression.', name);
    end
    index = find(strcmpi(supported, style), 1);
    if isempty(index)
      error('calculator:Ti:graphStyleUnsupportedGraphStyleS', 'Unsupported graph style: %s', style);
    end
    expressions{end + 1} = expression;
    labels{end + 1} = name;
    styles{end + 1} = supported{index};
  end
  if isempty(expressions) && ~allowEmpty
    error('calculator:Ti:graphEditorEnableAtLeastOne', 'Enable at least one Y= function.');
  end
end

function enabled = ti92GraphRowEnabled(value)
  if islogical(value) || isnumeric(value)
    enabled = isscalar(value) && value ~= 0;
  else
    text = lower(strtrim(char(value)));
    enabled = any(strcmp(text, {'true', 'on', 'yes', '1'}));
  end
end
%=============================================================================
