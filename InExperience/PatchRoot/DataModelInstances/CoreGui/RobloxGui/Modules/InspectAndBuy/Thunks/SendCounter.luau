-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script.Parent.Parent
local ThunkModule = require(Parent.Thunk)
local AnalyticsModule = require(Parent.Services.Analytics)
local List = { AnalyticsModule }

return function(p1)
	-- upvalues: ThunkModule (copy), List (copy), AnalyticsModule (copy)
	return ThunkModule.new(script.Name, List, function(_, p2)
		-- upvalues: AnalyticsModule (upval), p1 (copy)
		p2[AnalyticsModule].sendCounter(p1)
	end)
end