-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local ServerScriptService = game:GetService("ServerScriptService")
local StarterPlayer = game:GetService("StarterPlayer")
local ServerUtilModule = require(script.Parent.Parent.ServerUtil)

local function HasOldSoundScripts(): boolean --[[ Line: 11 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ServerScriptService (copy), StarterPlayer (copy)
	if ServerScriptService:FindFirstChild("SoundDispatcher") then
		return true
	else
		local StarterCharScripts = StarterPlayer:FindFirstChildOfClass("StarterCharacterScripts")
		
		return if StarterCharScripts and StarterCharScripts:FindFirstChild("Sound") then true else false
	end
end

local function LoadScript(ChildName, Parent) --[[ Line: 24 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ServerUtilModule (copy)
	local Script1 = Instance.new("Script")
	Script1.Name = ChildName
	Script1.Source = ServerUtilModule.getSourceForServerScript((script.Parent:WaitForChild(ChildName)))
	Script1.Parent = Parent
	
	return Script1
end

return function()
	-- upvalues: ServerScriptService (copy), StarterPlayer (copy), ServerUtilModule (copy), HasOldSoundScripts (copy), LoadScript (copy)
	local HasOldSoundScripts1: boolean = HasOldSoundScripts()
	if not HasOldSoundScripts1 then return end
	local Archivable = true
	local SoundDispatcher = ServerScriptService:FindFirstChild("SoundDispatcher")
	
	if not SoundDispatcher then
		Archivable = false
		SoundDispatcher = LoadScript("SoundDispatcher", ServerScriptService)
	end
	if not ServerScriptService:FindFirstChild("SoundDispatcher") then
		local SoundDispatcherClone = SoundDispatcher:Clone()
		SoundDispatcherClone.Archivable = false
		SoundDispatcherClone.Parent = ServerScriptService
	end
	SoundDispatcher.Archivable = Archivable
end