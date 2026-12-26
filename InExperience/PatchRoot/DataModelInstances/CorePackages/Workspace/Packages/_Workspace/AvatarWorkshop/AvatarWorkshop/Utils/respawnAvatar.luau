-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Players = game:GetService("Players")
local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local FFlagAvatarWorkshopTelemetryModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopTelemetry)
local TelemetryModule = require(AvatarWorkshop.Constants.Telemetry)
local SendCounterModule = if FFlagAvatarWorkshopTelemetryModule then require(AvatarWorkshop.Telemetry.sendCounter) else nil

local function sendRespawnResult(Result) --[[ Line: 12 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: SendCounterModule (copy), TelemetryModule (copy)
	SendCounterModule(TelemetryModule.Counters.Respawn, { result = Result })
end

return function(Callback)
	-- upvalues: FFlagAvatarWorkshopTelemetryModule (copy), TelemetryModule (copy), SendCounterModule (copy), Players (copy), sendRespawnResult (copy)
	local CallbackResult, CallbackResult2 = Callback()
	
	if CallbackResult then
		if CallbackResult2 then
			CallbackResult2:Fire()
			
			if FFlagAvatarWorkshopTelemetryModule then
				sendRespawnResult(TelemetryModule.RespawnResults.DeveloperCallback)
			end
		else
			local LocalPlayer = Players.LocalPlayer
			local Character = if LocalPlayer then LocalPlayer.Character else nil
			
			if Character then
				local Humanoid = Character:FindFirstChild("Humanoid")
				
				if Humanoid and Humanoid:IsA("Humanoid") then
					Humanoid.Health = 0
					
					if FFlagAvatarWorkshopTelemetryModule then
						sendRespawnResult(TelemetryModule.RespawnResults.Reset)
						
						return
					end
				end
			end
			if FFlagAvatarWorkshopTelemetryModule then
				sendRespawnResult(TelemetryModule.RespawnResults.NoCharacter)
			end
		end
	elseif FFlagAvatarWorkshopTelemetryModule then
		sendRespawnResult(TelemetryModule.RespawnResults.Disabled)
	end
end