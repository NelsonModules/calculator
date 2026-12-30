%=============================================================================
function text = ti92VariableSizeText(dimensions)
  text = '';
  for k = 1:numel(dimensions)
    if k > 1
      text = [text, 'x'];
    end
    text = [text, num2str(dimensions(k))];
  end
end
%=============================================================================
