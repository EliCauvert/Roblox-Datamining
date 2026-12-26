-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local CorePackages = game:GetService("CorePackages")
local Chrome = script:FindFirstAncestor("Chrome")
local InExperienceAppChatModalModule = require(CorePackages.Workspace.Packages.AppChat.InExperienceAppChatModal)
local PolicyProviderModule = require(CorePackages.Packages.PolicyProvider)
local UniversalAppPolicyModule = require(CorePackages.Workspace.Packages.UniversalAppPolicy)
local RegisterPartyIntegrationModule = require(script.Parent.registerPartyIntegration)
local ServiceModule = require(Chrome.Service)
local IsConnectUnibarEnabledModule = require(Chrome.Integrations.Connect.isConnectUnibarEnabled)
local IsConnectDropdownEnabledModule = require(Chrome.Integrations.Connect.isConnectDropdownEnabled)
local GetFFlagIsSquadEnabledFunction = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagIsSquadEnabled
local AppPolicy = PolicyProviderModule.GetPolicyImplementations.MemStorageService("app-policy")

local function canAccessParty()
	-- upvalues: UniversalAppPolicyModule (copy)
	return UniversalAppPolicyModule.getAppFeaturePolicies().getCanAccessParty()
end

local function shouldEnableIntegrationForParty() --[[ Line: 22 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GetFFlagIsSquadEnabledFunction (copy), UniversalAppPolicyModule (copy), IsConnectDropdownEnabledModule (copy)
	return GetFFlagIsSquadEnabledFunction() and (UniversalAppPolicyModule.getAppFeaturePolicies().getCanAccessParty() and IsConnectDropdownEnabledModule())
end

local PartyEntrypoint = nil
local Callback = nil

local function updatePartyIntegration(p1)
	-- upvalues: PartyEntrypoint (ref), RegisterPartyIntegrationModule (copy), ServiceModule (copy), Callback (ref), InExperienceAppChatModalModule (copy)
	if not PartyEntrypoint then
		PartyEntrypoint = RegisterPartyIntegrationModule("party_entrypoint", if p1 then ServiceModule.AvailabilitySignal.Pinned else ServiceModule.AvailabilitySignal.Unavailable)
	end
	if p1 then
		if InExperienceAppChatModalModule.default.currentSquadId ~= "" then
			PartyEntrypoint.availability:pinned()
		end
		if not Callback then
			local EventConnection = InExperienceAppChatModalModule.default.currentSquadIdSignal.Event:Connect(function(p2)
				-- upvalues: PartyEntrypoint (upval)
				if p2 == "" then
					PartyEntrypoint.availability:unavailable()
				else
					PartyEntrypoint.availability:pinned()
				end
			end)
			
			Callback = function()
				-- upvalues: EventConnection (copy)
				EventConnection:Disconnect()
			end
		end
	else
		PartyEntrypoint.availability:unavailable()
		
		if Callback then
			Callback()
			Callback = nil
		end
	end
end

local function handlePolicyUpdate() --[[ Line: 69 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: updatePartyIntegration (copy), GetFFlagIsSquadEnabledFunction (copy), UniversalAppPolicyModule (copy), IsConnectDropdownEnabledModule (copy), shouldEnableIntegrationForParty (copy)
	updatePartyIntegration(shouldEnableIntegrationForParty())
end

if IsConnectUnibarEnabledModule() then
	handlePolicyUpdate()
	AppPolicy.onPolicyChanged(handlePolicyUpdate)
end
return PartyEntrypoint