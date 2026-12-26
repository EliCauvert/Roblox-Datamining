-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 17.4ms ]]

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReactModule = require(Parent.React)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local FocusNavigationEventNameEnum = require(Parent.FocusNavigationUtils).FocusNavigationEventNameEnum
local Map = {
	[Enum.KeyCode.DPadUp] = -1,
	[Enum.KeyCode.Up] = -1,
	[Enum.KeyCode.DPadDown] = 1,
	[Enum.KeyCode.Down] = 1
}
local Map1 = {
	[Enum.KeyCode.PageUp] = -1,
	[Enum.KeyCode.LeftBracket] = -1,
	[Enum.KeyCode.PageDown] = 1,
	[Enum.KeyCode.RightBracket] = 1
}

local function resolvePageStep(KeyCode)
	-- upvalues: Map (copy), Map1 (copy)
	local Entry = Map[KeyCode]
	
	if Entry then
		return { onlyAtEdge = true, step = Entry }
	else
		local Entry1 = Map1[KeyCode]
		
		return if Entry1 then { onlyAtEdge = false, step = Entry1 } else nil
	end
end

local function isStillHeld(p1, UserInputService: UserInputService)
	if p1.keyCode == nil then
		for _, Input in UserInputService:GetGamepadState(p1.inputType) do
			if Input.KeyCode == Enum.KeyCode.Thumbstick1 then
				local Y: number = Input.Position.Y
				
				return (if Y >= 0.7 then -1 elseif Y <= -0.7 then 1 else nil) == p1.step
			end
		end
		return false
	elseif p1.inputType == Enum.UserInputType.Keyboard then
		return UserInputService:IsKeyDown(p1.keyCode)
	else
		return UserInputService:IsGamepadButtonDown(p1.inputType, p1.keyCode)
	end
end

local function findNextPageIndex(Current, p2, Scale)
	local v1 = nil
	
	for i in Current do
		local ScaledScale = (i - p2) * Scale
		
		if ScaledScale > 0 and (v1 == nil or ScaledScale < (v1 - p2) * Scale) then
			v1 = i
		end
	end
	return v1
end

local function getSelection()
	-- upvalues: GuiService (copy)
	local SelectedCoreObject = GuiService.SelectedCoreObject
	
	if SelectedCoreObject then
		return SelectedCoreObject, true
	else
		return GuiService.SelectedObject, false
	end
end

local function isNavigationEnabled(p3) --[[ Line: 180 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: UserInputService (copy), GuiService (copy)
	return UserInputService:GetFocusedTextBox() == nil and (if p3 then GuiService.CoreGuiNavigationEnabled else GuiService.GuiNavigationEnabled)
end

local function setSelection(SelectedCoreObject, p3) --[[ Line: 192 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GuiService (copy)
	if p3 then
		GuiService.SelectedCoreObject = SelectedCoreObject
	else
		GuiService.SelectedObject = SelectedCoreObject
	end
end

local function findPageIndex(Current, SelectedObject)
	if SelectedObject == nil then
		return nil
	end
	for i, Ancestor in Current do
		if SelectedObject == Ancestor or SelectedObject:IsDescendantOf(Ancestor) then
			return i
		end
	end
	return nil
end

local function isShownWithin(Frame, Gui): boolean
	local Gui1 = Frame
	while Gui1 and Gui1 ~= Gui do
		if Gui1:IsA("GuiObject") and not Gui1.Visible then
			return false
		end
		Gui1 = Gui1.Parent
	end
	return Gui1 == Gui
end

local function findFirstSelectable(Gui)
	-- upvalues: isShownWithin (copy)
	local Frame = nil
	
	for _, Gui1 in Gui:GetDescendants() do
		if Gui1:IsA("GuiObject") and Gui1.Selectable and isShownWithin(Gui1, Gui) and (Frame == nil or Gui1.AbsolutePosition.Y < Frame.AbsolutePosition.Y or Gui1.AbsolutePosition.Y == Frame.AbsolutePosition.Y and Gui1.AbsolutePosition.X < Frame.AbsolutePosition.X) then
			Frame = Gui1
		end
	end
	return Frame
end

return {
	useSnappingFeedFocusPaging = function(Current)
		-- upvalues: ReactModule (copy), FocusNavigationEventNameEnum (copy), GuiService (copy), findFirstSelectable (copy), UserInputService (copy), findNextPageIndex (copy), findPageIndex (copy), RunService (copy), isStillHeld (copy), resolvePageStep (copy), ReactFocusNavigationModule (copy), setSelection (copy), isNavigationEnabled (copy)
		local PageFramesRef = Current.pageFramesRef
		local UseRefResult = ReactModule.useRef(Current)
		UseRefResult.current = Current
		local UseRefResult1 = ReactModule.useRef(nil)
		local UseMemoResult = ReactModule.useMemo(function()
			-- upvalues: UseRefResult1 (copy), FocusNavigationEventNameEnum (upval)
			local function pageOnRelease(p3)
				-- upvalues: UseRefResult1 (upval)
				return function(p4)
					-- upvalues: UseRefResult1 (upval), p3 (copy)
					p4:cancel()
					local EventData = p4.eventData
					
					if EventData and EventData.UserInputState == Enum.UserInputState.End and EventData.UserInputType ~= Enum.UserInputType.Keyboard then
						local CurrentFunction: (any) -> () = UseRefResult1.current
						
						if CurrentFunction then
							CurrentFunction(p3)
						end
					end
				end
			end
			
			local A = -1
			local Methods = {
				handler = function(p3)
					-- upvalues: UseRefResult1 (upval), A (copy)
					p3:cancel()
					local EventData = p3.eventData
					
					if EventData and EventData.UserInputState == Enum.UserInputState.End and EventData.UserInputType ~= Enum.UserInputType.Keyboard then
						local CurrentFunction: (any) -> () = UseRefResult1.current
						
						if CurrentFunction then
							CurrentFunction(A)
						end
					end
				end
			}
			local B = 1
			
			return {
				[FocusNavigationEventNameEnum.ScrollUp] = Methods,
				[FocusNavigationEventNameEnum.ScrollDown] = {
					handler = function(p3)
						-- upvalues: UseRefResult1 (upval), B (copy)
						p3:cancel()
						local EventData = p3.eventData
						
						if EventData and EventData.UserInputState == Enum.UserInputState.End and EventData.UserInputType ~= Enum.UserInputType.Keyboard then
							local CurrentFunction: (any) -> () = UseRefResult1.current
							
							if CurrentFunction then
								CurrentFunction(B)
							end
						end
					end
				}
			}
		end, {})
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult (copy), PageFramesRef (copy), GuiService (upval), findFirstSelectable (upval), UserInputService (upval), findNextPageIndex (upval), findPageIndex (upval), UseRefResult1 (copy), RunService (upval), isStillHeld (upval), resolvePageStep (upval), setSelection (upval), isNavigationEnabled (upval)
			local function getDisplayedPage()
				-- upvalues: UseRefResult (upval), PageFramesRef (upval)
				local DisplayedIndex = UseRefResult.current.getDisplayedIndex()
				
				return DisplayedIndex, PageFramesRef.current[DisplayedIndex]
			end
			
			local T = {}
			local SnappingFeedHiddenSelection = Instance.new("Frame")
			SnappingFeedHiddenSelection.Name = "SnappingFeedHiddenSelection"
			SnappingFeedHiddenSelection.BackgroundTransparency = 1
			SnappingFeedHiddenSelection.BorderSizePixel = 0
			SnappingFeedHiddenSelection.Size = UDim2.fromScale(1, 1)
			
			local function makeSelectable(Key) --[[ Line: 294 | Recovered 7 calls inlined by the compiler ]]
				-- upvalues: SnappingFeedHiddenSelection (copy), T (copy)
				Key.Selectable = true
				Key.SelectionImageObject = SnappingFeedHiddenSelection
				T[Key] = true
			end
			
			local SelectedCoreObject = GuiService.SelectedCoreObject
			local SelectedCoreObject1 = if SelectedCoreObject then SelectedCoreObject else GuiService.SelectedObject
			local SelectedObjects = {}
			local T1 = {}
			local Steps = {}
			local T2 = {}
			
			local function focusPage(CurrentEntry, Key) --[[ Line: 313 | Recovered 5 calls inlined by the compiler ]]
				-- upvalues: findFirstSelectable (upval), SnappingFeedHiddenSelection (copy), T (copy), GuiService (upval), SelectedCoreObject1 (ref), SelectedObjects (copy), makeSelectable (copy), setSelection (upval)
				local FirstSelectable = findFirstSelectable(CurrentEntry)
				
				if FirstSelectable == nil then
					makeSelectable(CurrentEntry)
				end
				local FirstSelectable1 = FirstSelectable or CurrentEntry
				setSelection(FirstSelectable1, Key)
				SelectedCoreObject1 = FirstSelectable1
				
				for SelectedObject in SelectedObjects do
					SelectedObjects[SelectedObject] = FirstSelectable1
				end
			end
			
			local v2 = nil
			local Enabled = false
			local Flag = true
			local A = -math.huge
			local Connections = {}
			
			local function markWatchedPageStale()
				-- upvalues: Flag (ref)
				Flag = true
			end
			
			local function watch(p3)
				-- upvalues: Connections (ref), v2 (ref), Flag (ref), markWatchedPageStale (copy)
				for _, Connection in Connections do
					Connection:Disconnect()
				end
				Connections = {}
				v2 = p3
				Flag = true
				
				if p3 then
					table.insert(Connections, p3.DescendantAdded:Connect(markWatchedPageStale))
					table.insert(Connections, p3.DescendantRemoving:Connect(markWatchedPageStale))
				end
			end
			
			local function updateSelectablePages(SelectedObject)
				-- upvalues: UserInputService (upval), getDisplayedPage (copy), v2 (ref), watch (copy), Flag (ref), A (ref), Enabled (ref), findFirstSelectable (upval), SnappingFeedHiddenSelection (copy), T (copy), makeSelectable (copy)
				local Selected = if UserInputService:GetLastInputType() ~= Enum.UserInputType.Touch then select(2, getDisplayedPage()) else nil
				
				if Selected ~= v2 then
					watch(Selected)
				end
				local ClockTime = os.clock()
				
				if v2 and (Flag or ClockTime - A >= 0.25) then
					Flag = false
					A = ClockTime
					Enabled = findFirstSelectable(v2) == nil
				end
				local v3 = if Enabled then v2 else nil
				
				if v3 then
					makeSelectable(v3)
				end
				for i in T do
					if i ~= SelectedObject and i ~= v3 then
						i.Selectable = false
						i.SelectionImageObject = nil
						T[i] = nil
					end
				end
			end
			
			local function pageFrom(DisplayedIndex, Step, p4)
				-- upvalues: UserInputService (upval), GuiService (upval), findNextPageIndex (upval), PageFramesRef (upval), findFirstSelectable (upval), SnappingFeedHiddenSelection (copy), T (copy), SelectedCoreObject1 (ref), SelectedObjects (copy), UseRefResult (upval), makeSelectable (copy), focusPage (copy)
				if UserInputService:GetFocusedTextBox() ~= nil or not (if p4 then GuiService.CoreGuiNavigationEnabled else GuiService.GuiNavigationEnabled) then return end
				local NextPageIndex = findNextPageIndex(PageFramesRef.current, DisplayedIndex, Step)
				local CurrentEntry = if NextPageIndex then PageFramesRef.current[NextPageIndex] else nil
				
				if NextPageIndex and CurrentEntry and CurrentEntry.Parent then
					focusPage(CurrentEntry, p4)
					UseRefResult.current.scrollToIndex(NextPageIndex)
				end
			end
			
			function UseRefResult1.current(p4)
				-- upvalues: GuiService (upval), findPageIndex (upval), PageFramesRef (upval), UseRefResult (upval), pageFrom (copy)
				local SelectedCoreObject = GuiService.SelectedCoreObject
				local SelectedObject = nil
				local Flag = nil
				
				if SelectedCoreObject then
					SelectedObject = SelectedCoreObject
					Flag = true
				else
					SelectedObject = GuiService.SelectedObject
					Flag = false
				end
				local PageIndex = findPageIndex(PageFramesRef.current, SelectedObject)
				
				if PageIndex ~= nil then
					local DisplayedIndex = UseRefResult.current.getDisplayedIndex()
					pageFrom(if PageFramesRef.current[DisplayedIndex] then DisplayedIndex else PageIndex, p4, Flag)
				end
			end
			
			local Data = nil
			local Map = {
				[true] = GuiService.SelectedCoreObject,
				[false] = GuiService.SelectedObject
			}
			
			local function onSelectionChanged(SelectedCoreObject, Key)
				-- upvalues: Map (copy), findPageIndex (upval), PageFramesRef (upval), UseRefResult (upval), UserInputService (upval), GuiService (upval), findFirstSelectable (upval), SnappingFeedHiddenSelection (copy), T (copy), SelectedCoreObject1 (ref), SelectedObjects (copy), makeSelectable (copy), focusPage (copy)
				local Entry = Map[Key]
				Map[Key] = SelectedCoreObject
				local PageIndex = findPageIndex(PageFramesRef.current, SelectedCoreObject)
				
				if PageIndex == nil then return end
				local DisplayedIndex = UseRefResult.current.getDisplayedIndex()
				local CurrentEntry = PageFramesRef.current[DisplayedIndex]
				local PageIndex1 = findPageIndex(PageFramesRef.current, Entry)
				
				if PageIndex1 == PageIndex and PageIndex ~= DisplayedIndex then return end
				if PageIndex1 ~= nil or not CurrentEntry or PageIndex == DisplayedIndex or (UserInputService:GetFocusedTextBox() ~= nil or not (if Key then GuiService.CoreGuiNavigationEnabled else GuiService.GuiNavigationEnabled)) then
					UseRefResult.current.scrollToIndex(PageIndex)
					
					return
				end
				focusPage(CurrentEntry, Key)
			end
			
			local function bringFocusOnScreen(DisplayedIndex, p4): boolean
				-- upvalues: UseRefResult (upval), PageFramesRef (upval), UserInputService (upval), GuiService (upval), findFirstSelectable (upval), SnappingFeedHiddenSelection (copy), T (copy), SelectedCoreObject1 (ref), SelectedObjects (copy), makeSelectable (copy), focusPage (copy), isNavigationEnabled (upval)
				local DisplayedIndex1 = UseRefResult.current.getDisplayedIndex()
				local CurrentEntry = PageFramesRef.current[DisplayedIndex1]
				
				if CurrentEntry == nil or DisplayedIndex == DisplayedIndex1 then
					return false
				end
				if isNavigationEnabled(p4) then
					focusPage(CurrentEntry, p4)
				end
				return true
			end
			
			local Connection = GuiService:GetPropertyChangedSignal("SelectedObject"):Connect(function()
				-- upvalues: onSelectionChanged (copy), GuiService (upval)
				onSelectionChanged(GuiService.SelectedObject, false)
			end)
			local Connection1 = GuiService:GetPropertyChangedSignal("SelectedCoreObject"):Connect(function()
				-- upvalues: onSelectionChanged (copy), GuiService (upval)
				onSelectionChanged(GuiService.SelectedCoreObject, true)
			end)
			
			local function onDirectionPressed(Step, KeyCode, InputType)
				-- upvalues: GuiService (upval), Data (ref), findPageIndex (upval), PageFramesRef (upval), UseRefResult (upval), UserInputService (upval), findFirstSelectable (upval), SnappingFeedHiddenSelection (copy), T (copy), SelectedCoreObject1 (ref), SelectedObjects (copy), RunService (upval), pageFrom (copy), makeSelectable (copy), focusPage (copy), isNavigationEnabled (upval)
				local SelectedCoreObject = GuiService.SelectedCoreObject
				local Flag = nil
				local SelectedObject = nil
				
				if SelectedCoreObject then
					SelectedObject = SelectedCoreObject
					Flag = true
				else
					SelectedObject = GuiService.SelectedObject
					Flag = false
				end
				Data = {
					isFirst = false,
					step = Step,
					keyCode = KeyCode,
					inputType = InputType,
					lastSelection = SelectedObject,
					unmovedSince = os.clock()
				}
				local PageIndex = findPageIndex(PageFramesRef.current, SelectedObject)
				
				if PageIndex == nil then return end
				local DisplayedIndex = UseRefResult.current.getDisplayedIndex()
				local CurrentEntry = PageFramesRef.current[DisplayedIndex]
				local Flag1 = nil
				
				if CurrentEntry == nil or PageIndex == DisplayedIndex then
					Flag1 = false
				else
					if isNavigationEnabled(Flag) then
						focusPage(CurrentEntry, Flag)
					end
					Flag1 = true
				end
				if Flag1 then return end
				if SelectedObject == SelectedCoreObject1 then
					RunService.Heartbeat:Once(function()
						-- upvalues: GuiService (upval), SelectedObject (copy), pageFrom (upval), PageIndex (copy), Step (copy), Flag (copy)
						local SelectedCoreObject = GuiService.SelectedCoreObject
						
						if (if SelectedCoreObject then SelectedCoreObject else GuiService.SelectedObject) == SelectedObject then
							pageFrom(PageIndex, Step, Flag)
						end
					end)
				end
			end
			
			local HeartbeatConnection = RunService.Heartbeat:Connect(function()
				-- upvalues: GuiService (upval), SelectedCoreObject1 (ref), updateSelectablePages (copy), Data (ref), findPageIndex (upval), PageFramesRef (upval), UseRefResult (upval), pageFrom (copy), isStillHeld (upval), UserInputService (upval)
				local SelectedCoreObject = GuiService.SelectedCoreObject
				local SelectedCoreObject2 = if SelectedCoreObject then SelectedCoreObject else GuiService.SelectedObject
				SelectedCoreObject1 = SelectedCoreObject2
				updateSelectablePages(SelectedCoreObject2)
				local Data1 = Data
				
				if Data1 == nil then return end
				local ClockTime = os.clock()
				local Flag = nil
				
				if SelectedCoreObject2 == Data1.lastSelection then
					if ClockTime - Data1.unmovedSince < (if Data1.isFirst then 0.25 else 0.6) then
						Flag = false
					else
						Data1.unmovedSince = ClockTime
						Data1.isFirst = false
						Flag = true
					end
				else
					Data1.lastSelection = SelectedCoreObject2
					Data1.unmovedSince = ClockTime
					Data1.isFirst = false
					Flag = false
				end
				if Data1.isReleased then
					if Flag or not Data1.isFirst then
						Data = nil
					end
					if Flag then
						local Step = Data1.step
						local SelectedCoreObject3 = GuiService.SelectedCoreObject
						local SelectedObject = nil
						local Flag1 = nil
						
						if SelectedCoreObject3 then
							SelectedObject = SelectedCoreObject3
							Flag1 = true
						else
							SelectedObject = GuiService.SelectedObject
							Flag1 = false
						end
						local PageIndex = findPageIndex(PageFramesRef.current, SelectedObject)
						
						if PageIndex == nil then return end
						local DisplayedIndex = UseRefResult.current.getDisplayedIndex()
						pageFrom(if PageFramesRef.current[DisplayedIndex] then DisplayedIndex else PageIndex, Step, Flag1)
					end
				else
					if Flag then
						if not isStillHeld(Data1, UserInputService) then
							Data = nil
							
							return
						end
						local Step = Data1.step
						local SelectedCoreObject4 = GuiService.SelectedCoreObject
						local SelectedObject = nil
						local Flag2 = nil
						
						if SelectedCoreObject4 then
							SelectedObject = SelectedCoreObject4
							Flag2 = true
						else
							SelectedObject = GuiService.SelectedObject
							Flag2 = false
						end
						local PageIndex = findPageIndex(PageFramesRef.current, SelectedObject)
						
						if PageIndex == nil then return end
						local DisplayedIndex = UseRefResult.current.getDisplayedIndex()
						pageFrom(if PageFramesRef.current[DisplayedIndex] then DisplayedIndex else PageIndex, Step, Flag2)
					end
				end
			end)
			local InputBeganConnection = UserInputService.InputBegan:Connect(function(Input)
				-- upvalues: resolvePageStep (upval), onDirectionPressed (copy), GuiService (upval), findPageIndex (upval), PageFramesRef (upval), UseRefResult (upval), pageFrom (copy)
				local ResolvePageStepResult = resolvePageStep(Input.KeyCode)
				
				if ResolvePageStepResult == nil then return end
				if ResolvePageStepResult.onlyAtEdge then
					onDirectionPressed(ResolvePageStepResult.step, Input.KeyCode, Input.UserInputType)
					
					return
				end
				local Step = ResolvePageStepResult.step
				local SelectedCoreObject = GuiService.SelectedCoreObject
				local SelectedObject = nil
				local Flag = nil
				
				if SelectedCoreObject then
					SelectedObject = SelectedCoreObject
					Flag = true
				else
					SelectedObject = GuiService.SelectedObject
					Flag = false
				end
				local PageIndex = findPageIndex(PageFramesRef.current, SelectedObject)
				
				if PageIndex ~= nil then
					local DisplayedIndex = UseRefResult.current.getDisplayedIndex()
					pageFrom(if PageFramesRef.current[DisplayedIndex] then DisplayedIndex else PageIndex, Step, Flag)
				end
			end)
			local InputChangedConnection = UserInputService.InputChanged:Connect(function(Input)
				-- upvalues: T1 (copy), Steps (copy), SelectedObjects (copy), SelectedCoreObject1 (ref), T2 (copy), Data (ref), GuiService (upval), findPageIndex (upval), PageFramesRef (upval), UseRefResult (upval), UserInputService (upval), findFirstSelectable (upval), SnappingFeedHiddenSelection (copy), T (copy), makeSelectable (copy), focusPage (copy), isNavigationEnabled (upval)
				if Input.KeyCode ~= Enum.KeyCode.Thumbstick1 then return end
				local UserInputType = Input.UserInputType
				local Y: number = Input.Position.Y
				
				if math.abs(Y) < 0.2 then
					T1[UserInputType] = true
					Steps[UserInputType] = nil
				elseif T1[UserInputType] ~= false then
					T1[UserInputType] = false
					SelectedObjects[UserInputType] = SelectedCoreObject1
				end
				local Step = if Y >= 0.7 then -1 elseif Y <= -0.7 then 1 else nil
				
				if Step == nil and Steps[UserInputType] ~= nil and T2[UserInputType] then
					SelectedObjects[UserInputType] = SelectedCoreObject1
				end
				T2[UserInputType] = Step ~= nil
				local Data1 = Data
				local IsInputTypeMatch: boolean = Data1 ~= nil and (Data1.keyCode == nil and Data1.inputType == UserInputType)
				
				if Step == nil then
					if Data1 and IsInputTypeMatch then
						if Data1.isFirst then
							Data1.isReleased = true
						else
							Data = nil
						end
					end
				elseif Data1 == nil or not IsInputTypeMatch or Data1.step ~= Step or Data1.isReleased then
					local Step1 = Steps[UserInputType]
					
					if Step1 ~= nil and Step1 ~= Step then
						SelectedObjects[UserInputType] = SelectedCoreObject1
					end
					Data = {
						keyCode = nil,
						isFirst = true,
						step = Step,
						inputType = UserInputType,
						lastSelection = SelectedObjects[UserInputType],
						unmovedSince = os.clock()
					}
					local SelectedCoreObject = GuiService.SelectedCoreObject
					local SelectedObject = nil
					local Flag = nil
					
					if SelectedCoreObject then
						SelectedObject = SelectedCoreObject
						Flag = true
					else
						SelectedObject = GuiService.SelectedObject
						Flag = false
					end
					local PageIndex = findPageIndex(PageFramesRef.current, SelectedObject)
					
					if PageIndex then
						local DisplayedIndex = UseRefResult.current.getDisplayedIndex()
						local CurrentEntry = PageFramesRef.current[DisplayedIndex]
						
						if CurrentEntry ~= nil and PageIndex ~= DisplayedIndex and isNavigationEnabled(Flag) then
							focusPage(CurrentEntry, Flag)
						end
					end
				end
				if Step ~= nil then
					Steps[UserInputType] = Step
				end
			end)
			local InputEndedConnection = UserInputService.InputEnded:Connect(function(Input)
				-- upvalues: Data (ref)
				local Data1 = Data
				
				if Data1 == nil or Input.UserInputType ~= Data1.inputType then return end
				if Input.KeyCode == Data1.keyCode then
					Data = nil
					
					return
				end
				if Data1.keyCode == nil and Input.KeyCode == Enum.KeyCode.Thumbstick1 then
					if Data1.isFirst then
						Data1.isReleased = true
						
						return
					end
					Data = nil
				end
			end)
			
			return function()
				-- upvalues: Connection (copy), Connection1 (copy), HeartbeatConnection (copy), InputBeganConnection (copy), InputChangedConnection (copy), InputEndedConnection (copy), Connections (ref), v2 (ref), Flag (ref), T (copy), SnappingFeedHiddenSelection (copy), UseRefResult1 (upval)
				Connection:Disconnect()
				Connection1:Disconnect()
				HeartbeatConnection:Disconnect()
				InputBeganConnection:Disconnect()
				InputChangedConnection:Disconnect()
				InputEndedConnection:Disconnect()
				
				for _, Connection2 in Connections do
					Connection2:Disconnect()
				end
				Connections = {}
				v2 = nil
				Flag = true
				
				for i in T do
					i.Selectable = false
					i.SelectionImageObject = nil
				end
				SnappingFeedHiddenSelection:Destroy()
				UseRefResult1.current = nil
			end
		end, { PageFramesRef })
		
		return ReactFocusNavigationModule.useEventHandlerMap(UseMemoResult, Current.scrollingFrameRef)
	end,
	resolvePageStep = resolvePageStep,
	resolveThumbstickStep = function(A: number)
		return if A >= 0.7 then -1 elseif A <= -0.7 then 1 else nil
	end,
	findNextPageIndex = findNextPageIndex,
	isStillHeld = isStillHeld,
	advanceHeld = function(p4, LastSelection, UnmovedSince): boolean
		if LastSelection ~= p4.lastSelection then
			p4.lastSelection = LastSelection
			p4.unmovedSince = UnmovedSince
			p4.isFirst = false
			
			return false
		elseif UnmovedSince - p4.unmovedSince < (if p4.isFirst then 0.25 else 0.6) then
			return false
		else
			p4.unmovedSince = UnmovedSince
			p4.isFirst = false
			
			return true
		end
	end
}