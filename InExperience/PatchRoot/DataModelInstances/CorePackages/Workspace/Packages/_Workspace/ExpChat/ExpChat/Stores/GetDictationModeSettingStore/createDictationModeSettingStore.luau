-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local SignalsModule = require(ExpChat.Parent.Signals)
local CreateSignalFunction = SignalsModule.createSignal
local CreateComputedFunction = SignalsModule.createComputed
local FFlagExpChatDictationContinuousByDefaultModule = require(ExpChat.Flags.FFlagExpChatDictationContinuousByDefault)
local DictationModeModule = require(ExpChat.ChatInput.UI.ChatInputBar.Dictation.DictationMode)
local DictationModeSettingStorageModule = require(script.Parent.DictationModeSettingStorage)

local function getDefaultMode()
	-- upvalues: FFlagExpChatDictationContinuousByDefaultModule (copy), DictationModeModule (copy)
	return if FFlagExpChatDictationContinuousByDefaultModule then DictationModeModule.Continuous else DictationModeModule.Standard
end

return function(p1)
	-- upvalues: DictationModeSettingStorageModule (copy), CreateSignalFunction (copy), CreateComputedFunction (copy), FFlagExpChatDictationContinuousByDefaultModule (copy), DictationModeModule (copy)
	local p2 = p1 or DictationModeSettingStorageModule
	local Signal, Signal2 = CreateSignalFunction((p2.read()))
	
	return {
		getMode = CreateComputedFunction(function(p3)
			-- upvalues: Signal (copy), FFlagExpChatDictationContinuousByDefaultModule (upval), DictationModeModule (upval)
			local SignalResult = Signal(p3)
			
			if not SignalResult then
				if FFlagExpChatDictationContinuousByDefaultModule then
					return DictationModeModule.Continuous
				end
				SignalResult = DictationModeModule.Standard
			end
			return SignalResult
		end),
		setMode = function(p3)
			-- upvalues: Signal (copy), Signal2 (copy), p2 (copy)
			if Signal(false) ~= p3 then
				Signal2(p3)
				p2.write(p3)
			end
		end
	}
end