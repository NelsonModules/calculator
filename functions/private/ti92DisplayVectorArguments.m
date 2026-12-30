%=============================================================================
function [ok, values] = ti92DisplayVectorArguments(source)
  source = strtrim(source);
  ok = numel(source) >= 2 && any(source(1) == '[{') && any(source(end) == ']}');
  values = {};
  if ~ok
    return
  end
  body = strtrim(source(2:end - 1));
  if contains(body, ';')
    ok = false;
    return
  end
  values = ti92SplitArguments(body, ',');
  if numel(values) == 1
    values = ti92SplitArguments(body, ' ');
  end
end
%=============================================================================
