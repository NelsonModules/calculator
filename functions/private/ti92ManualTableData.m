%=============================================================================
function [ok, text, values] = ti92ManualTableData(values, expression, xValue)
  try
    if ~isempty(values) && (~isnumeric(values) || size(values, 2) ~= 2)
      error('calculator:Ti:manualTableData', 'Manual table data must have two columns.');
    end
    [rowOk, rowText, row] = ti92GenerateTableData(expression, xValue, xValue, 1);
    if ~rowOk
      error('calculator:Ti:manualTableExpression', rowText);
    end
    if isempty(values)
      values = row;
      replaced = false;
    else
      tolerance = 8 * eps(max(1, abs(xValue)));
      index = find(abs(values(:, 1) - xValue) <= tolerance, 1);
      replaced = ~isempty(index);
      if replaced
        values(index, :) = row;
      else
        if size(values, 1) >= 500
          error('calculator:Ti:tableTooLarge', 'Table is limited to 500 rows.');
        end
        values(end + 1, :) = row;
      end
      [unused, order] = sort(values(:, 1));
      values = values(order, :);
    end
    if replaced
      action = 'replaced';
    else
      action = 'added';
    end
    text = ['x = ', num2str(xValue, 12), ' ', action, '.'];
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end
%=============================================================================
