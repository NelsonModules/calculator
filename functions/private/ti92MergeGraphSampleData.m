%=============================================================================
function output = ti92MergeGraphSampleData(first, second)
  if isempty(first)
    output = second;
    return
  elseif isempty(second)
    output = first;
    return
  end
  rows = max(size(first, 1), size(second, 1));
  output = NaN(rows, size(first, 2) + size(second, 2));
  output(1:size(first, 1), 1:size(first, 2)) = first;
  columns = size(first, 2) + (1:size(second, 2));
  output(1:size(second, 1), columns) = second;
end
%=============================================================================
