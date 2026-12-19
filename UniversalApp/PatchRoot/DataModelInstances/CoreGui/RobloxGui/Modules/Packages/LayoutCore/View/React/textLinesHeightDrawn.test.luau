local Parent = script:FindFirstAncestor("LayoutCore").Parent
local HeightFunction = require(Parent.LayoutCore.textLinesHeight).height
local RunLayoutFramesFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).runLayoutFrames
local SetTestPreferredTextSizeModule = require(Parent.Dev.AdaptivityDev.setTestPreferredTextSize)
local FoundationModule = require(Parent.Foundation)
local TokensAtModule = require(Parent.DesignTokens.tokensAt)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local list = {
	"BodySmall",
	"BodyMedium",
	"TitleSmall",
	"HeadingSmall",
	"HeadingLarge"
}
local list1 = { "Line one", "Line one\nLine two" }
local Object = nil
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), Object (ref)
	ReactTestingLibraryModule.cleanup()
	
	if Object then
		Object:Destroy()
		Object = nil
	end
end)
DescribeFunction("LayoutCore.textLinesHeight", function()
	-- upvalues: ItFunction (copy), SetTestPreferredTextSizeModule (copy), TokensAtModule (copy), TypedFoundationHooksReactModule (copy), Object (ref), list (copy), list1 (copy), RunLayoutFramesFunction (copy), TypedReactModule (copy), FoundationModule (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy), HeightFunction (copy)
	for _, PreferredTextSize in {
		Enum.PreferredTextSize.Medium,
		Enum.PreferredTextSize.Larger,
		Enum.PreferredTextSize.Largest
	} do
		ItFunction(`SHOULD be the drawn Foundation Text height at preferred text size {PreferredTextSize.Name}`, function()
			-- upvalues: SetTestPreferredTextSizeModule (upval), PreferredTextSize (copy), TokensAtModule (upval), TypedFoundationHooksReactModule (upval), Object (upval), list (upval), list1 (upval), RunLayoutFramesFunction (upval), TypedReactModule (upval), FoundationModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), HeightFunction (upval)
			local SetTestPreferredTextSizeModuleResult: () -> () = SetTestPreferredTextSizeModule(PreferredTextSize)
			local Typography = TokensAtModule({ name = "Default", colorMode = "Dark" }, "Desktop", 1).Typography
			local config = {
				BodySmall = Typography.BodySmall,
				BodyMedium = Typography.BodyMedium,
				TitleSmall = Typography.TitleSmall,
				HeadingSmall = Typography.HeadingSmall,
				HeadingLarge = Typography.HeadingLarge
			}
			local UseTextSizeOffsetResult = 0
			
			local function Probe()
				-- upvalues: TypedFoundationHooksReactModule (upval), UseTextSizeOffsetResult (ref)
				UseTextSizeOffsetResult = TypedFoundationHooksReactModule.useTextSizeOffset()
				
				return nil
			end
			
			local ScreenGui = Instance.new("ScreenGui")
			ScreenGui.Parent = game:GetService("CoreGui")
			Object = ScreenGui
			local Frame = Instance.new("Frame")
			Frame.BackgroundTransparency = 1
			Frame.Size = UDim2.fromOffset(600, (#list * #list1 + 1) * 200)
			Frame.Parent = ScreenGui
			local RunLayoutFramesResult = RunLayoutFramesFunction(Frame, {
				step = function()
					-- upvalues: TypedReactModule (upval), Probe (copy), list (upval), list1 (upval), FoundationModule (upval), config (copy), ReactTestingLibraryModule (upval), PreferredTextSize (upval), Frame (copy)
					local config1 = { Probe = TypedReactModule.createElement(Probe) }
					local Count = 0
					
					for _, value in list do
						for i, Text in list1 do
							Count += 1
							config1[`{value}{i}`] = TypedReactModule.createElement(FoundationModule.Text, {
								tag = "auto-y text-wrap text-align-x-left",
								Text = Text,
								fontStyle = config[value],
								Size = UDim2.fromOffset(300, 0),
								Position = UDim2.fromOffset(0, Count * 200),
								testId = `{value}{i}`
							})
						end
					end
					ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { preferences = { preferredTextSize = PreferredTextSize } }, config1), { container = Frame })
				end
			})
			ExpectFunction(RunLayoutFramesResult.isSettledInFrames).toBe(true)
			
			if PreferredTextSize == Enum.PreferredTextSize.Medium then
				ExpectFunction(UseTextSizeOffsetResult).toBe(0)
			else
				ExpectFunction(UseTextSizeOffsetResult > 0).toBe(true)
			end
			for _, value in list do
				for i in list1 do
					local ByKeyEntry = RunLayoutFramesResult.settled.byKey[`{value}{i}[1]`]
					ExpectFunction(ByKeyEntry).never.toBeNil()
					local HeightResult = HeightFunction(config[value], i, UseTextSizeOffsetResult)
					ExpectFunction(ByKeyEntry.rect.height - 0.001 <= HeightResult).toBe(true)
					ExpectFunction(HeightResult - ByKeyEntry.rect.height < 1).toBe(true)
				end
			end
			SetTestPreferredTextSizeModuleResult()
		end)
	end
end)