using Lemongrass.Pattern;
using System;
using System.IO;
namespace Lemongrass.Appender;

public class StreamAppender : TextAppender, ILogAppender
{
	private StreamWriter streamWriter;

	public this(StreamWriter streamWriter, ILogPattern pattern = DefaultPattern.Instance, LogLevel level = .Debug) : base(pattern, level)
	{
		this.streamWriter = streamWriter;
	}

	protected override bool AppendLog(String log)
	{
		streamWriter.WriteLine(log);
		return false;
	}
}