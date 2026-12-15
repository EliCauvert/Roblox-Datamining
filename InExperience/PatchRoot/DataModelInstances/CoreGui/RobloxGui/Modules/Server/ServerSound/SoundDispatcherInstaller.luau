local ServerScriptService = game:GetService("ServerScriptService")
local StarterPlayer = game:GetService("StarterPlayer")
local ServerUtilModule = require(script.Parent.Parent.ServerUtil)

local function _(): boolean
	-- upvalues: ServerScriptService (copy), StarterPlayer (copy)
	if ServerScriptService:FindFirstChild("SoundDispatcher") then
		return true
	else
		local StarterCharScripts = StarterPlayer:FindFirstChildOfClass("StarterCharacterScripts")
		
		return if StarterCharScripts and StarterCharScripts:FindFirstChild("Sound") then true else false
	end
end

local _ = function(ChildName, Parent)
	-- upvalues: ServerUtilModule (copy)
	local Script1 = Instance.new("Script")
	Script1.Name = ChildName
	Script1.Source = ServerUtilModule.getSourceForServerScript((script.Parent:WaitForChild(ChildName)))
	Script1.Parent = Parent
	
	return Script1
end

return function()
	-- upvalues: ServerScriptService (copy), StarterPlayer (copy), ServerUtilModule (copy)
	local v1 = nil
	if ServerScriptService:FindFirstChild("SoundDispatcher") then
		v1 = true
	else
		local StarterCharScripts = StarterPlayer:FindFirstChildOfClass("StarterCharacterScripts")
		v1 = if StarterCharScripts and StarterCharScripts:FindFirstChild("Sound") then true else false
	end
	if not v1 then return end
	local Archivable = true
	local SoundDispatcher = ServerScriptService:FindFirstChild("SoundDispatcher")
	
	if not SoundDispatcher then
		Archivable = false
		SoundDispatcher = Instance.new("Script")
		SoundDispatcher.Name = "SoundDispatcher"
		SoundDispatcher.Source = ServerUtilModule.getSourceForServerScript((script.Parent:WaitForChild("SoundDispatcher")))
		SoundDispatcher.Parent = ServerScriptService
	end
	if not ServerScriptService:FindFirstChild("SoundDispatcher") then
		local SoundDispatcherClone = SoundDispatcher:Clone()
		SoundDispatcherClone.Archivable = false
		SoundDispatcherClone.Parent = ServerScriptService
	end
	SoundDispatcher.Archivable = Archivable
end