local _ = script:FindFirstAncestor("GamePlayButton").Parent

return table.freeze({
	hasRobloxSubscription = function(_): boolean
		return false
	end,
	gainedRobloxSubscriptionThisSession = function(_): boolean
		return false
	end
})