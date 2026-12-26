-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local PromiseModule = require(Parent.Promise)
local ReactModule = require(Parent.React)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiVerticalFeed = require(Parent.SduiSharedContent).SduiVerticalFeed
local OptionSelectorFeedContextModule = require(script.Parent.OptionSelectorFeedContext)
local Config = { optionId = nil }

local function isVisible(Current): boolean
	local Parent = Current
	while Parent do
		if Parent:IsA("GuiObject") and not Parent.Visible or Parent:IsA("LayerCollector") and not Parent.Enabled then
			return false
		end
		Parent = Parent.Parent
	end
	return Current.Parent ~= nil
end

return ReactModule.memo(function(Tbl)
	-- upvalues: ReactModule (copy), Config (copy), SduiCoreSystemModule (copy), PromiseModule (copy), isVisible (copy), OptionSelectorFeedContextModule (copy), SduiVerticalFeed (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local ScrollingFrameRef = Tbl.scrollingFrameRef or UseRefResult
	local UseRefResult1 = ReactModule.useRef(false)
	local UseRefResult2 = ReactModule.useRef(0)
	local UseRefResult3 = ReactModule.useRef(false)
	local UseStateResult, UseStateResult2 = ReactModule.useState(0)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(Config)
	local OptionId = UseStateResult1.optionId
	local PendingFeedItems = Tbl.pendingFeedItems
	local Enabled: boolean = PendingFeedItems ~= nil and #PendingFeedItems > 0
	local IsResetScrollOnSelection = Tbl.resetScrollOnSelection == true
	local SduiContext = Tbl.sduiContext
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseRefResult3 (copy)
		UseRefResult3.current = true
		
		return function()
			-- upvalues: UseRefResult3 (upval)
			UseRefResult3.current = false
		end
	end, {})
	local UseResult = ReactModule.useCallback(function(p1, OptionId)
		-- upvalues: UseRefResult1 (copy), SduiContext (copy), SduiCoreSystemModule (upval), PromiseModule (upval), UseRefResult2 (copy), Enabled (copy), UseStateResult2_1 (copy), UseRefResult3 (copy), IsResetScrollOnSelection (copy), UseStateResult2 (copy), Config (upval)
		if UseRefResult1.current then
			return nil
		end
		UseRefResult1.current = true
		local Success, Result = pcall(p1)
		
		if not Success then
			UseRefResult1.current = false
			SduiContext.dependencies.logger.reportError(SduiCoreSystemModule.SduiErrors.SduiErrorType.FailedToExecuteAction, {
				name = SduiCoreSystemModule.SduiComponentType.OptionSelectorFeed,
				message = SduiCoreSystemModule.SduiParseHelpers.stringifyValue(Result)
			}, SduiContext.appPage)
			
			return nil
		end
		if not PromiseModule.is(Result) then
			UseRefResult1.current = false
			
			return Result
		end
		UseRefResult2.current += 1
		local Current = UseRefResult2.current
		
		if Enabled and OptionId then
			UseStateResult2_1({ optionId = OptionId })
		end
		Result:andThen(function(Enabled)
			-- upvalues: UseRefResult3 (upval), IsResetScrollOnSelection (upval), UseStateResult2 (upval), Current (copy)
			if UseRefResult3.current and IsResetScrollOnSelection and Enabled ~= nil and Enabled ~= false then
				UseStateResult2(Current)
			end
		end, function() end)
		Result:finally(function()
			-- upvalues: UseRefResult1 (upval), UseRefResult3 (upval), Enabled (upval), OptionId (copy), UseStateResult2_1 (upval), Config (upval)
			UseRefResult1.current = false
			
			if UseRefResult3.current and Enabled and OptionId then
				UseStateResult2_1(Config)
			end
		end)
		
		return Result
	end, { IsResetScrollOnSelection, Enabled, SduiContext })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: ScrollingFrameRef (copy), isVisible (upval)
		local Current = ScrollingFrameRef.current
		
		if Current and isVisible(Current) then
			Current.CanvasPosition = Vector2.zero
		end
	end, { ScrollingFrameRef })
	ReactModule.useLayoutEffect(function()
		-- upvalues: OptionId (copy), UseStateResult (copy), IsResetScrollOnSelection (copy), UseRefResult2 (copy), UseResult1 (copy)
		if OptionId == nil and UseStateResult ~= 0 and IsResetScrollOnSelection and UseRefResult2.current == UseStateResult then
			UseResult1()
		end
	end, {
		UseStateResult,
		IsResetScrollOnSelection,
		UseResult1,
		OptionId
	})
	ReactModule.useEffect(function()
		-- upvalues: OptionId (copy), UseResult1 (copy)
		if OptionId then
			UseResult1()
		end
	end, { OptionId, UseResult1 })
	local Copy = table.clone(Tbl)
	Copy.ownedScrollingFrameRef = UseRefResult
	
	if OptionId and Enabled then
		Copy.loadingFeedItems = PendingFeedItems
		Copy.onScrollToEnd = nil
		Copy.gapAfterFirstFeedItem = Tbl.pendingGapAfterFirstFeedItem
	end
	return ReactModule.createElement(OptionSelectorFeedContextModule.Provider, {
		value = ReactModule.useMemo(function()
			-- upvalues: UseResult (copy), OptionId (copy)
			return { activate = UseResult, pendingOption = OptionId }
		end, { UseResult, OptionId })
	}, ReactModule.createElement(SduiVerticalFeed, Copy))
end)