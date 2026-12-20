local Parent = script:FindFirstAncestor("FoundationChrome").Parent
local AwaitFontsPreloadedModule = require(Parent.Dev.LayoutCoreDev.awaitFontsPreloaded)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local RunLayoutFramesFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).runLayoutFrames
local SetTestPreferredTextSizeModule = require(Parent.Dev.AdaptivityDev.setTestPreferredTextSize)
local TokensAtModule = require(Parent.DesignTokens.tokensAt)
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local HeaderTitleWidthModule = require(Parent.FoundationChrome.headerTitleWidth)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local TestIds = { "HeadingSmall", "HeadingLarge" }
local Callback1 = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local Object = nil
local Callback = nil
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), Callback (ref), Object (ref)
	ReactTestingLibraryModule.cleanup()
	
	if Callback then
		Callback()
		Callback = nil
	end
	if Object then
		Object:Destroy()
		Object = nil
	end
end)
DescribeFunction("headerTitleWidth", function()
	-- upvalues: ItFunction (copy), SetTestPreferredTextSizeModule (copy), Callback (ref), Callback1 (copy), AwaitFontsPreloadedModule (copy), TokensAtModule (copy), Object (ref), TypedFoundationHooksReactModule (copy), RunLayoutFramesFunction (copy), TypedReactModule (copy), TestIds (copy), FoundationModule (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy), HeaderTitleWidthModule (copy)
	for _, PreferredTextSize in {
		Enum.PreferredTextSize.Medium,
		Enum.PreferredTextSize.Larger,
		Enum.PreferredTextSize.Largest
	} do
		ItFunction(`SHOULD be the drawn title width at preferred text size {PreferredTextSize.Name}`, function()
			-- upvalues: SetTestPreferredTextSizeModule (upval), PreferredTextSize (copy), Callback (upval), Callback1 (upval), AwaitFontsPreloadedModule (upval), TokensAtModule (upval), Object (upval), TypedFoundationHooksReactModule (upval), RunLayoutFramesFunction (upval), TypedReactModule (upval), TestIds (upval), FoundationModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), HeaderTitleWidthModule (upval)
			Callback = SetTestPreferredTextSizeModule(PreferredTextSize)
			local CallbackResult, CallbackResult2 = Callback1()
			AwaitFontsPreloadedModule(CallbackResult2, CallbackResult)
			local Typography = TokensAtModule({ name = "Default", colorMode = "Dark" }, "Desktop", 1).Typography
			local config = {
				HeadingSmall = Typography.HeadingSmall,
				HeadingLarge = Typography.HeadingLarge
			}
			local ScreenGui = Instance.new("ScreenGui")
			ScreenGui.Parent = game:GetService("CoreGui")
			Object = ScreenGui
			local Frame = Instance.new("Frame")
			Frame.BackgroundTransparency = 1
			Frame.Size = UDim2.fromOffset(900, 400)
			Frame.Parent = ScreenGui
			local UseTextSizeOffsetResult = 0
			
			local function Probe()
				-- upvalues: TypedFoundationHooksReactModule (upval), UseTextSizeOffsetResult (ref)
				UseTextSizeOffsetResult = TypedFoundationHooksReactModule.useTextSizeOffset()
				
				return nil
			end
			
			local RunLayoutFramesResult = RunLayoutFramesFunction(Frame, {
				step = function()
					-- upvalues: TypedReactModule (upval), Probe (copy), TestIds (upval), FoundationModule (upval), config (copy), ReactTestingLibraryModule (upval), PreferredTextSize (upval), Frame (copy)
					local config1 = { Probe = TypedReactModule.createElement(Probe) }
					
					for i, testId in TestIds do
						config1[testId] = TypedReactModule.createElement(FoundationModule.Text, {
							Text = "Notifications and games",
							tag = "auto-x",
							fontStyle = config[testId],
							Position = UDim2.fromOffset(0, i * 100),
							testId = testId
						})
					end
					ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { preferences = { preferredTextSize = PreferredTextSize } }, config1), { container = Frame })
				end
			})
			ExpectFunction(RunLayoutFramesResult.isSettledInFrames).toBe(true)
			
			for _, testId in TestIds do
				local ByKeyEntry = RunLayoutFramesResult.settled.byKey[`{testId}[1]`]
				ExpectFunction(ByKeyEntry).never.toBeNil()
				ExpectFunction(HeaderTitleWidthModule("Notifications and games", config[testId])).toBe(ByKeyEntry.rect.width)
				
				if UseTextSizeOffsetResult > 0 then
					ExpectFunction(ByKeyEntry.rect.width < HeaderTitleWidthModule("Notifications and games", {
						Font = config[testId].Font,
						FontSize = config[testId].FontSize + UseTextSizeOffsetResult
					})).toBe(true)
				end
			end
		end)
	end
end)