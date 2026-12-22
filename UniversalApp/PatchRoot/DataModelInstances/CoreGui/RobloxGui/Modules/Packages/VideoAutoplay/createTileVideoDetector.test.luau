local Parent = script:FindFirstAncestor("VideoAutoplay").Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local DefaultVideoElectionPolicyModule = require(Parent.Dev.HostDev.defaultVideoElectionPolicy)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local SignalsModule = require(Parent.Signals)
local CreateFeedVideoPlaybackModule = require(script.Parent.createFeedVideoPlayback)
local CreateTileVideoDetectorModule = require(script.Parent.createTileVideoDetector)
local CreateVideoPlaybackCoordinatorModule = require(script.Parent.createVideoPlaybackCoordinator)
local CreateViewportVideoAutoplayControllerModule = require(script.Parent.createViewportVideoAutoplayController)
local VideoAutoplayTagsModule = require(script.Parent.VideoAutoplayTags)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local CollectionService = game:GetService("CollectionService")
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
local DefaultVideoElectionPolicyModuleResult = DefaultVideoElectionPolicyModule()
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function _(ReportVideoEnd)
	-- upvalues: Jest (copy)
	return {
		reportVideoPlay = Jest.fn(),
		reportVideoLoad = Jest.fn(),
		reportVideoEnd = ReportVideoEnd
	}
end

local function mountTile(DetectionMethod, Frame, IsSelected, CanDevicePlay, OnVideoIneligible, Analytics)
	-- upvalues: SignalsModule (copy), CreateViewModelParentModule (copy), CreateFeedVideoPlaybackModule (copy), DefaultVideoElectionPolicyModuleResult (copy), CreateTileVideoDetectorModule (copy), List (copy)
	local Signal, Signal2 = SignalsModule.createSignal(true)
	local Directional = SignalsModule.createSignal("Directional")
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ attached = Signal })
	local Video = ViewModelParentModule.createChild({
		name = "Feed",
		viewModel = function(p1)
			-- upvalues: CreateFeedVideoPlaybackModule (upval), DetectionMethod (copy), Directional (copy), DefaultVideoElectionPolicyModuleResult (upval)
			return {
				video = CreateFeedVideoPlaybackModule(p1, {
					detectionMethod = DetectionMethod,
					preferredInput = Directional,
					policy = DefaultVideoElectionPolicyModuleResult
				})
			}
		end
	}, (SignalsModule.createSignal({})))(false).video
	
	local function playback()
		-- upvalues: Video (copy)
		return Video
	end
	
	local Tile = ViewModelParentModule.createChild({
		name = "Tile",
		viewModel = function(p1)
			-- upvalues: CreateTileVideoDetectorModule (upval), playback (copy), SignalsModule (upval), Frame (copy), IsSelected (copy), CanDevicePlay (copy), OnVideoIneligible (copy), Analytics (copy)
			return {
				detector = CreateTileVideoDetectorModule(p1, {
					videoKey = "tile",
					itemIndex = 1,
					dwellSec = 0,
					isUserIntentCandidate = false,
					playback = playback,
					frame = SignalsModule.createSignal(Frame),
					hasVideo = SignalsModule.createSignal(true),
					isHovered = SignalsModule.createSignal(false),
					isSelected = IsSelected,
					isPlayable = SignalsModule.createSignal(true),
					canDevicePlay = CanDevicePlay,
					onVideoIneligible = OnVideoIneligible,
					analytics = Analytics
				})
			}
		end
	}, (SignalsModule.createSignal({})))
	table.insert(List, ViewModelParentModule2)
	
	return Video, Tile(false).detector, Signal2, ViewModelParentModule2
end

ItFunction("plays the selected tile in a Selection feed, ends it once on a cover and as unselected on a deselect", function()
	-- upvalues: Callback (copy), SignalsModule (copy), Jest (copy), mountTile (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local Signal, Signal2 = SignalsModule.createSignal(true)
	local FnResult = Jest.fn()
	local Selection, Selection2, Selection3 = mountTile("Selection", nil, Signal, function(): boolean
		return true
	end, function() end, {
		reportVideoPlay = Jest.fn(),
		reportVideoLoad = Jest.fn(),
		reportVideoEnd = FnResult
	})
	CallbackResult.advance(0.1)
	ExpectFunction(Selection2.isPlaying(false)).toBe(true)
	Selection3(false)
	CallbackResult.advance(0.1)
	ExpectFunction(Selection.isPaused(false)).toBe(true)
	ExpectFunction(Selection2.isPlaying(false)).toBe(false)
	ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
	ExpectFunction(FnResult).toHaveBeenLastCalledWith(1, "exitViewport", ExpectFunction.any("string"), ExpectFunction.any("number"), nil)
	Selection3(true)
	Signal2(false)
	ExpectFunction(Selection2.isPlaying(false)).toBe(false)
end)
ItFunction("reports a selected tile as ineligible when the device cannot play", function()
	-- upvalues: Callback (copy), SignalsModule (copy), Jest (copy), mountTile (copy), ExpectFunction (copy)
	Callback()
	local FnResult = Jest.fn()
	local _, Selection2 = mountTile("Selection", nil, SignalsModule.createSignal(true), function(): boolean
		return false
	end, FnResult, {
		reportVideoPlay = Jest.fn(),
		reportVideoLoad = Jest.fn(),
		reportVideoEnd = Jest.fn()
	})
	ExpectFunction(Selection2.isPlaying(false)).toBe(false)
	ExpectFunction(FnResult).toHaveBeenCalled()
end)
ItFunction("tags its frame in a Viewport feed, plays when elected and untags on detach", function()
	-- upvalues: Callback (copy), List (copy), WaitForLayoutModule (copy), mountTile (copy), SignalsModule (copy), Jest (copy), ExpectFunction (copy), CollectionService (copy), VideoAutoplayTagsModule (copy)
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
	local Viewport, Viewport2, _, Viewport4 = mountTile("Viewport", Frame1, SignalsModule.createSignal(false), function(): boolean
		return true
	end, function() end, {
		reportVideoPlay = Jest.fn(),
		reportVideoLoad = Jest.fn(),
		reportVideoEnd = Jest.fn()
	})
	local ViewportVideoAutoplayController = Viewport.viewportVideoAutoplayController
	ExpectFunction(ViewportVideoAutoplayController).never.toBeNil()
	ExpectFunction(CollectionService:HasTag(Frame1, VideoAutoplayTagsModule.candidateTag)).toBe(true)
	ExpectFunction(Frame1:GetAttribute(VideoAutoplayTagsModule.videoKeyAttribute)).toBe("tile")
	
	if ViewportVideoAutoplayController ~= nil then
		ViewportVideoAutoplayController:setFeedScopeRef({ current = Frame })
		ViewportVideoAutoplayController:setViewPortBounds({ min = Vector2.new(0, 0), max = Vector2.new(500, 600) })
	end
	CallbackResult.advance(1)
	ExpectFunction(Viewport2.isPlaying(false)).toBe(true)
	Viewport4()
	ExpectFunction(CollectionService:HasTag(Frame1, VideoAutoplayTagsModule.candidateTag)).toBe(false)
	ExpectFunction(Frame1:GetAttribute(VideoAutoplayTagsModule.videoKeyAttribute)).toBeNil()
end)
ItFunction("does not elect a feed on a new candidate unless the feed asks for it", function()
	-- upvalues: DefaultHostFlagsModule (copy), Callback (copy), List (copy), CreateViewportVideoAutoplayControllerModule (copy), CreateVideoPlaybackCoordinatorModule (copy), DefaultVideoElectionPolicyModule (copy), WaitForLayoutModule (copy), VideoAutoplayTagsModule (copy), CollectionService (copy), ExpectFunction (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagLuaAppVideoAutoplayElectOnNewCandidate = false
	local CallbackResult = Callback({ flags = DefaultHostFlagsModuleResult })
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
	local AutoplayAllCandidates = CreateViewportVideoAutoplayControllerModule(CreateVideoPlaybackCoordinatorModule(), "AutoplayAllCandidates", nil, nil, DefaultVideoElectionPolicyModule(DefaultHostFlagsModuleResult))
	AutoplayAllCandidates:setFeedScopeRef({ current = Frame })
	AutoplayAllCandidates:setViewPortBounds({ min = Vector2.new(0, 0), max = Vector2.new(500, 600) })
	CallbackResult.advance(1)
	Frame1.Parent = Frame
	WaitForLayoutModule(Frame)
	Frame1:SetAttribute(VideoAutoplayTagsModule.videoKeyAttribute, "tile")
	CollectionService:AddTag(Frame1, VideoAutoplayTagsModule.candidateTag)
	AutoplayAllCandidates:onCandidateRegistered(Frame1)
	CallbackResult.advance(1)
	ExpectFunction(AutoplayAllCandidates.winnerState(false).instance).toBeNil()
	AutoplayAllCandidates:dispose()
end)