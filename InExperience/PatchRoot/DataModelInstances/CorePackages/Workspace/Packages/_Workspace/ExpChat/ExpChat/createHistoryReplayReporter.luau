-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ExpChatSharedModule = require(script:FindFirstAncestor("ExpChat").Parent.ExpChatShared)

return function(p1)
	-- upvalues: ExpChatSharedModule (copy)
	local GetHistoricalCount = p1 and p1.getHistoricalCount
	local Clock = p1 and p1.clock or os.clock
	local Report = p1 and p1.report or ExpChatSharedModule.Analytics.reportHistoryReplayed
	local ClockResult = Clock()
	local Total = 0
	
	return function(p2)
		-- upvalues: Total (ref), Report (copy), GetHistoricalCount (copy), Clock (copy), ClockResult (copy)
		Total += p2
		Report(Total, if GetHistoricalCount then GetHistoricalCount() else 0, (math.round((Clock() - ClockResult) * 1000)))
	end
end