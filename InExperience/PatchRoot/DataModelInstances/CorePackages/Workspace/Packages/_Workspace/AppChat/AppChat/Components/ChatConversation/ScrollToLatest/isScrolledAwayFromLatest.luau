-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local FIntAppChatScrollToLatestThresholdPercentModule = require(script:FindFirstAncestor("AppChat").Flags.FIntAppChatScrollToLatestThresholdPercent)

return function(p1, p2: number, p3): boolean
	-- upvalues: FIntAppChatScrollToLatestThresholdPercentModule (copy)
	return not (p2 <= 0) and p2 * math.max(0, p3 or FIntAppChatScrollToLatestThresholdPercentModule) / 100 < p1
end