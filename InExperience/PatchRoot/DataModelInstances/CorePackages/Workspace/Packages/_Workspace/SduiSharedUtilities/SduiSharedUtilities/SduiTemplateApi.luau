-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.0ms ]]

local LocalizationService = game:GetService("LocalizationService")
local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local SduiApiStorePostConfigModule = require(SduiSharedUtilities.SduiApiStorePostConfig)
local _ = require(SduiSharedUtilities.SduiIntegrationTypes)
local SduiSurfaceToDisplayLocationModule = require(SduiSharedUtilities.SduiSurfaceToDisplayLocation)
local GetSduiTemplateStoreModule = require(SduiSharedUtilities.getSduiTemplateStore)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local ServiceContractsProtoModule = require(Parent.ServiceContractsProto)
local UrlBuilderModule = require(Parent.UrlBuilder)
local SduiCapabilities = SduiCoreSystemModule.SduiCapabilities
local SduiErrors = SduiCoreSystemModule.SduiErrors
local SduiLogger = SduiCoreSystemModule.SduiLogger
local DisplayLocation = ServiceContractsProtoModule.apppageplatform.shared.display_location.DisplayLocation
local TemplateApiMessages = ServiceContractsProtoModule.apppageplatform.templates.template_api_messages

local function getTemplatesUrl(): string --[[ Line: 44 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: UrlBuilderModule (copy)
	return `{UrlBuilderModule.UrlBase.APIS}/landing-page-api/v1/templates`
end

local function resolveSurfaceKey(Value, p1)
	-- upvalues: SduiSurfaceToDisplayLocationModule (copy), SduiLogger (copy), SduiErrors (copy), DisplayLocation (copy)
	local SduiSurfaceToDisplayLocationModuleEntry = SduiSurfaceToDisplayLocationModule[Value]
	
	if SduiSurfaceToDisplayLocationModuleEntry == nil then
		SduiLogger.reportError(SduiErrors.SduiErrorType.CodeError, {
			name = Value,
			message = `Unmapped SDUI surfaceKey {Value}`
		}, Value)
		
		return
	end
	local Success, Result = pcall(DisplayLocation.toNumber, SduiSurfaceToDisplayLocationModuleEntry)
	
	if not Success or type(Result) ~= "number" then
		SduiLogger.reportError(SduiErrors.SduiErrorType.CodeError, {
			name = Value,
			message = `Invalid DisplayLocation {SduiSurfaceToDisplayLocationModuleEntry} for surfaceKey {Value}`
		}, Value)
		
		return
	end
	if not p1.uniqueDisplayLocationNumbers[Result] then
		p1.uniqueDisplayLocationNumbers[Result] = true
		table.insert(p1.displayLocationNumbers, Result)
	end
	local SurfaceKeysByDisplayLocationEntry = p1.surfaceKeysByDisplayLocation[SduiSurfaceToDisplayLocationModuleEntry]
	
	if SurfaceKeysByDisplayLocationEntry == nil then
		SurfaceKeysByDisplayLocationEntry = {}
		p1.surfaceKeysByDisplayLocation[SduiSurfaceToDisplayLocationModuleEntry] = SurfaceKeysByDisplayLocationEntry
	end
	if not table.find(SurfaceKeysByDisplayLocationEntry, Value) then
		table.insert(SurfaceKeysByDisplayLocationEntry, Value)
	end
end

local function resolveSurfaceKeys(SurfaceKeys)
	-- upvalues: resolveSurfaceKey (copy), SduiLogger (copy), SduiErrors (copy)
	local Config = {
		displayLocationNumbers = {},
		uniqueDisplayLocationNumbers = {},
		surfaceKeysByDisplayLocation = {}
	}
	
	for _, SurfaceKey in SurfaceKeys do
		resolveSurfaceKey(SurfaceKey, Config)
	end
	if #Config.displayLocationNumbers ~= 0 then
		table.sort(Config.displayLocationNumbers)
		
		return Config
	end
	if #SurfaceKeys == 0 then
		SduiLogger.reportError(SduiErrors.SduiErrorType.CodeError, {
			name = "SduiTemplateApi",
			message = "At least one surfaceKey is required"
		}, "Unknown")
	end
	return nil
end

local function getDisplayLocationValues(DisplayLocationNumbers) --[[ Line: 110 | Recovered 1 call inlined by the compiler ]]
	local Buffer = table.create(#DisplayLocationNumbers)
	
	for _, DisplayLocationNumber in DisplayLocationNumbers do
		table.insert(Buffer, (tostring(DisplayLocationNumber)))
	end
	return Buffer
end

local function buildCachedComponentMappings(DisplayLocationNumbers, SurfaceKeysByDisplayLocation)
	-- upvalues: GetSduiTemplateStoreModule (copy), DisplayLocation (copy), TemplateApiMessages (copy)
	local NewResults = {}
	local SduiTemplateStoreModule = GetSduiTemplateStoreModule()
	
	for _, DisplayLocationNumber in DisplayLocationNumbers do
		local Roblox_component_to_template_id = {}
		
		for _, Value in SurfaceKeysByDisplayLocation[DisplayLocation.fromNumber(DisplayLocationNumber)] or {} do
			for i, Value1 in SduiTemplateStoreModule.getCachedRobloxComponentToTemplateId(Value) do
				Roblox_component_to_template_id[i] = Value1
			end
		end
		if next(Roblox_component_to_template_id) then
			table.insert(NewResults, TemplateApiMessages.DisplayLocationTemplateMapping.new({
				display_location = DisplayLocationNumber,
				roblox_component_to_template_id = Roblox_component_to_template_id
			}))
		end
	end
	return NewResults
end

local function buildPostConfigWithRuntimeSupport(p2, Locale, Client_capabilities)
	-- upvalues: TemplateApiMessages (copy), buildCachedComponentMappings (copy), SduiApiStorePostConfigModule (copy)
	return {
		contentType = SduiApiStorePostConfigModule.SduiApiStorePostConfigContentType.Proto,
		protoMessage = TemplateApiMessages.GetTemplatesRequest,
		body = TemplateApiMessages.GetTemplatesRequest.new({
			display_locations = p2.displayLocationNumbers,
			client_capabilities = Client_capabilities,
			cached_component_mappings = buildCachedComponentMappings(p2.displayLocationNumbers, p2.surfaceKeysByDisplayLocation),
			locale = Locale
		})
	}
end

local function getDisplayLocationName(DisplayLocation1) --[[ Line: 190 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: DisplayLocation (copy)
	if type(DisplayLocation1) == "number" then
		local Success, Result = pcall(DisplayLocation.fromNumber, DisplayLocation1)
		
		return if Success then Result else nil
	else
		return DisplayLocation1
	end
end

local function extractTemplates(p2)
	local Templates = {}
	
	if p2.templates then
		for i, Template in p2.templates do
			if Template.template then
				Templates[i] = Template.template
			end
		end
	end
	return Templates
end

return {
	createRequest = function(p3)
		-- upvalues: resolveSurfaceKeys (copy), LocalizationService (copy), SduiCapabilities (copy), UrlBuilderModule (copy), buildPostConfigWithRuntimeSupport (copy), TemplateApiMessages (copy), getDisplayLocationValues (copy), getTemplatesUrl (copy)
		local ResolveSurfaceKeysResult = resolveSurfaceKeys(p3.surfaceKeys)
		
		if ResolveSurfaceKeysResult == nil then
			return nil
		end
		local Locale = p3.locale or LocalizationService.RobloxLocaleId
		local Copy = table.clone(SduiCapabilities.getEnabledCapabilities())
		table.sort(Copy)
		local ClientCapabilities = SduiCapabilities.buildClientCapabilities()
		local Data = { url = getTemplatesUrl() }
		local Str = "sdui-template-api:%*:%*:%*"
		local ConcatFunction = table.concat
		local DisplayLocationNumbers = ResolveSurfaceKeysResult.displayLocationNumbers
		Data.cacheKey = Str:format(ConcatFunction(getDisplayLocationValues(DisplayLocationNumbers), ","), Locale, (table.concat(Copy, ",")))
		Data.postConfig = buildPostConfigWithRuntimeSupport(ResolveSurfaceKeysResult, Locale, ClientCapabilities)
		Data.responseProto = TemplateApiMessages.GetTemplatesResponse
		Data.surfaceKeysByDisplayLocation = ResolveSurfaceKeysResult.surfaceKeysByDisplayLocation
		
		return Data
	end,
	parseResponseForSurface = function(p3, p4)
		-- upvalues: SduiSurfaceToDisplayLocationModule (copy), extractTemplates (copy), DisplayLocation (copy), GetSduiTemplateStoreModule (copy), getDisplayLocationName (copy)
		local SduiSurfaceToDisplayLocationModuleEntry = SduiSurfaceToDisplayLocationModule[p4]
		local ExtractTemplatesResult = extractTemplates(p3)
		local RobloxComponentToTemplateId = {}
		
		if p3.component_mappings then
			for _, ComponentMapping in p3.component_mappings do
				local DisplayLocation1 = ComponentMapping.display_location
				local DisplayLocationName = getDisplayLocationName(DisplayLocation1)
				if DisplayLocationName == SduiSurfaceToDisplayLocationModuleEntry then
					RobloxComponentToTemplateId = ComponentMapping.roblox_component_to_template_id
					break
				end
			end
		end
		local T = {}
		local SduiTemplateStoreModule = GetSduiTemplateStoreModule()
		
		for i, Value in RobloxComponentToTemplateId do
			local ExtractTemplatesResultEntry = ExtractTemplatesResult[Value] or SduiTemplateStoreModule.getTemplate(Value)
			
			if ExtractTemplatesResultEntry then
				T[i] = ExtractTemplatesResultEntry
			end
		end
		return ExtractTemplatesResult, T, RobloxComponentToTemplateId
	end,
	storeResponse = function(p5, p6)
		-- upvalues: GetSduiTemplateStoreModule (copy), extractTemplates (copy), DisplayLocation (copy), SduiLogger (copy), SduiErrors (copy), getDisplayLocationName (copy)
		local SduiTemplateStoreModule = GetSduiTemplateStoreModule()
		SduiTemplateStoreModule.addTemplates((extractTemplates(p5)))
		
		if p5.component_mappings then
			for _, ComponentMapping in p5.component_mappings do
				local DisplayLocation1 = ComponentMapping.display_location
				local DisplayLocationName = getDisplayLocationName(DisplayLocation1)
				if DisplayLocationName == nil then
					local _, Value = next(p6.surfaceKeysByDisplayLocation)
					SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToMapRobloxComponentToTemplate, {
						name = tostring(ComponentMapping.display_location),
						message = `Unknown DisplayLocation {ComponentMapping.display_location}`
					}, if Value then Value[1] else "Unknown")
				else
					local SurfaceKeysByDisplayLocationEntry = p6.surfaceKeysByDisplayLocation[DisplayLocationName]
					
					if SurfaceKeysByDisplayLocationEntry then
						for _, Value1 in SurfaceKeysByDisplayLocationEntry do
							SduiTemplateStoreModule.recordSurfaceTemplates(Value1, ComponentMapping.roblox_component_to_template_id)
						end
					end
				end
			end
		end
		SduiTemplateStoreModule.addLocalizedLiterals(p5.localized_literals or {})
		
		return p5
	end
}