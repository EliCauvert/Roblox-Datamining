local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local GetSduiComponentRegistryModule = require(SduiBuilder.getSduiComponentRegistry)
local GetPropBuilderModule = require(SduiBuilder.PropBuilder.getPropBuilder)
local SduiErrorsModule = require(SduiBuilder.SduiErrors)
local AddSduiErrorContextFieldsModule = require(SduiBuilder.addSduiErrorContextFields)
local SduiLoggerModule = require(SduiBuilder.SduiLogger)

local function _(p1, p2)
	-- upvalues: AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy)
	return function(p3, p4)
		-- upvalues: AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval), p1 (copy), p2 (copy)
		if typeof(p3) ~= "table" or not p3.map_key then
			local config = {
				message = `Invalid translationRef: expected table with map_key, got {typeof(p3)}`
			}
			AddSduiErrorContextFieldsModule(config, p4)
			SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToResolveLocalizedLiteral, config, p1)
			
			return nil
		end
		local MapKey = p3.map_key
		local v1 = p2(p3)
		
		if v1 == nil then
			local config = {
				message = `Could not find localized literal for mapKey: {tostring(MapKey)}, namespace: {p3.namespace}, key: {p3.key}`
			}
			AddSduiErrorContextFieldsModule(config, p4)
			SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToResolveLocalizedLiteral, config, p1)
		end
		return v1
	end
end

return function(p3)
	-- upvalues: GetSduiComponentRegistryModule (copy), GetPropBuilderModule (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy)
	local SduiComponentRegistryModule = GetSduiComponentRegistryModule()
	local AppPage = p3.appPage
	local ResolveTranslationFunction = p3.resolveTranslation
	
	return {
		appPage = p3.appPage,
		debugName = p3.debugName,
		getTemplateForRobloxComponent = p3.getTemplateForRobloxComponent,
		getTemplateIdForRCT = p3.getTemplateIdForRCT,
		getPropBuilder = GetPropBuilderModule,
		getPropBuilderOverride = function(p4, p5)
			-- upvalues: SduiComponentRegistryModule (copy)
			local PeekResult = SduiComponentRegistryModule.peek(p4)
			
			return if PeekResult == nil or PeekResult.propBuilders == nil then nil else PeekResult.propBuilders[p5]
		end,
		getPlaceholderRule = function(p4)
			-- upvalues: SduiComponentRegistryModule (copy)
			local PeekResult = SduiComponentRegistryModule.peek(p4)
			
			return if PeekResult == nil then nil else PeekResult.placeholder
		end,
		resolveLocalizedLiteral = function(p4, p5)
			-- upvalues: AddSduiErrorContextFieldsModule (upval), SduiLoggerModule (upval), SduiErrorsModule (upval), AppPage (copy), ResolveTranslationFunction (copy)
			if typeof(p4) ~= "table" or not p4.map_key then
				local config = {
					message = `Invalid translationRef: expected table with map_key, got {typeof(p4)}`
				}
				AddSduiErrorContextFieldsModule(config, p5)
				SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToResolveLocalizedLiteral, config, AppPage)
				
				return nil
			end
			local MapKey = p4.map_key
			local v1 = ResolveTranslationFunction(p4)
			
			if v1 == nil then
				local config = {
					message = `Could not find localized literal for mapKey: {tostring(MapKey)}, namespace: {p4.namespace}, key: {p4.key}`
				}
				AddSduiErrorContextFieldsModule(config, p5)
				SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToResolveLocalizedLiteral, config, AppPage)
			end
			return v1
		end,
		configKey = p3.configKey,
		getSduiRouteInfo = p3.getSduiRouteInfo
	}
end