using System;
namespace Lemongrass;

public struct Logger
{
	private String issuer;

	internal this(String issuer)
	{
		this.issuer = issuer;
	}

	public void Trace(String message) => LogManager.Log(.(.Trace, .Now, issuer, message));
	public void Debug(String message) => LogManager.Log(.(.Debug, .Now, issuer, message));
	public void Info(String message) => LogManager.Log(.(.Info, .Now, issuer, message));
	public void Warn(String message) => LogManager.Log(.(.Warn, .Now, issuer, message));
	public void Error(String message) => LogManager.Log(.(.Error, .Now, issuer, message));
	public void Fatal(String message) => LogManager.Log(.(.Fatal, .Now, issuer, message));

	public void Log(LogLevel level, String message) => LogManager.Log(.(level, .Now, issuer, message));
}