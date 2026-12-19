local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FeedImpressionsImpressionSurfaceModule = require(Components.FeedImpressions.Generated.FeedImpressionsImpressionSurface)
local AttachComponentImpressionsModule = require(Parent.PageRuntime.attachComponentImpressions)
local BoundsModule = require(Parent.Geometry.Bounds)
local SignalsModule = require(Parent.Signals)
local FollowPulseModule = require(Parent.Pulse.followPulse)

return function(p1)
	-- upvalues: AttachComponentImpressionsModule (copy), FeedImpressionsImpressionSurfaceModule (copy), FollowPulseModule (copy), SignalsModule (copy), BoundsModule (copy)
	local ScrollingFrameRef = p1.peekInputs().scrollingFrameRef
	local AttachComponentImpressionsModuleResult = AttachComponentImpressionsModule(p1, FeedImpressionsImpressionSurfaceModule, {
		container = nil,
		visibilityObserver = "none",
		impressionsTag = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).tag
		end,
		isTracking = function(): boolean
			return true
		end,
		area = function(): string
			return "screen"
		end,
		scroller = function()
			-- upvalues: ScrollingFrameRef (copy)
			return ScrollingFrameRef.current
		end,
		requests = FollowPulseModule(function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).scrollChanged
		end),
		send = function()
			-- upvalues: p1 (copy)
			return function(p2)
				-- upvalues: p1 (upval)
				p1.peekInputs().sendImpressions(p2)
			end
		end
	})
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).getTrackedScrollingFrame(p2)
	end)
	local Computed1 = SignalsModule.createComputed(function(p2)
		-- upvalues: Computed (copy)
		return { current = Computed(p2) }
	end)
	local Computed2 = SignalsModule.createComputed(function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).videoAutoplayController
	end)
	local v1 = nil
	p1.whileAttached(function(p2)
		-- upvalues: Computed2 (copy), p1 (copy), BoundsModule (upval), Computed1 (copy), v1 (ref)
		p2.effect(function(p3)
			-- upvalues: Computed2 (upval), p1 (upval), BoundsModule (upval), Computed1 (upval), v1 (upval)
			local ComputedResult = Computed2(p3)
			
			if ComputedResult ~= nil then
				local ContentBounds = p1.chromeLayout.getContentBounds(p3)
				local PaneBoundsResult = if p1.paneBounds then p1.paneBounds(p3) else nil
				local Inclusive = if PaneBoundsResult then BoundsModule.intersect(ContentBounds, PaneBoundsResult, "inclusive") or BoundsModule.EMPTY else ContentBounds
				local config = { current = Computed1(p3).current }
				v1 = config
				ComputedResult:setFeedScopeRef(config)
				ComputedResult:setViewPortBounds({ min = Inclusive.min, max = Inclusive.max })
				
				return
			end
		end)
	end)
	p1.scope.onDispose(function()
		-- upvalues: Computed2 (copy), v1 (ref)
		local ComputedResult = Computed2(false)
		
		if ComputedResult and v1 ~= nil and ComputedResult:clearFeedScopeRef(v1) then
			ComputedResult:clearUserIntentCandidate()
			ComputedResult:reset("unmounted")
		end
	end)
	
	return {
		scrollingFrameRef = Computed1,
		impressionStamp = AttachComponentImpressionsModuleResult.stamp,
		hasVideoScrollDetector = function(p2): boolean
			-- upvalues: p1 (copy)
			return p1.inputs(p2).videoAutoplayController ~= nil
		end,
		onVideoScrollStart = function()
			-- upvalues: p1 (copy)
			local VideoAutoplayController = p1.peekInputs().videoAutoplayController
			
			if VideoAutoplayController then
				VideoAutoplayController:onScrollStart()
			end
		end,
		onVideoScrollSettled = function(p2)
			-- upvalues: p1 (copy)
			local VideoAutoplayController = p1.peekInputs().videoAutoplayController
			
			if VideoAutoplayController then
				VideoAutoplayController:onScrollSettled("Y", p2)
			end
		end
	}
end