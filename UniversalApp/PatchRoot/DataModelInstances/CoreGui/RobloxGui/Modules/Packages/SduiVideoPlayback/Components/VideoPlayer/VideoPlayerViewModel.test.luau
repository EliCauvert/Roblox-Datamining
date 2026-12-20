local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local CreateFakeVideoFrameModule = require(Parent.Dev.HostDev.createFakeVideoFrame)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CountOwnNodesModule = require(Parent.Dev.PageRuntimeDev.countOwnNodes)
local ParityCostsModule = require(Parent.Dev.PageRuntimeDev.Generated.ParityCosts)
local AssertWithinCostModule = require(Parent.Dev.PageRuntimeDev.assertWithinCost)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local SignalsModule = require(Parent.Signals)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local ExclusiveHoldModule = require(Parent.VideoAutoplay.exclusiveHold)
local VideoPlayerModule = require(Components.VideoPlayer)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local VideoPlaybackTelemetryModule = require(Components.Parent.Generated.VideoPlaybackTelemetry)
local Callback = FakeRuntimeHostsModule(AfterEach)

local function create(p1, Enabled, p2, FStringLuaAppGameTileVideoManufacturerPipeDenyList)
	-- upvalues: DefaultHostFlagsModule (copy), Callback (copy), CreateViewModelParentModule (copy), SignalsModule (copy), VideoPlayerModule (copy), CreateFakeVideoFrameModule (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagPromptsVideoSheetSupport = Enabled == true
	
	if FStringLuaAppGameTileVideoManufacturerPipeDenyList ~= nil then
		DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoManufacturerDeny = true
		DefaultHostFlagsModuleResult.FStringLuaAppGameTileVideoManufacturerPipeDenyList = FStringLuaAppGameTileVideoManufacturerPipeDenyList
	end
	local CallbackResult = Callback({
		flags = DefaultHostFlagsModuleResult,
		systemInfo = function()
			return {
				manufacturer = "Acme",
				deviceName = "A1",
				maxMemory = "4096",
				availRAM = "2048"
			}
		end
	})
	
	if p2 ~= nil then
		CallbackResult.failAssetFetch(p2, "Failure")
	end
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
	local Signal, Signal2 = SignalsModule.createSignal(p1)
	local v1 = ViewModelParentModule.createChild(VideoPlayerModule.definition, Signal)(false)
	local FakeVideoFrameModule = CreateFakeVideoFrameModule(10)
	v1.onVideoFrameChanged(FakeVideoFrameModule)
	
	return v1, FakeVideoFrameModule, CallbackResult, Signal2, ViewModelParentModule2
end

local function baseInputs(p1)
	local config = { videoAssetId = "123", source = "Home", sourceId = "abc" }
	local P3 = p1 or {}
	for i, value in P3 do
		config[i] = value
	end
	return config
end

DescribeFunction("VideoPlayer ViewModel", function()
	-- upvalues: ItFunction (copy), create (copy), baseInputs (copy), ExpectFunction (copy), Jest (copy)
	ItFunction("SHOULD play the asset once it is wanted, and release it when it stops", function()
		-- upvalues: create (upval), baseInputs (upval), ExpectFunction (upval)
		local CreateResult, CreateResult2, _, CreateResult4, CreateResult5 = create((baseInputs({ isPlaybackEnabledByClient = false })))
		ExpectFunction(CreateResult.hasVideo(false)).toBe(true)
		ExpectFunction(CreateResult.videoUri(false)).toBe("")
		CreateResult4((baseInputs({ isPlaybackEnabledByClient = true })))
		ExpectFunction(CreateResult.videoUri(false)).toBe("rbxassetid://123")
		ExpectFunction(CreateResult.isPlaying(false)).toBe(true)
		ExpectFunction(CreateResult.isSkeletonShown(false)).toBe(true)
		CreateResult2.Video = "rbxassetid://123"
		CreateResult4((baseInputs({ isPlaybackEnabledByClient = false })))
		ExpectFunction(CreateResult.videoUri(false)).toBe("")
		ExpectFunction(CreateResult2.Video).toBe("")
		CreateResult5()
	end)
	ItFunction("SHOULD report a missing asset id and draw nothing", function()
		-- upvalues: create (upval), baseInputs (upval), ExpectFunction (upval)
		local CreateResult, _, CreateResult3, _, CreateResult5 = create((baseInputs({ videoAssetId = "" })))
		ExpectFunction(CreateResult.hasVideo(false)).toBe(false)
		ExpectFunction(#CreateResult3.takeReportedErrors()).toBe(1)
		CreateResult5()
	end)
	ItFunction("SHOULD report an unsupported playback behavior and not start", function()
		-- upvalues: create (upval), baseInputs (upval), ExpectFunction (upval)
		local CreateResult, _, CreateResult3, _, CreateResult5 = create((baseInputs({ playbackBehavior = "Manual" })))
		ExpectFunction(CreateResult.videoUri(false)).toBe("")
		ExpectFunction(#CreateResult3.takeReportedErrors()).toBe(1)
		CreateResult5()
	end)
	ItFunction("SHOULD report a failed fetch once and stop the video", function()
		-- upvalues: create (upval), baseInputs (upval), ExpectFunction (upval)
		local CreateResult, _, CreateResult3, _, CreateResult5 = create((baseInputs({})))
		ExpectFunction(CreateResult.videoUri(false)).toBe("rbxassetid://123")
		CreateResult3.failAssetFetch("rbxassetid://123", "TimedOut")
		ExpectFunction(CreateResult.videoUri(false)).toBe("")
		ExpectFunction(#CreateResult3.takeReportedErrors()).toBe(1)
		CreateResult5()
	end)
	ItFunction("SHOULD report an asset that had already failed once, with no restart", function()
		-- upvalues: create (upval), baseInputs (upval), ExpectFunction (upval)
		local _123, _, _1233, _, _1235 = create(baseInputs({}), nil, "rbxassetid://123")
		task.wait()
		ExpectFunction(_123.videoUri(false)).toBe("")
		ExpectFunction(#_1233.takeReportedErrors()).toBe(1)
		_1235()
	end)
	ItFunction("SHOULD keep an invalid edit from starting and report it", function()
		-- upvalues: create (upval), baseInputs (upval), ExpectFunction (upval)
		local CreateResult, _, CreateResult3, _, CreateResult5 = create((baseInputs({ trimStartTime = 5, trimEndTime = 2 })))
		ExpectFunction(CreateResult.videoUri(false)).toBe("")
		ExpectFunction(#CreateResult3.takeReportedErrors() >= 1).toBe(true)
		CreateResult5()
	end)
	ItFunction("SHOULD forward the frame's load, loop and end, and hide the skeleton once loaded", function()
		-- upvalues: Jest (upval), create (upval), baseInputs (upval), ExpectFunction (upval)
		local FnResult = Jest.fn()
		local FnResult1 = Jest.fn()
		local FnResult2 = Jest.fn()
		local CreateResult, CreateResult2, _, _, CreateResult5 = create((baseInputs({
			onVideoLoaded = FnResult,
			onVideoLooped = FnResult1,
			onVideoEnded = FnResult2
		})))
		ExpectFunction(CreateResult.isSkeletonShown(false)).toBe(true)
		CreateResult2:load()
		task.wait()
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult.mock.calls[1][1]).toBe(10)
		ExpectFunction(CreateResult.isSkeletonShown(false)).toBe(false)
		CreateResult2.Looped = true
		CreateResult2:finish()
		task.wait()
		ExpectFunction(FnResult1).toHaveBeenCalledTimes(1)
		CreateResult2.Looped = false
		CreateResult2:finish()
		task.wait()
		ExpectFunction(FnResult2).toHaveBeenCalledTimes(1)
		CreateResult5()
	end)
	ItFunction("SHOULD play an edited video from its trim start and report the trimmed duration", function()
		-- upvalues: Jest (upval), create (upval), baseInputs (upval), ExpectFunction (upval)
		local FnResult = Jest.fn()
		local CreateResult, CreateResult2, _, _, CreateResult5 = create((baseInputs({
			trimStartTime = 2,
			trimEndTime = 6,
			onVideoLoaded = FnResult
		})))
		ExpectFunction(CreateResult.isPlaying(false)).toBe(false)
		CreateResult2:load()
		task.wait()
		ExpectFunction(CreateResult2.TimePosition).toBe(2)
		ExpectFunction(CreateResult2.Playing).toBe(true)
		ExpectFunction(FnResult.mock.calls[1][1]).toBe(4)
		CreateResult5()
	end)
	ItFunction("SHOULD keep an edited video playing where it is when only its sound or poster changes", function()
		-- upvalues: Jest (upval), create (upval), baseInputs (upval), ExpectFunction (upval)
		local FnResult = Jest.fn()
		local CreateResult, CreateResult2, _, CreateResult4, CreateResult5 = create((baseInputs({
			trimStartTime = 2,
			trimEndTime = 6,
			onVideoLoaded = FnResult
		})))
		CreateResult2:load()
		task.wait()
		CreateResult2.TimePosition = 4
		CreateResult4((baseInputs({
			trimStartTime = 2,
			trimEndTime = 6,
			muted = false,
			loadingImage = "rbxassetid://9",
			onVideoLoaded = FnResult
		})))
		ExpectFunction(CreateResult.isSilent(false)).toBe(false)
		ExpectFunction(CreateResult2.TimePosition).toBe(4)
		ExpectFunction(CreateResult2.Playing).toBe(true)
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		CreateResult5()
	end)
	ItFunction("SHOULD keep an edited video playing when its sound changes as an edit input takes an equivalent form", function()
		-- upvalues: Jest (upval), create (upval), baseInputs (upval), ExpectFunction (upval)
		local FnResult = Jest.fn()
		local _, CreateResult2, _, CreateResult4, CreateResult5 = create((baseInputs({
			trimStartTime = 2,
			trimEndTime = 6,
			onVideoLoaded = FnResult
		})))
		CreateResult2:load()
		task.wait()
		CreateResult2.TimePosition = 4
		CreateResult4((baseInputs({
			trimStartTime = 2,
			trimEndTime = 6,
			musicAssetId = "",
			muted = false,
			onVideoLoaded = FnResult
		})))
		ExpectFunction(CreateResult2.TimePosition).toBe(4)
		ExpectFunction(CreateResult2.Playing).toBe(true)
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		CreateResult5()
	end)
	ItFunction("SHOULD restart an edited video at its new trim start when a trim input changes", function()
		-- upvalues: create (upval), baseInputs (upval), ExpectFunction (upval)
		local CreateResult, CreateResult2, _, CreateResult4, CreateResult5 = create((baseInputs({ trimStartTime = 2, trimEndTime = 6 })))
		CreateResult2:load()
		task.wait()
		ExpectFunction(CreateResult2.TimePosition).toBe(2)
		CreateResult2.TimePosition = 4
		CreateResult4((baseInputs({ trimStartTime = 3, trimEndTime = 6 })))
		CreateResult2:load()
		task.wait()
		ExpectFunction(CreateResult.hasVideo(false)).toBe(true)
		ExpectFunction(CreateResult2.TimePosition).toBe(3)
		CreateResult5()
	end)
	ItFunction("SHOULD keep a trim with only an end time invalid and not start it", function()
		-- upvalues: create (upval), baseInputs (upval), ExpectFunction (upval)
		local CreateResult, _, CreateResult3, _, CreateResult5 = create((baseInputs({ trimEndTime = 6 })))
		ExpectFunction(CreateResult.isPlaying(false)).toBe(false)
		ExpectFunction(#CreateResult3.takeReportedErrors()).toBe(2)
		CreateResult5()
	end)
	ItFunction("SHOULD be silent by default and unmute when the input says so", function()
		-- upvalues: create (upval), baseInputs (upval), ExpectFunction (upval)
		local CreateResult, _, _, CreateResult4, CreateResult5 = create((baseInputs()))
		ExpectFunction(CreateResult.isSilent(false)).toBe(true)
		CreateResult4((baseInputs({ muted = false })))
		ExpectFunction(CreateResult.isSilent(false)).toBe(false)
		CreateResult5()
	end)
end)
DescribeFunction("VideoPlayer exclusive hold (a standalone player)", function()
	-- upvalues: ItFunction (copy), create (copy), baseInputs (copy), ExpectFunction (copy), ExclusiveHoldModule (copy), VideoPlaybackTelemetryModule (copy)
	ItFunction("SHOULD hold the playback slot while it plays, and release it when it unmounts", function()
		-- upvalues: create (upval), baseInputs (upval), ExpectFunction (upval), ExclusiveHoldModule (upval)
		local CreateResult, _, _, _, CreateResult5 = create(baseInputs(), true)
		ExpectFunction(ExclusiveHoldModule.isHeld(false)).toBe(true)
		ExpectFunction(CreateResult.videoUri(false)).toBe("rbxassetid://123")
		CreateResult5()
		ExpectFunction(ExclusiveHoldModule.isHeld(false)).toBe(false)
	end)
	ItFunction("SHOULD report a denied device's blocking status once and keep the poster player still, whatever the sheet flag", function()
		-- upvalues: create (upval), baseInputs (upval), VideoPlaybackTelemetryModule (upval), ExpectFunction (upval)
		for _, value in { false, true } do
			local Acme, _, Acme3, _, Acme5 = create(baseInputs({ loadingImage = "rbxassetid://9" }), value, nil, "Acme")
			local List = {}
			
			for _, value1 in Acme3.recorded.telemetry do
				if value1.config.eventName == VideoPlaybackTelemetryModule.edpVideoPreviewBlockingStatusConfig().eventName then
					table.insert(List, value1.data.customFields.isBlockedByManufacturer)
				end
			end
			ExpectFunction(List).toEqual({ true })
			ExpectFunction(Acme.thumbnail(false)).toBe("rbxassetid://9")
			Acme5()
		end
	end)
	ItFunction("SHOULD hold nothing when the sheet support flag is off or a parent controls playback", function()
		-- upvalues: create (upval), baseInputs (upval), ExpectFunction (upval), ExclusiveHoldModule (upval)
		local _, _, _, _, CreateResult5 = create(baseInputs(), false)
		ExpectFunction(ExclusiveHoldModule.isHeld(false)).toBe(false)
		CreateResult5()
		local _, _, _, _, CreateResult5_1 = create(baseInputs({ isPlaybackEnabledByClient = true }), true)
		ExpectFunction(ExclusiveHoldModule.isHeld(false)).toBe(false)
		CreateResult5_1()
	end)
	ItFunction("SHOULD stop while a newer holder preempts it and play again when that holder releases", function()
		-- upvalues: create (upval), baseInputs (upval), ExclusiveHoldModule (upval), ExpectFunction (upval)
		local CreateResult, _, _, _, CreateResult5 = create(baseInputs(), true)
		local Sheet: () -> () = ExclusiveHoldModule.acquire("sheet", function() end)
		ExpectFunction(CreateResult.videoUri(false)).toBe("")
		Sheet()
		ExpectFunction(CreateResult.videoUri(false)).toBe("rbxassetid://123")
		CreateResult5()
	end)
	ItFunction("SHOULD stop while the app is in the background and play again in the foreground", function()
		-- upvalues: create (upval), baseInputs (upval), ExpectFunction (upval), ExclusiveHoldModule (upval)
		local CreateResult, _, CreateResult3, _, CreateResult5 = create(baseInputs(), true)
		CreateResult3.hide()
		ExpectFunction(CreateResult.videoUri(false)).toBe("")
		ExpectFunction(ExclusiveHoldModule.isHeld(false)).toBe(false)
		CreateResult3.show()
		ExpectFunction(CreateResult.videoUri(false)).toBe("rbxassetid://123")
		CreateResult5()
	end)
	ItFunction("SHOULD release the slot once the video ends with controls too", function()
		-- upvalues: create (upval), baseInputs (upval), ExpectFunction (upval), ExclusiveHoldModule (upval)
		local _, CreateResult2, _, _, CreateResult5 = create(baseInputs({ disableControls = false }), true)
		CreateResult2:load()
		task.wait()
		CreateResult2:finish()
		task.wait()
		ExpectFunction(ExclusiveHoldModule.isHeld(false)).toBe(false)
		CreateResult5()
	end)
	ItFunction("SHOULD set the frame's video again when the video restarts after a stop", function()
		-- upvalues: create (upval), baseInputs (upval), ExpectFunction (upval)
		local CreateResult, CreateResult2, _, CreateResult4, CreateResult5 = create((baseInputs({ isPlaybackEnabledByClient = true })))
		ExpectFunction(CreateResult.videoUri(false)).toBe("rbxassetid://123")
		CreateResult4((baseInputs({ isPlaybackEnabledByClient = false })))
		ExpectFunction(CreateResult2.Video).toBe("")
		CreateResult4((baseInputs({ isPlaybackEnabledByClient = true })))
		ExpectFunction(CreateResult2.Video).toBe("rbxassetid://123")
		CreateResult5()
	end)
	ItFunction("SHOULD release the slot once the video ends with no controls, and when it fails", function()
		-- upvalues: create (upval), baseInputs (upval), ExpectFunction (upval), ExclusiveHoldModule (upval)
		local CreateResult, CreateResult2, _, _, CreateResult5 = create(baseInputs(), true)
		CreateResult2:load()
		task.wait()
		CreateResult2:finish()
		task.wait()
		ExpectFunction(ExclusiveHoldModule.isHeld(false)).toBe(false)
		ExpectFunction(CreateResult.videoUri(false)).toBe("")
		CreateResult5()
		local _, _, CreateResult3, _, CreateResult5_1 = create(baseInputs(), true)
		CreateResult3.failAssetFetch("rbxassetid://123", "TimedOut")
		ExpectFunction(ExclusiveHoldModule.isHeld(false)).toBe(false)
		ExpectFunction(#CreateResult3.takeReportedErrors()).toBe(1)
		CreateResult5_1()
	end)
end)
DescribeFunction("VideoPlayer ViewModel cost", function()
	-- upvalues: ParityCostsModule (copy), CountOwnNodesModule (copy), DefaultHostFlagsModule (copy), Callback (copy), CreateViewModelParentModule (copy), VideoPlayerModule (copy), CreateFakeVideoFrameModule (copy), ItFunction (copy), baseInputs (copy), AssertWithinCostModule (copy)
	local SduiVideoPlaybackModulesServerDrivenUiSduiSharedContentSrcComponentsSduiVideoPlayerLua = ParityCostsModule["sdui-video-playback:modules/server-driven-ui/sdui-shared-content/src/Components/SduiVideoPlayer.lua"]
	
	local function measure(p2, FFlagPromptsVideoSheetSupport)
		-- upvalues: CountOwnNodesModule (upval), DefaultHostFlagsModule (upval), Callback (upval), CreateViewModelParentModule (upval), VideoPlayerModule (upval), CreateFakeVideoFrameModule (upval)
		local List = {}
		local CountOwnNodesModuleResult = CountOwnNodesModule(function(p3)
			-- upvalues: DefaultHostFlagsModule (upval), FFlagPromptsVideoSheetSupport (copy), Callback (upval), CreateViewModelParentModule (upval), List (copy), VideoPlayerModule (upval), p2 (copy), CreateFakeVideoFrameModule (upval)
			local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
			DefaultHostFlagsModuleResult.FFlagPromptsVideoSheetSupport = FFlagPromptsVideoSheetSupport
			Callback({ flags = DefaultHostFlagsModuleResult })
			local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
			table.insert(List, ViewModelParentModule2)
			local Copy = table.clone(VideoPlayerModule.definition)
			
			if p3 then
				function Copy.viewModel()
					return {}
				end
			end
			return function()
				-- upvalues: ViewModelParentModule (copy), Copy (copy), p2 (upval), p3 (copy), CreateFakeVideoFrameModule (upval)
				local v1 = ViewModelParentModule.createChild(Copy, function()
					-- upvalues: p2 (upval)
					return p2
				end)(false)
				
				if not p3 then
					v1.onVideoFrameChanged(CreateFakeVideoFrameModule(10))
				end
			end
		end)
		
		for _, value in List do
			value()
		end
		return CountOwnNodesModuleResult
	end
	
	ItFunction("SHOULD run no more effects for a parent-controlled player than lua-apps' hooks do", function()
		-- upvalues: measure (copy), baseInputs (upval), AssertWithinCostModule (upval), SduiVideoPlaybackModulesServerDrivenUiSduiSharedContentSrcComponentsSduiVideoPlayerLua (copy)
		for _, value in { false, true } do
			AssertWithinCostModule(SduiVideoPlaybackModulesServerDrivenUiSduiSharedContentSrcComponentsSduiVideoPlayerLua.mount, {
				effects = measure(baseInputs({ isPlaybackEnabledByClient = true }), value).effects - 1
			})
		end
	end)
	ItFunction("SHOULD run no more effects for a standalone player with the sheet flag than lua-apps' hooks do", function()
		-- upvalues: measure (copy), baseInputs (upval), AssertWithinCostModule (upval), SduiVideoPlaybackModulesServerDrivenUiSduiSharedContentSrcComponentsSduiVideoPlayerLua (copy)
		AssertWithinCostModule(SduiVideoPlaybackModulesServerDrivenUiSduiSharedContentSrcComponentsSduiVideoPlayerLua.mount, { effects = measure(baseInputs(), true).effects - 1 - 3 })
	end)
end)