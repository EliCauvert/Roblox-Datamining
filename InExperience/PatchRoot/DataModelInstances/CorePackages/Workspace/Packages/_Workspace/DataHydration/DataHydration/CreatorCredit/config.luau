-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local HttpModule = require(script:FindFirstAncestor("DataHydration").Parent.Http)

return {
	pollIntervalSeconds = 30,
	quotaSummaryUrl = `{HttpModule.Url.APIS_URL}credit-metering-service/v1/quotaSummary`,
	dailyLimitUrl = `{HttpModule.Url.APIS_URL}credit-metering-service/v1/dailyLimit`
}