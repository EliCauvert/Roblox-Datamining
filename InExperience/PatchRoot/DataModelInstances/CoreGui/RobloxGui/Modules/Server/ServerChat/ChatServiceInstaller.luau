-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local Chat = game:GetService("Chat")
local ServerScriptService = game:GetService("ServerScriptService")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local ServerUtilModule = require(RobloxGui.Modules.Server.ServerUtil)
local SendChatAnalyticsModule = require(RobloxGui.Modules.Server.SendChatAnalytics)

local function LoadScript(ChildName, Parent) --[[ Line: 11 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ServerUtilModule (copy)
	local Script1 = Instance.new("Script")
	Script1.Name = ChildName
	Script1.Source = ServerUtilModule.getSourceForServerScript((script.Parent:WaitForChild(ChildName)))
	Script1.Parent = Parent
	
	return Script1
end

local function LoadModule(Parent, Name, ChatServiceRunner) --[[ Line: 20 | Recovered 6 calls inlined by the compiler ]]
	-- upvalues: ServerUtilModule (copy)
	local Module = Instance.new("ModuleScript")
	Module.Name = Name
	Module.Source = ServerUtilModule.getSourceForServerScript((Parent:WaitForChild(Name)))
	Module.Parent = ChatServiceRunner
	
	return Module
end

local function GetBoolValue(ChatModules, ChildName, Enabled) --[[ Line: 29 | Recovered 1 call inlined by the compiler ]]
	local ChildName1 = ChatModules:FindFirstChild(ChildName)
	
	return if ChildName1 and ChildName1:IsA("BoolValue") then ChildName1.Value else Enabled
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
	-- upvalues: Chat (copy), makeDefaultLocalizationTable (copy), ServerUtilModule (copy), ServerScriptService (copy), SendChatAnalyticsModule (copy), LoadScript (copy), LoadModule (copy), GetBoolValue (copy)
	local T = {}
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
		T.ChatServiceRunner = "True"
	else
		Archivable = false
		ChatServiceRunner = LoadScript("ChatServiceRunner", Chat)
		local _ = LoadModule(script.Parent, "ChatService", ChatServiceRunner)
		local _ = LoadModule(script.Parent, "ChatChannel", ChatServiceRunner)
		local _ = LoadModule(script.Parent, "Speaker", ChatServiceRunner)
		local _ = LoadModule(script.Parent, "Util", ChatServiceRunner)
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
	
	if GetBoolValue(ChatModules, "InsertDefaultModules", false) then
		if not ChatModules:FindFirstChild("Utility") then
			local Utility = Instance.new("Folder")
			Utility.Name = "Utility"
			Utility.Parent = ChatModules
		end
		local Children = script.Parent.DefaultChatModules:GetChildren()
		
		for i = 1, #Children do
			if Children.className == "Folder" or ChatModules:FindFirstChild(Children[i].Name) then
				if Children.className ~= "Folder" then
					T[Children[i].Name] = "True"
				end
			else
				local Name = Children[i].Name
				local _ = LoadModule(script.Parent.DefaultChatModules, Name, ChatModules)
			end
		end
		for _, Child in pairs(script.Parent.DefaultChatModules.Utility:GetChildren()) do
			if ChatModules.Utility:FindFirstChild(Child.Name) then
				T[Child.Name] = "True"
			else
				local Name = Child.Name
				local Utility = ChatModules.Utility
				local _ = LoadModule(script.Parent.DefaultChatModules.Utility, Name, Utility)
			end
		end
	end
	if not ServerScriptService:FindFirstChild("ChatServiceRunner") then
		local ChatServiceRunnerClone = ChatServiceRunner:Clone()
		ChatServiceRunnerClone.Archivable = false
		ChatServiceRunnerClone.Parent = ServerScriptService
	end
	ChatServiceRunner.Archivable = Archivable
	SendChatAnalyticsModule("LoadServerDefaultChatForkedModules", T)
end