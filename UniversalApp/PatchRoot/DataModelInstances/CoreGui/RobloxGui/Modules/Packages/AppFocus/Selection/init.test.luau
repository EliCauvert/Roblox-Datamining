local JestGlobalsModule = require(script:FindFirstAncestor("AppFocus").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ParentModule = require(script.Parent)

local function _(Parent, Selectable)
	local Frame = Instance.new("Frame")
	Frame.Selectable = Selectable
	Frame.Parent = Parent
	
	return Frame
end

DescribeFunction("selection helpers", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), ParentModule (copy)
	ItFunction("isInside is nil-safe and counts the container itself", function()
		-- upvalues: ExpectFunction (upval), ParentModule (upval)
		local Frame = Instance.new("Frame")
		Frame.Selectable = false
		Frame.Parent = nil
		local Frame1 = Instance.new("Frame")
		Frame1.Selectable = false
		Frame1.Parent = Frame
		ExpectFunction(ParentModule.isInside(Frame, Frame)).toBe(true)
		ExpectFunction(ParentModule.isInside(Frame1, Frame)).toBe(true)
		ExpectFunction(ParentModule.isInside(Frame, Frame1)).toBe(false)
		ExpectFunction(ParentModule.isInside(nil, Frame)).toBe(false)
		ExpectFunction(ParentModule.isInside(Frame1, nil)).toBe(false)
	end)
	ItFunction("firstSelectable picks the object, else the first Selectable descendant outside the excluded one", function()
		-- upvalues: ExpectFunction (upval), ParentModule (upval)
		local Frame = Instance.new("Frame")
		Frame.Selectable = false
		Frame.Parent = nil
		local Frame1 = Instance.new("Frame")
		Frame1.Selectable = true
		Frame1.Parent = Frame
		local Frame2 = Instance.new("Frame")
		Frame2.Selectable = true
		Frame2.Parent = Frame
		ExpectFunction(ParentModule.firstSelectable(Frame)).toBe(Frame1)
		ExpectFunction(ParentModule.firstSelectable(Frame, Frame1)).toBe(Frame2)
		ExpectFunction(ParentModule.firstSelectable(Frame1, Frame1)).toBeNil()
		ExpectFunction(ParentModule.firstSelectable(Frame1)).toBe(Frame1)
	end)
	ItFunction("firstSelectable with shownOnly skips a hidden control and a control under a hidden ancestor", function()
		-- upvalues: ExpectFunction (upval), ParentModule (upval)
		local Frame = Instance.new("Frame")
		Frame.Selectable = false
		Frame.Parent = nil
		local Frame1 = Instance.new("Frame")
		Frame1.Selectable = true
		Frame1.Parent = Frame
		Frame1.Visible = false
		local Frame2 = Instance.new("Frame")
		Frame2.Selectable = false
		Frame2.Parent = Frame
		Frame2.Visible = false
		local Frame3 = Instance.new("Frame")
		Frame3.Selectable = true
		Frame3.Parent = Frame2
		local Frame4 = Instance.new("Frame")
		Frame4.Selectable = true
		Frame4.Parent = Frame
		ExpectFunction(ParentModule.firstSelectable(Frame)).toBe(Frame1)
		ExpectFunction(ParentModule.firstSelectable(Frame, nil, true)).toBe(Frame4)
		ExpectFunction(ParentModule.firstSelectable(Frame1, nil, true)).toBeNil()
	end)
	ItFunction("firstSelectable picks the visually first child: LayoutOrder under a layout that sorts by it", function()
		-- upvalues: ExpectFunction (upval), ParentModule (upval)
		local Frame = Instance.new("Frame")
		Frame.Selectable = false
		Frame.Parent = nil
		local ListLayout = Instance.new("UIListLayout")
		ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		ListLayout.Parent = Frame
		local Frame1 = Instance.new("Frame")
		Frame1.Selectable = true
		Frame1.Parent = Frame
		local Frame2 = Instance.new("Frame")
		Frame2.Selectable = true
		Frame2.Parent = Frame
		Frame1.LayoutOrder = 2
		Frame2.LayoutOrder = 1
		ExpectFunction(ParentModule.firstSelectable(Frame)).toBe(Frame2)
		local Folder = Instance.new("Folder")
		local Frame3 = Instance.new("Frame")
		Frame3.Selectable = false
		Frame3.Parent = nil
		Folder.Parent = Frame3
		local Frame4 = Instance.new("Frame")
		Frame4.Selectable = true
		Frame4.Parent = Folder
		ExpectFunction(ParentModule.firstSelectable(Folder.Parent)).toBe(Frame4)
	end)
end)