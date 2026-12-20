local FlagsModule = require(script:FindFirstAncestor("BuildUI").CASDataHydration.Flags)

return {
	getRpcTimeoutSeconds = function()
		-- upvalues: FlagsModule (copy)
		return FlagsModule.FIntCreatorAgentChatRpcTimeoutSeconds
	end,
	getRtnIdleFallbackSeconds = function()
		-- upvalues: FlagsModule (copy)
		return FlagsModule.FIntCreatorAgentChatRtnIdleFallbackSeconds
	end,
	getRtnSequenceGapFallbackSeconds = function()
		-- upvalues: FlagsModule (copy)
		return FlagsModule.FIntCreatorAgentChatRtnSequenceGapFallbackSeconds
	end,
	getPollMinIntervalSeconds = function()
		-- upvalues: FlagsModule (copy)
		return FlagsModule.FIntCreatorAgentChatPollMinIntervalSeconds
	end,
	getPollMaxIntervalSeconds = function()
		-- upvalues: FlagsModule (copy)
		return FlagsModule.FIntCreatorAgentChatPollMaxIntervalSeconds
	end,
	getPollBackoffMultiplier = function()
		-- upvalues: FlagsModule (copy)
		return FlagsModule.FIntCreatorAgentChatPollBackoffMultiplier
	end,
	getMaxReconciliationHistoryPages = function()
		-- upvalues: FlagsModule (copy)
		return FlagsModule.FIntCreatorAgentChatMaxReconciliationHistoryPages
	end,
	getMaxCachedSessionHistories = function()
		-- upvalues: FlagsModule (copy)
		return FlagsModule.FIntCreatorAgentChatMaxCachedSessionHistories
	end,
	getPrefetchHistoryPagesOnRefresh = function()
		-- upvalues: FlagsModule (copy)
		return FlagsModule.FIntCreatorAgentChatPrefetchHistoryPagesOnRefresh
	end
}