local Chat = game:GetService("Chat")
local ServerScriptService = game:GetService("ServerScriptService")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local ServerUtilModule = require(RobloxGui.Modules.Server.ServerUtil)
local SendChatAnalyticsModule = require(RobloxGui.Modules.Server.SendChatAnalytics)

local function _(ChildName, Parent)
	-- upvalues: ServerUtilModule (copy)
	local Script1 = Instance.new("Script")
	Script1.Name = ChildName
	Script1.Source = ServerUtilModule.getSourceForServerScript((script.Parent:WaitForChild(ChildName)))
	Script1.Parent = Parent
	
	return Script1
end

local _ = function(Object, ChildName, Parent)
	-- upvalues: ServerUtilModule (copy)
	local Module = Instance.new("ModuleScript")
	Module.Name = ChildName
	Module.Source = ServerUtilModule.getSourceForServerScript((Object:WaitForChild(ChildName)))
	Module.Parent = Parent
	
	return Module
end

local _ = function(Object, ChildName, p1)
	local ChildName1 = Object:FindFirstChild(ChildName)
	
	return if ChildName1 and ChildName1:IsA("BoolValue") then ChildName1.Value else p1
end

local function makeDefaultLocalizationTable(Parent)
	local ChatLocalization = Instance.new("LocalizationTable")
	ChatLocalization.Name = "ChatLocalization"
	ChatLocalization.Archivable = false
	ChatLocalization.SourceLocaleId = "en-us"
	ChatLocalization:SetEntries(require(script.Parent:WaitForChild("DefaultChatLocalization")))
	ChatLocalization:SetIsExemptFromUGCAnalytics(true)
	ChatLocalization.Parent = Parent
end

return function()
	-- upvalues: Chat (copy), makeDefaultLocalizationTable (copy), ServerUtilModule (copy), ServerScriptService (copy), SendChatAnalyticsModule (copy)
	local t = {}
	local ChatLocalization = Chat:FindFirstChild("ChatLocalization")
	
	if ChatLocalization then
		if ChatLocalization:IsA("LocalizationTable") then
			ChatLocalization:SetIsExemptFromUGCAnalytics(true)
		end
	else
		makeDefaultLocalizationTable(Chat)
	end
	local Archivable = true
	local ChatServiceRunner = Chat:FindFirstChild("ChatServiceRunner")
	
	if ChatServiceRunner then
		t.ChatServiceRunner = "True"
	else
		Archivable = false
		ChatServiceRunner = Instance.new("Script")
		ChatServiceRunner.Name = "ChatServiceRunner"
		ChatServiceRunner.Source = ServerUtilModule.getSourceForServerScript((script.Parent:WaitForChild("ChatServiceRunner")))
		ChatServiceRunner.Parent = Chat
		local ChatService = Instance.new("ModuleScript")
		ChatService.Name = "ChatService"
		ChatService.Source = ServerUtilModule.getSourceForServerScript((script.Parent:WaitForChild("ChatService")))
		ChatService.Parent = ChatServiceRunner
		local ChatChannel = Instance.new("ModuleScript")
		ChatChannel.Name = "ChatChannel"
		ChatChannel.Source = ServerUtilModule.getSourceForServerScript((script.Parent:WaitForChild("ChatChannel")))
		ChatChannel.Parent = ChatServiceRunner
		local Speaker = Instance.new("ModuleScript")
		Speaker.Name = "Speaker"
		Speaker.Source = ServerUtilModule.getSourceForServerScript((script.Parent:WaitForChild("Speaker")))
		Speaker.Parent = ChatServiceRunner
		local Util = Instance.new("ModuleScript")
		Util.Name = "Util"
		Util.Source = ServerUtilModule.getSourceForServerScript((script.Parent:WaitForChild("Util")))
		Util.Parent = ChatServiceRunner
	end
	local ChatModules = Chat:FindFirstChild("ChatModules")
	
	if not ChatModules then
		ChatModules = Instance.new("Folder")
		ChatModules.Name = "ChatModules"
		ChatModules.Archivable = false
		local InsertDefaultModules = Instance.new("BoolValue")
		InsertDefaultModules.Name = "InsertDefaultModules"
		InsertDefaultModules.Value = true
		InsertDefaultModules.Parent = ChatModules
		ChatModules.Parent = Chat
	end
	assert(ChatModules, "")
	local InsertDefaultModules = ChatModules:FindFirstChild("InsertDefaultModules")
	
	if if InsertDefaultModules and InsertDefaultModules:IsA("BoolValue") then InsertDefaultModules.Value else false then
		if not ChatModules:FindFirstChild("Utility") then
			local Utility = Instance.new("Folder")
			Utility.Name = "Utility"
			Utility.Parent = ChatModules
		end
		local Children = script.Parent.DefaultChatModules:GetChildren()
		
		for i = 1, #Children do
			if Children.className == "Folder" or ChatModules:FindFirstChild(Children[i].Name) then
				if Children.className ~= "Folder" then
					t[Children[i].Name] = "True"
				end
			else
				local Name = Children[i].Name
				local Module = Instance.new("ModuleScript")
				Module.Name = Name
				Module.Source = ServerUtilModule.getSourceForServerScript((script.Parent.DefaultChatModules:WaitForChild(Name)))
				Module.Parent = ChatModules
			end
		end
		for _, child in pairs(script.Parent.DefaultChatModules.Utility:GetChildren()) do
			if ChatModules.Utility:FindFirstChild(child.Name) then
				t[child.Name] = "True"
			else
				local Name = child.Name
				local Utility = ChatModules.Utility
				local Module = Instance.new("ModuleScript")
				Module.Name = Name
				Module.Source = ServerUtilModule.getSourceForServerScript((script.Parent.DefaultChatModules.Utility:WaitForChild(Name)))
				Module.Parent = Utility
			end
		end
	end
	if not ServerScriptService:FindFirstChild("ChatServiceRunner") then
		local ChatServiceRunnerClone = ChatServiceRunner:Clone()
		ChatServiceRunnerClone.Archivable = false
		ChatServiceRunnerClone.Parent = ServerScriptService
	end
	ChatServiceRunner.Archivable = Archivable
	SendChatAnalyticsModule("LoadServerDefaultChatForkedModules", t)
end