-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local ExperimentCacheManager = require(script:FindFirstAncestor("SocialExperiments").Parent.ExperimentCacheManager).ExperimentCacheManager
local ExpChatPresetChatEmojiTabExperimentLayer = game:DefineFastString("ExpChatPresetChatEmojiTabExperimentLayer", "UniverseChat.PresetChat.Emojis")
local ExpChatPresetChatEmojiTabEmojiIconVariable = game:DefineFastString("ExpChatPresetChatEmojiTabEmojiIconVariable", "emojiIcon")
local ExpChatPresetChatEmojiTabEmphasizedRenderingVariable = game:DefineFastString("ExpChatPresetChatEmojiTabEmphasizedRenderingVariable", "emphasizedRendering")
local ExpChatPresetChatEmojiTabExperimentEnabled = game:DefineFastFlag("ExpChatPresetChatEmojiTabExperimentEnabled", false)
local Flag = false

local function getAssignment(ExpChatPresetChatEmojiTabEmojiIconVariable) --[[ Line: 21 | Recovered 5 calls inlined by the compiler ]]
	-- upvalues: ExperimentCacheManager (copy), ExpChatPresetChatEmojiTabExperimentLayer (copy)
	local LayerVariables = ExperimentCacheManager.default:getLayerVariables(ExpChatPresetChatEmojiTabExperimentLayer)
	
	return if LayerVariables and LayerVariables[ExpChatPresetChatEmojiTabEmojiIconVariable] ~= nil then LayerVariables[ExpChatPresetChatEmojiTabEmojiIconVariable] else nil
end

local function getIsTreatment(p1): boolean
	-- upvalues: ExpChatPresetChatEmojiTabExperimentEnabled (copy), ExperimentCacheManager (copy), ExpChatPresetChatEmojiTabExperimentLayer (copy), getAssignment (copy)
	if ExpChatPresetChatEmojiTabExperimentEnabled then
		local Assignment = getAssignment(p1)
		
		return Assignment == true or Assignment == 1
	else
		return false
	end
end

return {
	getIsEmojiIconEnabled = function(): boolean
		-- upvalues: ExpChatPresetChatEmojiTabEmojiIconVariable (copy), ExpChatPresetChatEmojiTabExperimentEnabled (copy), ExperimentCacheManager (copy), ExpChatPresetChatEmojiTabExperimentLayer (copy), getAssignment (copy)
		if ExpChatPresetChatEmojiTabExperimentEnabled then
			local Assignment = getAssignment(ExpChatPresetChatEmojiTabEmojiIconVariable)
			
			return Assignment == true or Assignment == 1
		else
			return false
		end
	end,
	getIsEmphasizedRenderingEnabled = function(): boolean
		-- upvalues: ExpChatPresetChatEmojiTabEmphasizedRenderingVariable (copy), ExpChatPresetChatEmojiTabExperimentEnabled (copy), ExperimentCacheManager (copy), ExpChatPresetChatEmojiTabExperimentLayer (copy), getAssignment (copy)
		if ExpChatPresetChatEmojiTabExperimentEnabled then
			local Assignment = getAssignment(ExpChatPresetChatEmojiTabEmphasizedRenderingVariable)
			
			return Assignment == true or Assignment == 1
		else
			return false
		end
	end,
	logExposure = function()
		-- upvalues: ExpChatPresetChatEmojiTabExperimentEnabled (copy), Flag (ref), ExpChatPresetChatEmojiTabEmojiIconVariable (copy), ExperimentCacheManager (copy), ExpChatPresetChatEmojiTabExperimentLayer (copy), ExpChatPresetChatEmojiTabEmphasizedRenderingVariable (copy), getAssignment (copy)
		if not ExpChatPresetChatEmojiTabExperimentEnabled or Flag then return end
		if getAssignment(ExpChatPresetChatEmojiTabEmojiIconVariable) == nil then
			if getAssignment(ExpChatPresetChatEmojiTabEmphasizedRenderingVariable) == nil then return end
		end
		Flag = true
		pcall(function()
			-- upvalues: ExperimentCacheManager (upval), ExpChatPresetChatEmojiTabExperimentLayer (upval)
			ExperimentCacheManager.default:logLayerExposure(ExpChatPresetChatEmojiTabExperimentLayer)
		end)
	end,
	isExperimentEnabled = ExpChatPresetChatEmojiTabExperimentEnabled
}