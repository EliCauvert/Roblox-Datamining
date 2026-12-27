local Chat = game:GetService("Chat")
local Players = game:GetService("Players")
local StarterPlayerScripts = game:GetService("StarterPlayer"):WaitForChild("StarterPlayerScripts")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local ServerUtilModule = require(RobloxGui.Modules.Server.ServerUtil)
local SendChatAnalyticsModule = require(RobloxGui.Modules.Server.SendChatAnalytics)
local ChatWindowInstallerCheckClassName = game:DefineFastFlag("ChatWindowInstallerCheckClassName", false)
local Result1 = false
local Success, Result = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserIsChatTranslationEnabled2")
end)
Result1 = Success and Result

local function _(Object, ChildName, Parent)
	-- upvalues: ChatWindowInstallerCheckClassName (copy), ServerUtilModule (copy)
	local ChildName1 = Object:WaitForChild(ChildName)
	
	if ChatWindowInstallerCheckClassName and ChildName1.ClassName ~= "ModuleScript" then
		return ChildName1:Clone()
	else
		local LocalScript = Instance.new("LocalScript")
		LocalScript.Name = ChildName
		LocalScript.Source = ServerUtilModule.getSourceForServerScript(ChildName1)
		LocalScript.Parent = Parent
		
		return LocalScript
	end
end

local _ = function(Object, ChildName, Parent)
	-- upvalues: ChatWindowInstallerCheckClassName (copy), ServerUtilModule (copy)
	local ChildName1 = Object:WaitForChild(ChildName)
	
	if ChatWindowInstallerCheckClassName and ChildName1.ClassName ~= "ModuleScript" then
		return ChildName1:Clone()
	else
		local Module = Instance.new("ModuleScript")
		Module.Name = ChildName
		Module.Source = ServerUtilModule.getSourceForServerScript(ChildName1)
		Module.Parent = Parent
		
		return Module
	end
end

local _ = function(Object, ChildName, p1)
	local ChildName1 = Object:FindFirstChild(ChildName)
	
	return if ChildName1 and ChildName1:IsA("BoolValue") then ChildName1.Value else p1
end

return function()
	-- upvalues: Chat (copy), ChatWindowInstallerCheckClassName (copy), ServerUtilModule (copy), Result1 (ref), StarterPlayerScripts (copy), Players (copy), SendChatAnalyticsModule (copy)
	local t = {}
	local Archivable = true
	local ChatScript = Chat:FindFirstChild("ChatScript")
	
	if ChatScript then
		t.ChatScript = "True"
	else
		Archivable = false
		local ChatScript1 = script.Parent:WaitForChild("ChatScript")
		
		if ChatWindowInstallerCheckClassName and ChatScript1.ClassName ~= "ModuleScript" then
			ChatScript = ChatScript1:Clone()
		else
			local ChatScript2 = Instance.new("LocalScript")
			ChatScript2.Name = "ChatScript"
			ChatScript2.Source = ServerUtilModule.getSourceForServerScript(ChatScript1)
			ChatScript2.Parent = Chat
			ChatScript = ChatScript2
		end
		local ChatMain = script.Parent:WaitForChild("ChatMain")
		local Parent = nil
		
		if ChatWindowInstallerCheckClassName and ChatMain.ClassName ~= "ModuleScript" then
			Parent = ChatMain:Clone()
		else
			local ChatMain1 = Instance.new("ModuleScript")
			ChatMain1.Name = "ChatMain"
			ChatMain1.Source = ServerUtilModule.getSourceForServerScript(ChatMain)
			ChatMain1.Parent = ChatScript
			Parent = ChatMain1
		end
		local ChannelsBar = script.Parent:WaitForChild("ChannelsBar")
		
		if ChatWindowInstallerCheckClassName and ChannelsBar.ClassName ~= "ModuleScript" then
			local _ = ChannelsBar:Clone()
		else
			local ChannelsBar1 = Instance.new("ModuleScript")
			ChannelsBar1.Name = "ChannelsBar"
			ChannelsBar1.Source = ServerUtilModule.getSourceForServerScript(ChannelsBar)
			ChannelsBar1.Parent = Parent
		end
		local ChatBar = script.Parent:WaitForChild("ChatBar")
		
		if ChatWindowInstallerCheckClassName and ChatBar.ClassName ~= "ModuleScript" then
			local _ = ChatBar:Clone()
		else
			local ChatBar1 = Instance.new("ModuleScript")
			ChatBar1.Name = "ChatBar"
			ChatBar1.Source = ServerUtilModule.getSourceForServerScript(ChatBar)
			ChatBar1.Parent = Parent
		end
		local ChatChannel = script.Parent:WaitForChild("ChatChannel")
		
		if ChatWindowInstallerCheckClassName and ChatChannel.ClassName ~= "ModuleScript" then
			local _ = ChatChannel:Clone()
		else
			local ChatChannel1 = Instance.new("ModuleScript")
			ChatChannel1.Name = "ChatChannel"
			ChatChannel1.Source = ServerUtilModule.getSourceForServerScript(ChatChannel)
			ChatChannel1.Parent = Parent
		end
		local MessageLogDisplay = script.Parent:WaitForChild("MessageLogDisplay")
		
		if ChatWindowInstallerCheckClassName and MessageLogDisplay.ClassName ~= "ModuleScript" then
			local _ = MessageLogDisplay:Clone()
		else
			local MessageLogDisplay1 = Instance.new("ModuleScript")
			MessageLogDisplay1.Name = "MessageLogDisplay"
			MessageLogDisplay1.Source = ServerUtilModule.getSourceForServerScript(MessageLogDisplay)
			MessageLogDisplay1.Parent = Parent
		end
		local ChatWindow = script.Parent:WaitForChild("ChatWindow")
		
		if ChatWindowInstallerCheckClassName and ChatWindow.ClassName ~= "ModuleScript" then
			local _ = ChatWindow:Clone()
		else
			local ChatWindow1 = Instance.new("ModuleScript")
			ChatWindow1.Name = "ChatWindow"
			ChatWindow1.Source = ServerUtilModule.getSourceForServerScript(ChatWindow)
			ChatWindow1.Parent = Parent
		end
		local MessageLabelCreator = script.Parent:WaitForChild("MessageLabelCreator")
		
		if ChatWindowInstallerCheckClassName and MessageLabelCreator.ClassName ~= "ModuleScript" then
			local _ = MessageLabelCreator:Clone()
		else
			local MessageLabelCreator1 = Instance.new("ModuleScript")
			MessageLabelCreator1.Name = "MessageLabelCreator"
			MessageLabelCreator1.Source = ServerUtilModule.getSourceForServerScript(MessageLabelCreator)
			MessageLabelCreator1.Parent = Parent
		end
		local CommandProcessor = script.Parent:WaitForChild("CommandProcessor")
		
		if ChatWindowInstallerCheckClassName and CommandProcessor.ClassName ~= "ModuleScript" then
			local _ = CommandProcessor:Clone()
		else
			local CommandProcessor1 = Instance.new("ModuleScript")
			CommandProcessor1.Name = "CommandProcessor"
			CommandProcessor1.Source = ServerUtilModule.getSourceForServerScript(CommandProcessor)
			CommandProcessor1.Parent = Parent
		end
		local ChannelsTab = script.Parent:WaitForChild("ChannelsTab")
		
		if ChatWindowInstallerCheckClassName and ChannelsTab.ClassName ~= "ModuleScript" then
			local _ = ChannelsTab:Clone()
		else
			local ChannelsTab1 = Instance.new("ModuleScript")
			ChannelsTab1.Name = "ChannelsTab"
			ChannelsTab1.Source = ServerUtilModule.getSourceForServerScript(ChannelsTab)
			ChannelsTab1.Parent = Parent
		end
		local ObjectPool = script.Parent.Parent.Parent.Common:WaitForChild("ObjectPool")
		
		if ChatWindowInstallerCheckClassName and ObjectPool.ClassName ~= "ModuleScript" then
			local _ = ObjectPool:Clone()
		else
			local ObjectPool1 = Instance.new("ModuleScript")
			ObjectPool1.Name = "ObjectPool"
			ObjectPool1.Source = ServerUtilModule.getSourceForServerScript(ObjectPool)
			ObjectPool1.Parent = Parent
		end
		local MessageSender = script.Parent:WaitForChild("MessageSender")
		
		if ChatWindowInstallerCheckClassName and MessageSender.ClassName ~= "ModuleScript" then
			local _ = MessageSender:Clone()
		else
			local MessageSender1 = Instance.new("ModuleScript")
			MessageSender1.Name = "MessageSender"
			MessageSender1.Source = ServerUtilModule.getSourceForServerScript(MessageSender)
			MessageSender1.Parent = Parent
		end
		local CurveUtil = script.Parent:WaitForChild("CurveUtil")
		
		if ChatWindowInstallerCheckClassName and CurveUtil.ClassName ~= "ModuleScript" then
			local _ = CurveUtil:Clone()
		else
			local CurveUtil1 = Instance.new("ModuleScript")
			CurveUtil1.Name = "CurveUtil"
			CurveUtil1.Source = ServerUtilModule.getSourceForServerScript(CurveUtil)
			CurveUtil1.Parent = Parent
		end
		if Result1 then
			local ChatTranslationEnabled = Instance.new("BoolValue")
			ChatTranslationEnabled.Name = "ChatTranslationEnabled"
			ChatTranslationEnabled.Value = false
			ChatTranslationEnabled.Parent = Parent
		end
	end
	local Archivable1 = true
	local LocalScript1 = Chat:FindFirstChild("BubbleChat")
	
	if LocalScript1 then
		t.BubbleChat = "True"
	else
		Archivable1 = false
		local BubbleChat = script.Parent.BubbleChat:WaitForChild("BubbleChat")
		
		if ChatWindowInstallerCheckClassName and BubbleChat.ClassName ~= "ModuleScript" then
			LocalScript1 = BubbleChat:Clone()
		else
			local BubbleChat1 = Instance.new("LocalScript")
			BubbleChat1.Name = "BubbleChat"
			BubbleChat1.Source = ServerUtilModule.getSourceForServerScript(BubbleChat)
			BubbleChat1.Parent = Chat
			LocalScript1 = BubbleChat1
		end
	end
	local ClientChatModules = Chat:FindFirstChild("ClientChatModules")
	
	if ClientChatModules then
		t.ClientChatModules = "True"
	else
		ClientChatModules = Instance.new("Folder")
		ClientChatModules.Name = "ClientChatModules"
		ClientChatModules.Archivable = false
		ClientChatModules.Parent = Chat
	end
	if ClientChatModules:FindFirstChild("ChatSettings") then
		t.ChatSettings = "True"
	else
		local ChatSettings = script.Parent.DefaultClientChatModules:WaitForChild("ChatSettings")
		
		if ChatWindowInstallerCheckClassName and ChatSettings.ClassName ~= "ModuleScript" then
			local _ = ChatSettings:Clone()
		else
			local ChatSettings1 = Instance.new("ModuleScript")
			ChatSettings1.Name = "ChatSettings"
			ChatSettings1.Source = ServerUtilModule.getSourceForServerScript(ChatSettings)
			ChatSettings1.Parent = ClientChatModules
		end
	end
	if ClientChatModules:FindFirstChild("ChatConstants") then
		t.ChatConstants = "True"
	else
		local ChatConstants = script.Parent.DefaultClientChatModules:WaitForChild("ChatConstants")
		
		if ChatWindowInstallerCheckClassName and ChatConstants.ClassName ~= "ModuleScript" then
			local _ = ChatConstants:Clone()
		else
			local ChatConstants1 = Instance.new("ModuleScript")
			ChatConstants1.Name = "ChatConstants"
			ChatConstants1.Source = ServerUtilModule.getSourceForServerScript(ChatConstants)
			ChatConstants1.Parent = ClientChatModules
		end
	end
	if ClientChatModules:FindFirstChild("ChatLocalization") then
		t.ChatLocalization = "True"
	else
		local ChatLocalization = script.Parent.DefaultClientChatModules:WaitForChild("ChatLocalization")
		
		if ChatWindowInstallerCheckClassName and ChatLocalization.ClassName ~= "ModuleScript" then
			local _ = ChatLocalization:Clone()
		else
			local ChatLocalization1 = Instance.new("ModuleScript")
			ChatLocalization1.Name = "ChatLocalization"
			ChatLocalization1.Source = ServerUtilModule.getSourceForServerScript(ChatLocalization)
			ChatLocalization1.Parent = ClientChatModules
		end
	end
	local MessageCreatorModules = ClientChatModules:FindFirstChild("MessageCreatorModules")
	
	if not MessageCreatorModules then
		MessageCreatorModules = Instance.new("Folder")
		MessageCreatorModules.Name = "MessageCreatorModules"
		MessageCreatorModules.Archivable = false
		local InsertDefaultModules = Instance.new("BoolValue")
		InsertDefaultModules.Name = "InsertDefaultModules"
		InsertDefaultModules.Value = true
		InsertDefaultModules.Parent = MessageCreatorModules
		MessageCreatorModules.Parent = ClientChatModules
	end
	local InsertDefaultModules = MessageCreatorModules:FindFirstChild("InsertDefaultModules")
	
	if if InsertDefaultModules and InsertDefaultModules:IsA("BoolValue") then InsertDefaultModules.Value else false then
		local Children = script.Parent.DefaultClientChatModules.MessageCreatorModules:GetChildren()
		
		for i = 1, #Children do
			if MessageCreatorModules:FindFirstChild(Children[i].Name) then
				t[Children[i].Name] = "True"
			else
				local Name = Children[i].Name
				local Name1 = script.Parent.DefaultClientChatModules.MessageCreatorModules:WaitForChild(Name)
				
				if ChatWindowInstallerCheckClassName and Name1.ClassName ~= "ModuleScript" then
					local _ = Name1:Clone()
				else
					local Module = Instance.new("ModuleScript")
					Module.Name = Name
					Module.Source = ServerUtilModule.getSourceForServerScript(Name1)
					Module.Parent = MessageCreatorModules
				end
			end
		end
	end
	local CommandModules = ClientChatModules:FindFirstChild("CommandModules")
	
	if not CommandModules then
		CommandModules = Instance.new("Folder")
		CommandModules.Name = "CommandModules"
		CommandModules.Archivable = false
		local InsertDefaultModules1 = Instance.new("BoolValue")
		InsertDefaultModules1.Name = "InsertDefaultModules"
		InsertDefaultModules1.Value = true
		InsertDefaultModules1.Parent = CommandModules
		CommandModules.Parent = ClientChatModules
	end
	local InsertDefaultModules2 = CommandModules:FindFirstChild("InsertDefaultModules")
	
	if if InsertDefaultModules2 and InsertDefaultModules2:IsA("BoolValue") then InsertDefaultModules2.Value else false then
		local Children = script.Parent.DefaultClientChatModules.CommandModules:GetChildren()
		
		for i1 = 1, #Children do
			if CommandModules:FindFirstChild(Children[i1].Name) then
				t[Children[i1].Name] = "True"
			else
				local Name = Children[i1].Name
				local Name2 = script.Parent.DefaultClientChatModules.CommandModules:WaitForChild(Name)
				
				if ChatWindowInstallerCheckClassName and Name2.ClassName ~= "ModuleScript" then
					local _ = Name2:Clone()
				else
					local Module = Instance.new("ModuleScript")
					Module.Name = Name
					Module.Source = ServerUtilModule.getSourceForServerScript(Name2)
					Module.Parent = CommandModules
				end
			end
		end
	end
	if not StarterPlayerScripts:FindFirstChild("ChatScript") then
		local ChatScriptClone = ChatScript:Clone()
		ChatScriptClone.Parent = StarterPlayerScripts
		ChatScriptClone.Archivable = false
		
		for _, player1 in pairs((Players:GetPlayers())) do
			if player1:FindFirstChildOfClass("PlayerGui") then
				local PlayerGui = player1.PlayerGui
				local ChatInstallVerifier = script.Parent:WaitForChild("ChatInstallVerifier")
				local Copy = nil
				
				if ChatWindowInstallerCheckClassName and ChatInstallVerifier.ClassName ~= "ModuleScript" then
					Copy = ChatInstallVerifier:Clone()
				else
					local ChatInstallVerifier1 = Instance.new("LocalScript")
					ChatInstallVerifier1.Name = "ChatInstallVerifier"
					ChatInstallVerifier1.Source = ServerUtilModule.getSourceForServerScript(ChatInstallVerifier)
					ChatInstallVerifier1.Parent = PlayerGui
					Copy = ChatInstallVerifier1
				end
				local ScriptToVerify = Instance.new("StringValue")
				ScriptToVerify.Name = "ScriptToVerify"
				ScriptToVerify.Value = "ChatScript"
				ScriptToVerify.Parent = Copy
			end
		end
	end
	ChatScript.Archivable = Archivable
	
	if not StarterPlayerScripts:FindFirstChild("BubbleChat") then
		local LocalScriptClone = LocalScript1:Clone()
		LocalScriptClone.Parent = StarterPlayerScripts
		LocalScriptClone.Archivable = false
		
		for _, player in pairs((Players:GetPlayers())) do
			if player:FindFirstChildOfClass("PlayerGui") then
				local PlayerGui1 = player.PlayerGui
				local ChatInstallVerifier = script.Parent:WaitForChild("ChatInstallVerifier")
				local LocalScript = nil
				
				if ChatWindowInstallerCheckClassName and ChatInstallVerifier.ClassName ~= "ModuleScript" then
					LocalScript = ChatInstallVerifier:Clone()
				else
					local ChatInstallVerifier2 = Instance.new("LocalScript")
					ChatInstallVerifier2.Name = "ChatInstallVerifier"
					ChatInstallVerifier2.Source = ServerUtilModule.getSourceForServerScript(ChatInstallVerifier)
					ChatInstallVerifier2.Parent = PlayerGui1
					LocalScript = ChatInstallVerifier2
				end
				local ScriptToVerify = Instance.new("StringValue")
				ScriptToVerify.Name = "ScriptToVerify"
				ScriptToVerify.Value = "BubbleChat"
				ScriptToVerify.Parent = LocalScript
			end
		end
	end
	LocalScript1.Archivable = Archivable1
	SendChatAnalyticsModule("LoadClientDefaultChatForkedModules", t)
end