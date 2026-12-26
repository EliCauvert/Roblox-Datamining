-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local SwitchServer = script:FindFirstAncestor("SwitchServer")
local Parent = SwitchServer.Parent
local CoreScriptsCommonModule = require(Parent.CoreScriptsCommon)
local SignalsModule = require(Parent.Signals)
local SwitchServerTelemetryModule = require(SwitchServer.Telemetry.SwitchServerTelemetry)
local StandardServer = CoreScriptsCommonModule.Constants.STANDARD_SERVER

local function fetchAndUpdateShouldSwitchServer(p1)
	-- upvalues: RunService (copy), Players (copy), RobloxReplicatedStorage (copy), StandardServer (copy)
	task.spawn(function()
		-- upvalues: RunService (upval), Players (upval), RobloxReplicatedStorage (upval), StandardServer (upval), p1 (copy)
		if RunService:IsStudio() or not game:GetEngineFeature("GameIdToExcludeAvailable") or Players.MaxPlayers == 1 then return end
		local GetServerType = RobloxReplicatedStorage:WaitForChild("GetServerType", 2)
		
		if not GetServerType then return end
		local Success, Result = pcall(function()
			-- upvalues: GetServerType (copy)
			return GetServerType:InvokeServer()
		end)
		
		if Success then
			p1(Result == StandardServer)
		end
	end)
end

return function()
	-- upvalues: SignalsModule (copy), RunService (copy), Players (copy), RobloxReplicatedStorage (copy), StandardServer (copy), SwitchServerTelemetryModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(false)
	task.spawn(function()
		-- upvalues: RunService (upval), Players (upval), RobloxReplicatedStorage (upval), StandardServer (upval), Signal2 (copy)
		if RunService:IsStudio() or not game:GetEngineFeature("GameIdToExcludeAvailable") or Players.MaxPlayers == 1 then return end
		local GetServerType = RobloxReplicatedStorage:WaitForChild("GetServerType", 2)
		
		if not GetServerType then return end
		local Success, Result = pcall(function()
			-- upvalues: GetServerType (copy)
			return GetServerType:InvokeServer()
		end)
		
		if Success then
			Signal2(Result == StandardServer)
		end
	end)
	local Signal1, Signal2_1 = SignalsModule.createSignal(false)
	
	return {
		shouldEnableSwitchServer = Signal,
		isConfirmationOpen = Signal1,
		setConfirmationOpen = function(p1)
			-- upvalues: SwitchServerTelemetryModule (upval), Signal2_1 (copy)
			if p1 then
				SwitchServerTelemetryModule.sendSwitchServerButtonActions({ event_type = "click" })
			end
			Signal2_1(p1)
		end
	}
end