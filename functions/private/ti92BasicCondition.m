%=============================================================================
function condition = ti92BasicCondition(condition)
  condition = strrep(condition, '==', '__EQ__');
  condition = strrep(condition, '<=', '__LE__');
  condition = strrep(condition, '>=', '__GE__');
  condition = strrep(condition, '/=', '__NE__');
  condition = strrep(condition, '=', '==');
  condition = strrep(condition, '__EQ__', '==');
  condition = strrep(condition, '__LE__', '<=');
  condition = strrep(condition, '__GE__', '>=');
  condition = strrep(condition, '__NE__', '~=');
  condition = regexprep(condition, '(?i)\<and\>', '&&');
  condition = regexprep(condition, '(?i)\<or\>', '||');
  condition = regexprep(condition, '(?i)\<not\>', '~');
  condition = ti92IndexedExpression(condition);
end
%=============================================================================
