%=============================================================================
function result = ti92IsBasicApplicationStatement(line)
  parsers = {@ti92ParseVariableCommand, @ti92ParseGraphControlCommand, ...
  @ti92ParseGraphDrawingCommand, @ti92ParseGraphPictureCommand, ...
  @ti92ParseTableCommand, @ti92ParseDataStatisticsCommand, ...
  @ti92ParseSystemCommand};
  result = false;
  for k = 1:numel(parsers)
    [command, unused] = parsers{k}(line);
    if ~isempty(command)
      result = true;
      return
    end
  end
  result = ti92StartsWithCommand(line, ...
  {'stogdb', 'rclgdb', 'setgraph', 'newprob', 'clrhome'});
end

function result = ti92StartsWithCommand(line, names)
  result = false;
  for k = 1:numel(names)
    name = names{k};
    if startsWith(line, name) && ...
        (length(line) == length(name) || ...
        any(line(length(name) + 1) == [' ' '(']))
      result = true;
      return
    end
  end
end
%=============================================================================
