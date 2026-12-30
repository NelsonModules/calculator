%=============================================================================
function [data, rowNames] = ti92CashFlowTableData(schedule)
  if isempty(schedule)
    data = zeros(0, 2);
    rowNames = {};
    return
  end
  data = schedule(:, [2 4]);
  rowNames = cell(size(schedule, 1), 1);
  for k = 1:size(schedule, 1)
    rowNames{k} = num2str(schedule(k, 1));
  end
end
%=============================================================================
