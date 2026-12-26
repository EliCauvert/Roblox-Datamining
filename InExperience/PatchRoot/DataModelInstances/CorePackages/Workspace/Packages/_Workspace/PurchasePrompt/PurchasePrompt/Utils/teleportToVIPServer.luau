-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Players = game:GetService("Players")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local TeleportService = game:GetService("TeleportService")
local Default = require(Parent.LoggingProtocol).default
local VIPServerPostPurchaseTelemetryModule = require(PurchasePrompt.Events.VIPServerPostPurchaseTelemetry)

return function(p1, Callback)
	-- upvalues: Default (copy), VIPServerPostPurchaseTelemetryModule (copy), RobloxReplicatedStorage (copy), TeleportService (copy), Players (copy)
	local function fail(Reason) --[[ Line: 17 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: Default (upval), VIPServerPostPurchaseTelemetryModule (upval), Callback (copy)
		Default:logRobloxTelemetryCounter(VIPServerPostPurchaseTelemetryModule.VIPServerTeleportFailedCounter, 1, { reason = Reason })
		Callback()
	end
	
	local TeleportToPurchasedVIPServer = RobloxReplicatedStorage:FindFirstChild("TeleportToPurchasedVIPServer")
	
	if TeleportToPurchasedVIPServer == nil or not TeleportToPurchasedVIPServer:IsA("RemoteEvent") then
		fail("no_remote")
		
		return function() end
	else
		local Connection = nil
		local Connection1 = nil
		
		local function disconnect() --[[ Line: 32 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: Connection (ref), Connection1 (ref)
			Connection:Disconnect()
			Connection1:Disconnect()
		end
		
		Connection = TeleportToPurchasedVIPServer.OnClientEvent:Connect(function()
			-- upvalues: Connection (ref), Connection1 (ref), Default (upval), VIPServerPostPurchaseTelemetryModule (upval), Callback (copy), fail (copy), disconnect (copy)
			disconnect()
			fail("server")
		end)
		Connection1 = TeleportService.TeleportInitFailed:Connect(function(Player)
			-- upvalues: Players (upval), Connection (ref), Connection1 (ref), Default (upval), VIPServerPostPurchaseTelemetryModule (upval), Callback (copy), fail (copy), disconnect (copy)
			if Player == Players.LocalPlayer then
				disconnect()
				fail("teleport_init")
			end
		end)
		TeleportToPurchasedVIPServer:FireServer(p1)
		
		return disconnect
	end
end