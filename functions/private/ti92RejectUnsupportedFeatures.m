%=============================================================================
function ti92RejectUnsupportedFeatures(expression)
  [segments, quoted] = ti92ExpressionSegments(char(expression));
  for k = 1:numel(segments)
    if quoted(k)
      continue
    end
    text = segments{k};
    if ~isempty(regexp(text, ...
        '(?i)(^|[^A-Za-z0-9_])exec\s*(?:\(|\s|$)', 'once'))
      error('calculator:Ti:unsupportedFeatureExecNotImplementedBecause', 'Exec is not implemented because native machine-code execution is unavailable.');
    end
    if ~isempty(regexp(text, ...
        '(?i)(^|[^A-Za-z0-9_])flashapps\s*(?:\(|\s|$)', 'once'))
      error('calculator:Ti:unsupportedFeatureFlashappsNotImplementedBecause', 'FlashApps is not implemented because installable device applications are unavailable.');
    end
    if ~isempty(regexp(text, ...
        ['(^|[^A-Za-z0-9_.])(?:[0-9]+(?:\.[0-9]*)?|\.[0-9]+)', ...
        '(?:[eE][+-]?[0-9]+)?_[A-Za-z][A-Za-z0-9_]*'], 'once'))
      error('calculator:Ti:unsupportedFeatureInlineUnitExpressionsNot', 'Inline unit expressions are not implemented. Use the Unit Conversion application or tmpCnv.');
    end
  end
end
%=============================================================================
