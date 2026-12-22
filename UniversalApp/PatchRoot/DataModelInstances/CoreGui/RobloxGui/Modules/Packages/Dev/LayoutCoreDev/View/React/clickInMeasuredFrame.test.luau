local Parent = script:FindFirstAncestor("LayoutCoreDev").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local ClickInMeasuredFrameModule = require(script.Parent.Parent.Parent.clickInMeasuredFrame)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (ref)
	for _, value in List do
		value()
	end
	List = {}
end)
ItFunction("presses the target at once, inside an act callback", function()
	-- upvalues: List (ref), ClickInMeasuredFrameModule (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local Button = Instance.new("TextButton")
	Button.Size = UDim2.fromOffset(120, 40)
	Button.Position = UDim2.fromOffset(20, 200)
	Button.Parent = ScreenGui
	local Count = 0
	Button.Activated:Connect(function()
		-- upvalues: Count (ref)
		Count += 1
	end)
	local ClickInMeasuredFrameModuleResult = ClickInMeasuredFrameModule(ReactTestingLibraryModule.fireEvent)
	ReactTestingLibraryModule.act(function()
		-- upvalues: ClickInMeasuredFrameModuleResult (copy), Button (copy)
		ClickInMeasuredFrameModuleResult(Button)
	end)
	ExpectFunction(Count).toBe(1)
end)