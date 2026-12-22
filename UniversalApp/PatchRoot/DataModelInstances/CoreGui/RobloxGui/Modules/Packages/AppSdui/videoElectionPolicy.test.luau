local AppSdui = script:FindFirstAncestor("AppSdui")
local Parent = AppSdui.Parent
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local GetSduiAppFunctionsFunction = require(Parent.SduiBuilder.SduiEnvironment).getSduiAppFunctions
local CreateVideoPlaybackCoordinatorModule = require(Parent.VideoAutoplay.createVideoPlaybackCoordinator)
local CreateViewportVideoAutoplayControllerModule = require(Parent.VideoAutoplay.createViewportVideoAutoplayController)
local VideoAutoplayTagsModule = require(Parent.VideoAutoplay.VideoAutoplayTags)
local InstallAppSduiModule = require(AppSdui.installAppSdui)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local CollectionService = game:GetService("CollectionService")
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function electWith(Value)
	-- upvalues: DefaultHostFlagsModule (copy), Callback (copy), CreateTestDisplayStoreModule (copy), InstallAppSduiModule (copy), GetSduiAppFunctionsFunction (copy), List (copy), VideoAutoplayTagsModule (copy), CollectionService (copy), WaitForLayoutModule (copy), CreateViewportVideoAutoplayControllerModule (copy), CreateVideoPlaybackCoordinatorModule (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FIntLuaAppGameTileVideoVisiblePercent = 90
	DefaultHostFlagsModuleResult.FIntLuaAppOneByTwoTileVideoVisiblePercent = 40
	local CallbackResult = Callback({
		flags = DefaultHostFlagsModuleResult,
		createDisplayStore = function()
			-- upvalues: CreateTestDisplayStoreModule (upval)
			return CreateTestDisplayStoreModule()
		end
	})
	InstallAppSduiModule()
	local VideoElectionPolicy = GetSduiAppFunctionsFunction().getVideoElectionPolicy()
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(500, 900)
	Frame.Parent = ScreenGui
	local Frame1 = Instance.new("Frame")
	Frame1.Size = UDim2.fromOffset(200, 408)
	Frame1.Position = UDim2.fromOffset(0, 60)
	Frame1:SetAttribute(VideoAutoplayTagsModule.videoKeyAttribute, "tile")
	Frame1:SetAttribute(VideoAutoplayTagsModule.rowSpanAttribute, Value)
	Frame1:SetAttribute(VideoAutoplayTagsModule.cellVerticalPaddingAttribute, 8)
	Frame1:SetAttribute(VideoAutoplayTagsModule.alignmentTypeAttribute, "LeftPin")
	Frame1.Parent = Frame
	CollectionService:AddTag(Frame1, VideoAutoplayTagsModule.candidateTag)
	WaitForLayoutModule(Frame)
	local AutoplayAllCandidates = CreateViewportVideoAutoplayControllerModule(CreateVideoPlaybackCoordinatorModule(), "AutoplayAllCandidates", nil, nil, VideoElectionPolicy)
	AutoplayAllCandidates:setFeedScopeRef({ current = Frame })
	AutoplayAllCandidates:setViewPortBounds({ min = Vector2.new(0, 0), max = Vector2.new(500, 300) })
	CallbackResult.advance(1)
	local _Instance = AutoplayAllCandidates.winnerState(false).instance
	AutoplayAllCandidates:dispose()
	
	return _Instance
end

ItFunction("SHOULD elect a half-visible 1x2 at its own percent and refuse a one-row tile as visible", function()
	-- upvalues: ExpectFunction (copy), electWith (copy)
	ExpectFunction((electWith(2))).never.toBeNil()
	ExpectFunction((electWith(1))).toBeNil()
end)