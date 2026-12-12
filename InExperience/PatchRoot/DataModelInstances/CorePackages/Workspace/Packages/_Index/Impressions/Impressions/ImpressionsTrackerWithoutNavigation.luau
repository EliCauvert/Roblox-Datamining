local Parent = script:FindFirstAncestor("Impressions").Parent
local ReactModule = require(Parent.React)
local Signal = require(Parent.AppCommonLib).Signal
local ImpressionsDetectorModule = require(script.Parent.ImpressionsDetector)
local ImpressionDetectorWithoutNavigationModule = require(script.Parent.ImpressionDetectorWithoutNavigation)
local ImpressionsVisualizerModule = require(script.Parent.ImpressionsVisualizer)
local UseImpressionsSeenStoreModule = require(script.Parent.useImpressionsSeenStore)
local SharedFlagsModule = require(Parent.SharedFlags)
local LuaAppFixImpressionsHookDependencies = game:DefineFastFlag("LuaAppFixImpressionsHookDependencies", false)
local FFlagLuaAppUseScreenFillBoundsForFrameBoundsImpressions = SharedFlagsModule.FFlagLuaAppUseScreenFillBoundsForFrameBoundsImpressions
local FFlagLuaAppPersistentImpressionsSeen = SharedFlagsModule.FFlagLuaAppPersistentImpressionsSeen
local FFlagLuaAppHomeImpressionsKeepSeenInPage = SharedFlagsModule.FFlagLuaAppHomeImpressionsKeepSeenInPage
local FFlagLuaAppSduiGameDwell = SharedFlagsModule.FFlagLuaAppSduiGameDwell

return function(p1)
	-- upvalues: ReactModule (copy), FFlagLuaAppPersistentImpressionsSeen (copy), UseImpressionsSeenStoreModule (copy), Signal (copy), ImpressionsVisualizerModule (copy), FFlagLuaAppHomeImpressionsKeepSeenInPage (copy), LuaAppFixImpressionsHookDependencies (copy), ImpressionsDetectorModule (copy), ImpressionDetectorWithoutNavigationModule (copy), FFlagLuaAppSduiGameDwell (copy), FFlagLuaAppUseScreenFillBoundsForFrameBoundsImpressions (copy)
	local UseRefResult = ReactModule.useRef({})
	local IsKeepsSeenInPageRecord: boolean = FFlagLuaAppPersistentImpressionsSeen and p1.keepsSeenInPageRecord == true
	local UseImpressionsSeenStoreModuleResult = if FFlagLuaAppPersistentImpressionsSeen then UseImpressionsSeenStoreModule(p1.pageContext, IsKeepsSeenInPageRecord) else nil
	local UseRefResult1 = ReactModule.useRef(Signal.new())
	local UseRefResult2 = nil
	UseRefResult2 = ReactModule.useRef(nil)
	
	if UseRefResult2.current == nil then
		UseRefResult2.current = ImpressionsVisualizerModule.new(p1.impressionsTag)
	end
	assert(UseRefResult2.current, "impressionsVisualizer should always be truthy; check needed for lint")
	local UseStateResult, UseStateResult2 = ReactModule.useState({})
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(p1.dataUpdatedTimestamp)
	local UseRefResult3 = if FFlagLuaAppPersistentImpressionsSeen then ReactModule.useRef(nil) else nil
	
	if UseImpressionsSeenStoreModuleResult ~= nil and UseRefResult3 ~= nil then
		if FFlagLuaAppHomeImpressionsKeepSeenInPage and UseImpressionsSeenStoreModuleResult.syncVersion(p1.impressionsTag, p1.dataUpdatedTimestamp) then
			UseRefResult2.current:onClearAllImpressions()
		end
		UseRefResult3.current = p1.getSeenItemId
	end
	local UseRefResult4 = ReactModule.useRef(p1.impressionsTag)
	local ViewPortBounds = p1.viewPortBounds
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult4 (copy), p1 (copy), UseStateResult2_1 (copy), IsKeepsSeenInPageRecord (copy), UseRefResult (copy), UseRefResult2 (ref), UseRefResult1 (copy)
		if UseRefResult4.current ~= p1.impressionsTag then
			UseRefResult4.current = p1.impressionsTag
			UseStateResult2_1(p1.dataUpdatedTimestamp)
			
			if not IsKeepsSeenInPageRecord then
				UseRefResult.current = {}
			end
			UseRefResult2.current:onClearAllImpressions()
			UseRefResult2.current:setImpressionsTag(p1.impressionsTag)
			UseRefResult1.current:fire()
		end
	end, {
		p1.impressionsTag,
		if LuaAppFixImpressionsHookDependencies then p1.dataUpdatedTimestamp else nil,
		if FFlagLuaAppPersistentImpressionsSeen then IsKeepsSeenInPageRecord else nil
	})
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult1 (copy), p1 (copy)
		UseRefResult1.current:fire()
		local ScrollViewPositionChangedSignalConnection = if p1.scrollViewPositionChangedSignal then p1.scrollViewPositionChangedSignal:connect(function()
			-- upvalues: UseRefResult1 (upval)
			UseRefResult1.current:fire()
		end) else nil
		
		return function()
			-- upvalues: ScrollViewPositionChangedSignalConnection (ref)
			if ScrollViewPositionChangedSignalConnection ~= nil then
				ScrollViewPositionChangedSignalConnection:disconnect()
			end
		end
	end, { p1.scrollViewPositionChangedSignal })
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseRefResult1 (copy), UseImpressionsSeenStoreModuleResult (copy), FFlagLuaAppHomeImpressionsKeepSeenInPage (upval), UseRefResult2 (ref), UseStateResult1 (copy), UseStateResult2_1 (copy), UseRefResult (copy)
		if p1.pageContext and p1.routeName == p1.pageContext then
			UseRefResult1.current:fire()
			
			if UseImpressionsSeenStoreModuleResult == nil then
				if p1.dataUpdatedTimestamp ~= UseStateResult1 then
					UseStateResult2_1(p1.dataUpdatedTimestamp)
					UseRefResult.current = {}
					UseRefResult2.current:onClearAllImpressions()
				end
			elseif not FFlagLuaAppHomeImpressionsKeepSeenInPage and UseImpressionsSeenStoreModuleResult.syncVersion(p1.impressionsTag, p1.dataUpdatedTimestamp) then
				UseRefResult2.current:onClearAllImpressions()
				
				return
			end
		end
	end, {
		p1.routeName, p1.pageContext, p1.dataUpdatedTimestamp, UseStateResult1,
		ViewPortBounds, if IsKeepsSeenInPageRecord then p1.impressionsTag else nil,
		UseImpressionsSeenStoreModuleResult,
		if IsKeepsSeenInPageRecord then p1.getSeenItemId else nil
	})
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (copy), p1 (copy), UseRefResult2 (ref), UseStateResult2 (copy)
		if UseStateResult ~= nil and #UseStateResult > 0 then
			p1.sendImpressions(UseStateResult)
			UseRefResult2.current:onSendImpressions(UseStateResult)
			UseStateResult2({})
		end
	end, {
		UseStateResult,
		if LuaAppFixImpressionsHookDependencies then p1.sendImpressions else nil
	})
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult2 (ref)
		return function()
			-- upvalues: UseRefResult2 (upval)
			UseRefResult2.current:destroy()
		end
	end, {})
	local ImpressionsTag = p1.impressionsTag
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: UseImpressionsSeenStoreModuleResult (copy), UseRefResult3 (copy), FFlagLuaAppHomeImpressionsKeepSeenInPage (upval), ImpressionsTag (copy), UseRefResult (copy)
		if UseImpressionsSeenStoreModuleResult ~= nil and UseRefResult3 ~= nil then
			local CurrentFunction = UseRefResult3.current
			
			return if FFlagLuaAppHomeImpressionsKeepSeenInPage and CurrentFunction ~= nil then UseImpressionsSeenStoreModuleResult.markSeenItem(ImpressionsTag, p2, CurrentFunction(p2)) else UseImpressionsSeenStoreModuleResult.markSeen(ImpressionsTag, p2)
		elseif UseRefResult.current[p2] == nil then
			UseRefResult.current[p2] = true
			
			return true
		else
			return false
		end
	end, {
		if IsKeepsSeenInPageRecord then ImpressionsTag else nil,
		UseImpressionsSeenStoreModuleResult
	})
	local v1 = nil
	
	if FFlagLuaAppPersistentImpressionsSeen then
		local UseRefResult5 = ReactModule.useRef(p1.sendImpressions)
		UseRefResult5.current = p1.sendImpressions
		v1 = UseRefResult5
	end
	return ReactModule.createElement(if p1.pageContext then ImpressionsDetectorModule else ImpressionDetectorWithoutNavigationModule, {
		parentRef = p1.parentRef,
		visibilityObserver = if FFlagLuaAppSduiGameDwell then p1.visibilityObserver else nil,
		viewPortBounds = ViewPortBounds,
		viewPortFillBounds = if FFlagLuaAppUseScreenFillBoundsForFrameBoundsImpressions then p1.viewPortFillBounds else nil,
		onRequestImpressionsSignal = UseRefResult1.current,
		filterImpressionFunc = UseResult,
		onImpressionsDetected = ReactModule.useCallback(function(p2)
			-- upvalues: IsKeepsSeenInPageRecord (copy), v1 (ref), UseRefResult2 (ref), UseStateResult2 (copy)
			if not p2 or #p2 == 0 then return end
			if IsKeepsSeenInPageRecord then
				v1.current(p2)
				UseRefResult2.current:onSendImpressions(p2)
				
				return
			else
				UseStateResult2(p2)
			end
		end, {
			if FFlagLuaAppPersistentImpressionsSeen then IsKeepsSeenInPageRecord else nil,
			v1
		}),
		impressionsTag = p1.impressionsTag
	})
end