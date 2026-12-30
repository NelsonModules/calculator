%=============================================================================
function [ok, text, values] = ti92GenerateTableData(expression, first, last, step)
  values = [];
  if step == 0 || (last - first) * step < 0
    ok = false;
    text = 'Step does not move from Start toward End.';
    return
  end
  try
    x = first:step:last;
    if numel(x) > 500
      error('calculator:Ti:tableTooLarge', 'Table is limited to 500 rows.');
    end
    y = eval(char(expression));
    if isscalar(y)
      y = repmat(y, size(x));
    end
    if numel(y) ~= numel(x)
      error('calculator:Ti:tableSizeExpressionReturnOneValue2', 'The expression must return one value per x.');
    end
    values = [x(:), y(:)];
    body = sprintf('%12.8g %12.8g\n', values');
    text = ['       x           y', sprintf('\n'), body];
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end
%=============================================================================
