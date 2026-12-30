%=============================================================================
function expression = ti92BasicExpression(expression, angleMode, symbolicMode)
  if nargin < 2
    angleMode = ti92BasicAngleMode();
  end
  if nargin < 3
    symbolicMode = false;
  end
  expression = strtrim(expression);
  ti92RejectUnsupportedFeatures(expression);
  expression = ti92RewriteDmsLiterals(expression, angleMode);
  expression = ti92RewriteImplicitMultiplication(expression);
  expression = ti92RewriteSymbolicInspectorCalls(expression);
  expression = ti92RewritePowerCalls(expression, symbolicMode);
  expression = ti92RewriteSpecialConstants(expression, symbolicMode);
  if symbolicMode
    expression = ti92RewriteComplexCalls(expression);
  else
    expression = ti92RewriteLogCalls(expression, false);
  end
  expression = ti92RewriteBasicApplicationQueries(expression);
  expression = ti92RewriteAverageRateCalls(expression);
  expression = ti92RewriteWithOperator(expression);
  symbolicLogic = symbolicMode && ti92ContainsBooleanRelation(expression);
  expression = ti92RewriteBitwiseOperators(expression, symbolicLogic);
  [segments, quoted] = ti92ExpressionSegments(expression);
  replacements = {'newList', 'ti92NewList'; 'identity', 'eye'; ...
  'randMat', 'ti92RandMatrix'; 'deltaList', 'diff'; 'cumSum', 'cumsum'; ...
  'dim', 'ti92BasicDim'; 'ceiling', 'ceil'; 'isPrime', 'isprime'; ...
  'getKey', 'calculator.GetKey'; 'expr', 'calculator.Expr'; ...
  'string', 'calculator.String'; 'format', 'calculator.Format'};
  textFunctions = {'left', 'right', 'mid', 'inString', ...
  'char', 'ord', 'rotate', 'shift'};
  matrixFunctions = {'augment', 'list4mat', 'mat4list', 'newMat', ...
  'colDim', 'rowDim', 'colNorm', 'rowNorm', 'norm', 'mRow', ...
  'mRowAdd', 'rowAdd', 'rowSwap', 'ref', 'rref', 'polyEval', ...
  'unitV', 'crossP', 'dotP', 'subMat', 'simult', 'eigVl', 'eigVc', ...
  'sum', 'product'};
  numberFunctions = {'int', 'intDiv', 'iPart', 'fPart', 'remain', ...
  'round', 'nCr', 'nPr', 'randNorm', 'randPoly'};
  for segmentIndex = 1:numel(segments)
    if quoted(segmentIndex)
      continue
    end
    segment = strrep(segments{segmentIndex}, '{', '[');
    segment = strrep(segment, '}', ']');
    segment = strrep(segment, '&', '+');
    segment = ti92RewriteBaseLiterals(segment);
    segment = ti92RewritePercentOperator(segment);
    segment = ti92RewriteAngleUnitCalls(segment, angleMode);
    segment = ti92RewriteFactorialOperator(segment);
    segment = ti92RewriteTrigCalls(segment, angleMode);
    segment = ti92RewriteAngleCalls(segment, angleMode);
    segment = regexprep(segment, '(?i)(?<![.\w])stdDev\s*\(', ...
      'calculator.Statistics(''stddev'', ');
    segment = regexprep(segment, '(?i)(?<![.\w])variance\s*\(', ...
      'calculator.Statistics(''variance'', ');
    segment = regexprep(segment, ...
    '(?i)(?<![.\w])augment\(\s*([A-Za-z][A-Za-z0-9_]*)\s*;\s*([A-Za-z][A-Za-z0-9_]*)\s*\)', ...
    'calculator.Matrix(''augmentrows'', $1, $2)');
    segment = regexprep(segment, '(?i)(?<![.\w])rand\s*\(\s*\)', ...
    'calculator.Number(''rand'')');
    segment = regexprep(segment, ...
    '(?i)(?<![.\w])randPoly\(\s*([A-Za-z][A-Za-z0-9_]*)\s*,', ...
    'calculator.Number(''randpoly'', ''$1'', ');
    segment = regexprep(segment, '(?i)(?<![.\w])getFold\s*\(\s*\)', ...
    'calculator.System(''getfold'')');
    segment = regexprep(segment, ...
    '(?i)(?<![.\w])getType\s*\(\s*([A-Za-z][A-Za-z0-9_]*)\s*\)', ...
    'calculator.System(''gettype'', ''$1'')');
    segment = regexprep(segment, ...
    '(?i)(?<![.\w])setFold\s*\(\s*(#[A-Za-z][A-Za-z0-9_]*|[A-Za-z][A-Za-z0-9_]*)\s*\)', ...
    'calculator.System(''setfold'', ''$1'')');
    for k = 1:size(replacements, 1)
      pattern = ['(?i)(?<![.\w])', replacements{k, 1}, '\s*\('];
      segment = regexprep(segment, pattern, [replacements{k, 2}, '(']);
    end
    for k = 1:numel(textFunctions)
      pattern = ['(?i)(?<![.\w])', textFunctions{k}, '\s*\('];
      replacement = ['calculator.Text(''', lower(textFunctions{k}), ''', '];
      segment = regexprep(segment, pattern, replacement);
    end
    for k = 1:numel(matrixFunctions)
      pattern = ['(?i)(?<![.\w])', matrixFunctions{k}, '\s*\('];
      replacement = ['calculator.Matrix(''', lower(matrixFunctions{k}), ''', '];
      segment = regexprep(segment, pattern, replacement);
    end
    for k = 1:numel(numberFunctions)
      pattern = ['(?i)(?<![.\w])', numberFunctions{k}, '\s*\('];
      replacement = ['calculator.Number(''', lower(numberFunctions{k}), ''', '];
      segment = regexprep(segment, pattern, replacement);
    end
    segment = regexprep(segment, '(?i)(?<![.\w])rand\s*\(', ...
    'calculator.Number(''rand'', ');
    segment = regexprep(segment, '(?i)(?<![.\w])errornum\>', 'errornum');
    names = ti92GraphSystemNames();
    for k = 1:numel(names)
      name = names{k};
      if startsWith(name, '@')
        continue
      end
      pattern = ['(?i)(?<![.\w])', name, '\>'];
      replacement = ['calculator.System(''getgraphvar'', ''', name, ''')'];
      segment = regexprep(segment, pattern, replacement);
    end
    segment = regexprep(segment, '(?i)@tbl', ...
    'calculator.System(''getgraphvar'', ''@tbl'')');
    segments{segmentIndex} = ti92IndexedExpression(segment);
  end
  expression = ti92RewriteIndirection(strjoin(segments, ''));
end
%=============================================================================
