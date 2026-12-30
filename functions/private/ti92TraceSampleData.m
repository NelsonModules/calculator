%=============================================================================
function data = ti92TraceSampleData(traceX, traceY)
  data = [];
  for k = 1:numel(traceX)
    series = [traceX{k}(:), traceY{k}(:)];
    data = ti92MergeGraphSampleData(data, series);
  end
end
%=============================================================================
