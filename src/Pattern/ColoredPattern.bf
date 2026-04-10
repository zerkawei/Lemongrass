using System;
namespace Lemongrass.Pattern;

public class ColoredPattern : ILogPattern
{
	public static Self Instance = new .() ~ delete _;

	private this() {}	

	public void Format(Log log, String outString)
	{
		outString.AppendF("{:s} \x1B[{}m[{}] \x1B[90m{}: \x1B[97m{}", log.Timestamp, LevelColor(log.Level).AnsiCode, log.Level.ToString(.. scope .())..ToUpper(), log.Issuer, log.Message);
	}

	private ConsoleColor LevelColor(LogLevel level)
	{
		if (level <= .Error) return .Red;
		if (level <= .Warn) return .Yellow;
		if (level <= .Info) return .White;
		if (level <= .Debug) return .Green;
		return .Cyan;
	}
}