%=============================================================================
function text = ti92FormatSolverResult(command, result)
  if ischar(result) || isstring(result)
    text = char(result);
  elseif isstruct(result)
    text = ti92FormatSolverStruct(result);
  elseif ~isnumeric(result) && ~islogical(result)
    text = ti92FormatValue(result);
  elseif isempty(result)
    text = 'No result';
  elseif ismatrix(result) && size(result, 1) > 1 && size(result, 2) > 1
    text = ti92FormatSolverMatrix(command, result);
  else
    text = ti92FormatValue(result);
  end
end

function text = ti92FormatSolverStruct(value)
  names = fieldnames(value);
  lines = cell(1, numel(names));
  for k = 1:numel(names)
    fieldValue = value.(names{k});
    if islogical(fieldValue)
      fieldText = mat2str(fieldValue);
    elseif isnumeric(fieldValue)
      fieldText = ti92FormatValue(fieldValue);
    else
      fieldText = char(fieldValue);
    end
    lines{k} = [names{k}, ': ', fieldText];
  end
  text = strjoin(lines, sprintf('\n'));
end

function text = ti92FormatSolverMatrix(command, value)
  header = '';
  if any(strcmp(command, {'newton', 'secant', 'fixedpoint'}))
    header = 'iter  estimate  residual';
  elseif strcmp(command, 'bisection')
    header = 'iter  midpoint  residual  width';
  elseif strcmp(command, 'systemtable')
    header = 'iter  residual  variables';
  end
  lines = cell(1, size(value, 1));
  for row = 1:size(value, 1)
    parts = cell(1, size(value, 2));
    for column = 1:size(value, 2)
      parts{column} = sprintf('%.6g', value(row, column));
    end
    lines{row} = strjoin(parts, '  ');
  end
  if isempty(header)
    text = strjoin(lines, sprintf('\n'));
  else
    text = [header, sprintf('\n'), strjoin(lines, sprintf('\n'))];
  end
end
%=============================================================================
