%=============================================================================
function [frequency, mask] = ti92ProgramStatisticsOptions(arguments, count, label)
  frequency = ones(count, 1);
  mask = true(count, 1);
  if numel(arguments) >= 3 && ~isempty(arguments{3})
    frequency = ti92NumericStatArgument(arguments{3}, [label, ' frequency']);
  end
  if numel(arguments) >= 4 && ~isempty(arguments{4})
    categories = ti92DataArgumentValue(arguments{4});
    if numel(categories) ~= count
      error('calculator:Ti:statisticsCategorySCategoryDataMatch', '%s category data must match the X and Y data length.', label);
    end
    if numel(arguments) < 5 || isempty(arguments{5})
      error('calculator:Ti:statisticsCategorySCategoryDataRequires', '%s category data requires an inclusion list.', label);
    end
    included = ti92DataArgumentValue(arguments{5});
    mask = ismember(categories(:), included(:));
  end
end
%=============================================================================
