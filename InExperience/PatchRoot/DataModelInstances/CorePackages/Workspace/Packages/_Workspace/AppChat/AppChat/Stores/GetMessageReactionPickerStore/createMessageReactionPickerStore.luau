-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local _ = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local _ = require(AppChat.Components.ChatConversation.MessageReactions.ReactionTelemetryConstants)

return function()
	-- upvalues: SignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	
	local function setShown(p1) --[[ Line: 43 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: Signal1 (copy), Signal2_1 (copy)
		local SignalResult = Signal1(false)
		Signal2_1(p1)
		
		if SignalResult ~= nil and SignalResult ~= p1 then
			SignalResult.onShownEnded()
		end
	end
	
	return {
		getOpenPicker = Signal,
		getShownPicker = Signal1,
		openPicker = function(p1)
			-- upvalues: Signal2 (copy), Signal1 (copy), Signal2_1 (copy), setShown (copy)
			Signal2(p1)
			setShown(p1)
		end,
		closePicker = function()
			-- upvalues: Signal2 (copy)
			Signal2(nil)
		end,
		closePickerForMessage = function(MessageId)
			-- upvalues: Signal (copy), Signal2 (copy), Signal1 (copy), Signal2_1 (copy), setShown (copy)
			local SignalResult = Signal(false)
			
			if SignalResult ~= nil and SignalResult.messageId == MessageId then
				Signal2(nil)
			end
			local SignalResult1 = Signal1(false)
			
			if SignalResult1 ~= nil and SignalResult1.messageId == MessageId then
				setShown(nil)
			end
		end,
		onPickerClosed = function()
			-- upvalues: Signal (copy), Signal1 (copy), Signal2_1 (copy), setShown (copy)
			if Signal(false) == nil then
				setShown(nil)
			end
		end
	}
end