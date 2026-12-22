local Parent = script:FindFirstAncestor("VideoAutoplay").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local DefaultVideoElectionPolicyModule = require(Parent.Dev.HostDev.defaultVideoElectionPolicy)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local SignalsModule = require(Parent.Signals)
local CreateFeedVideoPlaybackModule = require(script.Parent.createFeedVideoPlayback)
local ExclusiveHoldModule = require(script.Parent.exclusiveHold)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local DefaultVideoElectionPolicyModuleResult = DefaultVideoElectionPolicyModule()
ItFunction("preempts the holder beneath, resumes it on release and ignores a second release", function()
	-- upvalues: Callback (copy), Jest (copy), ExclusiveHoldModule (copy), ExpectFunction (copy)
	Callback()
	local FnResult = Jest.fn()
	local FnResult1 = Jest.fn()
	local First: () -> () = ExclusiveHoldModule.acquire("first", FnResult)
	ExpectFunction(ExclusiveHoldModule.isHeld(false)).toBe(true)
	ExpectFunction(FnResult).toHaveBeenLastCalledWith(true)
	local Second: () -> () = ExclusiveHoldModule.acquire("second", FnResult1)
	ExpectFunction(FnResult).toHaveBeenLastCalledWith(false)
	ExpectFunction(FnResult1).toHaveBeenLastCalledWith(true)
	Second()
	Second()
	ExpectFunction(FnResult).toHaveBeenLastCalledWith(true)
	ExpectFunction(FnResult).toHaveBeenCalledTimes(3)
	ExpectFunction(ExclusiveHoldModule.isHeld(false)).toBe(true)
	First()
	ExpectFunction(ExclusiveHoldModule.isHeld(false)).toBe(false)
	ExpectFunction(FnResult).toHaveBeenCalledTimes(3)
end)
ItFunction("pauses a feed with no controller and ends its video with overlayTakeover", function()
	-- upvalues: Callback (copy), SignalsModule (copy), CreateViewModelParentModule (copy), CreateFeedVideoPlaybackModule (copy), DefaultVideoElectionPolicyModuleResult (copy), Jest (copy), ExclusiveHoldModule (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local Directional = SignalsModule.createSignal("Directional")
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ attached = SignalsModule.createSignal(true) })
	local Video = ViewModelParentModule.createChild({
		name = "Feed",
		viewModel = function(p1)
			-- upvalues: CreateFeedVideoPlaybackModule (upval), Directional (copy), DefaultVideoElectionPolicyModuleResult (upval)
			return {
				video = CreateFeedVideoPlaybackModule(p1, {
					detectionMethod = "Selection",
					preferredInput = Directional,
					policy = DefaultVideoElectionPolicyModuleResult
				})
			}
		end
	}, (SignalsModule.createSignal({})))(false).video
	local FnResult = Jest.fn()
	Video.videoPlaybackCoordinator:requestPlayback("a", false, 0, 1, {
		reportVideoPlay = Jest.fn(),
		reportVideoLoad = Jest.fn(),
		reportVideoEnd = function(...)
			-- upvalues: FnResult (copy)
			FnResult(...)
		end
	})
	CallbackResult.advance(1)
	local Sheet: () -> () = ExclusiveHoldModule.acquire("sheet", Jest.fn())
	ExpectFunction(Video.isPaused(false)).toBe(true)
	ExpectFunction(FnResult).toHaveBeenLastCalledWith(1, "overlayTakeover", ExpectFunction.any("string"), 1, nil)
	ExpectFunction(Video.videoPlaybackCoordinator.state(false).playingVideoKey).toBeNil()
	Sheet()
	ExpectFunction(Video.isPaused(false)).toBe(false)
	ViewModelParentModule2()
end)