%=============================================================================
function [ok, text, result] = ti92ApplyDataFormula(data, targetColumn, expression)
  result = data;
  try
    if ~isnumeric(data) || isempty(data)
      error('calculator:Ti:dataFormulaType', 'Column formulas require numeric data.');
    end
    rows = size(data, 1);
    for k = 1:size(data, 2)
      eval(['c', num2str(k), ' = data(:, k);']);
    end
    row = (1:rows)';
    value = eval(char(expression));
    if isscalar(value)
      value = repmat(value, rows, 1);
    end
    if ~isnumeric(value) || numel(value) ~= rows
      error('calculator:Ti:dataFormulaSize', 'A column formula must return one numeric value per row.');
    end
    if targetColumn > size(result, 2)
      result(:, end + 1:targetColumn) = 0;
    end
    result(:, targetColumn) = value(:);
    text = ['Updated c', num2str(targetColumn)];
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end
%=============================================================================
