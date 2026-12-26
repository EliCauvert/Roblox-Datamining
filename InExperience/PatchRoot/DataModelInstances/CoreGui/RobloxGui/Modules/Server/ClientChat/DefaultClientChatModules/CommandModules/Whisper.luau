-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.9ms ]]

local UtilModule = require(script.Parent:WaitForChild("Util"))
local ChatSettingsModule = require(script.Parent.Parent:WaitForChild("ChatSettings"))
local Players = game:GetService("Players")
local ChatLocalizationModule = nil
pcall(function()
	-- upvalues: ChatLocalizationModule (ref)
	ChatLocalizationModule = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)
local LocalPlayer = Players.LocalPlayer
while LocalPlayer == nil do
	Players.ChildAdded:wait()
	LocalPlayer = Players.LocalPlayer
end
local Module = {}
Module.__index = Module

function Module:TrimWhisperCommand(Text: string)
	return if string.sub(Text, 1, 3):lower() == "/w " then string.sub(Text, 4) elseif string.sub(Text, 1, 9):lower() == "/whisper " then string.sub(Text, 10) else nil
end

function Module:TrimWhiteSpace(Text: string)
	return string.gsub(Text, "%s+", ""), Text[#Text] == " "
end

function Module:ShouldAutoCompleteNames()
	-- upvalues: ChatSettingsModule (copy)
	return ChatSettingsModule.WhisperCommandAutoCompletePlayerNames == nil or ChatSettingsModule.WhisperCommandAutoCompletePlayerNames
end

function Module.GetWhisperingPlayer(p1, Text: string)
	-- upvalues: Players (copy), LocalPlayer (ref), ChatSettingsModule (copy)
	local TrimWhisperCommandResult = p1:TrimWhisperCommand((Text:lower()))
	
	if TrimWhisperCommandResult then
		local TrimWhiteSpaceResult, TrimWhiteSpaceResult2 = p1:TrimWhiteSpace(TrimWhisperCommandResult)
		local T = {}
		local T1 = {}
		local Players1 = Players:GetPlayers()
		
		for i = 1, #Players1 do
			if Players1[i] ~= LocalPlayer then
				if string.sub(Players1[i].Name:lower(), 1, (string.len(TrimWhiteSpaceResult))) == TrimWhiteSpaceResult then
					T[Players1[i]] = Players1[i].Name:lower()
				end
				if ChatSettingsModule.WhisperByDisplayName then
					local Lowered: string = Players1[i].DisplayName:lower()
					
					if string.sub(Lowered, 1, (string.len(TrimWhiteSpaceResult))) == TrimWhiteSpaceResult then
						T1[Players1[i]] = Lowered
					end
				end
			end
		end
		local Count = 0
		local v1 = nil
		local v2 = nil
		
		for i, Value in pairs(T) do
			Count += 1
			v1 = i
			v2 = Value
			
			if Value == TrimWhiteSpaceResult and TrimWhiteSpaceResult2 then
				return i
			end
		end
		if ChatSettingsModule.WhisperByDisplayName then
			for i, Value1 in pairs(T1) do
				if v1 ~= i then
					Count += 1
					v1 = i
					v2 = Value1
				end
			end
		end
		if Count == 1 then
			if p1:ShouldAutoCompleteNames() then
				return v1
			elseif v2 == TrimWhiteSpaceResult then
				return v1
			end
		end
	end
	return nil
end

function Module.GetWhisperChanneNameColor(p2)
	if p2.ChatSettings.WhisperChannelNameColor then
		return p2.ChatSettings.WhisperChannelNameColor
	else
		return Color3.fromRGB(102, 14, 102)
	end
end

function Module.EnterWhisperState(p2, Player: Player)
	-- upvalues: ChatSettingsModule (copy), ChatLocalizationModule (ref)
	p2.PlayerNameEntered = true
	p2.PlayerName = Player.Name
	p2.PlayerDisplayName = Player.DisplayName
	p2.MessageModeButton.Size = UDim2.new(0, 1000, 1, 0)
	local Formatted = if ChatSettingsModule.PlayerDisplayNamesEnabled and ChatSettingsModule.WhisperByDisplayName then string.format("[To %s]", Player.DisplayName) else string.format("[To %s]", Player.Name)
	
	if ChatLocalizationModule.tryLocalize then
		Formatted = ChatLocalizationModule:tryLocalize(Formatted)
	end
	p2.MessageModeButton.Text = Formatted
	p2.MessageModeButton.TextColor3 = p2:GetWhisperChanneNameColor()
	local CeiledX = math.ceil(p2.MessageModeButton.TextBounds.X)
	p2.MessageModeButton.Size = UDim2.new(0, CeiledX, 1, 0)
	p2.TextBox.Size = UDim2.new(1, -CeiledX, 1, 0)
	p2.TextBox.Position = UDim2.new(0, CeiledX, 0, 0)
	p2.TextBox.Text = " "
end

function Module.TextUpdated(p2)
	local Text = p2.TextBox.Text
	
	if not p2.PlayerNameEntered then
		local WhisperingPlayer = p2:GetWhisperingPlayer(Text)
		
		if WhisperingPlayer then
			p2:EnterWhisperState(WhisperingPlayer)
		end
	elseif Text == "" then
		p2.MessageModeButton.Text = ""
		p2.MessageModeButton.Size = UDim2.new(0, 0, 0, 0)
		p2.TextBox.Size = UDim2.new(1, 0, 1, 0)
		p2.TextBox.Position = UDim2.new(0, 0, 0, 0)
		p2.TextBox.Text = ""
		p2.PlayerNameEntered = false
		p2.ChatBar:ResetCustomState()
		p2.ChatBar:CaptureFocus()
	end
end

function Module.GetMessage(p2)
	return if p2.PlayerNameEntered then "/w " .. p2.PlayerName .. " " .. p2.TextBox.Text else p2.TextBox.Text
end

function Module:ProcessCompletedMessage(): boolean
	return false
end

function Module.Destroy(p2)
	p2.MessageModeConnection:disconnect()
	p2.Destroyed = true
end

local Methods = {
	new = function(ChatWindow, ChatBar, ChatSettings, Player)
		-- upvalues: Module (copy)
		local Meta = setmetatable({}, Module)
		Meta.Destroyed = false
		Meta.ChatWindow = ChatWindow
		Meta.ChatBar = ChatBar
		Meta.ChatSettings = ChatSettings
		Meta.TextBox = ChatBar:GetTextBox()
		Meta.MessageModeButton = ChatBar:GetMessageModeTextButton()
		Meta.OriginalWhisperText = ""
		Meta.PlayerNameEntered = false
		Meta.MessageModeConnection = Meta.MessageModeButton.MouseButton1Click:connect(function()
			-- upvalues: Meta (copy)
			local Text = Meta.TextBox.Text
			
			if string.sub(Text, 1, 1) == " " then
				Text = string.sub(Text, 2)
			end
			Meta.ChatBar:ResetCustomState()
			Meta.ChatBar:SetTextBoxText(Text)
			Meta.ChatBar:CaptureFocus()
		end)
		
		if Player then
			Meta:EnterWhisperState(Player)
			
			return Meta
		else
			Meta:TextUpdated()
			
			return Meta
		end
	end
}

function ProcessMessage(Text: string, ChatWindow, ChatBar, ChatSettings)
	-- upvalues: Methods (copy)
	if string.sub(Text, 1, 3):lower() == "/w " or string.sub(Text, 1, 9):lower() == "/whisper " then
		return Methods.new(ChatWindow, ChatBar, ChatSettings)
	else
		return nil
	end
end

function CreateCustomState(p2, ChatWindow, ChatBar, ChatSettings)
	-- upvalues: Methods (copy)
	return Methods.new(ChatWindow, ChatBar, ChatSettings, p2)
end

return {
	[UtilModule.KEY_COMMAND_PROCESSOR_TYPE] = UtilModule.IN_PROGRESS_MESSAGE_PROCESSOR,
	[UtilModule.KEY_PROCESSOR_FUNCTION] = ProcessMessage,
	CustomStateCreator = CreateCustomState
}