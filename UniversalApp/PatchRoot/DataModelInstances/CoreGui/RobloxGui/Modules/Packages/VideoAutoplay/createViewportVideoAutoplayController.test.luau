local Parent = script:FindFirstAncestor("VideoAutoplay").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local DefaultVideoElectionPolicyModule = require(Parent.Dev.HostDev.defaultVideoElectionPolicy)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local CreateVideoPlaybackCoordinatorModule = require(script.Parent.createVideoPlaybackCoordinator)
local CreateViewportVideoAutoplayControllerModule = require(script.Parent.createViewportVideoAutoplayController)
local VideoAutoplayTagsModule = require(script.Parent.VideoAutoplayTags)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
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

local function mountFeedWithOneTile()
	-- upvalues: List (copy), VideoAutoplayTagsModule (copy), CollectionService (copy), WaitForLayoutModule (copy)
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
	Frame1:SetAttribute(VideoAutoplayTagsModule.videoKeyAttribute, "tile")
	Frame1.Parent = Frame
	CollectionService:AddTag(Frame1, VideoAutoplayTagsModule.candidateTag)
	WaitForLayoutModule(Frame)
	
	return Frame, Frame1
end

ItFunction("elects after a cover resume and not after a hide or an experience join resume", function()
	-- upvalues: Callback (copy), mountFeedWithOneTile (copy), CreateViewportVideoAutoplayControllerModule (copy), CreateVideoPlaybackCoordinatorModule (copy), DefaultVideoElectionPolicyModuleResult (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local MountFeedWithOneTileResult, MountFeedWithOneTileResult2 = mountFeedWithOneTile()
	local AutoplayAllCandidates = CreateViewportVideoAutoplayControllerModule(CreateVideoPlaybackCoordinatorModule(), "AutoplayAllCandidates", nil, nil, DefaultVideoElectionPolicyModuleResult)
	AutoplayAllCandidates:setPaused(true)
	AutoplayAllCandidates:setFeedScopeRef({ current = MountFeedWithOneTileResult })
	AutoplayAllCandidates:setViewPortBounds({ min = Vector2.new(0, 0), max = Vector2.new(500, 600) })
	CallbackResult.advance(1)
	ExpectFunction(AutoplayAllCandidates.winnerState(false).instance).toBeNil()
	AutoplayAllCandidates:setPaused(false, false)
	CallbackResult.advance(1)
	ExpectFunction(AutoplayAllCandidates.winnerState(false).instance).toBeNil()
	AutoplayAllCandidates:setPaused(true)
	AutoplayAllCandidates:setPaused(false)
	CallbackResult.advance(1)
	ExpectFunction(AutoplayAllCandidates.winnerState(false).instance).toBe(MountFeedWithOneTileResult2)
	AutoplayAllCandidates:dispose()
end)
ItFunction("elects by reading order within the feed's bounds when they start right of the screen's left edge", function()
	-- upvalues: Callback (copy), List (copy), VideoAutoplayTagsModule (copy), CollectionService (copy), WaitForLayoutModule (copy), CreateViewportVideoAutoplayControllerModule (copy), CreateVideoPlaybackCoordinatorModule (copy), DefaultVideoElectionPolicyModuleResult (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(500, 600)
	Frame.Position = UDim2.fromOffset(1000, 0)
	Frame.Parent = ScreenGui
	local Frames = {}
	
	for i, value in { 100, 300 } do
		local Frame1 = Instance.new("Frame")
		Frame1.Size = UDim2.fromOffset(200, 200)
		Frame1.Position = UDim2.fromOffset(0, value)
		Frame1:SetAttribute(VideoAutoplayTagsModule.videoKeyAttribute, "tile" .. i)
		Frame1.Parent = Frame
		CollectionService:AddTag(Frame1, VideoAutoplayTagsModule.candidateTag)
		Frames[i] = Frame1
	end
	WaitForLayoutModule(Frame)
	local AutoplayAllCandidates = CreateViewportVideoAutoplayControllerModule(CreateVideoPlaybackCoordinatorModule(), "AutoplayAllCandidates", nil, nil, DefaultVideoElectionPolicyModuleResult)
	AutoplayAllCandidates:setFeedScopeRef({ current = Frame })
	AutoplayAllCandidates:setViewPortBounds({ min = Vector2.new(1000, 0), max = Vector2.new(1500, 600) })
	CallbackResult.advance(1)
	ExpectFunction(AutoplayAllCandidates.winnerState(false).instance).toBe(Frames[2])
	AutoplayAllCandidates:dispose()
end)

local function withScoring(p1, TileScoring)
	return table.freeze({
		tileVisiblePercent = p1.tileVisiblePercent,
		pairedTileVisiblePercent = p1.pairedTileVisiblePercent,
		tileScoring = TileScoring,
		isOverlayTakeoverSuppressingReelection = p1.isOverlayTakeoverSuppressingReelection,
		isPairedConcurrentPlaybackEnabled = p1.isPairedConcurrentPlaybackEnabled,
		isFeedElection = p1.isFeedElection,
		isElectingOnNewCandidate = p1.isElectingOnNewCandidate,
		winnerLineOffsetFromTopBarPx = p1.winnerLineOffsetFromTopBarPx,
		maxDistanceToWinnerLinePercent = p1.maxDistanceToWinnerLinePercent,
		scrollUpdateIntervalMs = p1.scrollUpdateIntervalMs
	})
end

ItFunction("scores each tile at the positions its policy's tile scoring gives and leaves other tiles at their own", function()
	-- upvalues: Callback (copy), List (copy), VideoAutoplayTagsModule (copy), CollectionService (copy), WaitForLayoutModule (copy), CreateViewportVideoAutoplayControllerModule (copy), CreateVideoPlaybackCoordinatorModule (copy), DefaultVideoElectionPolicyModuleResult (copy), withScoring (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local Frame = Instance.new("Frame")
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	Frame.Size = UDim2.fromOffset(500, 600)
	Frame.Parent = ScreenGui
	local Frames = {}
	
	for i, value in { 100, 300 } do
		local Frame1 = Instance.new("Frame")
		Frame1.Size = UDim2.fromOffset(200, 200)
		Frame1.Position = UDim2.fromOffset(0, value)
		Frame1:SetAttribute(VideoAutoplayTagsModule.videoKeyAttribute, "tile" .. i)
		Frame1.Parent = Frame
		CollectionService:AddTag(Frame1, VideoAutoplayTagsModule.candidateTag)
		Frames[i] = Frame1
	end
	WaitForLayoutModule(Frame)
	local config = {
		getVisiblePercent = function(_)
			return nil
		end,
		prepare = function(_, _)
			-- upvalues: Frames (copy)
			return function(p1)
				-- upvalues: Frames (upval)
				return if p1 == Frames[2] then { 5000 } else nil
			end
		end
	}
	local AutoplayAllCandidates = CreateViewportVideoAutoplayControllerModule(CreateVideoPlaybackCoordinatorModule(), "AutoplayAllCandidates", nil, nil, DefaultVideoElectionPolicyModuleResult)
	local AutoplayAllCandidates1 = CreateViewportVideoAutoplayControllerModule(CreateVideoPlaybackCoordinatorModule(), "AutoplayAllCandidates", nil, nil, withScoring(DefaultVideoElectionPolicyModuleResult, config))
	
	for _, value1 in { AutoplayAllCandidates, AutoplayAllCandidates1 } do
		value1:setFeedScopeRef({ current = Frame })
		value1:setViewPortBounds({ min = Vector2.new(0, 0), max = Vector2.new(500, 600) })
	end
	CallbackResult.advance(1)
	ExpectFunction(AutoplayAllCandidates.winnerState(false).instance).toBe(Frames[2])
	ExpectFunction(AutoplayAllCandidates1.winnerState(false).instance).toBe(Frames[1])
	AutoplayAllCandidates:dispose()
	AutoplayAllCandidates1:dispose()
end)