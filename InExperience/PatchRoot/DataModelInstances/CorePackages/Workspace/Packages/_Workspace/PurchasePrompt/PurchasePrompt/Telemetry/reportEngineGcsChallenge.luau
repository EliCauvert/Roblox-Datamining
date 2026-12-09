local LoggingProtocolModule = require(script:FindFirstAncestor("PurchasePrompt").Parent.LoggingProtocol)
local config = {
	eventName = "PurchasePromptEngineGcsChallenge",
	description = "Counts GCS challenges that the engine returns from PerformPurchase and PerformPurchaseV2, by outcome. Shown: the purchase prompt renders the challenge. Solved: the user completed it and the purchase is retried with the solution. ChallengedAgain: the retry returned another challenge, which fails the purchase. Cancelled: the user closed the challenge. Failed: the challenge failed to load or reported an error.",
	links = "https://roblox.atlassian.net/browse/CLI-227166",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	lastUpdated = { 2026, 12, 8 }
}

return function(Outcome, p1)
	-- upvalues: LoggingProtocolModule (copy), config (copy)
	LoggingProtocolModule.default:logRobloxTelemetryCounter(config, 1, { outcome = Outcome, challengeType = p1 or "" })
end