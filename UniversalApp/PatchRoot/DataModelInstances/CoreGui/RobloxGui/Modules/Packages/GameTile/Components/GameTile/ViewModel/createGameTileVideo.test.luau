local Parent = script:FindFirstAncestor("Components").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local CreateVideoPlaybackCoordinatorModule = require(Parent.VideoAutoplay.createVideoPlaybackCoordinator)
local CreateViewportVideoAutoplayControllerModule = require(Parent.VideoAutoplay.createViewportVideoAutoplayController)
local DefaultVideoElectionPolicyModule = require(Parent.Dev.HostDev.defaultVideoElectionPolicy)
local v1 = require(Parent.Dev.GameTileDev.createTileTestHarness)(JestGlobalsModule)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest

local function _()
	-- upvalues: CreateVideoPlaybackCoordinatorModule (copy), SignalsModule (copy)
	return {
		viewportVideoAutoplayController = nil,
		videoPlaybackCoordinator = CreateVideoPlaybackCoordinatorModule(),
		isPaused = SignalsModule.createSignal(false)
	}
end

local function videoInputs(Playback)
	-- upvalues: Jest (copy)
	return {
		videoKey = "tile",
		itemIndex = 1,
		dwellSec = 0,
		isUserIntentCandidate = false,
		playback = Playback,
		analytics = {
			reportVideoPlay = Jest.fn(),
			reportVideoLoad = Jest.fn(),
			reportVideoEnd = Jest.fn()
		},
		canDevicePlay = function(): boolean
			return true
		end
	}
end

DescribeFunction("GameTile video", function()
	-- upvalues: ItFunction (copy), v1 (copy), videoInputs (copy), CreateVideoPlaybackCoordinatorModule (copy), SignalsModule (copy), ExpectFunction (copy), CreateViewportVideoAutoplayControllerModule (copy), DefaultVideoElectionPolicyModule (copy)
	ItFunction("SHOULD play the selected tile's video once its game's playability is cached", function()
		-- upvalues: v1 (upval), videoInputs (upval), CreateVideoPlaybackCoordinatorModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local SelectedTileResult, SelectedTileResult2 = v1.selectedTile(function()
			-- upvalues: videoInputs (upval), CreateVideoPlaybackCoordinatorModule (upval), SignalsModule (upval)
			return {
				video = videoInputs({
					viewportVideoAutoplayController = nil,
					videoPlaybackCoordinator = CreateVideoPlaybackCoordinatorModule(),
					isPaused = SignalsModule.createSignal(false)
				})
			}
		end)
		SelectedTileResult.advance(0.1)
		ExpectFunction(SelectedTileResult2.isVideoPlaying(false)).toBe(true)
	end)
	ItFunction("SHOULD play once a tile created without video is given one", function()
		-- upvalues: SignalsModule (upval), v1 (upval), ExpectFunction (upval), videoInputs (upval), CreateVideoPlaybackCoordinatorModule (upval)
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		local SelectedTileLiveResult, SelectedTileLiveResult2 = v1.selectedTileLive(function(p1)
			-- upvalues: Signal (copy)
			return { video = Signal(p1) }
		end)
		SelectedTileLiveResult.advance(0.1)
		ExpectFunction(SelectedTileLiveResult2.isVideoPlaying(false)).toBe(false)
		Signal2((videoInputs({
			viewportVideoAutoplayController = nil,
			videoPlaybackCoordinator = CreateVideoPlaybackCoordinatorModule(),
			isPaused = SignalsModule.createSignal(false)
		})))
		SelectedTileLiveResult.advance(0.1)
		ExpectFunction(SelectedTileLiveResult2.isVideoPlaying(false)).toBe(true)
	end)
	ItFunction("SHOULD stop and stay stopped once a playing tile loses its video", function()
		-- upvalues: SignalsModule (upval), v1 (upval), videoInputs (upval), CreateVideoPlaybackCoordinatorModule (upval), ExpectFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		local SelectedTileLiveResult, SelectedTileLiveResult2 = v1.selectedTileLive(function(p1)
			-- upvalues: Signal (copy)
			return { video = Signal(p1) }
		end)
		Signal2((videoInputs({
			viewportVideoAutoplayController = nil,
			videoPlaybackCoordinator = CreateVideoPlaybackCoordinatorModule(),
			isPaused = SignalsModule.createSignal(false)
		})))
		SelectedTileLiveResult.advance(0.1)
		ExpectFunction(SelectedTileLiveResult2.isVideoPlaying(false)).toBe(true)
		Signal2(nil)
		SelectedTileLiveResult.advance(0.1)
		ExpectFunction(SelectedTileLiveResult2.isVideoPlaying(false)).toBe(false)
	end)
	ItFunction("SHOULD keep playing when the tile's inputs refresh with the same video", function()
		-- upvalues: SignalsModule (upval), v1 (upval), CreateVideoPlaybackCoordinatorModule (upval), CreateViewportVideoAutoplayControllerModule (upval), DefaultVideoElectionPolicyModule (upval), videoInputs (upval), ExpectFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal(0)
		local Tbl = nil
		local v2 = nil
		local SelectedTileLiveResult, SelectedTileLiveResult2 = v1.selectedTileLive(function(p1)
			-- upvalues: Signal (copy), Tbl (ref), CreateVideoPlaybackCoordinatorModule (upval), CreateViewportVideoAutoplayControllerModule (upval), DefaultVideoElectionPolicyModule (upval), videoInputs (upval), SignalsModule (upval), v2 (ref)
			Signal(p1)
			
			if Tbl == nil then
				local VideoPlaybackCoordinatorModule = CreateVideoPlaybackCoordinatorModule()
				local AutoplayAllCandidates = CreateViewportVideoAutoplayControllerModule(VideoPlaybackCoordinatorModule, "AutoplayAllCandidates", nil, nil, DefaultVideoElectionPolicyModule())
				AutoplayAllCandidates:setFeedScopeRef({ current = game:GetService("CoreGui") })
				AutoplayAllCandidates:setViewPortBounds({ min = Vector2.new(0, 0), max = Vector2.new(1000, 1000) })
				Tbl = videoInputs({
					videoPlaybackCoordinator = VideoPlaybackCoordinatorModule,
					viewportVideoAutoplayController = AutoplayAllCandidates,
					isPaused = SignalsModule.createSignal(false)
				})
				v2 = AutoplayAllCandidates
			end
			return { video = table.clone(Tbl) }
		end)
		SelectedTileLiveResult.advance(1)
		ExpectFunction(SelectedTileLiveResult2.isVideoPlaying(false)).toBe(true)
		local List = {}
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: SelectedTileLiveResult2 (copy), List (copy)
			table.insert(List, (SelectedTileLiveResult2.isVideoPlaying(p1)))
		end)
		Signal2(1)
		SelectedTileLiveResult.advance(1)
		Effect()
		ExpectFunction(table.find(List, false)).toBeNil()
		ExpectFunction(Tbl.analytics.reportVideoEnd).never.toHaveBeenCalled()
		v2:dispose()
	end)
	ItFunction("SHOULD report a playing video's end through the analytics of the tile's latest inputs", function()
		-- upvalues: SignalsModule (upval), v1 (upval), CreateVideoPlaybackCoordinatorModule (upval), videoInputs (upval), ExpectFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		local SelectedTileLiveResult, SelectedTileLiveResult2 = v1.selectedTileLive(function(p1)
			-- upvalues: Signal (copy)
			return { video = Signal(p1) }
		end)
		local Playback = {
			viewportVideoAutoplayController = nil,
			videoPlaybackCoordinator = CreateVideoPlaybackCoordinatorModule(),
			isPaused = SignalsModule.createSignal(false)
		}
		local VideoInputsResult = videoInputs(Playback)
		local VideoInputsResult1 = videoInputs(Playback)
		Signal2(VideoInputsResult)
		SelectedTileLiveResult.advance(0.1)
		ExpectFunction(SelectedTileLiveResult2.isVideoPlaying(false)).toBe(true)
		Signal2(VideoInputsResult1)
		SelectedTileLiveResult.advance(0.1)
		ExpectFunction(SelectedTileLiveResult2.isVideoPlaying(false)).toBe(true)
		Playback.videoPlaybackCoordinator:reset("unmounted")
		ExpectFunction(SelectedTileLiveResult2.isVideoPlaying(false)).toBe(false)
		ExpectFunction(VideoInputsResult1.analytics.reportVideoEnd).toHaveBeenCalledTimes(1)
		ExpectFunction(VideoInputsResult.analytics.reportVideoEnd).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD never play a tile given no video", function()
		-- upvalues: v1 (upval), ExpectFunction (upval)
		local SelectedTileResult, SelectedTileResult2 = v1.selectedTile()
		SelectedTileResult.advance(0.1)
		ExpectFunction(SelectedTileResult2.isVideoPlaying(false)).toBe(false)
	end)
end)