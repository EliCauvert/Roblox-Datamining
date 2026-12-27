local Players = game:GetService("Players")
local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local FFlagAvatarWorkshopTelemetryModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopTelemetry)
local TelemetryModule = require(AvatarWorkshop.Constants.Telemetry)
local SendCounterModule = if FFlagAvatarWorkshopTelemetryModule then require(AvatarWorkshop.Telemetry.sendCounter) else nil

local function _(Result)
	-- upvalues: SendCounterModule (copy), TelemetryModule (copy)
	SendCounterModule(TelemetryModule.Counters.Respawn, { result = Result })
end

return function(Callback)
	-- upvalues: FFlagAvatarWorkshopTelemetryModule (copy), TelemetryModule (copy), SendCounterModule (copy), Players (copy)
	local CallbackResult, CallbackResult2 = Callback()
	
	if CallbackResult then
		if CallbackResult2 then
			CallbackResult2:Fire()
			
			if FFlagAvatarWorkshopTelemetryModule then
				SendCounterModule(TelemetryModule.Counters.Respawn, {
					result = TelemetryModule.RespawnResults.DeveloperCallback
				})
			end
			return
		else
			local LocalPlayer = Players.LocalPlayer
			local Character = if LocalPlayer then LocalPlayer.Character else nil
			
			if Character then
				local Humanoid = Character:FindFirstChild("Humanoid")
				
				if Humanoid and Humanoid:IsA("Humanoid") then
					Humanoid.Health = 0
					
					if FFlagAvatarWorkshopTelemetryModule then
						SendCounterModule(TelemetryModule.Counters.Respawn, { result = TelemetryModule.RespawnResults.Reset })
						
						return
					end
				end
			end
			if FFlagAvatarWorkshopTelemetryModule then
				SendCounterModule(TelemetryModule.Counters.Respawn, { result = TelemetryModule.RespawnResults.NoCharacter })
			end
			return
		end
	elseif FFlagAvatarWorkshopTelemetryModule then
		SendCounterModule(TelemetryModule.Counters.Respawn, { result = TelemetryModule.RespawnResults.Disabled })
	end
end