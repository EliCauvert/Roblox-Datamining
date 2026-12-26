-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local Players = game:GetService("Players")
local List = { "/team ", "/t ", "% " }

function IsTeamCommand(Text: string): boolean
	-- upvalues: List (copy)
	for i = 1, #List do
		local Item = List[i]
		
		if string.sub(Text, 1, Item:len()):lower() == Item then
			return true
		end
	end
	return false
end

local Module = {}
Module.__index = Module
local UtilModule = require(script.Parent:WaitForChild("Util"))

function Module.EnterTeamChat(p1)
	p1.TeamChatEntered = true
	p1.MessageModeButton.Size = UDim2.new(0, 1000, 1, 0)
	p1.MessageModeButton.Text = "[Team]"
	p1.MessageModeButton.TextColor3 = p1:GetTeamChatColor()
	local X = p1.MessageModeButton.TextBounds.X
	p1.MessageModeButton.Size = UDim2.new(0, X, 1, 0)
	p1.TextBox.Size = UDim2.new(1, -X, 1, 0)
	p1.TextBox.Position = UDim2.new(0, X, 0, 0)
	p1.OriginalTeamText = p1.TextBox.Text
	p1.TextBox.Text = " "
end

function Module.TextUpdated(p1)
	local Text = p1.TextBox.Text
	
	if p1.TeamChatEntered then
		if Text == "" then
			p1.MessageModeButton.Text = ""
			p1.MessageModeButton.Size = UDim2.new(0, 0, 0, 0)
			p1.TextBox.Size = UDim2.new(1, 0, 1, 0)
			p1.TextBox.Position = UDim2.new(0, 0, 0, 0)
			p1.TextBox.Text = ""
			p1.TeamChatEntered = false
			p1.ChatBar:ResetCustomState()
			p1.ChatBar:CaptureFocus()
		end
	elseif IsTeamCommand(Text) then
		p1:EnterTeamChat()
	end
end

function Module.GetMessage(p1)
	return if p1.TeamChatEntered then "/t " .. p1.TextBox.Text else p1.TextBox.Text
end

function Module:ProcessCompletedMessage(): boolean
	return false
end

function Module.Destroy(p1)
	p1.MessageModeConnection:disconnect()
	p1.Destroyed = true
end

function Module.GetTeamChatColor(p1)
	-- upvalues: Players (copy)
	local LocalPlayer = Players.LocalPlayer
	
	if LocalPlayer.Team then
		return LocalPlayer.Team.TeamColor.Color
	elseif p1.ChatSettings.DefaultChannelNameColor then
		return p1.ChatSettings.DefaultChannelNameColor
	else
		return Color3.fromRGB(35, 76, 142)
	end
end

local Methods = {
	new = function(ChatWindow, ChatBar, ChatSettings)
		-- upvalues: Module (copy)
		local Meta = setmetatable({}, Module)
		Meta.Destroyed = false
		Meta.ChatWindow = ChatWindow
		Meta.ChatBar = ChatBar
		Meta.ChatSettings = ChatSettings
		Meta.TextBox = ChatBar:GetTextBox()
		Meta.MessageModeButton = ChatBar:GetMessageModeTextButton()
		Meta.OriginalTeamText = ""
		Meta.TeamChatEntered = false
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
		Meta:EnterTeamChat()
		
		return Meta
	end
}

function ProcessMessage(p1, ChatWindow, ChatBar, ChatSettings)
	-- upvalues: Methods (copy)
	if ChatBar.TargetChannel == "Team" then return end
	if IsTeamCommand(p1) then
		return Methods.new(ChatWindow, ChatBar, ChatSettings)
	else
		return nil
	end
end

return {
	[UtilModule.KEY_COMMAND_PROCESSOR_TYPE] = UtilModule.IN_PROGRESS_MESSAGE_PROCESSOR,
	[UtilModule.KEY_PROCESSOR_FUNCTION] = ProcessMessage
}