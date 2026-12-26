-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.AppCommonLib)
local PageContext = require(Parent.AppPageShell).PageContext
local FFlagSduiPageListContent = require(Parent.SharedFlags).FFlagSduiPageListContent
local ScreenSizeImpressionsTracker = require(Parent.Impressions).ScreenSizeImpressionsTracker
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local FindAnalyticsFieldFunction = SduiCoreSystemModule.findAnalyticsField
local SduiBuilder = SduiCoreSystemModule.SduiBuilder
local SduiErrorType = SduiCoreSystemModule.SduiErrors.SduiErrorType
local SendSduiFeedImpressionsFunction = require(Parent.UnifiedLogging).sendSduiFeedImpressions

return function(p1)
	-- upvalues: ReactModule (copy), SduiErrorType (copy), FindAnalyticsFieldFunction (copy), SduiBuilder (copy), SendSduiFeedImpressionsFunction (copy), FFlagSduiPageListContent (copy), PageContext (copy), ScreenSizeImpressionsTracker (copy)
	local UseRefResult = ReactModule.useRef(p1.feedItems)
	UseRefResult.current = p1.feedItems
	local SduiContext = p1.sduiContext
	local UseResult = ReactModule.useCallback(function(List)
		-- upvalues: UseRefResult (copy), SduiContext (copy), SduiErrorType (upval), FindAnalyticsFieldFunction (upval), SduiBuilder (upval), SendSduiFeedImpressionsFunction (upval)
		if not List or #List == 0 then return end
		local Current = UseRefResult.current
		local List1 = {}
		local List2 = {}
		local List3 = {}
		
		for _, Value in List do
			if Value <= 0 then continue end
			local CurrentEntry = Current and Current[Value]
			
			if CurrentEntry == nil then
				SduiContext.dependencies.logger.reportError(SduiErrorType.FailedToLogFeedImpressions, {
					name = "SduiFeedImpressionsDetector",
					message = `feed item index {Value} detected with no matching componentConfig`
				}, SduiContext.appPage)
			else
				local ComponentType = FindAnalyticsFieldFunction("componentType", CurrentEntry.analyticsData) or (SduiBuilder.getComponentType(CurrentEntry, SduiContext) or "unknown")
				local CollectionId = FindAnalyticsFieldFunction("collectionId", CurrentEntry.analyticsData)
				local Text: string = if CollectionId == nil then "" else tostring(CollectionId)
				table.insert(List1, Value)
				table.insert(List2, Text)
				table.insert(List3, (tostring(ComponentType)))
			end
		end
		if #List1 > 0 then
			SendSduiFeedImpressionsFunction(List1, List2, List3, SduiContext.appPage)
		end
	end, { SduiContext })
	local ParentRef = p1.parentRef
	local ScrollViewPositionChangedSignal = p1.scrollViewPositionChangedSignal
	
	if FFlagSduiPageListContent then
		local UseContextResult = ReactModule.useContext(PageContext)
		ParentRef = ParentRef or UseContextResult.verticalScrollingFrameRef
		ScrollViewPositionChangedSignal = ScrollViewPositionChangedSignal or UseContextResult.scrollViewPositionChangedSignal
	end
	return ReactModule.createElement(ScreenSizeImpressionsTracker, {
		pageContext = SduiContext.routeName or SduiContext.appPage,
		parentRef = ParentRef,
		impressionsTag = p1.impressionsTag,
		scrollViewPositionChangedSignal = ScrollViewPositionChangedSignal,
		sendImpressions = UseResult,
		dataUpdatedTimestamp = SduiContext.dataUpdatedTimestamp
	})
end