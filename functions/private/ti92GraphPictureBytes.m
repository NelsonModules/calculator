%=============================================================================
function image = ti92GraphPictureBytes(image)
  if max(double(image(:))) <= 1
    image = uint8(round(double(image) * 255));
  else
    image = uint8(max(0, min(255, round(double(image)))));
  end
end
%=============================================================================
