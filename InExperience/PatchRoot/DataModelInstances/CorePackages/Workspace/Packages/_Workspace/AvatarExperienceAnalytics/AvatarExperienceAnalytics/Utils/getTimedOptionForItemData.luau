-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local _ = require(Parent.AvatarExperienceModel)
local _ = require(Parent.UnifiedEventEnums)
local UnifiedEventLogEnumsModule = require(script.Parent.Parent.UnifiedEventLogEnums)
local Map = {
	[0] = UnifiedEventLogEnumsModule.MarketplaceTimedOption.PERMANENT,
	[3] = UnifiedEventLogEnumsModule.MarketplaceTimedOption.DAYS_3,
	[7] = UnifiedEventLogEnumsModule.MarketplaceTimedOption.DAYS_7,
	[14] = UnifiedEventLogEnumsModule.MarketplaceTimedOption.DAYS_14
}

function getTimedOptionForItemData(p1)
	-- upvalues: Map (copy), UnifiedEventLogEnumsModule (copy)
	if not p1 or not p1.timedOptions then
		return UnifiedEventLogEnumsModule.MarketplaceTimedOption.PERMANENT
	end
	for _, TimedOption in p1.timedOptions do
		if TimedOption.selected then
			return Map[TimedOption.days]
		end
	end
	return UnifiedEventLogEnumsModule.MarketplaceTimedOption.PERMANENT
end

return getTimedOptionForItemData