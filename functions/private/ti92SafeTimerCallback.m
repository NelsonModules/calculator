%=============================================================================
function ti92SafeTimerCallback(timerObject, event, callback, varargin)
  try
    feval(callback, timerObject, event, varargin{:});
  catch exception
    context = ti92TimerCallbackContext(timerObject, varargin);
    ti92ReportCallbackError(context, exception, 'timer callback');
    ti92StopTimer(timerObject);
  end
end

function context = ti92TimerCallbackContext(timerObject, arguments)
  context = timerObject;
  for k = 1:numel(arguments)
    try
      if isgraphics(arguments{k})
        context = arguments{k};
        return
      end
    catch
    end
  end
end
%=============================================================================
