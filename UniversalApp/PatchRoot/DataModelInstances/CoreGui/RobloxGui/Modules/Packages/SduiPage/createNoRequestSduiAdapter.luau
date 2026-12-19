local Parent = script:FindFirstAncestor("SduiPage").Parent
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local GetSduiClientPageScopeModule = require(Parent.SduiBuilder.getSduiClientPageScope)
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local GetSduiParseHelpersFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiParseHelpers
local GetSduiProtobufResponseHelpersFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiProtobufResponseHelpers
local GetSduiTemplateStoreModule = require(Parent.SduiBuilder.getSduiTemplateStore)
local HandleSduiApiResponseModule = require(Parent.SduiBuilder.Response.handleSduiApiResponse)
local CreateSduiRouteInfoModule = require(script.Parent.createSduiRouteInfo)
local DeriveSduiDataModule = require(script.Parent.deriveSduiData)
local InputDataHooksModule = require(script.Parent.inputDataHooks)
local ResolveDataKeyModule = require(script.Parent.resolveDataKey)
local ResolveSduiRouteIdentityModule = require(script.Parent.resolveSduiRouteIdentity)

local function _()
	return {}
end

local function noLiterals(_)
	return nil
end

return function(p1, p2, p3, p4, p5)
	-- upvalues: ResolveSduiRouteIdentityModule (copy), ResolveDataKeyModule (copy), GetSduiClientPageScopeModule (copy), DeriveSduiDataModule (copy), CreateSduiRouteInfoModule (copy), GetSduiLoggerFunction (copy), SduiErrorsModule (copy), GetSduiParseHelpersFunction (copy), InputDataHooksModule (copy), HandleSduiApiResponseModule (copy), GetSduiProtobufResponseHelpersFunction (copy), noLiterals (copy), GetSduiTemplateStoreModule (copy)
	local SurfaceKey = p2.surfaceKey
	local P4 = p4 or table.freeze({})
	local ResolveSduiRouteIdentityModuleResult = ResolveSduiRouteIdentityModule(p2, p4, (if p3 and p3.dataKey then ResolveDataKeyModule(p3, p4, p1) else nil) or p2.configKey)
	local ConfigKey = ResolveSduiRouteIdentityModuleResult.configKey
	local SduiClientPageScopeModule = GetSduiClientPageScopeModule(ConfigKey)
	local BuildEntry = if p3 then p3.buildEntry else nil
	local OnEntryFailed = if p3 then p3.onEntryFailed else nil
	local DerivedFrom = p2.derivedFrom
	local DeriveSduiDataModuleResult = if DerivedFrom then DeriveSduiDataModule(DerivedFrom, function() end) else nil
	
	local function readData(p6)
		-- upvalues: DeriveSduiDataModuleResult (copy)
		return if DeriveSduiDataModuleResult then DeriveSduiDataModuleResult.readData(p6) else nil
	end
	
	local function createSduiRouteInfo(p6, p7)
		-- upvalues: CreateSduiRouteInfoModule (upval), ResolveSduiRouteIdentityModuleResult (copy), p5 (copy)
		return CreateSduiRouteInfoModule(ResolveSduiRouteIdentityModuleResult, p6, p7, p5)
	end
	
	local function reportHookError(p6, p7)
		-- upvalues: GetSduiLoggerFunction (upval), SduiErrorsModule (upval), SurfaceKey (copy), GetSduiParseHelpersFunction (upval)
		GetSduiLoggerFunction().reportError(SduiErrorsModule.SduiErrorType.CodeError, {
			message = `{p6} errored for {SurfaceKey}: {GetSduiParseHelpersFunction().stringifyValue(p7)}`,
			name = SurfaceKey
		}, SurfaceKey)
	end
	
	local function fail(p8, Message)
		-- upvalues: GetSduiLoggerFunction (upval), SduiErrorsModule (upval), p1 (copy), SurfaceKey (copy), OnEntryFailed (copy), P4 (copy), reportHookError (copy)
		GetSduiLoggerFunction().reportError(SduiErrorsModule.SduiErrorType.FailedToBuildClientBindingConfig, {
			message = `{p1.name} (no request): {Message}`,
			name = SurfaceKey
		}, SurfaceKey)
		
		if OnEntryFailed then
			local Success, Result = pcall(OnEntryFailed, p8, P4)
			
			if not Success then
				reportHookError("onEntryFailed", Result)
			end
		end
		return nil
	end
	
	local function build()
		-- upvalues: BuildEntry (copy), readData (copy), P4 (copy), reportHookError (copy), fail (copy), InputDataHooksModule (upval), HandleSduiApiResponseModule (upval), SurfaceKey (copy), ConfigKey (copy), GetSduiProtobufResponseHelpersFunction (upval), noLiterals (upval), createSduiRouteInfo (copy), GetSduiParseHelpersFunction (upval), SduiClientPageScopeModule (copy)
		local v1 = true
		local v2 = nil
		
		if BuildEntry then
			v1, v30 = pcall(BuildEntry, readData, P4)
		end
		if not v1 then
			reportHookError("buildEntry", v2)
		end
		if not v1 or v2 == nil then
			return (fail("entry", "buildEntry built no entry"))
		end
		local v3 = v2
		local InputData = {}
		local InputDataHooksModuleResult, InputDataHooksModuleResult2 = InputDataHooksModule(InputData)
		local Success, Result = pcall(function()
			-- upvalues: HandleSduiApiResponseModule (upval), SurfaceKey (upval), ConfigKey (upval), GetSduiProtobufResponseHelpersFunction (upval), v3 (copy), noLiterals (upval), InputDataHooksModuleResult (copy), InputDataHooksModuleResult2 (copy), createSduiRouteInfo (upval)
			return HandleSduiApiResponseModule({}, {
				enableTemplateCache = true,
				surfaceKey = SurfaceKey,
				configCacheKey = ConfigKey,
				parseHydrationDataFromResponse = GetSduiProtobufResponseHelpersFunction().parseHydrationDataFromResponse,
				parseTemplateEntriesFromResponse = GetSduiProtobufResponseHelpersFunction().parseTemplateEntriesFromResponse,
				parsePageEntriesFromResponse = function(_)
					-- upvalues: v3 (upval)
					return {
						{
							robloxComponentType = v3.robloxComponentType,
							identifier = v3.identifier,
							componentInputData = v3.componentInputData,
							componentInputDataGetter = v3.componentInputDataGetter
						}
					}
				end,
				parseLocalizedLiteralsFromResponse = noLiterals,
				getInputDataSignalsForRequest = InputDataHooksModuleResult,
				setInputDataSignalsForRequest = InputDataHooksModuleResult2,
				createSduiRouteInfo = createSduiRouteInfo
			})
		end)
		
		if not Success then
			return (fail("templates", `the build errored: {GetSduiParseHelpersFunction().stringifyValue(Result)}`))
		end
		for _, value in Result do
			if value.config ~= nil then
				return {
					loadTimer = nil,
					entries = Result,
					inputData = InputData,
					pageScope = SduiClientPageScopeModule
				}
			end
		end
		return (fail("templates", `no template the client holds builds {v3.robloxComponentType}`))
	end
	
	local DeriveData = {
		refresh = if DeriveSduiDataModuleResult then DeriveSduiDataModuleResult.deriveData.refresh else nil,
		build = build
	}
	table.freeze(DeriveData)
	
	return table.freeze({
		encoding = "protobuf",
		deriveData = DeriveData,
		rebuild = table.freeze({
			revision = GetSduiTemplateStoreModule().getSurfaceRevision(SurfaceKey),
			apply = function(_)
				-- upvalues: build (copy)
				return (build())
			end
		}),
		decode = function(_, _, _)
			return {}
		end,
		apply = function(_, p8, _)
			return p8
		end,
		analyticsKey = SurfaceKey
	})
end