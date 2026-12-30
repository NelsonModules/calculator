%=============================================================================
function state = ti92DefineStatPlot(state, arguments)
  ti92RequireVariableArgumentCount(arguments, 3, 9, 'NewPlot');
  index = ti92StatPlotInteger(arguments{1}, 1, 9, 'Plot number');
  type = ti92StatPlotInteger(arguments{2}, 1, 5, 'Plot type');
  definition = ti92DefaultStatPlots();
  definition = definition(1);
  definition.defined = true;
  definition.enabled = true;
  definition.type = type;
  definition.xExpression = ti92RequiredPlotExpression(arguments{3}, 'X list');
  fields = {'yExpression', 'frequencyExpression', 'categoryExpression', ...
  'includeCategoryExpression'};
  for k = 1:numel(fields)
    argumentIndex = k + 3;
    if numel(arguments) >= argumentIndex
      definition.(fields{k}) = strtrim(char(arguments{argumentIndex}));
    end
  end
  if numel(arguments) >= 8 && ~isempty(arguments{8})
    definition.mark = ti92StatPlotInteger(arguments{8}, 1, 5, 'Plot mark');
  end
  if numel(arguments) >= 9 && ~isempty(arguments{9})
    definition.bucketSize = ti92DataArgumentValue(arguments{9});
    if ~isnumeric(definition.bucketSize) || ~isscalar(definition.bucketSize) || ...
        ~isfinite(definition.bucketSize) || definition.bucketSize <= 0
      error('calculator:Ti:plotBucket', 'Histogram bucket size must be positive.');
    end
  end
  if type <= 2 && isempty(definition.yExpression)
    error('calculator:Ti:plotYData', 'Scatter and xyline plots require a Y list.');
  end
  state.statPlots(index) = definition;
end

function value = ti92StatPlotInteger(text, first, last, label)
  value = ti92DataArgumentValue(text);
  if ~isnumeric(value) || ~isscalar(value) || ~isfinite(value) || ...
      value ~= round(value) || value < first || value > last
    error('calculator:Ti:plotDefinitionSIntegerFromS', '%s must be an integer from %s through %s.', label, num2str(first), num2str(last));
  end
end

function expression = ti92RequiredPlotExpression(text, label)
  expression = strtrim(char(text));
  if isempty(expression)
    error('calculator:Ti:plotDefinitionSCannotEmpty', '%s cannot be empty.', label);
  end
end
%=============================================================================
