%=============================================================================
function imageData = ti92TwoGraphPlaceholder()
  imageData = zeros(120, 288, 3);
  color = [181 199 160] / 255;
  for channel = 1:3
    imageData(:, :, channel) = color(channel);
  end
  imageData(60:61, :, :) = 116 / 255;
  imageData(:, 144:145, :) = 116 / 255;
end
%=============================================================================
