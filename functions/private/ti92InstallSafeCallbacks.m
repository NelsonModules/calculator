%=============================================================================
function count = ti92InstallSafeCallbacks(fig)
  count = 0;
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  callbackProperties = {'ButtonPushedFcn', 'ValueChangedFcn', ...
  'CellEditCallback', 'CellSelectionCallback', 'SelectionChangedFcn', ...
  'Callback', 'WindowKeyPressFcn', 'WindowButtonDownFcn', ...
  'WindowButtonMotionFcn', 'WindowButtonUpFcn', 'SizeChangedFcn', ...
  'CloseRequestFcn', 'DeleteFcn'};
  objects = findall(fig);
  for objectIndex = 1:numel(objects)
    object = objects(objectIndex);
    for propertyIndex = 1:numel(callbackProperties)
      property = callbackProperties{propertyIndex};
      try
        if ~isprop(object, property)
          continue
        end
        callback = object.(property);
        if isempty(callback) || ti92CallbackIsSafe(callback)
          continue
        end
        object.(property) = ti92SafeCallbackHandle(callback, property);
        count = count + 1;
      catch exception
        ti92ReportCallbackError(fig, exception, 'callback installation');
      end
    end
  end
end

function result = ti92CallbackIsSafe(callback)
  result = false;
  if ~isa(callback, 'function_handle')
    return
  end
  try
    result = contains(func2str(callback), 'ti92SafeCallback');
  catch
  end
end

function callback = ti92SafeCallbackHandle(original, property)
  callback = @(source, event) ti92SafeCallback( ...
  source, event, original, property);
end
%=============================================================================
