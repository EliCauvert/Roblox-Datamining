-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")

return (require(PurchasePrompt.Parent.PurchasePromptDeps).Rodux.createReducer({}, {
	[require(PurchasePrompt.Actions.AccountInfoReceived).name] = function(p1, p2)
		return {
			balance = p1.balance,
			membershipType = if p2.accountInfo.isPremium then 4 else 0
		}
	end,
	[require(PurchasePrompt.Actions.BalanceInfoRecieved).name] = function(p1, p2)
		local BalanceInfo = p2.balanceInfo
		
		return {
			balance = BalanceInfo.robux,
			hasFailed = BalanceInfo.hasFailed,
			membershipType = p1.membershipType
		}
	end
}))