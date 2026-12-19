local Parent = script:FindFirstAncestor("VideoAutoplay").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local DefaultVideoElectionPolicyModule = require(Parent.Dev.HostDev.defaultVideoElectionPolicy)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local SignalsModule = require(Parent.Signals)
local CreateFeedVideoPlaybackModule = require(script.Parent.createFeedVideoPlayback)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local DefaultVideoElectionPolicyModuleResult = DefaultVideoElectionPolicyModule()
ItFunction("ends playback with its end reasons, pauses with the attach gate and keeps one context", function()
	-- upvalues: Callback (copy), SignalsModule (copy), CreateViewModelParentModule (copy), CreateFeedVideoPlaybackModule (copy), DefaultVideoElectionPolicyModuleResult (copy), Jest (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local Signal, Signal2 = SignalsModule.createSignal(true)
	local Directional = SignalsModule.createSignal("Directional")
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ attached = Signal })
	local Feed = ViewModelParentModule.createChild({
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
	}, (SignalsModule.createSignal({})))
	local Video = Feed(false).video
	local VideoPlaybackCoordinator = Video.videoPlaybackCoordinator
	local FnResult = Jest.fn()
	local config = {
		reportVideoPlay = Jest.fn(),
		reportVideoLoad = Jest.fn(),
		reportVideoEnd = function(...)
			-- upvalues: FnResult (copy)
			FnResult(...)
		end
	}
	ExpectFunction(Video.viewportVideoAutoplayController).toBeNil()
	ExpectFunction(Video.isPaused(false)).toBe(false)
	VideoPlaybackCoordinator:requestPlayback("a", true, 2, 1, config)
	CallbackResult.advance(2)
	ExpectFunction(VideoPlaybackCoordinator.state(false).playingVideoKey).toBe("a")
	CallbackResult.advance(3)
	CallbackResult.hide()
	ExpectFunction(FnResult).toHaveBeenLastCalledWith(1, "appBackgrounded", ExpectFunction.any("string"), 3, nil)
	ExpectFunction(Video.isPaused(false)).toBe(true)
	CallbackResult.show()
	ExpectFunction(Video.isPaused(false)).toBe(false)
	VideoPlaybackCoordinator:requestPlayback("b", false, 0, 2, config)
	CallbackResult.emit("experienceJoin")
	ExpectFunction(FnResult).toHaveBeenLastCalledWith(2, "experienceLaunched", ExpectFunction.any("string"), 0, nil)
	ExpectFunction(Video.isPaused(false)).toBe(true)
	CallbackResult.emit("experienceLeave")
	ExpectFunction(Video.isPaused(false)).toBe(false)
	VideoPlaybackCoordinator:requestPlayback("c", false, 0, 3, config)
	Signal2(false)
	ExpectFunction(Video.isPaused(false)).toBe(true)
	ExpectFunction(FnResult).toHaveBeenCalledTimes(2)
	ExpectFunction(Feed(false).video).toBe(Video)
	ViewModelParentModule2()
	ExpectFunction(FnResult).toHaveBeenLastCalledWith(3, "unmounted", ExpectFunction.any("string"), 0, nil)
	ExpectFunction(FnResult).toHaveBeenCalledTimes(3)
end)