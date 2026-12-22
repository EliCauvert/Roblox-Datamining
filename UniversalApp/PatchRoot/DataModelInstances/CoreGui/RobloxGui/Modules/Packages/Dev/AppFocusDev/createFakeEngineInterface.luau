local DeliverSignalsModule = require(script:FindFirstAncestor("AppFocusDev").Parent.Parent.Dev.HostDev.deliverSignals)

local function shown(Gui): boolean
	local Parent = Gui
	while Parent ~= nil and Parent:IsA("GuiObject") do
		if not Parent.Visible or not Parent.Interactable then
			return false
		end
		Parent = Parent.Parent
	end
	return true
end

local function selectInto(NextSelectionRight, Enabled)
	-- upvalues: shown (copy)
	local v1 = nil
	
	for _, Gui in NextSelectionRight:GetDescendants() do
		if Gui:IsA("GuiObject") and Gui.Selectable and (Enabled ~= true or shown(Gui)) and (v1 == nil or Gui.SelectionOrder < v1.SelectionOrder) then
			v1 = Gui
		end
	end
	return v1
end

local function navigable(Gui)
	-- upvalues: shown (copy)
	local List = if Gui.Selectable and shown(Gui) then { Gui } else {}
	for _, Gui1 in Gui:GetDescendants() do
		if Gui1:IsA("GuiObject") and Gui1.Selectable and shown(Gui1) then
			table.insert(List, Gui1)
		end
	end
	return List
end

local config = {
	[Enum.KeyCode.Right] = Vector2.new(1, 0),
	[Enum.KeyCode.DPadRight] = Vector2.new(1, 0),
	[Enum.KeyCode.Left] = Vector2.new(-1, 0),
	[Enum.KeyCode.DPadLeft] = Vector2.new(-1, 0),
	[Enum.KeyCode.Down] = Vector2.new(0, 1),
	[Enum.KeyCode.DPadDown] = Vector2.new(0, 1),
	[Enum.KeyCode.Up] = Vector2.new(0, -1),
	[Enum.KeyCode.DPadUp] = Vector2.new(0, -1)
}

local function _(Frame: Frame)
	return Frame.AbsolutePosition + Frame.AbsoluteSize / 2
end

local _ = function(Gui, Vector)
	return if Vector.X > 0 then Gui.SelectionBehaviorRight elseif Vector.X < 0 then Gui.SelectionBehaviorLeft elseif Vector.Y > 0 then Gui.SelectionBehaviorDown else Gui.SelectionBehaviorUp
end

local function nextGroup(Gui)
	local Parent = Gui.Parent
	while Parent ~= nil and (not Parent:IsA("GuiObject") or not Parent.SelectionGroup) do
		Parent = Parent.Parent
	end
	return Parent
end

local function bestCandidate(Guis, Frame: Frame, Vector, Gui, Ancestor)
	local NewAbsolutePosition = Frame.AbsolutePosition + Frame.AbsoluteSize / 2
	local v2 = nil
	local IsGuiButton = false
	local v3 = 1e999
	
	for _, gui in Guis do
		local AbsolutePositionDelta = gui.AbsolutePosition + gui.AbsoluteSize / 2 - NewAbsolutePosition
		local NewX = AbsolutePositionDelta.X * Vector.X + AbsolutePositionDelta.Y * Vector.Y
		
		if gui ~= Frame and gui ~= Gui and NewX > 0 and (Ancestor == nil or not gui:IsDescendantOf(Ancestor)) then
			local NewNewX = NewX + math.abs(AbsolutePositionDelta.X * Vector.Y + AbsolutePositionDelta.Y * Vector.X) * 2
			local IsGuiButton1 = gui:IsA("GuiButton")
			
			if IsGuiButton1 and not IsGuiButton or IsGuiButton1 == IsGuiButton and NewNewX < v3 then
				v2 = gui
				IsGuiButton = IsGuiButton1
				v3 = NewNewX
			end
		end
	end
	return v2
end

local _ = function(Gui, Vector)
	return if Vector.X > 0 then Gui.NextSelectionRight elseif Vector.X < 0 then Gui.NextSelectionLeft elseif Vector.Y > 0 then Gui.NextSelectionDown else Gui.NextSelectionUp
end

local function closestSelectable(Frame: Frame, Parent)
	-- upvalues: shown (copy)
	local Parent1 = Frame
	while Parent1.Parent ~= nil do
		Parent1 = Parent1.Parent
	end
	local NewAbsolutePosition = Frame.AbsolutePosition + Frame.AbsoluteSize / 2
	local v4 = nil
	local v5 = 1e999
	
	for _, Gui in Parent1:GetDescendants() do
		if Gui:IsA("GuiObject") and Gui.Selectable and Gui ~= Parent and shown(Gui) then
			local Distance = (Gui.AbsolutePosition + Gui.AbsoluteSize / 2 - NewAbsolutePosition).Magnitude
			
			if Distance < v5 then
				v4 = Gui
				v5 = Distance
			end
		end
	end
	return v4
end

local function navigationTarget(Frame: Frame, Vector)
	-- upvalues: shown (copy), selectInto (copy), closestSelectable (copy), nextGroup (copy), bestCandidate (copy), navigable (copy)
	local NextSelectionRight = if Vector.X > 0 then Frame.NextSelectionRight elseif Vector.X < 0 then Frame.NextSelectionLeft elseif Vector.Y > 0 then Frame.NextSelectionDown else Frame.NextSelectionUp
	
	if NextSelectionRight ~= nil and shown(NextSelectionRight) and NextSelectionRight:FindFirstAncestorWhichIsA("DataModel") ~= nil then
		return if NextSelectionRight.Selectable then NextSelectionRight else selectInto(NextSelectionRight, true) or closestSelectable(NextSelectionRight, Frame)
	end
	local NextGroupResult = nextGroup(Frame)
	local v6 = nil
	local BestCandidateResult = nil
	while NextGroupResult ~= nil do
		BestCandidateResult = bestCandidate(navigable(NextGroupResult), Frame, Vector, NextGroupResult, v6)
		
		if BestCandidateResult ~= nil or (if Vector.X > 0 then NextGroupResult.SelectionBehaviorRight elseif Vector.X < 0 then NextGroupResult.SelectionBehaviorLeft elseif Vector.Y > 0 then NextGroupResult.SelectionBehaviorDown else NextGroupResult.SelectionBehaviorUp) == Enum.SelectionBehavior.Stop then
			return BestCandidateResult
		end
		v6 = NextGroupResult
		NextGroupResult = nextGroup(NextGroupResult)
	end
	local Parent = Frame
	while Parent.Parent ~= nil do
		Parent = Parent.Parent
	end
	local Guis = {}
	
	for _, Gui in Parent:GetDescendants() do
		if Gui:IsA("GuiObject") and Gui.Selectable and shown(Gui) then
			table.insert(Guis, Gui)
		end
	end
	return (bestCandidate(Guis, Frame, Vector, nil, v6))
end

local function scrollIntoView(Frame: Frame)
	local Parent = Frame.Parent
	while Parent ~= nil and Parent:IsA("GuiObject") do
		if Parent:IsA("ScrollingFrame") then
			local Y = Parent.AbsolutePosition.Y
			local NewY = Y + Parent.AbsoluteWindowSize.Y
			local Y1 = Frame.AbsolutePosition.Y
			local NewY1 = Y1 + Frame.AbsoluteSize.Y
			local NewYDelta = if NewY < NewY1 then NewY1 - NewY else 0
			
			if Y1 - NewYDelta < Y then
				NewYDelta = Y1 - Y
			end
			if NewYDelta ~= 0 then
				Parent.CanvasPosition = Vector2.new(Parent.CanvasPosition.X, (math.clamp(Parent.CanvasPosition.Y + NewYDelta, 0, (math.max(Parent.AbsoluteCanvasSize.Y - Parent.AbsoluteWindowSize.Y, 0)))))
			end
		end
		Parent = Parent.Parent
	end
end

return function(p1)
	-- upvalues: DeliverSignalsModule (copy), scrollIntoView (copy), selectInto (copy), shown (copy), config (copy), navigationTarget (copy), navigable (copy)
	local GuiService = if p1 then p1.guiService else nil
	local IsShouldClearRemovedSelection: boolean = p1 ~= nil and p1.shouldClearRemovedSelection == true
	local KeyState = if p1 then p1.keyState else nil
	local IsAutoScrollsSelection: boolean = p1 ~= nil and p1.autoScrollsSelection == true
	local SelectedCoreObject = nil
	local BindableEvent = Instance.new("BindableEvent")
	local AncestryChangedConnection = nil
	local BindableEvent1 = Instance.new("BindableEvent")
	local BindableEvent2 = Instance.new("BindableEvent")
	local BindableEvent3 = Instance.new("BindableEvent")
	
	local function _(Signal, KeyCode, UserInputState, UserInputType, Enabled)
		-- upvalues: DeliverSignalsModule (upval)
		Signal:Fire({
			KeyCode = KeyCode,
			UserInputState = UserInputState,
			UserInputType = UserInputType
		}, Enabled == true)
		DeliverSignalsModule()
	end
	
	local function changeSelection(SelectedCoreObject1)
		-- upvalues: AncestryChangedConnection (ref), SelectedCoreObject (ref), IsAutoScrollsSelection (copy), scrollIntoView (upval), IsShouldClearRemovedSelection (copy), changeSelection (copy), BindableEvent (copy), GuiService (copy)
		if AncestryChangedConnection ~= nil then
			AncestryChangedConnection:Disconnect()
			AncestryChangedConnection = nil
		end
		SelectedCoreObject = SelectedCoreObject1
		
		if IsAutoScrollsSelection and SelectedCoreObject1 ~= nil then
			scrollIntoView(SelectedCoreObject1)
		end
		if IsShouldClearRemovedSelection and SelectedCoreObject1 ~= nil then
			AncestryChangedConnection = SelectedCoreObject1.AncestryChanged:Connect(function()
				-- upvalues: SelectedCoreObject (upval), SelectedCoreObject1 (copy), changeSelection (upval)
				if SelectedCoreObject == SelectedCoreObject1 and SelectedCoreObject1:FindFirstAncestorWhichIsA("DataModel") == nil then
					changeSelection(nil)
				end
			end)
		end
		BindableEvent:Fire()
		
		if GuiService ~= nil and SelectedCoreObject == SelectedCoreObject1 then
			GuiService.SelectedCoreObject = SelectedCoreObject1
		end
	end
	
	return {
		getSelection = function()
			-- upvalues: SelectedCoreObject (ref)
			return SelectedCoreObject
		end,
		setSelection = function(p2)
			-- upvalues: selectInto (upval), SelectedCoreObject (ref), changeSelection (copy)
			local SelectIntoResult = if p2 == nil or p2.Selectable then p2 else selectInto(p2)
			
			if SelectIntoResult ~= SelectedCoreObject then
				changeSelection(SelectIntoResult)
			end
		end,
		SelectionChanged = BindableEvent.Event,
		InputBegan = BindableEvent1.Event,
		InputChanged = Instance.new("BindableEvent").Event,
		InputEnded = BindableEvent2.Event,
		press = function(KeyCode, p2, Callback: () -> ())
			-- upvalues: KeyState (copy), BindableEvent1 (copy), DeliverSignalsModule (upval), BindableEvent2 (copy), SelectedCoreObject (ref), shown (upval), BindableEvent3 (copy)
			local P27 = p2 or Enum.UserInputType.Gamepad1
			
			if KeyState ~= nil then
				KeyState.down(KeyCode)
			end
			BindableEvent1:Fire({
				KeyCode = KeyCode,
				UserInputState = Enum.UserInputState.Begin,
				UserInputType = P27
			}, false)
			DeliverSignalsModule()
			
			if Callback then
				Callback()
			end
			if KeyState ~= nil then
				KeyState.up(KeyCode)
			end
			BindableEvent2:Fire({
				KeyCode = KeyCode,
				UserInputState = Enum.UserInputState.End,
				UserInputType = P27
			}, false)
			DeliverSignalsModule()
			local Button = SelectedCoreObject
			
			if (KeyCode == Enum.KeyCode.Return and P27 == Enum.UserInputType.Keyboard or KeyCode == Enum.KeyCode.ButtonA and P27 == Enum.UserInputType.Gamepad1) and (Button ~= nil and Button:IsA("GuiButton") and shown(Button)) then
				BindableEvent3:Fire(Button)
				DeliverSignalsModule()
			end
		end,
		Activated = BindableEvent3.Event,
		navigate = function(p2)
			-- upvalues: config (upval), SelectedCoreObject (ref), navigationTarget (upval), changeSelection (copy)
			local Entry = config[p2]
			assert(Entry ~= nil, `navigate: {p2.Name} is not a direction`)
			local NavigationTargetResult = if SelectedCoreObject == nil then nil else navigationTarget(SelectedCoreObject, Entry)
			
			if NavigationTargetResult ~= nil and NavigationTargetResult ~= SelectedCoreObject then
				changeSelection(NavigationTargetResult)
			end
		end,
		rehost = function(p2)
			p2.Parent = nil
			p2.Parent = p2.Parent
		end,
		hold = function(KeyCode, p2, Enabled)
			-- upvalues: KeyState (copy), BindableEvent1 (copy), DeliverSignalsModule (upval), BindableEvent2 (copy)
			local P31 = p2 or Enum.UserInputType.Gamepad1
			
			if KeyState ~= nil then
				KeyState.down(KeyCode)
			end
			BindableEvent1:Fire({
				KeyCode = KeyCode,
				UserInputState = Enum.UserInputState.Begin,
				UserInputType = P31
			}, Enabled == true)
			DeliverSignalsModule()
			local Flag = false
			
			return function()
				-- upvalues: Flag (ref), KeyState (upval), KeyCode (copy), BindableEvent2 (upval), P31 (copy), Enabled (copy), DeliverSignalsModule (upval)
				if not Flag then
					Flag = true
					
					if KeyState ~= nil then
						KeyState.up(KeyCode)
					end
					BindableEvent2:Fire({
						KeyCode = KeyCode,
						UserInputState = Enum.UserInputState.End,
						UserInputType = P31
					}, Enabled == true)
					DeliverSignalsModule()
				end
			end
		end,
		navigable = navigable,
		destroy = function()
			-- upvalues: AncestryChangedConnection (ref), GuiService (copy)
			if AncestryChangedConnection ~= nil then
				AncestryChangedConnection:Disconnect()
				AncestryChangedConnection = nil
			end
			if GuiService ~= nil then
				GuiService.SelectedCoreObject = nil
			end
		end
	}
end