using System;
namespace Lemongrass.Pattern;

public class DefaultPattern : ILogPattern
{
	public static Self Instance = new .() ~ delete _;

	private this() {}	

	public void Format(Log log, String outString)
	{
		outString.AppendF("{:s} [{}] {}: {}", log.Timestamp, log.Level.ToString(.. scope .())..ToUpper(), log.Issuer, log.Message);
	}
}