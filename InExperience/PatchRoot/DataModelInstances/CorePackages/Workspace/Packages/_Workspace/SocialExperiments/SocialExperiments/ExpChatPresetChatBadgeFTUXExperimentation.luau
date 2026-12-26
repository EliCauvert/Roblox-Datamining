-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Parent = script:FindFirstAncestor("SocialExperiments").Parent
local ExperimentCacheManager = require(Parent.ExperimentCacheManager).ExperimentCacheManager
local FFlagExpChatPresetChatBadgeExperimentCleanup = require(Parent.SharedFlags).FFlagExpChatPresetChatBadgeExperimentCleanup
local ExpChatPresetChatBadgeFTUXExperimentLayer = game:DefineFastString("ExpChatPresetChatBadgeFTUXExperimentLayer", "UniverseChat.PresetChat")
local ExpChatPresetChatBadgeFTUXVariable = game:DefineFastString("ExpChatPresetChatBadgeFTUXVariable", "ChatIconBadged")
local ExpChatEnablePresetChatBadgeFTUXExperimentation = game:DefineFastFlag("ExpChatEnablePresetChatBadgeFTUXExperimentation", false)
local ExpChatPresetChatIconBadgeOverride = game:DefineFastInt("ExpChatPresetChatIconBadgeOverride", 0)
local Flag = false

local function getChatIconBadged() --[[ Line: 21 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: ExperimentCacheManager (copy), ExpChatPresetChatBadgeFTUXExperimentLayer (copy), ExpChatPresetChatBadgeFTUXVariable (copy)
	local LayerVariables = ExperimentCacheManager.default:getLayerVariables(ExpChatPresetChatBadgeFTUXExperimentLayer)
	
	return if LayerVariables and LayerVariables[ExpChatPresetChatBadgeFTUXVariable] ~= nil then LayerVariables[ExpChatPresetChatBadgeFTUXVariable] else nil
end

return {
	getShouldShowPresetChatIconBadge = function(): boolean
		-- upvalues: ExpChatPresetChatIconBadgeOverride (copy), ExpChatEnablePresetChatBadgeFTUXExperimentation (copy), FFlagExpChatPresetChatBadgeExperimentCleanup (copy), ExperimentCacheManager (copy), ExpChatPresetChatBadgeFTUXExperimentLayer (copy), ExpChatPresetChatBadgeFTUXVariable (copy), getChatIconBadged (copy)
		if ExpChatPresetChatIconBadgeOverride == 1 then
			return true
		elseif ExpChatPresetChatIconBadgeOverride == 2 then
			return false
		elseif ExpChatEnablePresetChatBadgeFTUXExperimentation then
			local ChatIconBadged = getChatIconBadged()
			
			return if ChatIconBadged == nil then not FFlagExpChatPresetChatBadgeExperimentCleanup else FFlagExpChatPresetChatBadgeExperimentCleanup and ChatIconBadged == true or ChatIconBadged == 1
		else
			return not FFlagExpChatPresetChatBadgeExperimentCleanup
		end
	end,
	logExposure = function()
		-- upvalues: ExpChatEnablePresetChatBadgeFTUXExperimentation (copy), Flag (ref), ExperimentCacheManager (copy), ExpChatPresetChatBadgeFTUXExperimentLayer (copy), ExpChatPresetChatBadgeFTUXVariable (copy), getChatIconBadged (copy)
		if not ExpChatEnablePresetChatBadgeFTUXExperimentation or Flag then return end
		if getChatIconBadged() ~= nil then
			Flag = true
			pcall(function()
				-- upvalues: ExperimentCacheManager (upval), ExpChatPresetChatBadgeFTUXExperimentLayer (upval)
				ExperimentCacheManager.default:logLayerExposure(ExpChatPresetChatBadgeFTUXExperimentLayer)
			end)
		end
	end,
	isExperimentEnabled = ExpChatEnablePresetChatBadgeFTUXExperimentation
}