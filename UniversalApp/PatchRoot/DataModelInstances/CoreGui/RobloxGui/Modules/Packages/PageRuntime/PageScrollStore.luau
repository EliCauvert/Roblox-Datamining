local Parent = script:FindFirstAncestor("PageRuntime").Parent
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local CreatePulseFromSignalsModule = require(Parent.Pulse.createPulseFromSignals)
local IsEndReachedModule = require(script.Parent.isEndReached)

return function(p1)
	-- upvalues: SignalsModule (copy), SignalsExperimentalModule (copy), IsEndReachedModule (copy), CreatePulseFromSignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local Signal1, Signal2_1 = SignalsModule.createSignal(0)
	local Signal3, Signal2_2 = SignalsModule.createSignal(0)
	local Signal4, Signal2_3 = SignalsModule.createSignal(0)
	local Signal5, Signal2_4 = SignalsModule.createSignal(nil)
	local Signal6, Signal2_5 = SignalsModule.createSignal(nil)
	local Signal7, Signal2_6 = SignalsModule.createSignal(not p1 or p1.isContentSettled == nil or p1.isContentSettled)
	local Signal8, Signal2_7 = SignalsModule.createSignal(nil)
	local Signal9, Signal2_8 = SignalsModule.createSignal(nil)
	local Frame = nil
	local Signal10, Signal2_9 = SignalsModule.createSignal(0)
	
	local function _()
		-- upvalues: Signal2_9 (copy), Frame (ref)
		Signal2_9(if Frame then Frame.AbsoluteSize.Y else 0)
	end
	
	local v1 = false
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: Signal7 (copy), v1 (ref), Signal6 (copy), IsEndReachedModule (upval), Signal1 (copy), Signal3 (copy), Signal4 (copy), Signal5 (copy), Signal8 (copy), Signal10 (copy)
		if not Signal7(p2) then
			return v1
		end
		local SignalResult = Signal6(p2)
		local SignalResult1 = Signal1(p2)
		local SignalResult2 = Signal3(p2)
		local SignalResult3 = Signal4(p2)
		local SignalResult4 = if SignalResult == nil or SignalResult.threshold == nil then Signal5(p2) else SignalResult.threshold
		local RealContentEndResult = (if SignalResult == nil then nil else SignalResult.realContentEnd(p2)) or Signal8(p2)
		local SignalResult5: number = Signal10(p2)
		local Smallest = nil
		
		if SignalResult5 <= 0 then
			Smallest = RealContentEndResult
		else
			local SignalResultDelta = Signal4(p2) - SignalResult5
			Smallest = math.min(RealContentEndResult or SignalResultDelta, SignalResultDelta)
		end
		v1 = IsEndReachedModule(SignalResult1, SignalResult2, SignalResult3, SignalResult4, Smallest)
		
		return v1
	end)
	local LoadMore = if p1 then p1.loadMore else nil
	local v2 = false
	local Flag = false
	local v3 = nil
	local v4 = 0
	local Failed = nil
	
	local _ = function(p2)
		-- upvalues: Signal2_2 (copy)
		Signal2_2(p2.AbsoluteWindowSize.Y)
	end
	
	local _ = function(ScrollFrame)
		-- upvalues: Signal2_3 (copy)
		Signal2_3(ScrollFrame.AbsoluteCanvasSize.Y)
	end
	
	local _ = function(ScrollFrame)
		-- upvalues: Signal2_2 (copy), Signal2_3 (copy), Signal2_9 (copy), Frame (ref)
		Signal2_2(ScrollFrame.AbsoluteWindowSize.Y)
		Signal2_3(ScrollFrame.AbsoluteCanvasSize.Y)
		Signal2_9(if Frame then Frame.AbsoluteSize.Y else 0)
	end
	
	local ScrollToSelection = require(script.Parent.createScrollToSelection)(Signal)
	
	return {
		scrollToSelection = ScrollToSelection,
		destroy = ScrollToSelection.destroy,
		getScrollingFrame = Signal,
		setScrollingFrame = function(ScrollFrame)
			-- upvalues: Signal2 (copy), SignalsExperimentalModule (upval), Signal2_1 (copy), Signal2_2 (copy), Signal2_3 (copy), Signal2_9 (copy), Frame (ref)
			Signal2(ScrollFrame)
			
			if ScrollFrame ~= nil then
				SignalsExperimentalModule.batch(function()
					-- upvalues: ScrollFrame (copy), Signal2_1 (upval), Signal2_2 (upval), Signal2_3 (upval), Signal2_9 (upval), Frame (upval)
					Signal2_1(ScrollFrame.CanvasPosition.Y)
					Signal2_2(ScrollFrame.AbsoluteWindowSize.Y)
					Signal2_3(ScrollFrame.AbsoluteCanvasSize.Y)
					Signal2_9(if Frame then Frame.AbsoluteSize.Y else 0)
				end)
			end
		end,
		scrollChanged = CreatePulseFromSignalsModule(function(p2)
			-- upvalues: Signal1 (copy), Signal4 (copy)
			Signal1(p2)
			Signal4(p2)
		end),
		getCanvasPosition = Signal1,
		getViewportHeight = Signal3,
		getContentHeight = Signal4,
		setContentHeight = Signal2_3,
		setCanvasPositionFromScrollingFrame = function(ScrollFrame)
			-- upvalues: Signal2_1 (copy)
			Signal2_1(ScrollFrame.CanvasPosition.Y)
		end,
		setExtentsFromScrollingFrame = function(ScrollFrame)
			-- upvalues: SignalsExperimentalModule (upval), Signal2_2 (copy), Signal2_3 (copy), Signal2_9 (copy), Frame (ref)
			SignalsExperimentalModule.batch(function()
				-- upvalues: ScrollFrame (copy), Signal2_2 (upval), Signal2_3 (upval), Signal2_9 (upval), Frame (upval)
				Signal2_2(ScrollFrame.AbsoluteWindowSize.Y)
				Signal2_3(ScrollFrame.AbsoluteCanvasSize.Y)
				Signal2_9(if Frame then Frame.AbsoluteSize.Y else 0)
			end)
		end,
		getIsEndReached = Computed,
		getIsContentSettled = Signal7,
		setIsContentSettled = Signal2_6,
		setListRealContentEnd = Signal2_7,
		setLastRealRowEnd = Signal2_8,
		setTrailingSpinner = function(p2)
			-- upvalues: SignalsExperimentalModule (upval), Frame (ref), Signal2_9 (copy)
			SignalsExperimentalModule.batch(function()
				-- upvalues: Frame (upval), p2 (copy), Signal2_9 (upval)
				Frame = p2
				Signal2_9(if Frame then Frame.AbsoluteSize.Y else 0)
			end)
		end,
		setEndReachedThreshold = Signal2_4,
		getEndReachedRegistration = Signal6,
		registerEndReached = function(p2)
			-- upvalues: Signal2_5 (copy), Signal6 (copy)
			Signal2_5(p2)
			
			return function()
				-- upvalues: Signal6 (upval), p2 (copy), Signal2_5 (upval)
				if Signal6(false) == p2 then
					Signal2_5(nil)
				end
			end
		end,
		getIsRegisteredEndReached = SignalsModule.createComputed(function(p2): boolean
			-- upvalues: LoadMore (copy), Signal6 (copy), Signal9 (copy), Signal4 (copy), Signal10 (copy), Flag (ref), v3 (ref), v4 (ref), Failed (ref), v2 (ref), Computed (copy)
			local IsLoading = if LoadMore then LoadMore.isLoading(p2) else false
			local DataResult = if LoadMore then LoadMore.data(p2) else nil
			local SignalResult = Signal6(p2)
			local RealContentEndResult = if SignalResult == nil then nil else SignalResult.realContentEnd(p2)
			local SignalResult1 = Signal9(p2) or (RealContentEndResult or Signal4(p2) - Signal10(p2))
			
			if IsLoading then
				if not Flag then
					v3 = DataResult
					v4 = SignalResult1
				end
				Flag = true
			elseif Flag then
				Flag = false
				Failed = if DataResult == v3 then "failed" else "unmoved"
			end
			if Failed == "unmoved" and SignalResult ~= nil and SignalResult1 ~= v4 then
				Failed = nil
			end
			if SignalResult == nil then
				return v2
			end
			local ComputedResult = Computed(p2)
			
			if not ComputedResult then
				Failed = nil
			end
			v2 = SignalResult.enabled(p2) and (ComputedResult and (not IsLoading and Failed == nil))
			
			return v2
		end)
	}
end