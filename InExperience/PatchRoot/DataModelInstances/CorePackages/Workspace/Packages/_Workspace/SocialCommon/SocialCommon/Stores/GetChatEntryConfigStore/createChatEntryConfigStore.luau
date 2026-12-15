local SocialCommon = script:FindFirstAncestor("SocialCommon")
local SignalsModule = require(SocialCommon.Parent.Signals)
local ChatEntryOptionModule = require(SocialCommon.Enums.ChatEntryOption)

return function()
	-- upvalues: SignalsModule (copy), ChatEntryOptionModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal({
		[ChatEntryOptionModule.ChatInWindow] = true,
		[ChatEntryOptionModule.FriendsPageChatButton] = false,
		[ChatEntryOptionModule.PinChat] = false,
		[ChatEntryOptionModule.MultiplePinnedChats] = false
	})
	
	local function _(p1)
		-- upvalues: SignalsModule (upval), Signal (copy)
		return SignalsModule.createComputed(function(p2): boolean
			-- upvalues: Signal (upval), p1 (copy)
			return Signal(p2)[p1] == true
		end)
	end
	
	local ChatInWindow = ChatEntryOptionModule.ChatInWindow
	local Computed = SignalsModule.createComputed(function(p1): boolean
		-- upvalues: Signal (copy), ChatInWindow (copy)
		return Signal(p1)[ChatInWindow] == true
	end)
	local FriendsPageChatButton = ChatEntryOptionModule.FriendsPageChatButton
	local Computed1 = SignalsModule.createComputed(function(p1): boolean
		-- upvalues: Signal (copy), FriendsPageChatButton (copy)
		return Signal(p1)[FriendsPageChatButton] == true
	end)
	local PinChat = ChatEntryOptionModule.PinChat
	
	return {
		getOptions = Signal,
		setOption = function(Key, p1)
			-- upvalues: Signal (copy), Signal2 (copy)
			local Copy = table.clone(Signal(false))
			Copy[Key] = p1
			Signal2(Copy)
		end,
		getOpenChatInWindow = Computed,
		getShowFriendsPageChatButton = Computed1,
		getAllowPinChat = SignalsModule.createComputed(function(p1): boolean
			-- upvalues: Signal (copy), PinChat (copy)
			return Signal(p1)[PinChat] == true
		end),
		getAllowMultiplePinnedChats = SignalsModule.createComputed(function(p1): boolean
			-- upvalues: Signal (copy), ChatEntryOptionModule (upval)
			local SignalResult = Signal(p1)
			
			return SignalResult[ChatEntryOptionModule.PinChat] == true and SignalResult[ChatEntryOptionModule.MultiplePinnedChats] == true
		end)
	}
end