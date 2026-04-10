using System;
using Lemongrass.Pattern;
namespace Lemongrass.Appender;

public class ConsoleAppender : TextAppender, ILogAppender
{
	public static Self Default = new .(ColoredPattern.Instance, .Debug) ~ delete _;

	public this(ILogPattern pattern, LogLevel level) : base(pattern, level) {}

	protected override bool AppendLog(String log)
	{
		Console.WriteLine(log);
		return false;
	}
}