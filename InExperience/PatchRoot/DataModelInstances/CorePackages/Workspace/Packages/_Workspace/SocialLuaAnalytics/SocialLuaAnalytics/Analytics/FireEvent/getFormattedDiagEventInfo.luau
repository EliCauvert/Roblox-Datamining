-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local DiagEventTypes = require(script:FindFirstAncestor("SocialLuaAnalytics").Analytics.Enums).DiagEventTypes
local _ = require(script.Parent.Parent.Types)

local function formatValue(Callback, p1) --[[ Line: 7 | Recovered 3 calls inlined by the compiler ]]
	return if type(Callback) == "function" then Callback(p1) else Callback
end

return function()
	-- upvalues: DiagEventTypes (copy), formatValue (copy)
	return function(p1, p2)
		-- upvalues: DiagEventTypes (upval), formatValue (upval)
		local Name = p1.name
		local FormatValueResult = formatValue(Name, p2)
		local Type = p1.type or DiagEventTypes.Counter
		local FormatValueResult1 = nil
		
		if Type == DiagEventTypes.Stats then
			local Stats = p1.stats
			FormatValueResult1 = formatValue(Stats, p2) or 0
		else
			local Count = p1.count
			FormatValueResult1 = formatValue(Count, p2) or 1
		end
		return {
			type = Type,
			name = FormatValueResult,
			value = FormatValueResult1,
			platformSpecificity = p1.platformSpecificity
		}
	end
end