local JestGlobalsModule = require(script:FindFirstAncestor("AppShell").Parent.Dev.JestGlobals)
local GetRowEscapeModule = require(script.Parent.getRowEscape)
local BeforeAllFunction = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game:GetService("CoreGui")
local Frame = Instance.new("Frame")
Frame.Position = UDim2.fromOffset(100, 0)
Frame.Size = UDim2.fromOffset(50, 50)
Frame.Parent = ScreenGui

local function _(XOffset, p1, p2)
	-- upvalues: ScreenGui (copy)
	local Frame = Instance.new("Frame")
	Frame.Position = UDim2.fromOffset(XOffset, p1 or 0)
	Frame.Size = UDim2.fromOffset(50, 50)
	Frame.Selectable = not p2 or p2.isSelectable == nil or p2.isSelectable
	Frame.Visible = not p2 or p2.isVisible == nil or p2.isVisible
	Frame.Parent = ScreenGui
	
	return Frame
end

DescribeFunction("getRowEscape", function()
	-- upvalues: BeforeAllFunction (copy), ItFunction (copy), ExpectFunction (copy), GetRowEscapeModule (copy), Frame (copy), ScreenGui (copy)
	BeforeAllFunction(function()
		task.wait()
	end)
	ItFunction("right escapes only when nothing selectable and visible sits further right on the row", function()
		-- upvalues: ExpectFunction (upval), GetRowEscapeModule (upval), Frame (upval), ScreenGui (upval)
		ExpectFunction(GetRowEscapeModule(Frame, {}, "right")).toBe(true)
		local Frame1 = Instance.new("Frame")
		Frame1.Position = UDim2.fromOffset(10, 0)
		Frame1.Size = UDim2.fromOffset(50, 50)
		Frame1.Selectable = true
		Frame1.Visible = true
		Frame1.Parent = ScreenGui
		ExpectFunction(GetRowEscapeModule(Frame, { Frame1 }, "right")).toBe(true)
		local Frame2 = Instance.new("Frame")
		Frame2.Position = UDim2.fromOffset(300, 0)
		Frame2.Size = UDim2.fromOffset(50, 50)
		Frame2.Selectable = true
		Frame2.Visible = true
		Frame2.Parent = ScreenGui
		ExpectFunction(GetRowEscapeModule(Frame, { Frame2 }, "right")).toBe(false)
		local Frame3 = Instance.new("Frame")
		Frame3.Position = UDim2.fromOffset(10, 0)
		Frame3.Size = UDim2.fromOffset(50, 50)
		Frame3.Selectable = true
		Frame3.Visible = true
		Frame3.Parent = ScreenGui
		local Frame4 = Instance.new("Frame")
		Frame4.Position = UDim2.fromOffset(300, 0)
		Frame4.Size = UDim2.fromOffset(50, 50)
		Frame4.Selectable = true
		Frame4.Visible = true
		Frame4.Parent = ScreenGui
		ExpectFunction(GetRowEscapeModule(Frame, { Frame3, Frame4 }, "right")).toBe(false)
	end)
	ItFunction("ignores the focused object itself, other rows, hidden and unselectable neighbors", function()
		-- upvalues: ExpectFunction (upval), GetRowEscapeModule (upval), Frame (upval), ScreenGui (upval)
		ExpectFunction(GetRowEscapeModule(Frame, { Frame }, "right")).toBe(true)
		local Frame1 = Instance.new("Frame")
		Frame1.Position = UDim2.fromOffset(300, 50)
		Frame1.Size = UDim2.fromOffset(50, 50)
		Frame1.Selectable = true
		Frame1.Visible = true
		Frame1.Parent = ScreenGui
		ExpectFunction(GetRowEscapeModule(Frame, { Frame1 }, "right")).toBe(true)
		local Frame2 = Instance.new("Frame")
		Frame2.Position = UDim2.fromOffset(300, -50)
		Frame2.Size = UDim2.fromOffset(50, 50)
		Frame2.Selectable = true
		Frame2.Visible = true
		Frame2.Parent = ScreenGui
		ExpectFunction(GetRowEscapeModule(Frame, { Frame2 }, "right")).toBe(true)
		local config = { isVisible = false }
		local Frame3 = Instance.new("Frame")
		Frame3.Position = UDim2.fromOffset(300, 0)
		Frame3.Size = UDim2.fromOffset(50, 50)
		Frame3.Selectable = not config or config.isSelectable == nil or config.isSelectable
		Frame3.Visible = not config or config.isVisible == nil or config.isVisible
		Frame3.Parent = ScreenGui
		ExpectFunction(GetRowEscapeModule(Frame, { Frame3 }, "right")).toBe(true)
		local config1 = { isSelectable = false }
		local Frame4 = Instance.new("Frame")
		Frame4.Position = UDim2.fromOffset(300, 0)
		Frame4.Size = UDim2.fromOffset(50, 50)
		Frame4.Selectable = not config1 or config1.isSelectable == nil or config1.isSelectable
		Frame4.Visible = not config1 or config1.isVisible == nil or config1.isVisible
		Frame4.Parent = ScreenGui
		ExpectFunction(GetRowEscapeModule(Frame, { Frame4 }, "right")).toBe(true)
		local Frame5 = Instance.new("Frame")
		Frame5.Position = UDim2.fromOffset(300, 49)
		Frame5.Size = UDim2.fromOffset(50, 50)
		Frame5.Selectable = true
		Frame5.Visible = true
		Frame5.Parent = ScreenGui
		ExpectFunction(GetRowEscapeModule(Frame, { Frame5 }, "right")).toBe(false)
	end)
	ItFunction("tolerates 2 px of edge rounding", function()
		-- upvalues: ExpectFunction (upval), GetRowEscapeModule (upval), Frame (upval), ScreenGui (upval)
		local Frame1 = Instance.new("Frame")
		Frame1.Position = UDim2.fromOffset(102, 0)
		Frame1.Size = UDim2.fromOffset(50, 50)
		Frame1.Selectable = true
		Frame1.Visible = true
		Frame1.Parent = ScreenGui
		ExpectFunction(GetRowEscapeModule(Frame, { Frame1 }, "right")).toBe(true)
		local Frame2 = Instance.new("Frame")
		Frame2.Position = UDim2.fromOffset(103, 0)
		Frame2.Size = UDim2.fromOffset(50, 50)
		Frame2.Selectable = true
		Frame2.Visible = true
		Frame2.Parent = ScreenGui
		ExpectFunction(GetRowEscapeModule(Frame, { Frame2 }, "right")).toBe(false)
		local Frame3 = Instance.new("Frame")
		Frame3.Position = UDim2.fromOffset(98, 0)
		Frame3.Size = UDim2.fromOffset(50, 50)
		Frame3.Selectable = true
		Frame3.Visible = true
		Frame3.Parent = ScreenGui
		ExpectFunction(GetRowEscapeModule(Frame, { Frame3 }, "left")).toBe(true)
		local Frame4 = Instance.new("Frame")
		Frame4.Position = UDim2.fromOffset(97, 0)
		Frame4.Size = UDim2.fromOffset(50, 50)
		Frame4.Selectable = true
		Frame4.Visible = true
		Frame4.Parent = ScreenGui
		ExpectFunction(GetRowEscapeModule(Frame, { Frame4 }, "left")).toBe(false)
	end)
	ItFunction("left mirrors it: only a neighbor further left blocks", function()
		-- upvalues: ExpectFunction (upval), GetRowEscapeModule (upval), Frame (upval), ScreenGui (upval)
		local Frame1 = Instance.new("Frame")
		Frame1.Position = UDim2.fromOffset(300, 0)
		Frame1.Size = UDim2.fromOffset(50, 50)
		Frame1.Selectable = true
		Frame1.Visible = true
		Frame1.Parent = ScreenGui
		ExpectFunction(GetRowEscapeModule(Frame, { Frame1 }, "left")).toBe(true)
		local Frame2 = Instance.new("Frame")
		Frame2.Position = UDim2.fromOffset(10, 0)
		Frame2.Size = UDim2.fromOffset(50, 50)
		Frame2.Selectable = true
		Frame2.Visible = true
		Frame2.Parent = ScreenGui
		ExpectFunction(GetRowEscapeModule(Frame, { Frame2 }, "left")).toBe(false)
	end)
end)