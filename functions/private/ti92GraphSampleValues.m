%=============================================================================
function values = ti92GraphSampleValues(expression, samples)
  try
    values = ti92GraphExpressionValue(expression, samples);
    if ~isnumeric(values) || numel(values) ~= numel(samples)
      error('calculator:Ti:graphSizeInvalidVectorizedGraphResult', 'Invalid vectorized graph result.');
    end
    values = reshape(values, size(samples));
  catch
    values = zeros(size(samples));
    for k = 1:numel(samples)
      value = ti92GraphExpressionValue(expression, samples(k));
      if ~isnumeric(value) || ~isscalar(value)
        error('calculator:Ti:graphSizeGraphExpressionReturnOne', 'A graph expression must return one value per x.');
      end
      values(k) = value;
    end
  end
end
%=============================================================================
