%=============================================================================
function expression = ti92SymbolicStatisticsExpression(operation, arguments)
  [columns, matrixOutput] = statisticColumns(arguments{1});
  if isempty(columns)
    error('calculator:Ti:statisticsValuesStatisticsValuesNonemptyList', 'Statistics values must be a nonempty list or matrix.');
  end
  frequencies = cell(size(columns));
  if numel(arguments) == 1
    for column = 1:numel(columns)
      frequencies{column} = repmat({'1'}, size(columns{column}));
    end
  else
    [frequencies, frequencyMatrix] = statisticColumns(arguments{2});
    if frequencyMatrix ~= matrixOutput || ~sameColumnSizes(columns, frequencies)
      error('calculator:Ti:statisticsFrequenciesFrequenciesHaveSameSize', 'Frequencies must have the same size as the values.');
    end
  end
  results = cell(size(columns));
  for column = 1:numel(columns)
    results{column} = statisticExpression(columns{column}, ...
      frequencies{column}, operation);
  end
  if matrixOutput
    expression = ['Matrix([[', strjoin(results, ','), ']])'];
  else
    expression = results{1};
  end
end

function [columns, matrixOutput] = statisticColumns(text)
  text = strtrim(text);
  columns = {};
  matrixOutput = false;
  if startsWith(text, '{') && endsWith(text, '}')
    columns = {ti92SplitArguments(text(2:end - 1), ',')};
    return
  end
  if ~(startsWith(text, '[') && endsWith(text, ']'))
    return
  end
  rows = ti92SplitArguments(text(2:end - 1), ';');
  rowValues = cell(size(rows));
  for row = 1:numel(rows)
    rowValues{row} = ti92SplitArguments(rows{row}, ',');
  end
  if numel(rows) == 1
    columns = {rowValues{1}};
    return
  end
  width = numel(rowValues{1});
  if width == 0 || any(cellfun(@numel, rowValues) ~= width)
    return
  end
  matrixOutput = true;
  columns = cell(1, width);
  for column = 1:width
    columns{column} = cellfun(@(row) row{column}, rowValues, ...
      'UniformOutput', false);
  end
end

function result = sameColumnSizes(first, second)
  result = numel(first) == numel(second);
  if ~result
    return
  end
  for column = 1:numel(first)
    result = result && numel(first{column}) == numel(second{column});
  end
end

function expression = statisticExpression(values, frequencies, operation)
  if numel(values) < 2 || numel(values) ~= numel(frequencies)
    error('calculator:Ti:statisticsCountEachSampleContainAt2', 'Each sample must contain at least two values.');
  end
  weightedValues = cell(size(values));
  for k = 1:numel(values)
    weightedValues{k} = ['(', frequencies{k}, ')*(', values{k}, ')'];
  end
  total = ['(', strjoin(frequencies, '+'), ')'];
  meanValue = ['((', strjoin(weightedValues, '+'), ')/', total, ')'];
  deviations = cell(size(values));
  for k = 1:numel(values)
    deviations{k} = ['(', frequencies{k}, ')*((', values{k}, ')-', ...
      meanValue, ')^2'];
  end
  expression = ['((', strjoin(deviations, '+'), ')/(', total, '-1))'];
  if strcmp(operation, 'stddev')
    expression = ['sqrt(', expression, ')'];
  end
end
%=============================================================================
