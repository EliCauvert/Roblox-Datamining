local Parent = script:FindFirstAncestor("LayoutCoreDev").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local CreateClickWhenLaidOutModule = require(script.Parent.Parent.Parent.createClickWhenLaidOut)
local RunService = game:GetService("RunService")
local t = {}
AfterEachFunction(function()
	-- upvalues: t (ref)
	for _, value in t do
		value()
	end
	t = {}
end)
ItFunction("waits for the layout, then presses the control once", function()
	-- upvalues: RunService (copy), t (ref), CreateClickWhenLaidOutModule (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromScale(1, 1)
	Frame.Parent = ScreenGui
	local Button = Instance.new("TextButton")
	Button.Size = UDim2.fromOffset(0, 0)
	Button.Parent = Frame
	local Count = 0
	Button.Activated:Connect(function()
		-- upvalues: Count (ref)
		Count += 1
	end)
	local Count1 = 0
	local HeartbeatConnection = RunService.Heartbeat:Connect(function()
		-- upvalues: Count1 (ref), Button (copy)
		Count1 += 1
		
		if Count1 == 2 then
			Button.Size = UDim2.fromOffset(120, 40)
			Button.Position = UDim2.fromOffset(20, 200)
		end
	end)
	t = {
		function()
			-- upvalues: HeartbeatConnection (copy)
			HeartbeatConnection:Disconnect()
		end,
		function()
			-- upvalues: ScreenGui (copy)
			ScreenGui:Destroy()
		end
	}
	CreateClickWhenLaidOutModule(ReactTestingLibraryModule.fireEvent)(Button)
	ExpectFunction(Button.AbsoluteSize).toEqual(Vector2.new(120, 40))
	ExpectFunction(Count).toBe(1)
end)