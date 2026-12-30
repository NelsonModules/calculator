%=============================================================================
function expression = ti92RewriteBaseLiterals(expression)
  expression = char(expression);
  binaryPattern = '(?i)(^|[^A-Za-z0-9_])0b([01]+)(?![A-Za-z0-9_])';
  hexadecimalPattern = ...
  '(?i)(^|[^A-Za-z0-9_])0h([0-9A-F]+)(?![A-Za-z0-9_])';
  expression = regexprep(expression, binaryPattern, ...
  '$1calculator.BaseLiteral(''bin'',''$2'')');
  expression = regexprep(expression, hexadecimalPattern, ...
  '$1calculator.BaseLiteral(''hex'',''$2'')');
  if ~isempty(regexp(expression, '(?i)(^|[^A-Za-z0-9_])0[bh]', 'once'))
    error('calculator:Ti:baseLiteralBaseLiteralContainsInvalid', 'A base literal contains invalid or missing digits.');
  end
end
%=============================================================================
