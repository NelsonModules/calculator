%=============================================================================
function layout = ti92InsetPageHeaderLayout(layout)
  for k = 1:numel(layout.Positions)
    position = layout.Positions{k};
    if position(2) >= 468
      position(2) = position(2) - 18;
      layout.Positions{k} = position;
    end
  end
end
%=============================================================================
