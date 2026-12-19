local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local v1 = require(Parent.Dev.EngineSignalsDev.createFakeEngineSignals)()
local Subscriptions = 0
local HeartbeatFunction = v1.module.heartbeat

function v1.module.heartbeat()
	-- upvalues: HeartbeatFunction (copy), Subscriptions (ref)
	local HeartbeatResult = HeartbeatFunction()
	
	return {
		Connect = function(_, Callback)
			-- upvalues: Subscriptions (upval), HeartbeatResult (copy)
			Subscriptions += 1
			
			return HeartbeatResult:Connect(Callback)
		end
	}
end

JestGlobalsModule.jest.mock(Parent.EngineSignals.engineMembers, function()
	-- upvalues: v1 (copy)
	return v1.module
end)
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
BeforeEachFunction(function()
	-- upvalues: Callback (copy)
	Callback()
end)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local FindLayoutShiftModule = require(Parent.Dev.LayoutCoreDev.findLayoutShift)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local ParityCostsModule = require(Parent.Dev.PageRuntimeDev.Generated.ParityCosts)
local AssertWithinCostModule = require(Parent.Dev.PageRuntimeDev.assertWithinCost)
local ShimmerTextViewModule = require(Parent.SduiSharedContent.Components.ShimmerText.View.React.ShimmerTextView)
local UserGameSettings = UserSettings():GetService("UserGameSettings")
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), UserGameSettings (copy)
	ReactTestingLibraryModule.cleanup()
	UserGameSettings.ReducedMotion = true
end)

local function render(p1, Enabled)
	-- upvalues: ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ShimmerTextViewModule (copy)
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { preferences = { reducedMotion = Enabled == true } }, {
		Subject = TypedReactModule.createElement(ShimmerTextViewModule, p1)
	})).getByTestId("shimmer")
end

DescribeFunction("ShimmerTextView", function()
	-- upvalues: ItFunction (copy), UserGameSettings (copy), render (copy), ExpectFunction (copy), ReactTestingLibraryModule (copy), v1 (copy)
	ItFunction("SHOULD draw white text under the gradient while shimmering, and keep drawing through heartbeats", function()
		-- upvalues: UserGameSettings (upval), render (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), v1 (upval)
		UserGameSettings.ReducedMotion = false
		local Loading = render({ text = "Loading", testId = "shimmer" })
		ExpectFunction(Loading.TextColor3).toBe(Color3.new(1, 1, 1))
		ReactTestingLibraryModule.act(function()
			-- upvalues: v1 (upval)
			v1.heartbeat:Fire(0.25)
		end)
		ExpectFunction(Loading.TextColor3).toBe(Color3.new(1, 1, 1))
		ExpectFunction(Loading.Text).toBe("Loading")
	end)
	ItFunction("SHOULD keep the text color under a reduced-motion preference and when isShimmerEnabled is false", function()
		-- upvalues: UserGameSettings (upval), render (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval)
		local _Color3 = Color3.new(0.2, 0.4, 0.6)
		UserGameSettings.ReducedMotion = true
		ExpectFunction(render({
			text = "Loading",
			testId = "shimmer",
			textStyle = { Transparency = 0, Color3 = _Color3 }
		}, true).TextColor3).toBe(_Color3)
		ReactTestingLibraryModule.cleanup()
		UserGameSettings.ReducedMotion = false
		ExpectFunction(render({
			text = "Loading",
			isShimmerEnabled = false,
			testId = "shimmer",
			textStyle = { Transparency = 0, Color3 = _Color3 }
		}).TextColor3).toBe(_Color3)
	end)
end)
DescribeFunction("ShimmerText first frame", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), FindLayoutShiftModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ShimmerTextViewModule (copy)
	ItFunction("SHOULD draw the text where it ends up at every width, shimmering or plain", function()
		-- upvalues: ExpectFunction (upval), FindLayoutShiftModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), ShimmerTextViewModule (upval)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		
		for _, IsShimmerEnabled in { true, false } do
			ExpectFunction(FindLayoutShiftModule(function(XOffset)
				-- upvalues: ScreenGui (copy), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), ShimmerTextViewModule (upval), IsShimmerEnabled (copy)
				local Frame = Instance.new("Frame")
				Frame.Size = UDim2.fromOffset(XOffset, 200)
				Frame.BackgroundTransparency = 1
				Frame.Parent = ScreenGui
				ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
					Subject = TypedReactModule.createElement(ShimmerTextViewModule, {
						text = "A line of loading text long enough to wrap in a narrow container",
						isShimmerEnabled = IsShimmerEnabled,
						automaticSize = Enum.AutomaticSize.Y,
						size = UDim2.fromScale(1, 0)
					})
				}), { container = Frame })
				
				return Frame
			end, {
				widths = { 500, 1200 },
				act = ReactTestingLibraryModule.act
			})).toEqual({})
			ReactTestingLibraryModule.cleanup()
		end
		ScreenGui:Destroy()
	end)
end)
DescribeFunction("ShimmerText cost", function()
	-- upvalues: ItFunction (copy), UserGameSettings (copy), Subscriptions (ref), render (copy), AssertWithinCostModule (copy), ParityCostsModule (copy), ExpectFunction (copy), ReactTestingLibraryModule (copy)
	ItFunction("SHOULD open one heartbeat connection per shimmering text, none otherwise, at or under lua-apps' one clock loop", function()
		-- upvalues: UserGameSettings (upval), Subscriptions (upval), render (upval), AssertWithinCostModule (upval), ParityCostsModule (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval)
		UserGameSettings.ReducedMotion = false
		Subscriptions = 0
		render({ text = "Loading", testId = "shimmer" })
		AssertWithinCostModule(ParityCostsModule["sdui-shared-content:modules/server-driven-ui/sdui-shared-content/src/Components/SduiShimmerText.lua"].mount, { subscriptions = Subscriptions })
		ExpectFunction(Subscriptions).toBe(1)
		ReactTestingLibraryModule.cleanup()
		Subscriptions = 0
		render({
			text = "Loading",
			isShimmerEnabled = false,
			testId = "shimmer"
		})
		render({ text = "Loading", testId = "shimmer2" }, true)
		ExpectFunction(Subscriptions).toBe(0)
	end)
end)