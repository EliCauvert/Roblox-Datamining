-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local ExperimentCacheManager = require(script:FindFirstAncestor("SocialExperiments").Parent.ExperimentCacheManager).ExperimentCacheManager
local ExpChatPresetChatEmojiEffectExperimentLayer = game:DefineFastString("ExpChatPresetChatEmojiEffectExperimentLayer", "UniverseChat.PresetChat.Emojis.Experiment1")
local ExpChatPresetChatEmojiEffectChatWindowEnlargeVariable = game:DefineFastString("ExpChatPresetChatEmojiEffectChatWindowEnlargeVariable", "hasChatWindowEnlargeEffect")
local ExpChatPresetChatEmojiEffectBorderlessBubbleChatVariable = game:DefineFastString("ExpChatPresetChatEmojiEffectBorderlessBubbleChatVariable", "hasBorderlessBubbleChatEffect")
local ExpChatPresetChatEmojiEffectExperimentEnabled = game:DefineFastFlag("ExpChatPresetChatEmojiEffectExperimentEnabled", false)
local Flag = false

local function getAssignment(ExpChatPresetChatEmojiEffectBorderlessBubbleChatVariable) --[[ Line: 21 | Recovered 5 calls inlined by the compiler ]]
	-- upvalues: ExperimentCacheManager (copy), ExpChatPresetChatEmojiEffectExperimentLayer (copy)
	local LayerVariables = ExperimentCacheManager.default:getLayerVariables(ExpChatPresetChatEmojiEffectExperimentLayer)
	
	return if LayerVariables and LayerVariables[ExpChatPresetChatEmojiEffectBorderlessBubbleChatVariable] ~= nil then LayerVariables[ExpChatPresetChatEmojiEffectBorderlessBubbleChatVariable] else nil
end

local function getIsTreatment(p1): boolean
	-- upvalues: ExpChatPresetChatEmojiEffectExperimentEnabled (copy), ExperimentCacheManager (copy), ExpChatPresetChatEmojiEffectExperimentLayer (copy), getAssignment (copy)
	if ExpChatPresetChatEmojiEffectExperimentEnabled then
		local Assignment = getAssignment(p1)
		
		return Assignment == true or Assignment == 1
	else
		return false
	end
end

return {
	getHasChatWindowEnlargeEffect = function(): boolean
		-- upvalues: ExpChatPresetChatEmojiEffectChatWindowEnlargeVariable (copy), ExpChatPresetChatEmojiEffectExperimentEnabled (copy), ExperimentCacheManager (copy), ExpChatPresetChatEmojiEffectExperimentLayer (copy), getAssignment (copy)
		if ExpChatPresetChatEmojiEffectExperimentEnabled then
			local Assignment = getAssignment(ExpChatPresetChatEmojiEffectChatWindowEnlargeVariable)
			
			return Assignment == true or Assignment == 1
		else
			return false
		end
	end,
	getHasBorderlessBubbleChatEffect = function(): boolean
		-- upvalues: ExpChatPresetChatEmojiEffectBorderlessBubbleChatVariable (copy), ExpChatPresetChatEmojiEffectExperimentEnabled (copy), ExperimentCacheManager (copy), ExpChatPresetChatEmojiEffectExperimentLayer (copy), getAssignment (copy)
		if ExpChatPresetChatEmojiEffectExperimentEnabled then
			local Assignment = getAssignment(ExpChatPresetChatEmojiEffectBorderlessBubbleChatVariable)
			
			return Assignment == true or Assignment == 1
		else
			return false
		end
	end,
	logExposure = function()
		-- upvalues: ExpChatPresetChatEmojiEffectExperimentEnabled (copy), Flag (ref), ExpChatPresetChatEmojiEffectChatWindowEnlargeVariable (copy), ExperimentCacheManager (copy), ExpChatPresetChatEmojiEffectExperimentLayer (copy), ExpChatPresetChatEmojiEffectBorderlessBubbleChatVariable (copy), getAssignment (copy)
		if not ExpChatPresetChatEmojiEffectExperimentEnabled or Flag then return end
		if getAssignment(ExpChatPresetChatEmojiEffectChatWindowEnlargeVariable) == nil then
			if getAssignment(ExpChatPresetChatEmojiEffectBorderlessBubbleChatVariable) == nil then return end
		end
		Flag = true
		pcall(function()
			-- upvalues: ExperimentCacheManager (upval), ExpChatPresetChatEmojiEffectExperimentLayer (upval)
			ExperimentCacheManager.default:logLayerExposure(ExpChatPresetChatEmojiEffectExperimentLayer)
		end)
	end,
	isExperimentEnabled = ExpChatPresetChatEmojiEffectExperimentEnabled
}