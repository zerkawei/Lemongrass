using Lemongrass;
using Lemongrass.Appender;
using Lemongrass.Pattern;
using System;
using System.IO;
namespace LemongrassTest;

class Program
{
	public const Logger Logger = LogManager.GetLogger();
	public const Logger NamedLogger = LogManager.GetLogger("Main");

	public static void Main()
	{
		let sw = scope StreamWriter();
		let fileAppender = scope StreamAppender(sw);

		if (sw.Create("latest.log") case .Ok)
		{
			LogManager.AddAppender(fileAppender);
		}

		LogManager.AddAppender(ConsoleAppender.Default);

		Logger.Debug("Test");
		Logger.Trace("Not Shown");
		Logger.Fatal("Fatal Error");

		ConsoleAppender.Default.LogLevel = .Error;

		Logger.Info("Not Shown");

		ConsoleAppender.Default.LogLevel = .Trace;

		NamedLogger.Trace("Trace log");
		NamedLogger.Debug("Debug log");
		NamedLogger.Info("Info log");
		NamedLogger.Warn("Warn log");
		NamedLogger.Error("Error log");
		NamedLogger.Fatal("Fatal log");
	}
}