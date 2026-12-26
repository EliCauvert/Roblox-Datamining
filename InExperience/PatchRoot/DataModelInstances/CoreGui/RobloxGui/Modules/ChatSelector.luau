-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.7ms ]]

local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local _ = RobloxGui:WaitForChild("Modules")
local StarterGui = game:GetService("StarterGui")
local _ = game:GetService("UserInputService")
local _ = game:GetService("GuiService")
local Players = game:GetService("Players")
local ChatUtilModule = require(RobloxGui.Modules.ChatUtil)
local ClassicChat = Players.ClassicChat
local BubbleChat = Players.BubbleChat
local SharedFlagsModule = require(game:GetService("CorePackages").Workspace.Packages.SharedFlags)
local FFlagEnableConsoleExpControls = SharedFlagsModule.FFlagEnableConsoleExpControls
local _ = SharedFlagsModule.FFlagChromeChatGamepadSupportFix
local NewChatModule = nil
local Visibility = nil
local T = {}
local Properties = { Visible = not game:GetService("VRService").VREnabled }
local Module = {
	ToggleVisibility = function(_)
		-- upvalues: NewChatModule (ref), Properties (copy)
		if NewChatModule then
			NewChatModule:ToggleVisibility()
		else
			Properties.Visible = not Properties.Visible
		end
	end,
	SetVisible = function(_, Visible)
		-- upvalues: NewChatModule (ref), Properties (copy)
		if NewChatModule then
			NewChatModule:SetVisible(Visible)
		else
			Properties.Visible = Visible
		end
	end,
	FocusChatBar = function(_)
		-- upvalues: NewChatModule (ref)
		if NewChatModule then
			NewChatModule:FocusChatBar()
		end
	end,
	FocusSelectChatBar = function(_, p1, p2)
		-- upvalues: NewChatModule (ref), FFlagEnableConsoleExpControls (copy)
		if NewChatModule and FFlagEnableConsoleExpControls then
			NewChatModule:FocusSelectChatBar(p1, p2)
		end
	end,
	EnterWhisperState = function(_, p1)
		-- upvalues: NewChatModule (ref)
		if not NewChatModule then return end
		return NewChatModule:EnterWhisperState(p1)
	end,
	GetVisibility = function(_)
		-- upvalues: NewChatModule (ref), Properties (copy)
		if NewChatModule then
			return NewChatModule:GetVisibility()
		else
			return Properties.Visible
		end
	end,
	GetMessageCount = function(_)
		-- upvalues: NewChatModule (ref)
		if NewChatModule then
			return NewChatModule:GetMessageCount()
		else
			return 0
		end
	end,
	TopbarEnabledChanged = function(_, ...)
		-- upvalues: NewChatModule (ref)
		if not NewChatModule then return end
		return NewChatModule:TopbarEnabledChanged(...)
	end,
	IsFocused = function(_, p1)
		-- upvalues: NewChatModule (ref)
		if NewChatModule then
			return NewChatModule:IsFocused(p1)
		else
			return false
		end
	end,
	ClassicChatEnabled = function(_)
		-- upvalues: NewChatModule (ref), ClassicChat (copy)
		if NewChatModule then
			return NewChatModule:ClassicChatEnabled()
		else
			return ClassicChat
		end
	end,
	IsBubbleChatOnly = function(_)
		-- upvalues: NewChatModule (ref), BubbleChat (copy), ClassicChat (copy)
		if NewChatModule then
			return NewChatModule:IsBubbleChatOnly()
		else
			return BubbleChat and not ClassicChat
		end
	end,
	IsDisabled = function(_)
		-- upvalues: NewChatModule (ref), BubbleChat (copy), ClassicChat (copy)
		if NewChatModule then
			return NewChatModule:IsDisabled()
		else
			return not (BubbleChat or ClassicChat)
		end
	end
}

function Module:HideTemp(Key, p1)
	-- upvalues: T (copy), Visibility (ref), Module (copy)
	local function isHideTempKeysEmpty(): boolean --[[ Line: 128 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: T (upval)
		return next(T) == nil
	end
	
	if if isHideTempKeysEmpty() then true else false then
		Visibility = Module:GetVisibility()
	end
	if p1 then
		T[Key] = p1
	else
		T[Key] = nil
	end
	Module:SetVisible(Visibility and (if isHideTempKeysEmpty() then true else false))
end

Module.ChatBarFocusChanged = ChatUtilModule.Signal()
Module.ChatWindowToggled = ChatUtilModule.Signal()
Module.ChatActiveChanged = ChatUtilModule.Signal()
Module.ChatActiveChanged:connect(function(Visible)
	-- upvalues: Module (copy)
	Module:SetVisible(Visible)
end)
Module.VisibilityStateChanged = ChatUtilModule.Signal()
Module.MessagesChanged = ChatUtilModule.Signal()
Module.BubbleChatOnlySet = ChatUtilModule.Signal()
Module.ChatDisabled = ChatUtilModule.Signal()
local Flag = false
local List = {}

local function NonFunc() end

StarterGui:RegisterSetCore("ChatMakeSystemMessage", function(p1)
	-- upvalues: Flag (ref), List (copy)
	if not Flag then
		table.insert(List, p1)
	end
end)
StarterGui:RegisterSetCore("ChatWindowPosition", NonFunc)
StarterGui:RegisterGetCore("ChatWindowPosition", NonFunc)
StarterGui:RegisterSetCore("ChatWindowSize", NonFunc)
StarterGui:RegisterGetCore("ChatWindowSize", NonFunc)
StarterGui:RegisterSetCore("ChatBarDisabled", NonFunc)
StarterGui:RegisterGetCore("ChatBarDisabled", NonFunc)
StarterGui:RegisterGetCore("ChatActive", function()
	-- upvalues: Module (copy)
	return Module:GetVisibility()
end)
StarterGui:RegisterSetCore("ChatActive", function(p1)
	-- upvalues: Module (copy)
	Module.ChatActiveChanged:fire(p1)
end)

local function ConnectSignals(p1, p2, p3)
	if p1[p3] then
		p1[p3]:connect(function(...)
			-- upvalues: p2 (copy), p3 (copy)
			p2[p3]:fire(...)
		end)
	end
end

coroutine.wrap(function()
	-- upvalues: NewChatModule (ref), RobloxGui (copy), Module (copy), Players (copy), StarterGui (copy), Properties (copy), Flag (ref), List (copy)
	NewChatModule = require(RobloxGui.Modules.NewChat)
	local TextBox = NewChatModule
	
	if TextBox.ChatBarFocusChanged then
		local Str = "ChatBarFocusChanged"
		TextBox.ChatBarFocusChanged:connect(function(...)
			-- upvalues: Module (copy), Str (copy)
			Module[Str]:fire(...)
		end)
	end
	local TextBox1 = NewChatModule
	
	if TextBox1.VisibilityStateChanged then
		local Str1 = "VisibilityStateChanged"
		TextBox1.VisibilityStateChanged:connect(function(...)
			-- upvalues: Module (copy), Str1 (copy)
			Module[Str1]:fire(...)
		end)
	end
	local TextBox2 = NewChatModule
	
	if TextBox2.ChatWindowToggled then
		local Str2 = "ChatWindowToggled"
		TextBox2.ChatWindowToggled:connect(function(...)
			-- upvalues: Module (copy), Str2 (copy)
			Module[Str2]:fire(...)
		end)
	end
	local TextBox3 = NewChatModule
	
	if TextBox3.ChatActiveChanged then
		local Str3 = "ChatActiveChanged"
		TextBox3.ChatActiveChanged:connect(function(...)
			-- upvalues: Module (copy), Str3 (copy)
			Module[Str3]:fire(...)
		end)
	end
	local TextBox4 = NewChatModule
	
	if TextBox4.BubbleChatOnlySet then
		local Str4 = "BubbleChatOnlySet"
		TextBox4.BubbleChatOnlySet:connect(function(...)
			-- upvalues: Module (copy), Str4 (copy)
			Module[Str4]:fire(...)
		end)
	end
	local TextBox5 = NewChatModule
	
	if TextBox5.ChatDisabled then
		local Str5 = "ChatDisabled"
		TextBox5.ChatDisabled:connect(function(...)
			-- upvalues: Module (copy), Str5 (copy)
			Module[Str5]:fire(...)
		end)
	end
	while Players.LocalPlayer == nil do
		Players.ChildAdded:wait()
	end
	local _ = Players.LocalPlayer
	local TextBox6 = NewChatModule
	
	if TextBox6.MessagesChanged then
		local Str6 = "MessagesChanged"
		TextBox6.MessagesChanged:connect(function(...)
			-- upvalues: Module (copy), Str6 (copy)
			Module[Str6]:fire(...)
		end)
	end
	StarterGui:RegisterGetCore("UseNewLuaChat", function(): boolean
		return true
	end)
	NewChatModule:SetVisible(Properties.Visible)
	StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Chat))
	Flag = true
	
	for _, Value in pairs(List) do
		pcall(function()
			-- upvalues: StarterGui (upval), Value (copy)
			StarterGui:SetCore("ChatMakeSystemMessage", Value)
		end)
	end
end)()

return Module