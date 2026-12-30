%=============================================================================
function [labels, data] = ti92RenderStatPlots(ax, state)
  labels = {};
  data = [];
  if ~isfield(state, 'statPlots')
    return
  end
  for k = 1:numel(state.statPlots)
    definition = state.statPlots(k);
    if ~definition.defined || ~definition.enabled
      continue
    end
    [x, y] = ti92StatPlotValues(state, definition);
    if isempty(y)
      currentData = x(:);
    else
      currentData = [x(:), y(:)];
    end
    data = ti92MergeGraphSampleData(data, currentData);
    label = ['Plot ', num2str(k)];
    if definition.type == 1
      plot(ax, x, y, ti92StatPlotMarker(definition.mark), ...
      'LineStyle', 'none', 'MarkerSize', 6, 'DisplayName', label);
    elseif definition.type == 2
      plot(ax, x, y, ['-', ti92StatPlotMarker(definition.mark)], ...
      'MarkerSize', 5, 'DisplayName', label);
    elseif definition.type == 4
      histogram(ax, x, 'BinWidth', definition.bucketSize, 'DisplayName', label);
    else
      boxchart(ax, x, 'DisplayName', label);
    end
    labels{end + 1} = label;
  end
end

function [x, y] = ti92StatPlotValues(state, definition)
  x = ti92StatPlotArgument(state, definition.xExpression);
  y = [];
  if ~isempty(definition.yExpression)
    y = ti92StatPlotArgument(state, definition.yExpression);
  end
  count = numel(x);
  if definition.type <= 2 && numel(y) ~= count
    error('calculator:Ti:plotDataSize', 'Scatter and xyline plot lists must have equal lengths.');
  end
  indices = ti92StatPlotIndices(state, definition, count);
  x = x(indices);
  if ~isempty(y)
    y = y(indices);
  end
end

function value = ti92StatPlotArgument(state, expression)
  token = lower(strtrim(char(expression)));
  match = regexp(token, '^c([1-9][0-9]?)$', 'tokens', 'once');
  if ~isempty(match)
    column = str2double(match{1});
    data = state.controls.dataTable.Data;
    if column > size(data, 2)
      error('calculator:Ti:plotColumn', 'Data column %s does not exist.', token);
    end
    value = data(:, column);
  else
    value = ti92DataArgumentValue(expression);
  end
  if ~isnumeric(value) || ~isreal(value) || ~isvector(value) || isempty(value)
    error('calculator:Ti:plotDataStatPlotDataNonempty', 'Stat plot data must be a nonempty real vector.');
  end
  value = value(:);
end

function indices = ti92StatPlotIndices(state, definition, count)
  frequency = ones(count, 1);
  selected = true(count, 1);
  if ~isempty(definition.frequencyExpression)
    frequency = ti92StatPlotArgument(state, definition.frequencyExpression);
  end
  if numel(frequency) ~= count || any(frequency < 0) || ...
      any(frequency ~= round(frequency))
    error('calculator:Ti:plotFrequency', 'Plot frequencies must be nonnegative integers matching the data.');
  end
  if ~isempty(definition.categoryExpression)
    categories = ti92DataArgumentValue(definition.categoryExpression);
    included = ti92DataArgumentValue(definition.includeCategoryExpression);
    if numel(categories) ~= count
      error('calculator:Ti:plotCategory', 'Plot categories must match the data.');
    end
    selected = ismember(categories(:), included(:));
  end
  indices = zeros(sum(frequency(selected)), 1);
  offset = 0;
  for k = 1:count
    repetitions = frequency(k) * selected(k);
    indices(offset + (1:repetitions)) = k;
    offset = offset + repetitions;
  end
  if isempty(indices)
    error('calculator:Ti:plotDataPlotOptionsSelectNo', 'Plot options select no observations.');
  end
end

function marker = ti92StatPlotMarker(mark)
  markers = {'s', 'x', '+', 'd', '.'};
  marker = markers{mark};
end
%=============================================================================
