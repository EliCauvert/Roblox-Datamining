local JestGlobalsModule = require(script:FindFirstAncestor("AppShell").Parent.Dev.JestGlobals)
local FindContentFrameModule = require(script.Parent.findContentFrame)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it

local function _(Parent)
	local Frame = Instance.new("Frame")
	Frame.Parent = Parent
	
	return Frame
end

ItFunction("finds the content page frame holding the object, and none for a support page's object", function()
	-- upvalues: ExpectFunction (copy), FindContentFrameModule (copy)
	local Frame = Instance.new("Frame")
	Frame.Parent = nil
	local Frame1 = Instance.new("Frame")
	Frame1.Parent = Frame
	local Frame2 = Instance.new("Frame")
	Frame2.Parent = Frame
	local Frame3 = Instance.new("Frame")
	Frame3.Parent = Frame1
	local Frame4 = Instance.new("Frame")
	Frame4.Parent = Frame3
	local Frame5 = Instance.new("Frame")
	Frame5.Parent = Frame2
	local config = { [Frame1] = true }
	ExpectFunction(FindContentFrameModule(Frame4, config)).toBe(Frame1)
	ExpectFunction(FindContentFrameModule(Frame5, config)).toBe(nil)
	Frame:Destroy()
end)