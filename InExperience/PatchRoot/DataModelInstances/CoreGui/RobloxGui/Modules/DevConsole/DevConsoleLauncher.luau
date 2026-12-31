local StarterGui = game:GetService("StarterGui")
local Parent = script.Parent.Parent
local GetClientReplicatorModule = require(script.Parent.Util.getClientReplicator)
local DevConsoleMasterModule = nil

local function _()
	-- upvalues: DevConsoleMasterModule (ref), Parent (copy)
	if DevConsoleMasterModule == nil then
		DevConsoleMasterModule = require(Parent.DevConsoleMaster)
	end
	return DevConsoleMasterModule
end

local DevConsoleLauncherModule = {
	ToggleVisibility = function(_)
		-- upvalues: DevConsoleMasterModule (ref), Parent (copy)
		if DevConsoleMasterModule == nil then
			DevConsoleMasterModule = require(Parent.DevConsoleMaster)
		end
		DevConsoleMasterModule:ToggleVisibility()
	end,
	GetVisibility = function(_)
		-- upvalues: DevConsoleMasterModule (ref)
		return DevConsoleMasterModule ~= nil and DevConsoleMasterModule:GetVisibility()
	end,
	SetVisibility = function(_, Enabled)
		-- upvalues: DevConsoleMasterModule (ref), GetClientReplicatorModule (copy), Parent (copy)
		if DevConsoleMasterModule == nil then
			if type(Enabled) ~= "boolean" then return end
			if Enabled == false then
				local ClientReplicatorModule = GetClientReplicatorModule()
				
				if ClientReplicatorModule then
					ClientReplicatorModule:RequestServerStats(false)
				end
				return
			end
		end
		if DevConsoleMasterModule == nil then
			DevConsoleMasterModule = require(Parent.DevConsoleMaster)
		end
		DevConsoleMasterModule:SetVisibility(Enabled)
	end
}
StarterGui:RegisterGetCore("DevConsoleVisible", function()
	-- upvalues: DevConsoleLauncherModule (copy)
	return DevConsoleLauncherModule:GetVisibility()
end)
StarterGui:RegisterSetCore("DevConsoleVisible", function(p1: boolean)
	-- upvalues: DevConsoleLauncherModule (copy)
	if type(p1) ~= "boolean" then
		error("DevConsoleVisible must be given a boolean value.")
	end
	DevConsoleLauncherModule:SetVisibility(p1)
end)

return DevConsoleLauncherModule