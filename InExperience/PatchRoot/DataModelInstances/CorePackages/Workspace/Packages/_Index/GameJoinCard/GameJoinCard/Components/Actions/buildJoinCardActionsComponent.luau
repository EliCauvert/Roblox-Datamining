-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script:FindFirstAncestor("GameJoinCard").Parent
local _ = require(Parent.React)
local UserCtaAction = require(Parent.UserCtaCommon).Enums.UserCtaAction
local FFlagCoplayHistoryGameJoinCard = require(Parent.SharedFlags).FFlagCoplayHistoryGameJoinCard
local _ = require(script.Parent.Types)

return function(List, p1, Callback1, Callback, p2)
	-- upvalues: FFlagCoplayHistoryGameJoinCard (copy), UserCtaAction (copy)
	local RenderResults = {}
	local Data = if FFlagCoplayHistoryGameJoinCard and p2 then { title = p1.recentCoplay } else nil
	
	for i, Value in List do
		if Data == nil then
			if Value.id == UserCtaAction.JoinExperience then
				Data = { title = p1.playTogether }
			elseif Value.id == UserCtaAction.PlayExperience then
				Data = {
					title = p1.playTogetherSoon,
					subtitle = p1.differentServer
				}
			end
		end
		local Value1 = Value
		
		if not Value.keepOpenOnActivate then
			Value1 = table.clone(Value)
			
			function Value1.onActivated(...)
				-- upvalues: Value (copy), Callback1 (copy)
				Value.onActivated(...)
				Callback1()
			end
		end
		RenderResults[`Action_{i}`] = if Value1.render == nil then Callback(Value1, i) else Value1.render(Value1, i)
	end
	return RenderResults, Data
end