%=============================================================================
function ti92ValidateGraphPictureSequence(names)
  for k = 1:numel(names)
    name = names{k};
    if evalin('base', ['exist(''', name, ''', ''var'')']) ~= 1
      error('calculator:Ti:graphPictureMissing', 'Graph picture not found: %s.', name);
    end
    if ~ti92IsGraphPicture(evalin('base', name))
      error('calculator:Ti:graphPictureFormat', 'Variable is not a graph picture: %s.', name);
    end
  end
end
%=============================================================================
