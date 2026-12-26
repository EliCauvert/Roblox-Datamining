-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local PerUserAppStorageModule = require(ExpChat.Parent.ExpChatShared.perUserAppStorage)
local DictationModeModule = require(ExpChat.ChatInput.UI.ChatInputBar.Dictation.DictationMode)

return {
	read = function()
		-- upvalues: PerUserAppStorageModule (copy), DictationModeModule (copy)
		local ExpChatDictationModeSettingEntry = PerUserAppStorageModule.getEntry("ExpChatDictationModeSetting")
		
		return if ExpChatDictationModeSettingEntry.mode == DictationModeModule.Standard or ExpChatDictationModeSettingEntry.mode == DictationModeModule.Continuous then ExpChatDictationModeSettingEntry.mode else nil
	end,
	write = function(Mode)
		-- upvalues: PerUserAppStorageModule (copy)
		PerUserAppStorageModule.updateEntry("ExpChatDictationModeSetting", function(p1)
			-- upvalues: Mode (copy)
			if p1.mode == Mode then
				return nil
			else
				p1.mode = Mode
				
				return p1
			end
		end)
	end
}