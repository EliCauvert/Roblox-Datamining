local SocialCommon = script:FindFirstAncestor("SocialCommon")
local SignalsModule = require(SocialCommon.Parent.Signals)
local ChatEntryOptionModule = require(SocialCommon.Enums.ChatEntryOption)
local TempSharedChatStateModule = require(SocialCommon.Utils.TempSharedChatState)

return function()
	-- upvalues: SignalsModule (copy), ChatEntryOptionModule (copy), TempSharedChatStateModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal({
		[ChatEntryOptionModule.ChatInWindow] = true,
		[ChatEntryOptionModule.ChatInPeekView] = false,
		[ChatEntryOptionModule.FriendsPageChatButton] = false,
		[ChatEntryOptionModule.PinChat] = false,
		[ChatEntryOptionModule.MultiplePinnedChats] = false
	})
	
	local function applyShared(Options)
		-- upvalues: Signal (copy), ChatEntryOptionModule (upval), Signal2 (copy)
		if type(Options) ~= "table" then return end
		local Copy = table.clone(Signal(false))
		
		local function _(Key)
			-- upvalues: Options (copy), Copy (copy)
			local Option = Options[Key]
			
			if type(Option) == "boolean" then
				Copy[Key] = Option
			end
		end
		
		local ChatInWindow = ChatEntryOptionModule.ChatInWindow
		local Option = Options[ChatInWindow]
		
		if type(Option) == "boolean" then
			Copy[ChatInWindow] = Option
		end
		local ChatInPeekView = ChatEntryOptionModule.ChatInPeekView
		local Option1 = Options[ChatInPeekView]
		
		if type(Option1) == "boolean" then
			Copy[ChatInPeekView] = Option1
		end
		local FriendsPageChatButton = ChatEntryOptionModule.FriendsPageChatButton
		local Option2 = Options[FriendsPageChatButton]
		
		if type(Option2) == "boolean" then
			Copy[FriendsPageChatButton] = Option2
		end
		local PinChat = ChatEntryOptionModule.PinChat
		local Option3 = Options[PinChat]
		
		if type(Option3) == "boolean" then
			Copy[PinChat] = Option3
		end
		local MultiplePinnedChats = ChatEntryOptionModule.MultiplePinnedChats
		local Option4 = Options[MultiplePinnedChats]
		
		if type(Option4) == "boolean" then
			Copy[MultiplePinnedChats] = Option4
		end
		Signal2(Copy)
	end
	
	applyShared(TempSharedChatStateModule.read("options"))
	TempSharedChatStateModule.subscribe("options", applyShared)
	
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
	local ChatInPeekView = ChatEntryOptionModule.ChatInPeekView
	local Computed1 = SignalsModule.createComputed(function(p1): boolean
		-- upvalues: Signal (copy), ChatInPeekView (copy)
		return Signal(p1)[ChatInPeekView] == true
	end)
	local FriendsPageChatButton = ChatEntryOptionModule.FriendsPageChatButton
	local Computed2 = SignalsModule.createComputed(function(p1): boolean
		-- upvalues: Signal (copy), FriendsPageChatButton (copy)
		return Signal(p1)[FriendsPageChatButton] == true
	end)
	local PinChat = ChatEntryOptionModule.PinChat
	
	return {
		getOptions = Signal,
		setOption = function(Key, p1)
			-- upvalues: Signal (copy), Signal2 (copy), TempSharedChatStateModule (upval)
			local Copy = table.clone(Signal(false))
			Copy[Key] = p1
			Signal2(Copy)
			TempSharedChatStateModule.write("options", Copy)
		end,
		getOpenChatInWindow = Computed,
		getOpenChatInPeekView = Computed1,
		getShowFriendsPageChatButton = Computed2,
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