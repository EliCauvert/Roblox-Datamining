local Parent = script:FindFirstAncestor("RobloxCoreScripts").Parent
local CreateDisplayStoreModule = require(Parent.Adaptivity.Display.createDisplayStore)
local CreateRequestInternalNetworkModule = require(Parent.RobloxAppHost.createRequestInternalNetwork)
local CreateRobloxAppHostModule = require(Parent.RobloxAppHost.createRobloxAppHost)
local ReadEngineLocalPlayerModule = require(Parent.RobloxAppHost.readEngineLocalPlayer)
local SignalsModule = require(Parent.Signals)

local function isNeverInExperience(_): boolean
	return false
end

local function _(): string
	-- upvalues: ReadEngineLocalPlayerModule (copy)
	local UserId: number = ReadEngineLocalPlayerModule.readUserId()
	
	return if UserId == nil or UserId <= 0 then "signedOut" else "signedIn"
end

return function()
	-- upvalues: SignalsModule (copy), ReadEngineLocalPlayerModule (copy), CreateRobloxAppHostModule (copy), CreateRequestInternalNetworkModule (copy), CreateDisplayStoreModule (copy), isNeverInExperience (copy)
	local Players = game:GetService("Players")
	local CreateSignalFunction = SignalsModule.createSignal
	local SignedOut = nil
	
	if Players.LocalPlayer == nil then
		SignedOut = "unknown"
	else
		local UserId: number = ReadEngineLocalPlayerModule.readUserId()
		SignedOut = if UserId == nil or UserId <= 0 then "signedOut" else "signedIn"
	end
	local Signal, Signal2 = CreateSignalFunction(SignedOut)
	
	if Players.LocalPlayer == nil then
		local Connection = nil
		Connection = Players:GetPropertyChangedSignal("LocalPlayer"):Connect(function()
			-- upvalues: Players (copy), Signal2 (copy), ReadEngineLocalPlayerModule (upval), Connection (ref)
			if Players.LocalPlayer == nil then return end
			local UserId: number = ReadEngineLocalPlayerModule.readUserId()
			Signal2(if UserId == nil or UserId <= 0 then "signedOut" else "signedIn")
			
			if Connection ~= nil then
				Connection:Disconnect()
			end
		end)
	end
	local RobloxAppHostModule = CreateRobloxAppHostModule({
		transport = CreateRequestInternalNetworkModule(),
		localUserId = ReadEngineLocalPlayerModule.readUserId,
		localUser = ReadEngineLocalPlayerModule.readUser,
		signInState = Signal,
		policies = { SearchBar = true },
		createDisplayStore = function()
			-- upvalues: CreateDisplayStoreModule (upval)
			return CreateDisplayStoreModule({ followsTopbarInset = true })
		end
	})
	RobloxAppHostModule.lifecycle.isInExperience = isNeverInExperience
	
	return RobloxAppHostModule
end