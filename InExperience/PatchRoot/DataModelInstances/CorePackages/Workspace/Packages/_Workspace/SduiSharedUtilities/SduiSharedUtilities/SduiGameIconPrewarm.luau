-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local DataHydrationModule = require(SduiSharedUtilities.Parent.DataHydration)
local _ = require(SduiSharedUtilities.SduiIntegrationTypes)

local function collectUniverseIds(List, p1)
	-- upvalues: collectUniverseIds (copy)
	if type(List) ~= "table" then return end
	for i, Value in List do
		if i == "universe_id" and (type(Value) == "string" or type(Value) == "number") then
			p1[tostring(Value)] = true
		elseif type(Value) == "table" then
			collectUniverseIds(Value, p1)
		end
	end
end

local function prewarmIcons(List, Large)
	-- upvalues: collectUniverseIds (copy), DataHydrationModule (copy)
	local T = {}
	
	for _, Value in List do
		collectUniverseIds(Value, T)
	end
	local List1 = {}
	
	for i in T do
		table.insert(List1, i)
	end
	if #List1 > 0 then
		DataHydrationModule.Game.getGameIconStore(false).getAndFetchGameIcons(List1, Large)
	end
end

return {
	collectUniverseIds = collectUniverseIds,
	prewarmSmallIcons = function(p2)
		-- upvalues: prewarmIcons (copy), DataHydrationModule (copy)
		prewarmIcons(p2, DataHydrationModule.Game.GameIconSize.Small)
	end,
	prewarmLargeIcons = function(p2)
		-- upvalues: prewarmIcons (copy), DataHydrationModule (copy)
		prewarmIcons(p2, DataHydrationModule.Game.GameIconSize.Large)
	end
}