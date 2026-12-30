%=============================================================================
function ti92SafeCallback(source, event, callback, property)
  try
    ti92InvokeCallback(callback, source, event);
  catch exception
    ti92ReportCallbackError(source, exception, property);
    if strcmp(property, 'CloseRequestFcn') && ...
        ~isempty(source) && isgraphics(source)
      try
        delete(source);
      catch deleteException
        ti92ReportCallbackError(source, deleteException, 'forced close');
      end
    end
  end
end

function ti92InvokeCallback(callback, source, event)
  if isa(callback, 'function_handle')
    feval(callback, source, event);
  elseif iscell(callback) && ~isempty(callback)
    feval(callback{1}, source, event, callback{2:end});
  elseif ischar(callback) || (isstring(callback) && isscalar(callback))
    evalin('base', char(callback));
  else
    error('calculator:Ti:invalidCallback', 'The UI callback is invalid.');
  end
end
%=============================================================================
