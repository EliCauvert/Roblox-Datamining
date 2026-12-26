-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint = require(script:FindFirstAncestor("ChatUIPrimitives").Parent.SharedFlags).EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint
local _ = require(script.Parent.Types)
local _ = require(script.Parent.Parent.UniversalMessage.Types)
local PresetMessageToContentModule = require(script.Parent.presetMessageToContent)

local function accessLevelToStatus(AccessLevel): string --[[ Line: 23 | Recovered 1 call inlined by the compiler ]]
	return if AccessLevel == "Enabled" then "enabled" else "disabled"
end

local function presetCategoryToExpressionCategory(p1)
	-- upvalues: EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint (copy), PresetMessageToContentModule (copy)
	local Items = {}
	
	for _, Value in if EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then p1.contents else p1.messages do
		local PresetMessageToExpressionItemResult = PresetMessageToContentModule.presetMessageToExpressionItem(Value)
		
		if PresetMessageToExpressionItemResult ~= nil then
			table.insert(Items, PresetMessageToExpressionItemResult)
		end
	end
	return {
		categoryId = p1.categoryId,
		name = p1.name,
		items = Items
	}
end

local function presetCategoryGroupToExpressionGroup(p2)
	-- upvalues: presetCategoryToExpressionCategory (copy)
	local Categories = {}
	
	for _, Category in p2.categories do
		table.insert(Categories, (presetCategoryToExpressionCategory(Category)))
	end
	return {
		categoryGroupId = p2.categoryGroupId,
		name = p2.name,
		categories = Categories
	}
end

return function(p3)
	-- upvalues: presetCategoryGroupToExpressionGroup (copy), accessLevelToStatus (copy)
	local CategoryGroups = {}
	
	for _, CategoryGroup in p3.categoryGroups do
		table.insert(CategoryGroups, (presetCategoryGroupToExpressionGroup(CategoryGroup)))
	end
	return {
		status = accessLevelToStatus(p3.accessLevel),
		categoryGroups = CategoryGroups,
		version = p3.version
	}
end