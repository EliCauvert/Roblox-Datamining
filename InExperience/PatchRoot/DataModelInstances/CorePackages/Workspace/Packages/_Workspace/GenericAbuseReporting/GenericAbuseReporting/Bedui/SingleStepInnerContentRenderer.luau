-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local View = FoundationModule.View
local AbuseReportBeduiTypesModule = require(GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiTypes)
local BeduiAnalyticsModule = require(GenericAbuseReporting.Bedui.Utils.BeduiAnalytics)
local ComponentType = AbuseReportBeduiTypesModule.ComponentType
local DropdownModule = require(GenericAbuseReporting.Bedui.Components.Dropdown)
local FreeCommentModule = require(GenericAbuseReporting.Bedui.Components.FreeComment)
local ParagraphModule = require(GenericAbuseReporting.Bedui.Components.Paragraph)
local SelectorModule = require(GenericAbuseReporting.Bedui.Components.Selector)
local SendAnalyticsEventFunction = BeduiAnalyticsModule.sendAnalyticsEvent
local TelemetryEventType = BeduiAnalyticsModule.TelemetryEventType
local UseAnalyticsContextModule = require(GenericAbuseReporting.Bedui.Provider.useAnalyticsContext)
local WebViewLinkModule = require(GenericAbuseReporting.Bedui.Components.WebViewLink)
local FFlagAddThumbnailSelectorReport = require(Parent.SharedFlags).FFlagAddThumbnailSelectorReport

return ReactModule.memo(function(p1)
	-- upvalues: UseAnalyticsContextModule (copy), ReactModule (copy), ComponentType (copy), DropdownModule (copy), FreeCommentModule (copy), ParagraphModule (copy), WebViewLinkModule (copy), FFlagAddThumbnailSelectorReport (copy), SelectorModule (copy), SendAnalyticsEventFunction (copy), TelemetryEventType (copy), View (copy)
	local UseAnalyticsContextModuleResult = UseAnalyticsContextModule()
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), ComponentType (upval), ReactModule (upval), DropdownModule (upval), FreeCommentModule (upval), ParagraphModule (upval), WebViewLinkModule (upval), FFlagAddThumbnailSelectorReport (upval), SelectorModule (upval), UseAnalyticsContextModuleResult (copy), SendAnalyticsEventFunction (upval), TelemetryEventType (upval)
		if p1.contentConfig == nil then
			return {}
		end
		local Elements = {}
		
		if p1.contentConfig.type ~= "configurableComponentList" then
			return {}
		end
		for LayoutOrder, Component in ipairs(p1.contentConfig.configurableComponentList.components) do
			if Component.componentType == ComponentType.Dropdown then
				Elements[`{Component.componentType}{LayoutOrder}`] = ReactModule.createElement(DropdownModule, {
					component = Component,
					isErrorState = Component.formDataKey ~= nil and table.find(p1.formDataKeysWithError, Component.formDataKey) ~= nil,
					layoutOrder = LayoutOrder
				})
			elseif Component.componentType == ComponentType.FreeComment then
				Elements[`{Component.componentType}{LayoutOrder}`] = ReactModule.createElement(FreeCommentModule, {
					component = Component,
					isErrorState = Component.formDataKey ~= nil and table.find(p1.formDataKeysWithError, Component.formDataKey) ~= nil,
					layoutOrder = LayoutOrder
				})
			elseif Component.componentType == ComponentType.Paragraph then
				Elements[`{Component.componentType}{LayoutOrder}`] = ReactModule.createElement(ParagraphModule, { component = Component, layoutOrder = LayoutOrder })
			elseif Component.componentType == ComponentType.WebViewLink then
				Elements[`{Component.componentType}{LayoutOrder}`] = ReactModule.createElement(WebViewLinkModule, { component = Component, layoutOrder = LayoutOrder })
			elseif FFlagAddThumbnailSelectorReport and Component.componentType == ComponentType.Selector then
				Elements[`{Component.componentType}{LayoutOrder}`] = ReactModule.createElement(SelectorModule, {
					abuseVector = UseAnalyticsContextModuleResult.abuseVector,
					component = Component,
					isErrorState = Component.formDataKey ~= nil and table.find(p1.formDataKeysWithError, Component.formDataKey) ~= nil,
					layoutOrder = LayoutOrder
				})
			else
				SendAnalyticsEventFunction({
					eventType = TelemetryEventType.Error,
					context = UseAnalyticsContextModuleResult,
					meta = {
						error = `SingleStepInnerContentRenderer - Unsupported component type: {Component.componentType}`
					}
				})
			end
		end
		return Elements
	end, {
		p1.contentConfig,
		p1.formDataKeysWithError,
		SendAnalyticsEventFunction,
		UseAnalyticsContextModuleResult
	})
	
	return ReactModule.createElement(View, { tag = "size-full-0 auto-y col gap-xxlarge" }, UseMemoResult)
end)