using System;
namespace Lemongrass.Pattern;

public interface ILogPattern
{
	public void Format(Log log, String outString);
}