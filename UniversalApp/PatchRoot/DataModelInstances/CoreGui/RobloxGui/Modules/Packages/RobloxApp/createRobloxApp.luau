local Parent = script:FindFirstAncestor("RobloxApp").Parent
local StartAppModule = require(Parent.UniversalAppRoot.startApp)
local HostScopeModule = require(Parent.Host.HostScope)
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local CreateRequestInternalNetworkModule = require(Parent.RobloxAppHost.createRequestInternalNetwork)
local CreateRobloxAppHostModule = require(Parent.RobloxAppHost.createRobloxAppHost)
local ReadEngineLocalPlayerModule = require(Parent.RobloxAppHost.readEngineLocalPlayer)
local CreateAppStorageIdentityEngineModule = require(Parent.RobloxAppHost.createAppStorageIdentityEngine)
local ReadLaunchUserModule = require(Parent.RobloxAppHost.readLaunchUser)
local FlagsModule = require(Parent.RobloxAppHost.Flags)

return function(p1)
	-- upvalues: StartAppModule (copy), CreateAppStorageIdentityEngineModule (copy), FlagsModule (copy), CreateRobloxAppHostModule (copy), CreateRequestInternalNetworkModule (copy), ReadEngineLocalPlayerModule (copy), ReadLaunchUserModule (copy), RuntimeHostModule (copy), HostScopeModule (copy)
	local v1 = nil
	local StartAppModuleResult = StartAppModule(function()
		-- upvalues: CreateAppStorageIdentityEngineModule (upval), FlagsModule (upval), v1 (ref), CreateRobloxAppHostModule (upval), CreateRequestInternalNetworkModule (upval), ReadEngineLocalPlayerModule (upval), ReadLaunchUserModule (upval), RuntimeHostModule (upval)
		local HasLocalPlayer = game:GetService("Players").LocalPlayer ~= nil
		local Success, Result = pcall(CreateAppStorageIdentityEngineModule, FlagsModule, function(Message)
			-- upvalues: v1 (upval)
			if v1 ~= nil then
				v1.log({ level = "Warning", tag = "RobloxApp", message = Message })
			end
		end, nil)
		
		if HasLocalPlayer and not Success then
			warn(`[RobloxApp] the identity engine is unavailable, the writers do nothing: {Result}`)
		end
		local RobloxAppHostModule = CreateRobloxAppHostModule({
			transport = CreateRequestInternalNetworkModule(),
			localUserId = if HasLocalPlayer then ReadEngineLocalPlayerModule.readUserId else nil,
			localUser = if HasLocalPlayer then ReadEngineLocalPlayerModule.readUser else nil,
			identityEngine = if HasLocalPlayer and Success then Result else nil,
			launchUser = if HasLocalPlayer and Success then function()
				-- upvalues: ReadLaunchUserModule (upval), ReadEngineLocalPlayerModule (upval), FlagsModule (upval)
				local AppStorageService = game:GetService("AppStorageService")
				
				return ReadLaunchUserModule({
					localUserId = ReadEngineLocalPlayerModule.readUserId,
					localUser = ReadEngineLocalPlayerModule.readUser,
					getItem = function(Key)
						-- upvalues: AppStorageService (copy)
						return AppStorageService:GetItem(Key)
					end,
					setItem = function(Key, Value)
						-- upvalues: AppStorageService (copy)
						AppStorageService:SetItem(Key, Value)
					end,
					hasEngineFeature = function(Name)
						return game:GetEngineFeature(Name)
					end,
					normalizeMissingCountryCode = FlagsModule.FFlagUserNormalizeMissingCountryCode,
					log = function(p2)
						warn(`[RobloxApp] {p2}`)
					end
				})
			end else nil
		})
		RuntimeHostModule.setRuntimeHost(RobloxAppHostModule)
		v1 = RobloxAppHostModule
	end, p1)
	
	return {
		app = StartAppModuleResult,
		destroy = function()
			-- upvalues: StartAppModuleResult (copy), v1 (ref), RuntimeHostModule (upval), HostScopeModule (upval)
			if StartAppModuleResult then
				StartAppModuleResult.destroy()
			end
			if v1 ~= nil and RuntimeHostModule.isRuntimeHost(v1) then
				local ReportErrorFunction = v1.analytics.reportError
				HostScopeModule.disposeAll(function(p2, HostScope)
					-- upvalues: ReportErrorFunction (copy)
					ReportErrorFunction(p2, { hostScope = HostScope })
				end)
			end
		end
	}
end