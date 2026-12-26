-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.1ms ]]

local StarterGui = game:GetService("StarterGui")
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local IsChatVersionMatch = TextChatService.ChatVersion == Enum.ChatVersion.LegacyChatService
local Flag = false
local ClassicChat = Players.ClassicChat
local BubbleChat = Players.BubbleChat
local ChatUtilModule = require(game:GetService("CoreGui"):WaitForChild("RobloxGui").Modules.ChatUtil)
local CorePackages = game:GetService("CorePackages")
local ExpChatModule = require(CorePackages.Workspace.Packages.ExpChat)
local SharedFlagsModule = require(CorePackages.Workspace.Packages.SharedFlags)
local GetFFlagExpChatAlwaysRunTCSFunction = SharedFlagsModule.getFFlagExpChatAlwaysRunTCS
local FFlagEnableConsoleExpControls = SharedFlagsModule.FFlagEnableConsoleExpControls
local FFlagExpChatWindowSyncUnibar = SharedFlagsModule.FFlagExpChatWindowSyncUnibar
local TransparencyStore = ExpChatModule.Stores.GetTransparencyStore(false)

local function shouldForceLegacyChatToBeHidden(): boolean
	-- upvalues: IsChatVersionMatch (ref), TextChatService (copy), GetFFlagExpChatAlwaysRunTCSFunction (copy)
	IsChatVersionMatch = TextChatService.ChatVersion == Enum.ChatVersion.LegacyChatService
	
	return if GetFFlagExpChatAlwaysRunTCSFunction() then IsChatVersionMatch else false
end

local Module = {}
local Config = {
	Visible = true,
	MessageCount = 0,
	TopbarEnabled = true,
	CoreGuiEnabled = true
}
local Config1 = { ChatWindow = nil, GetCore = nil, SetCore = nil }
local EventConnections = {}
local T = {}

local function FindInCollectionByKeyAndType(ChatWindow, ParameterName, ClassName) --[[ Line: 62 | Recovered 16 calls inlined by the compiler ]]
	return if ChatWindow and ChatWindow[ParameterName] and ChatWindow[ParameterName]:IsA(ClassName) then ChatWindow[ParameterName] else nil
end

local function DispatchEvent(Str, ...): boolean
	-- upvalues: Config1 (copy), FindInCollectionByKeyAndType (copy)
	local ChatWindow = Config1.ChatWindow
	local BindableEvent = FindInCollectionByKeyAndType(ChatWindow, Str, "BindableEvent")
	
	if BindableEvent then
		BindableEvent:Fire(...)
		
		return true
	else
		return false
	end
end

local function AttemptInvokeFunction(Str, ...)
	-- upvalues: Config1 (copy), FindInCollectionByKeyAndType (copy)
	local ChatWindow = Config1.ChatWindow
	local BindableFunction = FindInCollectionByKeyAndType(ChatWindow, Str, "BindableFunction")
	
	if BindableFunction then
		return true, BindableFunction:Invoke()
	else
		return false, nil
	end
end

local function DoConnectGetCore(ParameterName)
	-- upvalues: StarterGui (copy), Config1 (copy), FindInCollectionByKeyAndType (copy)
	StarterGui:RegisterGetCore(ParameterName, function(p1)
		-- upvalues: Config1 (upval), ParameterName (copy), FindInCollectionByKeyAndType (upval)
		local GetCore = Config1.GetCore
		local BindableFunction = FindInCollectionByKeyAndType(GetCore, ParameterName, "BindableFunction")
		
		return if BindableFunction then BindableFunction:Invoke(p1) else nil
	end)
end

function Module:ToggleVisibility()
	-- upvalues: Config (copy), IsChatVersionMatch (ref), TextChatService (copy), GetFFlagExpChatAlwaysRunTCSFunction (copy), Module (copy), DispatchEvent (copy), FFlagExpChatWindowSyncUnibar (copy), ExpChatModule (copy), TransparencyStore (copy)
	Config.Visible = not Config.Visible
	IsChatVersionMatch = TextChatService.ChatVersion == Enum.ChatVersion.LegacyChatService
	
	if if GetFFlagExpChatAlwaysRunTCSFunction() then IsChatVersionMatch else false then
		Module.VisibilityStateChanged:fire(Config.Visible)
	elseif not DispatchEvent("ToggleVisibility") then
		Module.VisibilityStateChanged:fire(Config.Visible)
	end
	if not FFlagExpChatWindowSyncUnibar then
		ExpChatModule.Events.ChatTopBarButtonActivated(Config.Visible)
	end
	if Config.Visible then
		TransparencyStore.resetAllTransparency()
	end
	Module.ChatWindowToggled:fire(Config.Visible)
end

function Module:SetVisible(Visible)
	-- upvalues: Config (copy), FFlagExpChatWindowSyncUnibar (copy), ExpChatModule (copy), TransparencyStore (copy), Module (copy), IsChatVersionMatch (ref), TextChatService (copy), GetFFlagExpChatAlwaysRunTCSFunction (copy), DispatchEvent (copy)
	Config.Visible = Visible
	
	if not FFlagExpChatWindowSyncUnibar then
		ExpChatModule.Events.ChatTopBarButtonActivated(Config.Visible)
	end
	if Config.Visible then
		TransparencyStore.resetAllTransparency()
	end
	Module.ChatWindowToggled:fire(Config.Visible)
	IsChatVersionMatch = TextChatService.ChatVersion == Enum.ChatVersion.LegacyChatService
	
	if if GetFFlagExpChatAlwaysRunTCSFunction() then IsChatVersionMatch else false then
		DispatchEvent("SetVisible", false)
		Module.VisibilityStateChanged:fire(false)
		
		return
	end
	if not DispatchEvent("SetVisible", Config.Visible) then
		Module.VisibilityStateChanged:fire(Config.Visible)
	end
end

function Module:FocusChatBar()
	-- upvalues: DispatchEvent (copy), ExpChatModule (copy)
	DispatchEvent("FocusChatBar")
	ExpChatModule.Events.ChatTopBarFocusActivated()
end

function Module:FocusSelectChatBar(p1, p2)
	-- upvalues: FFlagEnableConsoleExpControls (copy), ExpChatModule (copy)
	if FFlagEnableConsoleExpControls then
		ExpChatModule.Events.ChatTopBarFocusSelect(p1, p2)
	end
end

function Module:EnterWhisperState(p1)
	-- upvalues: DispatchEvent (copy)
	return DispatchEvent("EnterWhisperState", p1)
end

function Module:GetVisibility()
	-- upvalues: AttemptInvokeFunction (copy), Config (copy)
	local GetVisibility, GetVisibility2 = AttemptInvokeFunction("GetVisibility")
	
	return if GetVisibility then GetVisibility2 else Config.Visible
end

function Module:GetMessageCount()
	-- upvalues: AttemptInvokeFunction (copy), Config (copy)
	local GetMessageCount, GetMessageCount2 = AttemptInvokeFunction("GetMessageCount")
	
	return if GetMessageCount then GetMessageCount2 else Config.MessageCount
end

function Module:TopbarEnabledChanged(TopbarEnabled)
	-- upvalues: Config (copy), DispatchEvent (copy)
	Config.TopbarEnabled = TopbarEnabled
	DispatchEvent("TopbarEnabledChanged", Config.TopbarEnabled)
end

function Module:IsFocused(p1)
	-- upvalues: AttemptInvokeFunction (copy)
	local IsFocused, IsFocused2 = AttemptInvokeFunction("IsFocused", p1)
	
	return if IsFocused then IsFocused2 else false
end

function Module:ClassicChatEnabled()
	-- upvalues: ClassicChat (ref)
	return ClassicChat
end

function Module:IsBubbleChatOnly(): boolean
	-- upvalues: BubbleChat (ref), ClassicChat (ref)
	return BubbleChat and not ClassicChat
end

function Module:IsDisabled(): boolean
	-- upvalues: BubbleChat (ref), ClassicChat (ref)
	return not (BubbleChat or ClassicChat)
end

function SetInitialChatTypes(p1)
	-- upvalues: Flag (ref), BubbleChat (ref), ClassicChat (ref), Module (copy)
	if Flag then return end
	Flag = true
	local BubbleChatEnabled = p1.BubbleChatEnabled
	local ClassicChatEnabled = p1.ClassicChatEnabled
	
	if type(BubbleChatEnabled) == "boolean" then
		BubbleChat = BubbleChatEnabled
	end
	if type(ClassicChatEnabled) == "boolean" then
		ClassicChat = ClassicChatEnabled
	end
	if not ClassicChat and not BubbleChat then
		Module.ChatDisabled:fire()
	end
	if BubbleChat and not ClassicChat then
		Module.BubbleChatOnlySet:fire()
	end
end

Module.ChatBarFocusChanged = ChatUtilModule.Signal()
Module.VisibilityStateChanged = ChatUtilModule.Signal()
Module.ChatWindowToggled = ChatUtilModule.Signal()
Module.MessagesChanged = ChatUtilModule.Signal()
Module.BubbleChatOnlySet = ChatUtilModule.Signal()
Module.ChatDisabled = ChatUtilModule.Signal()
local Chat = game:GetService("Chat")
Chat:GetPropertyChangedSignal("IsAutoMigrated"):Connect(function()
	-- upvalues: Chat (copy), DispatchEvent (copy), Module (copy)
	if Chat.IsAutoMigrated and not DispatchEvent("SetVisible", false) then
		Module.VisibilityStateChanged:fire(false)
	end
end)
StarterGui.CoreGuiChangedSignal:connect(function(CoreGuiType, CoreGuiEnabled)
	-- upvalues: Config (copy), DispatchEvent (copy)
	if CoreGuiType == Enum.CoreGuiType.All or CoreGuiType == Enum.CoreGuiType.Chat then
		Config.CoreGuiEnabled = CoreGuiEnabled
		DispatchEvent("CoreGuiEnabled", Config.CoreGuiEnabled)
	end
end)
GuiService:AddSpecialKey(Enum.SpecialKey.ChatHotkey)
GuiService.SpecialKeyPressed:connect(function(Key, Modifiers)
	-- upvalues: GuiService (copy), IsChatVersionMatch (ref), TextChatService (copy), GetFFlagExpChatAlwaysRunTCSFunction (copy), DispatchEvent (copy)
	if GuiService.MenuIsOpen then return end
	IsChatVersionMatch = TextChatService.ChatVersion == Enum.ChatVersion.LegacyChatService
	
	if not (if GetFFlagExpChatAlwaysRunTCSFunction() then IsChatVersionMatch else false) then
		DispatchEvent("SpecialKeyPressed", Key, Modifiers)
	end
end)

function DoConnectSetCore(ParameterName)
	-- upvalues: StarterGui (copy), Config1 (copy), T (copy), FindInCollectionByKeyAndType (copy)
	StarterGui:RegisterSetCore(ParameterName, function(p1)
		-- upvalues: Config1 (upval), ParameterName (copy), T (upval), FindInCollectionByKeyAndType (upval)
		local SetCore = Config1.SetCore
		local BindableEvent = FindInCollectionByKeyAndType(SetCore, ParameterName, "BindableEvent")
		
		if BindableEvent then
			BindableEvent:Fire(p1)
			
			return
		end
		if T[ParameterName] == nil then
			T[ParameterName] = {}
		end
		table.insert(T[ParameterName], p1)
	end)
end

DoConnectSetCore("ChatMakeSystemMessage")
DoConnectSetCore("ChatWindowPosition")
DoConnectSetCore("ChatWindowSize")
DoConnectSetCore("ChatBarDisabled")
local Str = "ChatWindowPosition"
StarterGui:RegisterGetCore("ChatWindowPosition", function(p1)
	-- upvalues: Config1 (copy), Str (copy)
	local GetCore = Config1.GetCore
	local BindableFunction = FindInCollectionByKeyAndType(GetCore, Str, "BindableFunction")
	
	return if BindableFunction then BindableFunction:Invoke(p1) else nil
end)
local Str1 = "ChatWindowSize"
StarterGui:RegisterGetCore("ChatWindowSize", function(p1)
	-- upvalues: Config1 (copy), Str1 (copy)
	local GetCore = Config1.GetCore
	local BindableFunction = FindInCollectionByKeyAndType(GetCore, Str1, "BindableFunction")
	
	return if BindableFunction then BindableFunction:Invoke(p1) else nil
end)
local Str2 = "ChatBarDisabled"
StarterGui:RegisterGetCore("ChatBarDisabled", function(p1)
	-- upvalues: Config1 (copy), Str2 (copy)
	local GetCore = Config1.GetCore
	local BindableFunction = FindInCollectionByKeyAndType(GetCore, Str2, "BindableFunction")
	
	return if BindableFunction then BindableFunction:Invoke(p1) else nil
end)

local function RegisterCoreGuiConnections(p1)
	-- upvalues: EventConnections (ref), Config1 (copy), Module (copy), Config (copy), T (copy), FindInCollectionByKeyAndType (copy)
	if type(p1) == "table" then
		local ChatWindow = p1.ChatWindow
		local SetCore = p1.SetCore
		local GetCore = p1.GetCore
		
		if type(ChatWindow) == "table" then
			for _, EventConnection in pairs(EventConnections) do
				EventConnection:disconnect()
			end
			if type(ChatWindow.ChatTypes) == "table" then
				SetInitialChatTypes(ChatWindow.ChatTypes)
			end
			EventConnections = {}
			Config1.ChatWindow = {}
			Config1.ChatWindow.ToggleVisibility = FindInCollectionByKeyAndType(ChatWindow, "ToggleVisibility", "BindableEvent")
			Config1.ChatWindow.SetVisible = FindInCollectionByKeyAndType(ChatWindow, "SetVisible", "BindableEvent")
			Config1.ChatWindow.FocusChatBar = FindInCollectionByKeyAndType(ChatWindow, "FocusChatBar", "BindableEvent")
			Config1.ChatWindow.EnterWhisperState = FindInCollectionByKeyAndType(ChatWindow, "EnterWhisperState", "BindableEvent")
			Config1.ChatWindow.TopbarEnabledChanged = FindInCollectionByKeyAndType(ChatWindow, "TopbarEnabledChanged", "BindableEvent")
			Config1.ChatWindow.IsFocused = FindInCollectionByKeyAndType(ChatWindow, "IsFocused", "BindableFunction")
			Config1.ChatWindow.SpecialKeyPressed = FindInCollectionByKeyAndType(ChatWindow, "SpecialKeyPressed", "BindableEvent")
			
			local function DoConnect(Str)
				-- upvalues: Config1 (upval), ChatWindow (copy), Module (upval), EventConnections (upval), FindInCollectionByKeyAndType (upval)
				Config1.ChatWindow[Str] = FindInCollectionByKeyAndType(ChatWindow, Str, "BindableEvent")
				
				if Config1.ChatWindow[Str] then
					table.insert(EventConnections, (Config1.ChatWindow[Str].Event:connect(function(...)
						-- upvalues: Module (upval), Str (copy)
						Module[Str]:fire(...)
					end)))
				end
			end
			
			DoConnect("ChatBarFocusChanged")
			DoConnect("VisibilityStateChanged")
			DoConnect("ChatWindowToggled")
			DoConnect("MessagesChanged")
			Config1.ChatWindow.MessagePosted = FindInCollectionByKeyAndType(ChatWindow, "MessagePosted", "BindableEvent")
			
			if Config1.ChatWindow.MessagePosted then
				table.insert(EventConnections, (Config1.ChatWindow.MessagePosted.Event:connect(function(Message)
					game:GetService("Players"):Chat(Message)
				end)))
			end
			Module:SetVisible(Config.Visible)
			Module:TopbarEnabledChanged(Config.TopbarEnabled)
			local CoreGuiEnabled = if ChatWindow and (ChatWindow.CoreGuiEnabled and ChatWindow.CoreGuiEnabled:IsA("BindableEvent")) then ChatWindow.CoreGuiEnabled else nil
			
			if CoreGuiEnabled then
				Config1.ChatWindow.CoreGuiEnabled = CoreGuiEnabled
				CoreGuiEnabled:Fire(Config.CoreGuiEnabled)
			end
		else
			error("Table 'ChatWindow' must be provided!")
		end
		if type(SetCore) == "table" and type(GetCore) == "table" then
			Config1.SetCore = {}
			Config1.GetCore = {}
			
			local function addSetCore(Key)
				-- upvalues: SetCore (copy), Config1 (upval), T (upval), FindInCollectionByKeyAndType (upval)
				local BindableEvent = FindInCollectionByKeyAndType(SetCore, Key, "BindableEvent")
				
				if BindableEvent then
					Config1.SetCore[Key] = BindableEvent
					
					if T[Key] then
						for _, Value in pairs(T[Key]) do
							BindableEvent:Fire(Value)
						end
						T[Key] = nil
					end
				end
			end
			
			addSetCore("ChatMakeSystemMessage")
			addSetCore("ChatWindowPosition")
			addSetCore("ChatWindowSize")
			addSetCore("ChatBarDisabled")
			Config1.GetCore.ChatWindowPosition = FindInCollectionByKeyAndType(GetCore, "ChatWindowPosition", "BindableFunction")
			Config1.GetCore.ChatWindowSize = if GetCore and (GetCore.ChatWindowSize and GetCore.ChatWindowSize:IsA("BindableFunction")) then GetCore.ChatWindowSize else nil
			Config1.GetCore.ChatBarDisabled = FindInCollectionByKeyAndType(GetCore, "ChatBarDisabled", "BindableFunction")
		elseif type(SetCore) ~= "nil" or type(GetCore) ~= "nil" then
			error("Both 'SetCore' and 'GetCore' must be tables if provided!")
		end
	end
end

ExpChatModule.listenToDispatch(function(p2)
	-- upvalues: Module (copy)
	if p2.type == "FocusChatHotKeyActivated" then
		Module:SetVisible(true)
	end
end)
StarterGui:RegisterSetCore("CoreGuiChatConnections", RegisterCoreGuiConnections)

return Module