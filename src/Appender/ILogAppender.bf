namespace Lemongrass.Appender;

public interface ILogAppender
{
	public void HandleLogEvent(Log log);
}