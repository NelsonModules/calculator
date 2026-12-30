%=============================================================================
function [coefficients, points] = ti92MedianMedianFit(x, y)
  if numel(x) ~= numel(y) || numel(x) < 3
    error('calculator:Ti:dataSizeMedianMedianRegressionRequires', 'Median-median regression requires at least three paired observations.');
  end
  [x, order] = sort(x(:));
  y = y(order);
  sizes = ti92MedianMedianGroupSizes(numel(x));
  points = zeros(3, 2);
  first = 1;
  for group = 1:3
    indices = first:first + sizes(group) - 1;
    points(group, :) = [median(x(indices)), median(y(indices))];
    first = indices(end) + 1;
  end
  denominator = points(3, 1) - points(1, 1);
  if denominator == 0
    error('calculator:Ti:regressionRankMedianMedianRegressionRequires', 'Median-median regression requires distinct outer X medians.');
  end
  slope = (points(3, 2) - points(1, 2)) / denominator;
  intercept = mean(points(:, 2) - slope * points(:, 1));
  coefficients = [slope; intercept];
end

function sizes = ti92MedianMedianGroupSizes(count)
  base = floor(count / 3);
  remainder = mod(count, 3);
  if remainder == 0
    sizes = [base base base];
  elseif remainder == 1
    sizes = [base base + 1 base];
  else
    sizes = [base + 1 base base + 1];
  end
end
%=============================================================================
