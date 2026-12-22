local VirtualInputManager = game:GetService("VirtualInputManager")
local Error1 = require(script.Parent.Parent.Parent.LuauPolyfill).Error
local InputValidationRobloxModule = require(script.Parent["InputValidation.roblox"])
local GetGuiObjectFunction = InputValidationRobloxModule.getGuiObject
local ValidateInputFunction = InputValidationRobloxModule.validateInput

local function _(p1)
	local Parent = p1.Parent
	
	if Parent == nil then
		return p1
	end
	while Parent.Parent ~= nil and Parent.Parent.Parent ~= game do
		Parent = Parent.Parent
	end
	return Parent
end

local _ = function(Callback)
	return function(p2, p3)
		-- upvalues: Callback (copy)
		local CoreGui = p2:FindFirstAncestorOfClass("CoreGui")
		local ScreenGui = p2:FindFirstAncestorOfClass("ScreenGui")
		local CoreGui1 = if CoreGui then CoreGui else game:GetService("CoreGui")
		local ScreenGui1 = if ScreenGui then ScreenGui else Instance.new("ScreenGui")
		local v1 = nil
		local Flag = false
		
		if not ScreenGui1:FindFirstAncestorOfClass("CoreGui") and ScreenGui1.Parent == nil then
			ScreenGui1.Parent = CoreGui1
			Flag = true
		end
		if not p2:FindFirstAncestorOfClass("ScreenGui") then
			local Parent = p2.Parent
			
			if Parent == nil then
				v1 = p2
			else
				while Parent.Parent ~= nil and Parent.Parent.Parent ~= game do
					Parent = Parent.Parent
				end
				v1 = Parent
			end
			v1.Parent = ScreenGui1
		end
		Callback(p2, p3)
		
		if ScreenGui ~= ScreenGui1 then
			v1.Parent = nil
			ScreenGui1:Destroy()
		end
		if ScreenGui1 and Flag then
			ScreenGui1.Parent = nil
		end
	end
end

local _ = function(Callback)
	-- upvalues: ValidateInputFunction (copy), GetGuiObjectFunction (copy)
	return function(p2)
		-- upvalues: ValidateInputFunction (upval), GetGuiObjectFunction (upval), Callback (copy)
		ValidateInputFunction(GetGuiObjectFunction(p2), function()
			-- upvalues: Callback (upval), p2 (copy)
			Callback(p2)
		end)
	end
end

local _ = function(Frame: Frame)
	local AbsolutePosition = Frame.AbsolutePosition
	local AbsoluteSize = Frame.AbsoluteSize
	
	return AbsolutePosition.X + AbsoluteSize.X / 2, AbsolutePosition.Y + AbsoluteSize.Y / 2
end

local function click(Frame: Frame)
	-- upvalues: VirtualInputManager (copy)
	local AbsolutePosition = Frame.AbsolutePosition
	local AbsoluteSize = Frame.AbsoluteSize
	local NewX = AbsolutePosition.X + AbsoluteSize.X / 2
	local NewY = AbsolutePosition.Y + AbsoluteSize.Y / 2
	VirtualInputManager:SendMouseButtonEvent(NewX, NewY, 0, true, nil, 1)
	VirtualInputManager:SendMouseButtonEvent(NewX, NewY, 0, false, nil, 1)
	VirtualInputManager:WaitForInputEventsProcessed()
end

local function tap(Frame: Frame)
	-- upvalues: VirtualInputManager (copy)
	local AbsolutePosition = Frame.AbsolutePosition
	local AbsoluteSize = Frame.AbsoluteSize
	local NewX = AbsolutePosition.X + AbsoluteSize.X / 2
	local NewY = AbsolutePosition.Y + AbsoluteSize.Y / 2
	VirtualInputManager:SendTouchEvent(123456, 0, NewX, NewY)
	VirtualInputManager:SendTouchEvent(123456, 2, NewX, NewY)
	VirtualInputManager:WaitForInputEventsProcessed()
end

local function mouseEnter(Frame: Frame)
	-- upvalues: VirtualInputManager (copy)
	local AbsolutePosition = Frame.AbsolutePosition
	local AbsoluteSize = Frame.AbsoluteSize
	VirtualInputManager:SendMouseMoveEvent(AbsolutePosition.X + AbsoluteSize.X / 2, AbsolutePosition.Y + AbsoluteSize.Y / 2, nil)
	VirtualInputManager:WaitForInputEventsProcessed()
end

local function mouseLeave(Frame: Frame)
	-- upvalues: VirtualInputManager (copy)
	local AbsolutePosition = Frame.AbsolutePosition
	local AbsoluteSize = Frame.AbsoluteSize
	local NewX = AbsolutePosition.X + AbsoluteSize.X / 2
	local NewY = AbsolutePosition.Y + AbsoluteSize.Y / 2
	local AbsolutePosition1 = Frame.AbsolutePosition
	VirtualInputManager:SendMouseMoveEvent(NewX, NewY, nil)
	VirtualInputManager:WaitForInputEventsProcessed()
	VirtualInputManager:SendMouseMoveEvent(AbsolutePosition1.X - 1, AbsolutePosition1.Y - 1, nil)
	VirtualInputManager:WaitForInputEventsProcessed()
end

local function keyDown(_, p2)
	-- upvalues: VirtualInputManager (copy)
	if not p2 or not p2.key then
		error("No key set for event")
	end
	VirtualInputManager:SendKeyEvent(true, p2.key, false, nil)
	VirtualInputManager:WaitForInputEventsProcessed()
end

local function keyUp(_, p2)
	-- upvalues: VirtualInputManager (copy)
	if not p2 or not p2.key then
		error("No key set for event")
	end
	VirtualInputManager:SendKeyEvent(false, p2.key, false, nil)
	VirtualInputManager:WaitForInputEventsProcessed()
end

local function change(TextBox: TextBox, p2)
	-- upvalues: Error1 (copy)
	if TextBox:IsA("TextBox") then
		if p2 and p2.target then
			for i, value in pairs(p2.target) do
				TextBox[i] = value
			end
			return
		end
	else
		error(Error1.new("The change event must be fired in a TextBox Instance"))
	end
end

local function resize(p3, p4)
	p3.Size = if p4 and p4.value then p4.value else p3.Size
end

local function contextMenu(Frame: Frame)
	-- upvalues: VirtualInputManager (copy)
	local AbsolutePosition = Frame.AbsolutePosition
	local AbsoluteSize = Frame.AbsoluteSize
	local NewX = AbsolutePosition.X + AbsoluteSize.X / 2
	local NewY = AbsolutePosition.Y + AbsoluteSize.Y / 2
	VirtualInputManager:SendMouseButtonEvent(NewX, NewY, 1, true, nil, 1)
	VirtualInputManager:SendMouseButtonEvent(NewX, NewY, 1, false, nil, 1)
	VirtualInputManager:WaitForInputEventsProcessed()
end

local function v16(p3)
	-- upvalues: ValidateInputFunction (copy), GetGuiObjectFunction (copy), click (copy)
	ValidateInputFunction(GetGuiObjectFunction(p3), function()
		-- upvalues: click (upval), p3 (copy)
		click(p3)
	end)
end

local function Click(p3, p4)
	-- upvalues: v16 (copy)
	local CoreGui = p3:FindFirstAncestorOfClass("CoreGui")
	local ScreenGui = p3:FindFirstAncestorOfClass("ScreenGui")
	local CoreGui1 = if CoreGui then CoreGui else game:GetService("CoreGui")
	local ScreenGui1 = if ScreenGui then ScreenGui else Instance.new("ScreenGui")
	local v1 = nil
	local Flag = false
	
	if not ScreenGui1:FindFirstAncestorOfClass("CoreGui") and ScreenGui1.Parent == nil then
		ScreenGui1.Parent = CoreGui1
		Flag = true
	end
	if not p3:FindFirstAncestorOfClass("ScreenGui") then
		local Parent = p3.Parent
		
		if Parent == nil then
			v1 = p3
		else
			while Parent.Parent ~= nil and Parent.Parent.Parent ~= game do
				Parent = Parent.Parent
			end
			v1 = Parent
		end
		v1.Parent = ScreenGui1
	end
	v16(p3, p4)
	
	if ScreenGui ~= ScreenGui1 then
		v1.Parent = nil
		ScreenGui1:Destroy()
	end
	if ScreenGui1 and Flag then
		ScreenGui1.Parent = nil
	end
end

local function v18(p5)
	-- upvalues: ValidateInputFunction (copy), GetGuiObjectFunction (copy), tap (copy)
	ValidateInputFunction(GetGuiObjectFunction(p5), function()
		-- upvalues: tap (upval), p5 (copy)
		tap(p5)
	end)
end

local function Tap(p5, p6)
	-- upvalues: v18 (copy)
	local CoreGui = p5:FindFirstAncestorOfClass("CoreGui")
	local ScreenGui = p5:FindFirstAncestorOfClass("ScreenGui")
	local CoreGui1 = if CoreGui then CoreGui else game:GetService("CoreGui")
	local ScreenGui1 = if ScreenGui then ScreenGui else Instance.new("ScreenGui")
	local v2 = nil
	local Flag = false
	
	if not ScreenGui1:FindFirstAncestorOfClass("CoreGui") and ScreenGui1.Parent == nil then
		ScreenGui1.Parent = CoreGui1
		Flag = true
	end
	if not p5:FindFirstAncestorOfClass("ScreenGui") then
		local Parent = p5.Parent
		
		if Parent == nil then
			v2 = p5
		else
			while Parent.Parent ~= nil and Parent.Parent.Parent ~= game do
				Parent = Parent.Parent
			end
			v2 = Parent
		end
		v2.Parent = ScreenGui1
	end
	v18(p5, p6)
	
	if ScreenGui ~= ScreenGui1 then
		v2.Parent = nil
		ScreenGui1:Destroy()
	end
	if ScreenGui1 and Flag then
		ScreenGui1.Parent = nil
	end
end

local function v20(p7)
	-- upvalues: ValidateInputFunction (copy), GetGuiObjectFunction (copy), contextMenu (copy)
	ValidateInputFunction(GetGuiObjectFunction(p7), function()
		-- upvalues: contextMenu (upval), p7 (copy)
		contextMenu(p7)
	end)
end

local config = {
	clickWithoutValidation = function(p7, p8)
		-- upvalues: click (copy)
		local CoreGui = p7:FindFirstAncestorOfClass("CoreGui")
		local ScreenGui = p7:FindFirstAncestorOfClass("ScreenGui")
		local CoreGui1 = if CoreGui then CoreGui else game:GetService("CoreGui")
		local ScreenGui1 = if ScreenGui then ScreenGui else Instance.new("ScreenGui")
		local v3 = nil
		local Flag = false
		
		if not ScreenGui1:FindFirstAncestorOfClass("CoreGui") and ScreenGui1.Parent == nil then
			ScreenGui1.Parent = CoreGui1
			Flag = true
		end
		if not p7:FindFirstAncestorOfClass("ScreenGui") then
			local Parent = p7.Parent
			
			if Parent == nil then
				v3 = p7
			else
				while Parent.Parent ~= nil and Parent.Parent.Parent ~= game do
					Parent = Parent.Parent
				end
				v3 = Parent
			end
			v3.Parent = ScreenGui1
		end
		click(p7, p8)
		
		if ScreenGui ~= ScreenGui1 then
			v3.Parent = nil
			ScreenGui1:Destroy()
		end
		if ScreenGui1 and Flag then
			ScreenGui1.Parent = nil
		end
	end,
	tapWithoutValidation = function(p9, p10)
		-- upvalues: tap (copy)
		local CoreGui = p9:FindFirstAncestorOfClass("CoreGui")
		local ScreenGui = p9:FindFirstAncestorOfClass("ScreenGui")
		local CoreGui1 = if CoreGui then CoreGui else game:GetService("CoreGui")
		local ScreenGui1 = if ScreenGui then ScreenGui else Instance.new("ScreenGui")
		local v4 = nil
		local Flag = false
		
		if not ScreenGui1:FindFirstAncestorOfClass("CoreGui") and ScreenGui1.Parent == nil then
			ScreenGui1.Parent = CoreGui1
			Flag = true
		end
		if not p9:FindFirstAncestorOfClass("ScreenGui") then
			local Parent = p9.Parent
			
			if Parent == nil then
				v4 = p9
			else
				while Parent.Parent ~= nil and Parent.Parent.Parent ~= game do
					Parent = Parent.Parent
				end
				v4 = Parent
			end
			v4.Parent = ScreenGui1
		end
		tap(p9, p10)
		
		if ScreenGui ~= ScreenGui1 then
			v4.Parent = nil
			ScreenGui1:Destroy()
		end
		if ScreenGui1 and Flag then
			ScreenGui1.Parent = nil
		end
	end,
	click = Click,
	tap = Tap,
	mouseEnter = function(p11, p12)
		-- upvalues: mouseEnter (copy)
		local CoreGui = p11:FindFirstAncestorOfClass("CoreGui")
		local ScreenGui = p11:FindFirstAncestorOfClass("ScreenGui")
		local CoreGui1 = if CoreGui then CoreGui else game:GetService("CoreGui")
		local ScreenGui1 = if ScreenGui then ScreenGui else Instance.new("ScreenGui")
		local v5 = nil
		local Flag = false
		
		if not ScreenGui1:FindFirstAncestorOfClass("CoreGui") and ScreenGui1.Parent == nil then
			ScreenGui1.Parent = CoreGui1
			Flag = true
		end
		if not p11:FindFirstAncestorOfClass("ScreenGui") then
			local Parent = p11.Parent
			
			if Parent == nil then
				v5 = p11
			else
				while Parent.Parent ~= nil and Parent.Parent.Parent ~= game do
					Parent = Parent.Parent
				end
				v5 = Parent
			end
			v5.Parent = ScreenGui1
		end
		mouseEnter(p11, p12)
		
		if ScreenGui ~= ScreenGui1 then
			v5.Parent = nil
			ScreenGui1:Destroy()
		end
		if ScreenGui1 and Flag then
			ScreenGui1.Parent = nil
		end
	end,
	mouseLeave = function(p13, p14)
		-- upvalues: mouseLeave (copy)
		local CoreGui = p13:FindFirstAncestorOfClass("CoreGui")
		local ScreenGui = p13:FindFirstAncestorOfClass("ScreenGui")
		local CoreGui1 = if CoreGui then CoreGui else game:GetService("CoreGui")
		local ScreenGui1 = if ScreenGui then ScreenGui else Instance.new("ScreenGui")
		local v6 = nil
		local Flag = false
		
		if not ScreenGui1:FindFirstAncestorOfClass("CoreGui") and ScreenGui1.Parent == nil then
			ScreenGui1.Parent = CoreGui1
			Flag = true
		end
		if not p13:FindFirstAncestorOfClass("ScreenGui") then
			local Parent = p13.Parent
			
			if Parent == nil then
				v6 = p13
			else
				while Parent.Parent ~= nil and Parent.Parent.Parent ~= game do
					Parent = Parent.Parent
				end
				v6 = Parent
			end
			v6.Parent = ScreenGui1
		end
		mouseLeave(p13, p14)
		
		if ScreenGui ~= ScreenGui1 then
			v6.Parent = nil
			ScreenGui1:Destroy()
		end
		if ScreenGui1 and Flag then
			ScreenGui1.Parent = nil
		end
	end,
	keyDown = function(p15, p16)
		-- upvalues: keyDown (copy)
		local CoreGui = p15:FindFirstAncestorOfClass("CoreGui")
		local ScreenGui = p15:FindFirstAncestorOfClass("ScreenGui")
		local CoreGui1 = if CoreGui then CoreGui else game:GetService("CoreGui")
		local ScreenGui1 = if ScreenGui then ScreenGui else Instance.new("ScreenGui")
		local v7 = nil
		local Flag = false
		
		if not ScreenGui1:FindFirstAncestorOfClass("CoreGui") and ScreenGui1.Parent == nil then
			ScreenGui1.Parent = CoreGui1
			Flag = true
		end
		if not p15:FindFirstAncestorOfClass("ScreenGui") then
			local Parent = p15.Parent
			
			if Parent == nil then
				v7 = p15
			else
				while Parent.Parent ~= nil and Parent.Parent.Parent ~= game do
					Parent = Parent.Parent
				end
				v7 = Parent
			end
			v7.Parent = ScreenGui1
		end
		keyDown(p15, p16)
		
		if ScreenGui ~= ScreenGui1 then
			v7.Parent = nil
			ScreenGui1:Destroy()
		end
		if ScreenGui1 and Flag then
			ScreenGui1.Parent = nil
		end
	end,
	keyUp = function(p17, p18)
		-- upvalues: keyUp (copy)
		local CoreGui = p17:FindFirstAncestorOfClass("CoreGui")
		local ScreenGui = p17:FindFirstAncestorOfClass("ScreenGui")
		local CoreGui1 = if CoreGui then CoreGui else game:GetService("CoreGui")
		local ScreenGui1 = if ScreenGui then ScreenGui else Instance.new("ScreenGui")
		local v8 = nil
		local Flag = false
		
		if not ScreenGui1:FindFirstAncestorOfClass("CoreGui") and ScreenGui1.Parent == nil then
			ScreenGui1.Parent = CoreGui1
			Flag = true
		end
		if not p17:FindFirstAncestorOfClass("ScreenGui") then
			local Parent = p17.Parent
			
			if Parent == nil then
				v8 = p17
			else
				while Parent.Parent ~= nil and Parent.Parent.Parent ~= game do
					Parent = Parent.Parent
				end
				v8 = Parent
			end
			v8.Parent = ScreenGui1
		end
		keyUp(p17, p18)
		
		if ScreenGui ~= ScreenGui1 then
			v8.Parent = nil
			ScreenGui1:Destroy()
		end
		if ScreenGui1 and Flag then
			ScreenGui1.Parent = nil
		end
	end,
	change = function(p19, p20)
		-- upvalues: change (copy)
		local CoreGui = p19:FindFirstAncestorOfClass("CoreGui")
		local ScreenGui = p19:FindFirstAncestorOfClass("ScreenGui")
		local CoreGui1 = if CoreGui then CoreGui else game:GetService("CoreGui")
		local ScreenGui1 = if ScreenGui then ScreenGui else Instance.new("ScreenGui")
		local v9 = nil
		local Flag = false
		
		if not ScreenGui1:FindFirstAncestorOfClass("CoreGui") and ScreenGui1.Parent == nil then
			ScreenGui1.Parent = CoreGui1
			Flag = true
		end
		if not p19:FindFirstAncestorOfClass("ScreenGui") then
			local Parent = p19.Parent
			
			if Parent == nil then
				v9 = p19
			else
				while Parent.Parent ~= nil and Parent.Parent.Parent ~= game do
					Parent = Parent.Parent
				end
				v9 = Parent
			end
			v9.Parent = ScreenGui1
		end
		change(p19, p20)
		
		if ScreenGui ~= ScreenGui1 then
			v9.Parent = nil
			ScreenGui1:Destroy()
		end
		if ScreenGui1 and Flag then
			ScreenGui1.Parent = nil
		end
	end,
	resize = function(p21, p22)
		-- upvalues: resize (copy)
		local CoreGui = p21:FindFirstAncestorOfClass("CoreGui")
		local ScreenGui = p21:FindFirstAncestorOfClass("ScreenGui")
		local CoreGui1 = if CoreGui then CoreGui else game:GetService("CoreGui")
		local ScreenGui1 = if ScreenGui then ScreenGui else Instance.new("ScreenGui")
		local v10 = nil
		local Flag = false
		
		if not ScreenGui1:FindFirstAncestorOfClass("CoreGui") and ScreenGui1.Parent == nil then
			ScreenGui1.Parent = CoreGui1
			Flag = true
		end
		if not p21:FindFirstAncestorOfClass("ScreenGui") then
			local Parent = p21.Parent
			
			if Parent == nil then
				v10 = p21
			else
				while Parent.Parent ~= nil and Parent.Parent.Parent ~= game do
					Parent = Parent.Parent
				end
				v10 = Parent
			end
			v10.Parent = ScreenGui1
		end
		resize(p21, p22)
		
		if ScreenGui ~= ScreenGui1 then
			v10.Parent = nil
			ScreenGui1:Destroy()
		end
		if ScreenGui1 and Flag then
			ScreenGui1.Parent = nil
		end
	end,
	contextMenu = function(p23, p24)
		-- upvalues: v20 (copy)
		local CoreGui = p23:FindFirstAncestorOfClass("CoreGui")
		local ScreenGui = p23:FindFirstAncestorOfClass("ScreenGui")
		local CoreGui1 = if CoreGui then CoreGui else game:GetService("CoreGui")
		local ScreenGui1 = if ScreenGui then ScreenGui else Instance.new("ScreenGui")
		local v11 = nil
		local Flag = false
		
		if not ScreenGui1:FindFirstAncestorOfClass("CoreGui") and ScreenGui1.Parent == nil then
			ScreenGui1.Parent = CoreGui1
			Flag = true
		end
		if not p23:FindFirstAncestorOfClass("ScreenGui") then
			local Parent = p23.Parent
			
			if Parent == nil then
				v11 = p23
			else
				while Parent.Parent ~= nil and Parent.Parent.Parent ~= game do
					Parent = Parent.Parent
				end
				v11 = Parent
			end
			v11.Parent = ScreenGui1
		end
		v20(p23, p24)
		
		if ScreenGui ~= ScreenGui1 then
			v11.Parent = nil
			ScreenGui1:Destroy()
		end
		if ScreenGui1 and Flag then
			ScreenGui1.Parent = nil
		end
	end
}

return function(p25, p26, p27)
	-- upvalues: config (copy)
	local Entry: (any, any) -> () = config[p26]
	
	if not Entry then
		error(string.format("Event '%s' not supported", p26))
	end
	Entry(p25, p27)
end