local Parent = script:FindFirstAncestor("VideoAutoplay").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent.Signals)
local CreateVideoPlaybackCoordinatorModule = require(script.Parent.createVideoPlaybackCoordinator)
local CreateViewportVideoAutoplayControllerModule = require(script.Parent.createViewportVideoAutoplayController)
local ExclusiveHoldModule = require(script.Parent.exclusiveHold)
local config = {
	Viewport = "AutoplayAllCandidates",
	Hover = "UserIntentWithSelectiveAutoplay"
}

return function(p1, p2)
	-- upvalues: GetRuntimeHostFunction (copy), CreateVideoPlaybackCoordinatorModule (copy), config (copy), CreateViewportVideoAutoplayControllerModule (copy), SignalsModule (copy), ExclusiveHoldModule (copy)
	local Lifecycle = GetRuntimeHostFunction().lifecycle
	local VideoPlaybackCoordinatorModule = CreateVideoPlaybackCoordinatorModule()
	local DetectionMethod = p2.detectionMethod
	local Entry = if DetectionMethod then config[DetectionMethod] else nil
	local ViewportVideoAutoplayControllerModule = if Entry then CreateViewportVideoAutoplayControllerModule(VideoPlaybackCoordinatorModule, Entry, p2.electOnNewCandidate, p2.electionOptions, p2.policy) else nil
	local Signal, Signal2 = SignalsModule.createSignal(true)
	local Computed = SignalsModule.createComputed(function(p3)
		-- upvalues: Signal (copy), ExclusiveHoldModule (upval)
		return Signal(p3) or ExclusiveHoldModule.isHeld(p3)
	end)
	local Flag = true
	
	if ViewportVideoAutoplayControllerModule then
		ViewportVideoAutoplayControllerModule:setPaused(true)
	end
	local function _(p3)
		-- upvalues: ViewportVideoAutoplayControllerModule (copy), VideoPlaybackCoordinatorModule (copy)
		if ViewportVideoAutoplayControllerModule then
			ViewportVideoAutoplayControllerModule:reset(p3)
			
			return
		else
			VideoPlaybackCoordinatorModule:reset(p3)
		end
	end
	
	p1.whileAttached(function(p3)
		-- upvalues: ViewportVideoAutoplayControllerModule (copy), p2 (copy), Lifecycle (copy), Flag (ref), VideoPlaybackCoordinatorModule (copy), Signal2 (copy), ExclusiveHoldModule (upval)
		if ViewportVideoAutoplayControllerModule then
			p3.effect(function(p4)
				-- upvalues: ViewportVideoAutoplayControllerModule (upval), p2 (upval)
				if ViewportVideoAutoplayControllerModule then
					ViewportVideoAutoplayControllerModule:setSuppressDetectorsDuringScroll(p2.preferredInput(p4) == "Touch")
				end
			end)
		end
		local OnHideResult = Lifecycle.onHide(function()
			-- upvalues: Flag (upval), ViewportVideoAutoplayControllerModule (upval), VideoPlaybackCoordinatorModule (upval)
			Flag = false
			
			if ViewportVideoAutoplayControllerModule then
				ViewportVideoAutoplayControllerModule:reset("appBackgrounded")
				
				return
			else
				VideoPlaybackCoordinatorModule:reset("appBackgrounded")
			end
		end)
		local OnExperienceJoinResult = Lifecycle.onExperienceJoin(function()
			-- upvalues: Flag (upval), ViewportVideoAutoplayControllerModule (upval), VideoPlaybackCoordinatorModule (upval)
			Flag = false
			
			if ViewportVideoAutoplayControllerModule then
				ViewportVideoAutoplayControllerModule:reset("experienceLaunched")
				
				return
			else
				VideoPlaybackCoordinatorModule:reset("experienceLaunched")
			end
		end)
		Signal2(false)
		p3.effect(function(p4)
			-- upvalues: ExclusiveHoldModule (upval), ViewportVideoAutoplayControllerModule (upval), Flag (upval), VideoPlaybackCoordinatorModule (upval)
			local IsHeld = ExclusiveHoldModule.isHeld(p4)
			
			if ViewportVideoAutoplayControllerModule then
				ViewportVideoAutoplayControllerModule:setPaused(IsHeld, Flag)
				Flag = true
				
				return
			end
			if IsHeld then
				VideoPlaybackCoordinatorModule:reset("overlayTakeover")
			end
		end)
		
		return function()
			-- upvalues: OnHideResult (copy), OnExperienceJoinResult (copy), Signal2 (upval), ViewportVideoAutoplayControllerModule (upval)
			OnHideResult()
			OnExperienceJoinResult()
			Signal2(true)
			
			if ViewportVideoAutoplayControllerModule then
				ViewportVideoAutoplayControllerModule:setPaused(true)
			end
		end
	end)
	p1.scope.onDispose(function()
		-- upvalues: ViewportVideoAutoplayControllerModule (copy), VideoPlaybackCoordinatorModule (copy)
		if ViewportVideoAutoplayControllerModule then
			ViewportVideoAutoplayControllerModule:setFeedScopeRef({ current = nil })
			ViewportVideoAutoplayControllerModule:clearUserIntentCandidate()
			ViewportVideoAutoplayControllerModule:reset("unmounted")
			ViewportVideoAutoplayControllerModule:dispose()
			
			return
		else
			VideoPlaybackCoordinatorModule:reset("unmounted")
		end
	end)
	
	return table.freeze({
		videoPlaybackCoordinator = VideoPlaybackCoordinatorModule,
		viewportVideoAutoplayController = ViewportVideoAutoplayControllerModule,
		isPaused = Computed
	})
end