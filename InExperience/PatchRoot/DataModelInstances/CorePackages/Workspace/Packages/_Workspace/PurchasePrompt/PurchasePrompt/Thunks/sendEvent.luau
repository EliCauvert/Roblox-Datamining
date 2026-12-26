-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent.Parent
local AnalyticsModule = require(Parent.Services.Analytics)
local ThunkModule = require(Parent.Thunk)
local List = { AnalyticsModule }

return function(p1, p2)
	-- upvalues: ThunkModule (copy), List (copy), AnalyticsModule (copy)
	return ThunkModule.new(script.Name, List, function(_, p3)
		-- upvalues: AnalyticsModule (upval), p1 (copy), p2 (copy)
		p3[AnalyticsModule].signalEvent(p1, p2)
	end)
end