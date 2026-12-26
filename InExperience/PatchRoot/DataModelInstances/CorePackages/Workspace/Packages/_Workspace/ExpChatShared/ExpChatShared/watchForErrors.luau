-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AnalyticsModule = require(script:FindFirstAncestor("ExpChatShared").Analytics)

return function(p1, p2, p3)
	-- upvalues: AnalyticsModule (copy)
	p1.Error:Connect(function(_, Text: string, SourceScript)
		-- upvalues: p2 (copy), p3 (copy), AnalyticsModule (upval)
		if SourceScript == p2 or Text and string.find(Text, "ExpChat") then
			AnalyticsModule.reportCounter(if p3 then "expChatErrorCountServer" else "expChatErrorCountClient")
		end
	end)
end