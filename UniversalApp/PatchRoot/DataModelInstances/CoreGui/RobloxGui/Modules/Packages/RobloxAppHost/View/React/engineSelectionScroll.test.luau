local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local List = {}
AfterEachFunction(function()
	-- upvalues: GuiService (copy), List (copy)
	GuiService.SelectedCoreObject = nil
	
	for _, value in List do
		value:Destroy()
	end
	table.clear(List)
end)

local function build(p1)
	-- upvalues: CoreGui (copy), List (copy), WaitUntilModule (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = CoreGui
	table.insert(List, ScreenGui)
	local ScrollFrame = Instance.new("ScrollingFrame")
	ScrollFrame.Position = UDim2.fromOffset(50, 0)
	ScrollFrame.Size = UDim2.fromOffset(p1.window, 50)
	ScrollFrame.CanvasSize = UDim2.fromOffset(1000, 50)
	ScrollFrame.ScrollingDirection = Enum.ScrollingDirection.X
	ScrollFrame.ScrollBarThickness = 0
	ScrollFrame.Selectable = false
	ScrollFrame.ScrollingEnabled = p1.scrollingEnabled ~= false
	ScrollFrame.Parent = ScreenGui
	local Button = Instance.new("TextButton")
	Button.Position = UDim2.fromOffset(p1.buttonLeft, 0)
	Button.Size = UDim2.fromOffset(p1.buttonWidth, 50)
	Button.Parent = ScrollFrame
	
	if not p1.unlaid then
		WaitUntilModule(function(): boolean
			-- upvalues: Button (copy), p1 (copy)
			return Button.AbsoluteSize.X == p1.buttonWidth
		end, "the button laid out")
	end
	return ScrollFrame, Button
end

local function _(p1)
	-- upvalues: build (copy), ExpectFunction (copy), GuiService (copy)
	local BuildResult, BuildResult2 = build(p1)
	ExpectFunction(BuildResult.CanvasPosition.X).toBe(0)
	GuiService.SelectedCoreObject = BuildResult2
	
	return BuildResult.CanvasPosition.X, BuildResult
end

ItFunction("right-aligns an object past the window's right edge, at the assignment", function()
	-- upvalues: ExpectFunction (copy), build (copy), GuiService (copy)
	local BuildResult, BuildResult2 = build({ window = 100, buttonLeft = 150, buttonWidth = 60 })
	ExpectFunction(BuildResult.CanvasPosition.X).toBe(0)
	GuiService.SelectedCoreObject = BuildResult2
	ExpectFunction(BuildResult.CanvasPosition.X).toBe(110)
	local BuildResult1, BuildResult2_1 = build({ window = 100, buttonLeft = 70, buttonWidth = 60 })
	ExpectFunction(BuildResult1.CanvasPosition.X).toBe(0)
	GuiService.SelectedCoreObject = BuildResult2_1
	ExpectFunction(BuildResult1.CanvasPosition.X).toBe(30)
end)
ItFunction("moves the canvas by an object's width when the object is wider than a zero-wide or narrower window", function()
	-- upvalues: ExpectFunction (copy), build (copy), GuiService (copy)
	local BuildResult, BuildResult2 = build({ window = 0, buttonLeft = 0, buttonWidth = 172 })
	ExpectFunction(BuildResult.CanvasPosition.X).toBe(0)
	GuiService.SelectedCoreObject = BuildResult2
	ExpectFunction(BuildResult.CanvasPosition.X).toBe(172)
	local BuildResult1, BuildResult2_1 = build({ window = 64, buttonLeft = 188, buttonWidth = 172 })
	ExpectFunction(BuildResult1.CanvasPosition.X).toBe(0)
	GuiService.SelectedCoreObject = BuildResult2_1
	ExpectFunction(BuildResult1.CanvasPosition.X).toBe(172)
end)
ItFunction("leaves an object whose left edge is inside the window alone, even when it is wider than the window", function()
	-- upvalues: ExpectFunction (copy), build (copy), GuiService (copy)
	local BuildResult, BuildResult2 = build({ window = 100, buttonLeft = 0, buttonWidth = 172 })
	ExpectFunction(BuildResult.CanvasPosition.X).toBe(0)
	GuiService.SelectedCoreObject = BuildResult2
	ExpectFunction(BuildResult.CanvasPosition.X).toBe(0)
	local BuildResult1, BuildResult2_1 = build({ window = 100, buttonLeft = 50, buttonWidth = 172 })
	ExpectFunction(BuildResult1.CanvasPosition.X).toBe(0)
	GuiService.SelectedCoreObject = BuildResult2_1
	ExpectFunction(BuildResult1.CanvasPosition.X).toBe(0)
end)
ItFunction("does not scroll a disabled scroller or one the engine has not laid out yet", function()
	-- upvalues: ExpectFunction (copy), build (copy), GuiService (copy), WaitUntilModule (copy)
	local BuildResult, BuildResult2 = build({
		window = 100,
		buttonLeft = 150,
		buttonWidth = 60,
		scrollingEnabled = false
	})
	ExpectFunction(BuildResult.CanvasPosition.X).toBe(0)
	GuiService.SelectedCoreObject = BuildResult2
	ExpectFunction(BuildResult.CanvasPosition.X).toBe(0)
	local BuildResult1, BuildResult2_1 = build({
		window = 0,
		buttonLeft = 0,
		buttonWidth = 172,
		scrollingEnabled = false
	})
	ExpectFunction(BuildResult1.CanvasPosition.X).toBe(0)
	GuiService.SelectedCoreObject = BuildResult2_1
	ExpectFunction(BuildResult1.CanvasPosition.X).toBe(0)
	local BuildResult3, BuildResult2_2 = build({
		window = 0,
		buttonLeft = 0,
		buttonWidth = 172,
		unlaid = true
	})
	ExpectFunction(BuildResult3.CanvasPosition.X).toBe(0)
	GuiService.SelectedCoreObject = BuildResult2_2
	ExpectFunction(BuildResult3.CanvasPosition.X).toBe(0)
	WaitUntilModule(function(): boolean
		-- upvalues: BuildResult3 (copy)
		return BuildResult3.AbsoluteCanvasSize.X == 1000
	end, "the canvas laid out")
	ExpectFunction(BuildResult3.CanvasPosition.X).toBe(0)
end)
ItFunction("does not scroll again when the window widens or the selected object moves later", function()
	-- upvalues: build (copy), ExpectFunction (copy), GuiService (copy), WaitUntilModule (copy)
	local BuildResult, BuildResult2 = build({ window = 0, buttonLeft = 0, buttonWidth = 172 })
	ExpectFunction(BuildResult.CanvasPosition.X).toBe(0)
	GuiService.SelectedCoreObject = BuildResult2
	ExpectFunction(BuildResult.CanvasPosition.X).toBe(172)
	BuildResult.Size = UDim2.fromOffset(600, 50)
	WaitUntilModule(function(): boolean
		-- upvalues: BuildResult (copy)
		return BuildResult.AbsoluteWindowSize.X == 600
	end, "the window widened")
	ExpectFunction(BuildResult.CanvasPosition.X).toBe(172)
	local BuildResult1, BuildResult2_1 = build({ window = 100, buttonLeft = 0, buttonWidth = 60 })
	GuiService.SelectedCoreObject = BuildResult2_1
	BuildResult2_1.Position = UDim2.fromOffset(300, 0)
	WaitUntilModule(function(): boolean
		-- upvalues: BuildResult2_1 (copy), BuildResult1 (copy)
		return BuildResult2_1.AbsolutePosition.X == BuildResult1.AbsolutePosition.X + 300
	end, "the button moved")
	ExpectFunction(BuildResult1.CanvasPosition.X).toBe(0)
end)