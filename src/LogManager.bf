using System;
using Lemongrass.Appender;

using internal Lemongrass;
namespace Lemongrass;

public static class LogManager
{
	public static Event<delegate void(Log)> Log;

	public static this()
	{
		Log = .();
	}

	public static ~this()
	{
		Log.Dispose();
	}

	[Comptime(ConstEval=true)]
	public static Logger GetLogger()
	{
		return .(Compiler.CallerTypeName);
	}

	[Comptime(ConstEval=true)]
	public static Logger GetLogger(String name)
	{
		return .(name);
	}

	public static void AddAppender(ILogAppender appender)
	{
		Log.Add(new (log) => appender.HandleLogEvent(log));
	}
}