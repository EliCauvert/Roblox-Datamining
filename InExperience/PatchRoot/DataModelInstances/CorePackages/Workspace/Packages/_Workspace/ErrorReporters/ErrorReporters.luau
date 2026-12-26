-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return {
	["jest.config"] = script["jest.config"],
	BacktraceReporter = require(script.Backtrace.BacktraceReporter),
	SentryReporter = require(script.Sentry.SentryReporter),
	ErrorReport = require(script.Sentry.ErrorReport),
	ErrorQueue = require(script.ErrorQueue),
	TokenBucketRateLimiter = require(script.TokenBucketRateLimiter),
	FFlagLuaAppEnableBacktraceSessionInfo = require(script.Backtrace.Flags.FFlagLuaAppEnableBacktraceSessionInfo)
}