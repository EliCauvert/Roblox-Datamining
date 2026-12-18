return {
	FStringCoreScriptSentryDsn = game:DefineFastString("CoreScriptSentryDsn", ""),
	FIntCoreScriptSentryRolloutPercentage = game:DefineFastInt("CoreScriptSentryRolloutPercentage", 0),
	FFlagCoreScriptErrorCounterIgnoreReporterSampling = game:DefineFastFlag("CoreScriptErrorCounterIgnoreReporterSampling", false),
	FFlagCoreScriptErrorReporterStartTracking = game:DefineFastFlag("CoreScriptErrorReporterStartTracking", false),
	FIntCoreScriptBacktracePIIFilterEraseTimeoutSeconds = game:DefineFastInt("CoreScriptBacktracePIIFilterEraseTimeoutSeconds", 300),
	FFlagCoreScriptBacktraceRepeatedErrorRateLimiting = game:DefineFastFlag("CoreScriptBacktraceRepeatedErrorRateLimiting", true),
	FIntCoreScriptBacktraceRepeatedErrorRateLimitCount = game:DefineFastInt("CoreScriptBacktraceRepeatedErrorRateLimitCount", 5),
	FIntCoreScriptBacktraceRepeatedErrorRateLimitPeriod = game:DefineFastInt("CoreScriptBacktraceRepeatedErrorRateLimitPeriod", 60),
	FIntCoreScriptBacktraceRepeatedErrorRateLimitProcessIntervalTenths = game:DefineFastInt("CoreScriptBacktraceRepeatedErrorRateLimitProcessIntervalTenths", 10)
}