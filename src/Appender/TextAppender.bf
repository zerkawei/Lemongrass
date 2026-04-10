using System;
using Lemongrass.Pattern;
namespace Lemongrass.Appender;

public abstract class TextAppender : ILogAppender
{
	private ILogPattern pattern;

	public LogLevel LogLevel { get; set; }

	protected this(ILogPattern pattern, LogLevel level)
	{
		this.pattern = pattern;
		LogLevel = level;
	}	

	public void HandleLogEvent(Log log)
	{
		if (log.Level <= LogLevel)
		{
			String formatted = pattern.Format(log, .. new .());
			if(!AppendLog(formatted))
			{
				delete formatted;
			}
		}
	}

	protected abstract bool AppendLog(String log);
}