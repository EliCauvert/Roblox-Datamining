local Parent = script:FindFirstAncestor("AppFocus").Parent
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateControlFocusModule = require(script.Parent.createControlFocus)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it

local function fakeManager(Frame)
	local List = {}
	
	return {
		getSelection = function(_)
			-- upvalues: Frame (copy)
			return Frame
		end,
		engageControl = function(Rest)
			-- upvalues: List (copy)
			local config = { ended = false, rest = Rest }
			table.insert(List, config)
			
			return function()
				-- upvalues: config (copy)
				config.ended = true
			end
		end,
		openScope = function()
			return { close = function() end }
		end,
		requestFocus = function()
			return function() end
		end
	}, List
end

local function _()
	-- upvalues: CreateFakeInputStoreModule (copy)
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setLastInputMode("Focus")
	FakeInputStoreModule.setLastInputMethod("Keyboard")
	
	return FakeInputStoreModule
end

DescribeFunction("a slider's capture", function()
	-- upvalues: ItFunction (copy), fakeManager (copy), CreateControlFocusModule (copy), CreateFakeInputStoreModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD engage at the selected target inside the control, and end with the capture", function()
		-- upvalues: fakeManager (upval), CreateControlFocusModule (upval), CreateFakeInputStoreModule (upval), ExpectFunction (upval)
		local Frame = Instance.new("Frame")
		local Frame1 = Instance.new("Frame")
		Frame1.Parent = Frame
		local FakeManagerResult, FakeManagerResult2 = fakeManager(Frame1)
		local FakeInputStoreModule = CreateFakeInputStoreModule()
		FakeInputStoreModule.setLastInputMode("Focus")
		FakeInputStoreModule.setLastInputMethod("Keyboard")
		local ControlFocusModule = CreateControlFocusModule(FakeManagerResult, FakeInputStoreModule)
		ControlFocusModule.onControlRef(Frame)
		ControlFocusModule.onCaptureStarted()
		ControlFocusModule.onCaptureEnded()
		ExpectFunction(#FakeManagerResult2).toBe(1)
		ExpectFunction(FakeManagerResult2[1].rest).toBe(Frame1)
		ExpectFunction(FakeManagerResult2[1].ended).toBe(true)
		ControlFocusModule.destroy()
		Frame:Destroy()
	end)
	ItFunction("SHOULD engage nothing when the selection is outside the control (a pointer drag)", function()
		-- upvalues: fakeManager (upval), CreateControlFocusModule (upval), CreateFakeInputStoreModule (upval), ExpectFunction (upval)
		local Frame = Instance.new("Frame")
		local Frame1 = Instance.new("Frame")
		local FakeManagerResult, FakeManagerResult2 = fakeManager(Frame1)
		local FakeInputStoreModule = CreateFakeInputStoreModule()
		FakeInputStoreModule.setLastInputMode("Focus")
		FakeInputStoreModule.setLastInputMethod("Keyboard")
		local ControlFocusModule = CreateControlFocusModule(FakeManagerResult, FakeInputStoreModule)
		ControlFocusModule.onControlRef(Frame)
		ControlFocusModule.onCaptureStarted()
		ExpectFunction(#FakeManagerResult2).toBe(0)
		ControlFocusModule.destroy()
		Frame:Destroy()
		Frame1:Destroy()
	end)
	ItFunction("SHOULD engage nothing in a pointer drag whose selection stayed inside the slider", function()
		-- upvalues: fakeManager (upval), CreateFakeInputStoreModule (upval), CreateControlFocusModule (upval), ExpectFunction (upval)
		local Frame = Instance.new("Frame")
		local Frame1 = Instance.new("Frame")
		Frame1.Parent = Frame
		local FakeManagerResult, FakeManagerResult2 = fakeManager(Frame1)
		local FakeInputStoreModule = CreateFakeInputStoreModule()
		FakeInputStoreModule.setLastInputMode("Focus")
		FakeInputStoreModule.setLastInputMethod("Keyboard")
		FakeInputStoreModule.setLastInputMethod("Mouse")
		local ControlFocusModule = CreateControlFocusModule(FakeManagerResult, FakeInputStoreModule)
		ControlFocusModule.onControlRef(Frame)
		ControlFocusModule.onCaptureStarted()
		ExpectFunction(#FakeManagerResult2).toBe(0)
		ControlFocusModule.destroy()
		Frame:Destroy()
	end)
	ItFunction("SHOULD engage after a mouse move left the mode in Cursor and Return started the capture", function()
		-- upvalues: fakeManager (upval), CreateFakeInputStoreModule (upval), CreateControlFocusModule (upval), ExpectFunction (upval)
		local Frame = Instance.new("Frame")
		local Frame1 = Instance.new("Frame")
		Frame1.Parent = Frame
		local FakeManagerResult, FakeManagerResult2 = fakeManager(Frame1)
		local FakeInputStoreModule = CreateFakeInputStoreModule()
		FakeInputStoreModule.setLastInputMode("Focus")
		FakeInputStoreModule.setLastInputMethod("Keyboard")
		FakeInputStoreModule.setLastInputMode("Cursor")
		FakeInputStoreModule.setLastInputMethod("Keyboard")
		local ControlFocusModule = CreateControlFocusModule(FakeManagerResult, FakeInputStoreModule)
		ControlFocusModule.onControlRef(Frame)
		ControlFocusModule.onCaptureStarted()
		ExpectFunction(#FakeManagerResult2).toBe(1)
		ControlFocusModule.destroy()
		Frame:Destroy()
	end)
	ItFunction("SHOULD end the engagement when the control unmounts", function()
		-- upvalues: fakeManager (upval), CreateControlFocusModule (upval), CreateFakeInputStoreModule (upval), ExpectFunction (upval)
		local Frame = Instance.new("Frame")
		local Frame1 = Instance.new("Frame")
		Frame1.Parent = Frame
		local FakeManagerResult, FakeManagerResult2 = fakeManager(Frame1)
		local FakeInputStoreModule = CreateFakeInputStoreModule()
		FakeInputStoreModule.setLastInputMode("Focus")
		FakeInputStoreModule.setLastInputMethod("Keyboard")
		local ControlFocusModule = CreateControlFocusModule(FakeManagerResult, FakeInputStoreModule)
		ControlFocusModule.onControlRef(Frame)
		ControlFocusModule.onCaptureStarted()
		ExpectFunction(FakeManagerResult2[1].ended).toBe(false)
		ControlFocusModule.onControlRef(nil)
		ExpectFunction(FakeManagerResult2[1].ended).toBe(true)
		ControlFocusModule.destroy()
		Frame:Destroy()
	end)
	ItFunction("SHOULD end the engagement when the ViewModel is destroyed", function()
		-- upvalues: fakeManager (upval), CreateControlFocusModule (upval), CreateFakeInputStoreModule (upval), ExpectFunction (upval)
		local Frame = Instance.new("Frame")
		local Frame1 = Instance.new("Frame")
		Frame1.Parent = Frame
		local FakeManagerResult, FakeManagerResult2 = fakeManager(Frame1)
		local FakeInputStoreModule = CreateFakeInputStoreModule()
		FakeInputStoreModule.setLastInputMode("Focus")
		FakeInputStoreModule.setLastInputMethod("Keyboard")
		local ControlFocusModule = CreateControlFocusModule(FakeManagerResult, FakeInputStoreModule)
		ControlFocusModule.onControlRef(Frame)
		ControlFocusModule.onCaptureStarted()
		ExpectFunction(FakeManagerResult2[1].ended).toBe(false)
		ControlFocusModule.destroy()
		ExpectFunction(FakeManagerResult2[1].ended).toBe(true)
		Frame:Destroy()
	end)
end)
ItFunction("SHOULD make the dropdown menu's scroller non-selectable", function()
	-- upvalues: fakeManager (copy), CreateControlFocusModule (copy), ExpectFunction (copy)
	local ControlFocusModule = CreateControlFocusModule((fakeManager(nil)))
	local ScrollFrame = Instance.new("ScrollingFrame")
	ControlFocusModule.onMenuScroller(ScrollFrame)
	ExpectFunction(ScrollFrame.Selectable).toBe(false)
	ControlFocusModule.destroy()
	ScrollFrame:Destroy()
end)
ItFunction("SHOULD close an open dropdown menu on Back (a new instance key) and ask the next control for focus", function()
	-- upvalues: CreateControlFocusModule (copy), ExpectFunction (copy)
	local v1 = nil
	local List = {}
	local ControlFocusModule = CreateControlFocusModule({
		getSelection = function(_)
			return nil
		end,
		openScope = function(p1)
			-- upvalues: v1 (ref)
			v1 = p1
			
			return { close = function() end }
		end,
		requestFocus = function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
			
			return function() end
		end
	})
	local ScrollFrame = Instance.new("ScrollingFrame")
	local Frame = Instance.new("Frame")
	local InstanceKeyResult: number = ControlFocusModule.instanceKey(false)
	ControlFocusModule.onMenuScroller(ScrollFrame)
	ExpectFunction(v1.onBack()()).toBe(true)
	ExpectFunction(ControlFocusModule.instanceKey(false)).toBe(InstanceKeyResult + 1)
	ControlFocusModule.onControlRef(Frame)
	ExpectFunction(List[1]).toBe(Frame)
	ControlFocusModule.destroy()
	ScrollFrame:Destroy()
	Frame:Destroy()
end)