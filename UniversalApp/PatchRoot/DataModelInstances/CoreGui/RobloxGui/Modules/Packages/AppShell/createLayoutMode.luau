local Parent = script:FindFirstAncestor("AppShell").Parent
local GetCompositionLayoutModule = require(Parent.AppComposition.getCompositionLayout)
local SignalsModule = require(Parent.Signals)
local SplitPanePolicyModule = require(script.Parent.SplitPanePolicy)
local List = {
	"XSmall", "Small", "Medium", "Large", "XLarge", "XXLarge"
}

local function _(p1)
	local SupportRegion = p1.supportRegion
	
	return {
		widthScale = SupportRegion.widthScale,
		minWidth = SupportRegion.minWidth,
		maxWidth = SupportRegion.maxWidth or 1e999
	}
end

return function(p1)
	-- upvalues: GetCompositionLayoutModule (copy), List (copy), SplitPanePolicyModule (copy), SignalsModule (copy)
	local Display = p1.display
	local Values = GetCompositionLayoutModule().values
	local SupportRegion = Values.supportRegion
	local config = {
		widthScale = SupportRegion.widthScale,
		minWidth = SupportRegion.minWidth,
		maxWidth = SupportRegion.maxWidth or 1e999
	}
	local MinWidth = Values.splitPane.minWidth
	local FoundIndex: number? = table.find(List, Values.splitPane.collapsedBelow)
	local SplitPanePolicy = p1.splitPanePolicy or SplitPanePolicyModule.DEFAULT_OPEN
	local CollapsedPreference = p1.collapsedPreference
	local Computed = SignalsModule.createComputed(function(p2): boolean
		-- upvalues: Display (copy), MinWidth (copy)
		return Display.getIsLandscape(p2) and MinWidth <= Display.getDesignSpaceViewportWidth(p2)
	end)
	local Signal, Signal2 = SignalsModule.createSignal(false)
	local Effect = SignalsModule.createEffect(function(p2)
		-- upvalues: Computed (copy), Signal2 (copy)
		if Computed(p2) then
			Signal2(true)
		end
	end)
	local Computed1 = SignalsModule.createComputed(function(p2): boolean
		-- upvalues: SplitPanePolicy (copy), Values (copy), Display (copy), List (upval), FoundIndex (copy)
		return not SplitPanePolicy.isDefaultOpen or (table.find(List, (Values.resolveBreakpoint(Display.getDesignSpaceViewportWidth(p2)))) or 0) < FoundIndex
	end)
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	local Signal3, Signal2_2 = SignalsModule.createSignal(nil)
	local ReadResult = if CollapsedPreference then CollapsedPreference.read() else nil
	local Signal4, Signal2_3 = SignalsModule.createSignal(if ReadResult == "true" or ReadResult == "false" then ReadResult == "true" else nil)
	
	local function _(p2, p3)
		-- upvalues: Signal3 (copy), Signal1 (copy), Signal4 (copy)
		local SignalResult = Signal3(p2)
		
		if SignalResult then
			return SignalResult
		end
		local SignalResult1 = Signal1(p2)
		
		if SignalResult1 then
			return SignalResult1
		else
			local SignalResult2 = Signal4(p2)
			
			return if SignalResult2 == nil then if p3 then "collapsed" else "normal" elseif SignalResult2 then "collapsed" else "normal"
		end
	end
	
	local Computed2 = SignalsModule.createComputed(function(p2)
		-- upvalues: Computed1 (copy), Signal3 (copy), Signal1 (copy), Signal4 (copy)
		local ComputedResult = Computed1(p2)
		local SignalResult = Signal3(p2)
		
		if SignalResult then
			return SignalResult
		end
		local SignalResult1 = Signal1(p2)
		
		if SignalResult1 then
			return SignalResult1
		else
			local SignalResult2 = Signal4(p2)
			
			return if SignalResult2 == nil then if ComputedResult then "collapsed" else "normal" elseif SignalResult2 then "collapsed" else "normal"
		end
	end)
	local Callback = nil
	
	local _ = function(p2, p3)
		-- upvalues: Callback (ref)
		if Callback then
			Callback(p2, p3)
		end
	end
	
	local ComputedResult = Computed1(false)
	local ComputedResult1 = Computed(false)
	local Effect1 = SignalsModule.createEffect(function(p2)
		-- upvalues: Computed1 (copy), Computed (copy), ComputedResult (ref), ComputedResult1 (ref), Signal3 (copy), Signal1 (copy), Signal4 (copy), Signal2_1 (copy), Callback (ref)
		local ComputedResult2 = Computed1(p2)
		local ComputedResult3 = Computed(p2)
		local IsNotComputedResultMatch = ComputedResult2 ~= ComputedResult
		
		if IsNotComputedResultMatch or ComputedResult3 ~= ComputedResult1 then
			local t = {}
			local ComputedResult4 = ComputedResult
			local SignalResult = Signal3(false)
			local Collapsed = nil
			
			if SignalResult then
				Collapsed = SignalResult
			else
				local SignalResult1 = Signal1(false)
				
				if SignalResult1 then
					Collapsed = SignalResult1
				else
					local SignalResult2 = Signal4(false)
					Collapsed = if SignalResult2 == nil then if ComputedResult4 then "collapsed" else "normal" elseif SignalResult2 then "collapsed" else "normal"
				end
			end
			t.mode = Collapsed
			t.splitAvailable = ComputedResult1
			
			if IsNotComputedResultMatch then
				Signal2_1(nil)
			end
			if Callback then
				Callback(t, "viewport_changed")
			end
		end
		ComputedResult = ComputedResult2
		ComputedResult1 = ComputedResult3
	end)
	local Signal5, Signal2_4 = SignalsModule.createSignal(nil)
	
	return {
		splitPanePolicy = SplitPanePolicy,
		splitAvailable = Computed,
		didHaveSplitAvailable = Signal,
		requestedSupportPaneMode = Computed2,
		temporarySupportPaneMode = Signal3,
		setSupportPaneMode = function(p2)
			-- upvalues: Signal2_1 (copy)
			Signal2_1(p2)
		end,
		setTemporarySupportPaneMode = function(p2)
			-- upvalues: Signal2_2 (copy)
			Signal2_2(p2)
		end,
		toggleSupportPaneMode = function(p2)
			-- upvalues: Computed2 (copy), Computed (copy), Signal3 (copy), Signal2_2 (copy), Signal2_1 (copy), Signal2_3 (copy), CollapsedPreference (copy), Callback (ref)
			local config = {
				mode = Computed2(false),
				splitAvailable = Computed(false)
			}
			local Normal = if Computed2(false) == p2 then "normal" else p2
			
			if Signal3(false) == nil then
				Signal2_1(Normal)
			else
				Signal2_2(Normal)
			end
			if p2 == "collapsed" or p2 == "normal" then
				Signal2_1(Normal)
				local IsCollapsed = Normal == "collapsed"
				Signal2_3(IsCollapsed)
				
				if CollapsedPreference then
					CollapsedPreference.write((tostring(IsCollapsed)))
				end
			end
			if Callback then
				Callback(config, "toggle")
			end
		end,
		resetSupportPaneMode = function()
			-- upvalues: Signal2_1 (copy), Signal2_2 (copy)
			Signal2_1(nil)
			Signal2_2(nil)
		end,
		supportWidth = SignalsModule.createComputed(function(p2)
			-- upvalues: Signal5 (copy), Display (copy), config (copy)
			return Signal5(p2) or math.clamp(Display.getDesignSpaceViewportWidth(p2) * config.widthScale, config.minWidth, config.maxWidth)
		end),
		setSupportWidth = function(p2)
			-- upvalues: Display (copy), Signal2_4 (copy), config (copy)
			local PlatformScale: number = Display.getPlatformScale(false)
			Signal2_4((math.clamp(p2 / (if PlatformScale > 0 then PlatformScale else 1), config.minWidth, config.maxWidth)))
		end,
		resetSupportWidth = function()
			-- upvalues: Signal2_4 (copy)
			Signal2_4(nil)
		end,
		setChangeListener = function(Value)
			-- upvalues: Callback (ref)
			Callback = Value
		end,
		destroy = function()
			-- upvalues: Callback (ref), Effect1 (copy), Effect (copy)
			Callback = nil
			Effect1()
			Effect()
		end
	}
end