local Parent = script:FindFirstAncestor("SponsoredTile").Parent
local DefaultVideoElectionPolicyModule = require(Parent.Dev.HostDev.defaultVideoElectionPolicy)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local SignalsModule = require(Parent.Signals)
local CreateFeedVideoPlaybackModule = require(Parent.VideoAutoplay.createFeedVideoPlayback)
local VideoAutoplayTagsModule = require(Parent.VideoAutoplay.VideoAutoplayTags)
local TelemetrySinkCheckModule = require(Parent.Dev.HostDev.telemetrySinkCheck)
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local CreateOneByTwoTileVideoModule = require(script.Parent.createOneByTwoTileVideo)
local OneByTwoTileVideoTelemetryModule = require(script.Parent.Generated.OneByTwoTileVideoTelemetry)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local CollectionService = game:GetService("CollectionService")
local Callback = FakeRuntimeHostsModule(AfterEachFunction)

local function _(p1)
	-- upvalues: DefaultVideoElectionPolicyModule (copy)
	return DefaultVideoElectionPolicyModule(nil, p1)
end

local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function mountTile(DetectionMethod, Frame, Enabled, Analytics)
	-- upvalues: SignalsModule (copy), CreateViewModelParentModule (copy), CreateFeedVideoPlaybackModule (copy), DefaultVideoElectionPolicyModule (copy), CreateOneByTwoTileVideoModule (copy), List (copy)
	local Mouse = SignalsModule.createSignal("Mouse")
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ attached = SignalsModule.createSignal(true) })
	local Video = ViewModelParentModule.createChild({
		name = "Feed",
		viewModel = function(p1)
			-- upvalues: CreateFeedVideoPlaybackModule (upval), DetectionMethod (copy), Mouse (copy), Enabled (copy), DefaultVideoElectionPolicyModule (upval)
			return {
				video = CreateFeedVideoPlaybackModule(p1, {
					detectionMethod = DetectionMethod,
					preferredInput = Mouse,
					policy = DefaultVideoElectionPolicyModule(nil, Enabled ~= false)
				})
			}
		end
	}, (SignalsModule.createSignal({})))(false).video
	local Tile = ViewModelParentModule.createChild({
		name = "Tile",
		viewModel = function(p1)
			-- upvalues: CreateOneByTwoTileVideoModule (upval), Video (copy), SignalsModule (upval), Frame (copy), Analytics (copy)
			return {
				video = CreateOneByTwoTileVideoModule(p1, {
					videoKey = "hover|ad1",
					itemIndex = 1,
					dwellSec = 0,
					cellVerticalPadding = 8,
					alignmentType = nil,
					playback = function()
						-- upvalues: Video (upval)
						return Video
					end,
					frame = SignalsModule.createSignal(Frame),
					hasVideo = SignalsModule.createSignal(true),
					isHovered = SignalsModule.createSignal(false),
					isSelected = SignalsModule.createSignal(false),
					isPlayable = SignalsModule.createSignal(true),
					canDevicePlay = function(): boolean
						return true
					end,
					analytics = Analytics
				})
			}
		end
	}, (SignalsModule.createSignal({})))
	table.insert(List, ViewModelParentModule2)
	
	return Video, Tile(false).video
end

ItFunction("SHOULD play on the paired coordinator with the paired tag alone, then hand the slot back on completion", function()
	-- upvalues: Callback (copy), mountTile (copy), ExpectFunction (copy), CollectionService (copy), VideoAutoplayTagsModule (copy)
	Callback()
	local Frame = Instance.new("Frame")
	local Viewport, Viewport2 = mountTile("Viewport", Frame)
	local ViewportVideoAutoplayController = Viewport.viewportVideoAutoplayController
	ExpectFunction(ViewportVideoAutoplayController:getPairedCoordinator()).never.toBeNil()
	ExpectFunction(CollectionService:HasTag(Frame, VideoAutoplayTagsModule.pairedCandidateTag)).toBe(true)
	ExpectFunction(CollectionService:HasTag(Frame, VideoAutoplayTagsModule.candidateTag)).toBe(false)
	Viewport2.onVideoCompleted()
	ExpectFunction(ViewportVideoAutoplayController:hasCompletedPairedPlayback("hover|ad1")).toBe(true)
	ExpectFunction(CollectionService:HasTag(Frame, VideoAutoplayTagsModule.pairedCandidateTag)).toBe(false)
	ExpectFunction(CollectionService:HasTag(Frame, VideoAutoplayTagsModule.candidateTag)).toBe(true)
end)
ItFunction("SHOULD keep its paired registration when a sibling 1x2 completes", function()
	-- upvalues: Callback (copy), List (copy), mountTile (copy), CollectionService (copy), VideoAutoplayTagsModule (copy), ExpectFunction (copy)
	Callback()
	local Frame = Instance.new("Frame")
	local Frame1 = Instance.new("Frame")
	Frame.Parent = workspace
	table.insert(List, function()
		-- upvalues: Frame (copy), Frame1 (copy)
		Frame:Destroy()
		Frame1:Destroy()
	end)
	local ViewportVideoAutoplayController = mountTile("Viewport", Frame).viewportVideoAutoplayController
	local Count = 0
	local Connection = CollectionService:GetInstanceAddedSignal(VideoAutoplayTagsModule.pairedCandidateTag):Connect(function()
		-- upvalues: Count (ref)
		Count += 1
	end)
	table.insert(List, function()
		-- upvalues: Connection (copy)
		Connection:Disconnect()
	end)
	ViewportVideoAutoplayController:completePairedPlayback(Frame1, "hover|ad2")
	task.wait()
	ExpectFunction(CollectionService:HasTag(Frame, VideoAutoplayTagsModule.pairedCandidateTag)).toBe(true)
	ExpectFunction(Count).toBe(0)
end)
ItFunction("SHOULD be an ordinary candidate when the feed's policy turns pairing off", function()
	-- upvalues: Callback (copy), mountTile (copy), ExpectFunction (copy), CollectionService (copy), VideoAutoplayTagsModule (copy)
	Callback()
	local Frame = Instance.new("Frame")
	ExpectFunction(mountTile("Viewport", Frame, false).viewportVideoAutoplayController:getPairedCoordinator()).toBeNil()
	ExpectFunction(CollectionService:HasTag(Frame, VideoAutoplayTagsModule.candidateTag)).toBe(true)
	ExpectFunction(CollectionService:HasTag(Frame, VideoAutoplayTagsModule.pairedCandidateTag)).toBe(false)
end)
ItFunction("SHOULD be an ordinary candidate in a Hover feed, with no paired coordinator", function()
	-- upvalues: Callback (copy), mountTile (copy), ExpectFunction (copy), CollectionService (copy), VideoAutoplayTagsModule (copy)
	Callback()
	local Frame = Instance.new("Frame")
	ExpectFunction(mountTile("Hover", Frame).viewportVideoAutoplayController:getPairedCoordinator()).toBeNil()
	ExpectFunction(CollectionService:HasTag(Frame, VideoAutoplayTagsModule.candidateTag)).toBe(true)
	ExpectFunction(CollectionService:HasTag(Frame, VideoAutoplayTagsModule.pairedCandidateTag)).toBe(false)
end)
ItFunction("SHOULD send the loaded event with the ad's id", function()
	-- upvalues: Callback (copy), mountTile (copy), TelemetrySinkCheckModule (copy), ExpectFunction (copy), OneByTwoTileVideoTelemetryModule (copy)
	local CallbackResult = Callback()
	local _, Viewport2 = mountTile("Viewport", Instance.new("Frame"))
	TelemetrySinkCheckModule.markInput()
	Viewport2.onVideoLoaded(12, 0.4, "ad1")
	local TelemetryEntry = CallbackResult.recorded.telemetry[1]
	ExpectFunction(TelemetryEntry.config.eventName).toBe(OneByTwoTileVideoTelemetryModule.oneByTwoTileVideoLoadedConfig().eventName)
	ExpectFunction(TelemetryEntry.data.customFields).toEqual({
		videoLengthSec = 12,
		loadDurationSec = 0.4,
		nativeAdData = "ad1"
	})
end)
ItFunction("SHOULD end a playing ad as completed, never as unmounted, when its video completes", function()
	-- upvalues: Callback (copy), List (copy), WaitForLayoutModule (copy), Jest (copy), mountTile (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(500, 600)
	Frame.Parent = ScreenGui
	local Frame1 = Instance.new("Frame")
	Frame1.Size = UDim2.fromOffset(300, 200)
	Frame1.Position = UDim2.fromOffset(0, 100)
	Frame1.Parent = Frame
	WaitForLayoutModule(Frame)
	local FnResult = Jest.fn()
	local Viewport, Viewport2 = mountTile("Viewport", Frame1, true, {
		reportVideoPlay = Jest.fn(),
		reportVideoLoad = Jest.fn(),
		reportVideoEnd = FnResult
	})
	local ViewportVideoAutoplayController = Viewport.viewportVideoAutoplayController
	ViewportVideoAutoplayController:setFeedScopeRef({ current = Frame })
	ViewportVideoAutoplayController:setViewPortBounds({ min = Vector2.new(0, 0), max = Vector2.new(500, 600) })
	CallbackResult.advance(1)
	ExpectFunction(Viewport2.isPlaying(false)).toBe(true)
	Viewport2.onVideoCompleted()
	CallbackResult.advance(1)
	ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
	ExpectFunction(FnResult).toHaveBeenLastCalledWith(1, "completed", ExpectFunction.any("string"), ExpectFunction.any("number"), nil)
end)