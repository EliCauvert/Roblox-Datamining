local VirtualInputManager = game:GetService("VirtualInputManager")

local function describeInstance(Gui): string
	return string.format("%s (%s)", Gui:GetFullName(), Gui.ClassName)
end

local function describeBounds(Frame: Frame): string
	local AbsolutePosition = Frame.AbsolutePosition
	
	return string.format("(%s) (%s)", tostring(AbsolutePosition), (tostring(Frame.AbsoluteSize + AbsolutePosition)))
end

local function describeGuiBase2d(Frame): string
	-- upvalues: describeBounds (copy)
	return string.format("%s\n\telement bounds: %s", string.format("%s (%s)", Frame:GetFullName(), Frame.ClassName), describeBounds(Frame))
end

local function isPointOutsideViewport(Vector, Frame: Frame)
	local List = {}
	
	if Vector.Y < Frame.AbsolutePosition.Y then
		table.insert(List, "top")
	end
	if Frame.AbsolutePosition.Y + Frame.AbsoluteSize.Y < Vector.Y then
		table.insert(List, "bottom")
	end
	if Vector.X < Frame.AbsolutePosition.X then
		table.insert(List, "left")
	end
	if Frame.AbsolutePosition.X + Frame.AbsoluteSize.X < Vector.X then
		table.insert(List, "right")
	end
	if #List > 0 then
		return true, table.concat(List, "-")
	else
		return false
	end
end

local function isPointClippedByAncestor(Frame, Vector)
	-- upvalues: isPointOutsideViewport (copy)
	local Parent = Frame.Parent
	local IsPointOutsideViewport2 = nil
	while Parent ~= nil do
		if Parent:IsA("GuiBase2d") then
			local Inverted = not Parent:IsA("GuiObject") or Parent.ClipsDescendants
			local IsPointOutsideViewport
			IsPointOutsideViewport, IsPointOutsideViewport2 = isPointOutsideViewport(Vector, Parent)
			
			if Inverted and IsPointOutsideViewport then
				return true, Parent, IsPointOutsideViewport2
			end
		end
		Parent = Parent.Parent
	end
	return false
end

local function isClickable(Frame: Frame, p1)
	-- upvalues: describeBounds (copy)
	local List = {}
	
	if not Frame.Active then
		if not Frame:IsA("GuiButton") and not Frame:IsA("TextBox") then
			local List1 = {}
			local FullName = Frame:GetFullName()
			
			for _, descendant in Frame:GetDescendants() do
				if descendant:IsA("GuiButton") or descendant:IsA("TextBox") then
					table.insert(List1, string.format("%s%s", Frame.Name, (string.sub(string.format("%s (%s)", descendant:GetFullName(), descendant.ClassName), #FullName + 1))))
				end
			end
			table.insert(List, string.format("target is not a GuiButton or TextBox, so it will not sink inputs unless `Active` is true.\n\tThe target instance has the following descendants that may be better click targets:%s\n\n\tIf you are intentionally simulating clicks on a GUI element that is not typically interactive\n\t(like a Frame or an ImageLabel), consider using `element:clickWithoutValidation` instead.", if #List1 > 0 then "\n\t\t* " .. table.concat(List1, "\n\t\t* ") else " <none>"))
		end
		if not p1 then
			table.insert(List, "target is not Active")
		end
	end
	if not Frame.Visible then
		table.insert(List, "target is not Visible")
	end
	if Frame.AbsoluteSize.X <= 0 then
		table.insert(List, string.format("target has 0 width; element bounds: %s", describeBounds(Frame)))
	end
	if Frame.AbsoluteSize.Y <= 0 then
		table.insert(List, string.format("target has 0 height; element bounds: %s", describeBounds(Frame)))
	end
	if not Frame:FindFirstAncestorWhichIsA("LayerCollector") then
		table.insert(List, "target is not a descendant of a LayerCollector, like a ScreenGui or a SurfaceGui")
	end
	return #List == 0, List
end

local function assertMounted(Gui: GuiObject)
	-- upvalues: describeInstance (copy)
	if not Gui:IsA("GuiObject") then
		error(string.format("%s: %s is not a GuiObject", "[Testing Library] input validation", describeInstance(Gui)))
	end
	if not Gui:FindFirstAncestorOfClass("DataModel") then
		error(string.format("%s: %s is not mounted into the DataModel", "[Testing Library] input validation", describeInstance(Gui)))
	end
end

local function assertCanActivate(Gui: GuiObject, p2)
	-- upvalues: isClickable (copy)
	local Frame = nil
	if Gui:IsA("GuiObject") then
		Frame = Gui
	else
		error(("expected instance to be a GuiObject, but got `%s`"):format(Gui.ClassName))
		Frame = nil
	end
	local IsClickable, IsClickable2 = isClickable(Frame, p2)
	
	if not IsClickable then
		error(string.format("%s: %s was not clickable for the following reason(s):\n* %s", "[Testing Library] input validation", string.format("%s (%s)", Frame:GetFullName(), Frame.ClassName), table.concat(IsClickable2, "\n* ")))
	end
end

local function assertVisibleWithinAncestors(Gui: GuiObject)
	-- upvalues: isPointClippedByAncestor (copy), describeBounds (copy), describeGuiBase2d (copy)
	local Frame = nil
	if Gui:IsA("GuiObject") then
		Frame = Gui
	else
		error(("expected instance to be a GuiObject, but got `%s`"):format(Gui.ClassName))
		Frame = nil
	end
	local AbsolutePosition = Frame.AbsolutePosition
	local AbsoluteSize = Frame.AbsoluteSize
	local _Vector2 = Vector2.new(AbsolutePosition.X + AbsoluteSize.X / 2, AbsolutePosition.Y + AbsoluteSize.Y / 2)
	local IsPointClippedByAncestor, IsPointClippedByAncestor2, IsPointClippedByAncestor3 = isPointClippedByAncestor(Frame, _Vector2)
	
	if IsPointClippedByAncestor then
		error(string.format("%s: %s is outside bounds of ancestor %s (%s)\n\nclick at: (%s)\ntarget:   %s\nancestor: %s", "[Testing Library] input validation", Gui.Name, IsPointClippedByAncestor2.Name, IsPointClippedByAncestor3, tostring(_Vector2), string.format("%s\n\telement bounds: %s", string.format("%s (%s)", Frame:GetFullName(), Frame.ClassName), describeBounds(Frame)), describeGuiBase2d(IsPointClippedByAncestor2)))
	end
end

local function assertFirstInputTarget(Gui: GuiObject)
	-- upvalues: describeGuiBase2d (copy), VirtualInputManager (copy), isClickable (copy), isPointClippedByAncestor (copy), describeBounds (copy)
	local Frame = nil
	if Gui:IsA("GuiObject") then
		Frame = Gui
	else
		error(("expected instance to be a GuiObject, but got `%s`"):format(Gui.ClassName))
		Frame = nil
	end
	local AbsolutePosition = Frame.AbsolutePosition
	local AbsoluteSize = Frame.AbsoluteSize
	local _Vector2 = Vector2.new(AbsolutePosition.X + AbsoluteSize.X / 2, AbsolutePosition.Y + AbsoluteSize.Y / 2)
	local BasePlayerGui = Gui:FindFirstAncestorWhichIsA("BasePlayerGui")
	
	if not BasePlayerGui then
		error(string.format("%s: %s is not a descendant of a BasePlayerGui (like CoreGui or LocalPlayer.PlayerGui)", "[Testing Library] input validation", describeGuiBase2d(Frame)))
	end
	VirtualInputManager:SendMouseMoveEvent(_Vector2.X, _Vector2.Y, nil)
	VirtualInputManager:WaitForInputEventsProcessed()
	
	for _, value in BasePlayerGui:GetGuiObjectsAtPosition(_Vector2.X, _Vector2.Y) do
		if value == Gui then break end
		if isClickable(value, true) and not isPointClippedByAncestor(value, _Vector2) then
			error(string.format("%s: element is obscured by another clickable GuiObject at the target click location\n\n click at: (%s)\n   target: %s\nobscuring: %s", "[Testing Library] input validation", tostring(_Vector2), string.format("%s\n\telement bounds: %s", string.format("%s (%s)", Gui:GetFullName(), Gui.ClassName), describeBounds(Gui)), describeGuiBase2d(value)))
		end
	end
end

local function validateInputReceived(TextBox, Callback: () -> ()): boolean
	local List = {}
	local Flag = false
	
	if TextBox:IsA("GuiButton") then
		table.insert(List, TextBox.Activated:Connect(function(Input)
			-- upvalues: Flag (ref)
			if Input.UserInputState ~= Enum.UserInputState.Cancel then
				Flag = true
			end
		end))
		table.insert(List, TextBox.MouseButton2Click:Connect(function()
			-- upvalues: Flag (ref)
			Flag = true
		end))
	elseif TextBox:IsA("TextBox") and not TextBox:IsFocused() then
		table.insert(List, TextBox.Focused:Connect(function()
			-- upvalues: Flag (ref)
			Flag = true
		end))
	else
		local Flag1 = false
		table.insert(List, TextBox.InputBegan:Connect(function(Input)
			-- upvalues: Flag1 (ref)
			if Input.UserInputState ~= Enum.UserInputState.Cancel then
				Flag1 = true
			end
		end))
		table.insert(List, TextBox.InputEnded:Connect(function(Input)
			-- upvalues: Flag1 (ref), Flag (ref)
			if Input.UserInputState ~= Enum.UserInputState.Cancel and Flag1 then
				Flag = true
			end
		end))
	end
	Callback()
	
	for _, Connection in List do
		Connection:Disconnect()
	end
	return Flag
end

return {
	getGuiObject = function(Gui: GuiObject)
		if Gui:IsA("GuiObject") then
			return Gui
		else
			error(("expected instance to be a GuiObject, but got `%s`"):format(Gui.ClassName))
		end
	end,
	getCenter = function(Frame: Frame): Vector2
		local AbsolutePosition = Frame.AbsolutePosition
		local AbsoluteSize = Frame.AbsoluteSize
		
		return Vector2.new(AbsolutePosition.X + AbsoluteSize.X / 2, AbsolutePosition.Y + AbsoluteSize.Y / 2)
	end,
	assertMounted = assertMounted,
	assertCanActivate = assertCanActivate,
	assertVisibleWithinAncestors = assertVisibleWithinAncestors,
	assertFirstInputTarget = assertFirstInputTarget,
	validateInput = function(Gui, p2)
		-- upvalues: assertMounted (copy), VirtualInputManager (copy), validateInputReceived (copy), assertCanActivate (copy), assertVisibleWithinAncestors (copy), assertFirstInputTarget (copy), describeGuiBase2d (copy)
		assertMounted(Gui)
		VirtualInputManager:WaitForInputEventsProcessed()
		
		if not validateInputReceived(Gui, p2) then
			assertCanActivate(Gui)
			assertVisibleWithinAncestors(Gui)
			assertFirstInputTarget(Gui)
			error(string.format("%s: failed to click %s - reason unknown\n%s", "[Testing Library] input validation", Gui.Name, describeGuiBase2d(Gui)))
		end
	end
}