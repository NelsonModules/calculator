%=============================================================================
function [ok, text, point] = ti92GraphMeasureData(expression, xmin, xmax, x0, command)
  point = [];
  try
    expressions = strsplit(char(expression), ';');
    first = strtrim(expressions{1});
    if strcmp(command, 'value')
      value = ti92GraphExpressionValue(first, x0);
      point = [x0 value];
      text = sprintf('value: x = %.12g, y = %.12g', point);
    elseif strcmp(command, 'derivative')
      value = ti92GraphDerivative(@(x) ti92GraphExpressionValue(first, x), x0);
      point = [x0 value];
      text = sprintf('derivative at %.12g = %.12g', point);
    elseif strcmp(command, 'integral')
      value = integral(@(x) ti92GraphExpressionValue(first, x), xmin, x0);
      point = [x0 value];
      text = sprintf('integral [%.12g, %.12g] = %.12g', xmin, x0, value);
    elseif strcmp(command, 'intersection')
      if numel(expressions) < 2
        error('calculator:Ti:intersectionCount', 'Intersection requires two functions.');
      end
      second = strtrim(expressions{2});
      difference = @(x) ti92GraphExpressionValue(first, x) - ...
      ti92GraphExpressionValue(second, x);
      root = ti92FindGraphRoot(difference, xmin, xmax, x0);
      value = ti92GraphExpressionValue(first, root);
      point = [root value];
      text = sprintf('intersection: x = %.12g, y = %.12g', point);
    elseif strcmp(command, 'tangent')
      fn = @(x) ti92GraphExpressionValue(first, x);
      value = fn(x0);
      slope = ti92GraphDerivative(fn, x0);
      point = [x0 value slope];
      text = sprintf('tangent: y = %.12g*(x - %.12g) + %.12g', slope, x0, value);
    else
      error('calculator:Ti:graphMeasure', 'Unknown graph measurement: %s', command);
    end
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end
%=============================================================================
