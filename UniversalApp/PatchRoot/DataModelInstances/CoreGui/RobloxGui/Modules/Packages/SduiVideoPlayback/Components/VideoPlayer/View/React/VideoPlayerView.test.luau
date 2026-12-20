local Parent = script:FindFirstAncestor("SduiVideoPlayback").Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local VideoPlayerSamplePropsModule = require(Parent.Dev.SduiVideoPlaybackDev.SampleProps.React.VideoPlayerSampleProps)
local VideoPlayerModule = require(Parent.SduiVideoPlayback.Components.VideoPlayer)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Callback1 = FakeRuntimeHostsModule(AfterEachFunction)
local Callback = nil
AfterEachFunction(function()
	-- upvalues: Callback (ref), ReactTestingLibraryModule (copy)
	if Callback then
		Callback()
		Callback = nil
	end
	ReactTestingLibraryModule.cleanup()
end)

local function mount(p1)
	-- upvalues: Callback1 (copy), CreateViewModelParentModule (copy), Callback (ref), VideoPlayerSamplePropsModule (copy), VideoPlayerModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local CallbackResult = Callback1({})
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	Callback = ViewModelParentModule2
	local VideoPlayerSamplePropsModuleResult = VideoPlayerSamplePropsModule(p1)
	
	return CallbackResult, ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		View = TypedReactModule.createElement(VideoPlayerModule.react(), {
			viewModel = ViewModelParentModule.createChild(VideoPlayerModule.definition, function()
				-- upvalues: VideoPlayerSamplePropsModuleResult (copy)
				return VideoPlayerSamplePropsModuleResult
			end)()
		})
	}))
end

ItFunction("draws nothing for a player without a video, and reports the missing asset", function()
	-- upvalues: mount (copy), ExpectFunction (copy)
	local MountResult, MountResult2 = mount({ videoAssetId = "" })
	ExpectFunction(MountResult2.queryByTestId("VideoPlayerView")).toBeNil()
	ExpectFunction(#MountResult.takeReportedErrors()).toBe(1)
end)