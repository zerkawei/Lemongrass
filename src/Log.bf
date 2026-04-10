using System;
namespace Lemongrass;

public struct Log : this(LogLevel Level, DateTime Timestamp, StringView Issuer, StringView Message);