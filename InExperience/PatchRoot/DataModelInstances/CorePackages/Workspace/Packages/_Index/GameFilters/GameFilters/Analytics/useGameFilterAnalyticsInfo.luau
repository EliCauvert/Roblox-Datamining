-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("GameFilters").Parent
local _ = require(Parent.DiscoveryTypes)
local ReactModule = require(Parent.React)
local TopicInfosReducer = require(Parent.TopicInfosRodux).TopicInfosReducer
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector

return function(p1, SortPos)
	-- upvalues: UseSelectorFunction (copy), TopicInfosReducer (copy), ReactModule (copy)
	local UseSelectorResult = UseSelectorFunction(function(p2)
		-- upvalues: TopicInfosReducer (upval), p1 (copy)
		return p2.Personalization[TopicInfosReducer.key][p1]
	end)
	
	return ReactModule.useMemo(function()
		-- upvalues: UseSelectorResult (copy), SortPos (copy)
		return if UseSelectorResult then {
			gameSetTypeId = UseSelectorResult.gameSetTypeId,
			gameSetTargetId = UseSelectorResult.gameSetTargetId,
			sortPos = SortPos
		} else {}
	end, { UseSelectorResult, SortPos })
end