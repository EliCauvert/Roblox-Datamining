local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReactModule = require(Parent.React)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local FocusNavigationEventNameEnum = require(Parent.FocusNavigationUtils).FocusNavigationEventNameEnum
local config = {
	[Enum.KeyCode.DPadUp] = -1,
	[Enum.KeyCode.Up] = -1,
	[Enum.KeyCode.DPadDown] = 1,
	[Enum.KeyCode.Down] = 1
}
local config1 = {
	[Enum.KeyCode.PageUp] = -1,
	[Enum.KeyCode.LeftBracket] = -1,
	[Enum.KeyCode.PageDown] = 1,
	[Enum.KeyCode.RightBracket] = 1
}

local function resolvePageStep(KeyCode)
	-- upvalues: config (copy), config1 (copy)
	local Entry = config[KeyCode]
	
	if Entry then
		return { onlyAtEdge = true, step = Entry }
	else
		local Entry1 = config1[KeyCode]
		
		return if Entry1 then { onlyAtEdge = false, step = Entry1 } else nil
	end
end

local function isStillHeld(p1, UserInputService: UserInputService)
	if p1.keyCode ~= nil then
		return if p1.inputType == Enum.UserInputType.Keyboard then UserInputService:IsKeyDown(p1.keyCode) else UserInputService:IsGamepadButtonDown(p1.inputType, p1.keyCode)
	end
	for _, Input in UserInputService:GetGamepadState(p1.inputType) do
		if Input.KeyCode == Enum.KeyCode.Thumbstick1 then
			local Y: number = Input.Position.Y
			
			return (if Y >= 0.7 then -1 elseif Y <= -0.7 then 1 else nil) == p1.step
		end
	end
	return false
end

local function findNextPageIndex(Current, p2, p3)
	local v1 = nil
	
	for i in Current do
		local v2 = (i - p2) * p3
		
		if v2 > 0 and (v1 == nil or v2 < (v1 - p2) * p3) then
			v1 = i
		end
	end
	return v1
end

local function _()
	-- upvalues: GuiService (copy)
	local SelectedCoreObject = GuiService.SelectedCoreObject
	
	if SelectedCoreObject then
		return SelectedCoreObject, true
	else
		return GuiService.SelectedObject, false
	end
end

local _ = function(p4)
	-- upvalues: UserInputService (copy), GuiService (copy)
	return UserInputService:GetFocusedTextBox() == nil and (if p4 then GuiService.CoreGuiNavigationEnabled else GuiService.GuiNavigationEnabled)
end

local _ = function(SelectedCoreObject, p4)
	-- upvalues: GuiService (copy)
	if p4 then
		GuiService.SelectedCoreObject = SelectedCoreObject
		
		return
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

local function findFirstSelectable(CurrentEntry)
	-- upvalues: isShownWithin (copy)
	local Frame = nil
	
	for _, Gui in CurrentEntry:GetDescendants() do
		if Gui:IsA("GuiObject") and Gui.Selectable and isShownWithin(Gui, CurrentEntry) and (Frame == nil or Gui.AbsolutePosition.Y < Frame.AbsolutePosition.Y or Gui.AbsolutePosition.Y == Frame.AbsolutePosition.Y and Gui.AbsolutePosition.X < Frame.AbsolutePosition.X) then
			Frame = Gui
		end
	end
	return Frame
end

return {
	useSnappingFeedFocusPaging = function(Current)
		-- upvalues: ReactModule (copy), FocusNavigationEventNameEnum (copy), GuiService (copy), findFirstSelectable (copy), UserInputService (copy), findNextPageIndex (copy), findPageIndex (copy), RunService (copy), isStillHeld (copy), resolvePageStep (copy), ReactFocusNavigationModule (copy)
		local PageFramesRef = Current.pageFramesRef
		local UseRefResult = ReactModule.useRef(Current)
		UseRefResult.current = Current
		local UseRefResult1 = ReactModule.useRef(nil)
		local UseMemoResult = ReactModule.useMemo(function()
			-- upvalues: UseRefResult1 (copy), FocusNavigationEventNameEnum (upval)
			local function _(p4)
				-- upvalues: UseRefResult1 (upval)
				return function(p5)
					-- upvalues: UseRefResult1 (upval), p4 (copy)
					p5:cancel()
					local EventData = p5.eventData
					
					if EventData and EventData.UserInputState == Enum.UserInputState.End and EventData.UserInputType ~= Enum.UserInputType.Keyboard then
						local CurrentFunction: (any) -> () = UseRefResult1.current
						
						if CurrentFunction then
							CurrentFunction(p4)
						end
					end
				end
			end
			
			local v3 = -1
			local config = {
				handler = function(p4)
					-- upvalues: UseRefResult1 (upval), v3 (copy)
					p4:cancel()
					local EventData = p4.eventData
					
					if EventData and EventData.UserInputState == Enum.UserInputState.End and EventData.UserInputType ~= Enum.UserInputType.Keyboard then
						local CurrentFunction: (any) -> () = UseRefResult1.current
						
						if CurrentFunction then
							CurrentFunction(v3)
						end
					end
				end
			}
			local v4 = 1
			
			return {
				[FocusNavigationEventNameEnum.ScrollUp] = config,
				[FocusNavigationEventNameEnum.ScrollDown] = {
					handler = function(p4)
						-- upvalues: UseRefResult1 (upval), v4 (copy)
						p4:cancel()
						local EventData = p4.eventData
						
						if EventData and EventData.UserInputState == Enum.UserInputState.End and EventData.UserInputType ~= Enum.UserInputType.Keyboard then
							local CurrentFunction: (any) -> () = UseRefResult1.current
							
							if CurrentFunction then
								CurrentFunction(v4)
							end
						end
					end
				}
			}
		end, {})
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult (copy), PageFramesRef (copy), GuiService (upval), findFirstSelectable (upval), UserInputService (upval), findNextPageIndex (upval), findPageIndex (upval), UseRefResult1 (copy), RunService (upval), isStillHeld (upval), resolvePageStep (upval)
			local function getDisplayedPage()
				-- upvalues: UseRefResult (upval), PageFramesRef (upval)
				local DisplayedIndex = UseRefResult.current.getDisplayedIndex()
				
				return DisplayedIndex, PageFramesRef.current[DisplayedIndex]
			end
			
			local t = {}
			local SnappingFeedHiddenSelection = Instance.new("Frame")
			SnappingFeedHiddenSelection.Name = "SnappingFeedHiddenSelection"
			SnappingFeedHiddenSelection.BackgroundTransparency = 1
			SnappingFeedHiddenSelection.BorderSizePixel = 0
			SnappingFeedHiddenSelection.Size = UDim2.fromScale(1, 1)
			
			local function _(Key)
				-- upvalues: SnappingFeedHiddenSelection (copy), t (copy)
				Key.Selectable = true
				Key.SelectionImageObject = SnappingFeedHiddenSelection
				t[Key] = true
			end
			
			local SelectedCoreObject = GuiService.SelectedCoreObject
			local SelectedCoreObject1 = if SelectedCoreObject then SelectedCoreObject else GuiService.SelectedObject
			local SelectedCoreObjects = {}
			local t1 = {}
			local Steps = {}
			local t2 = {}
			
			local _ = function(Key, p4)
				-- upvalues: findFirstSelectable (upval), SnappingFeedHiddenSelection (copy), t (copy), GuiService (upval), SelectedCoreObject1 (ref), SelectedCoreObjects (copy)
				local FirstSelectable = findFirstSelectable(Key)
				
				if FirstSelectable == nil then
					Key.Selectable = true
					Key.SelectionImageObject = SnappingFeedHiddenSelection
					t[Key] = true
				end
				local FirstSelectable1 = FirstSelectable or Key
				
				if p4 then
					GuiService.SelectedCoreObject = FirstSelectable1
				else
					GuiService.SelectedObject = FirstSelectable1
				end
				SelectedCoreObject1 = FirstSelectable1
				
				for selectedCoreObject in SelectedCoreObjects do
					SelectedCoreObjects[selectedCoreObject] = FirstSelectable1
				end
			end
			
			local v3 = nil
			local v4 = false
			local Flag = true
			local v5 = -1e999
			local List = {}
			
			local function markWatchedPageStale()
				-- upvalues: Flag (ref)
				Flag = true
			end
			
			local function watch(p5)
				-- upvalues: List (ref), v3 (ref), Flag (ref), markWatchedPageStale (copy)
				for _, Connection in List do
					Connection:Disconnect()
				end
				List = {}
				v3 = p5
				Flag = true
				
				if p5 then
					table.insert(List, p5.DescendantAdded:Connect(markWatchedPageStale))
					table.insert(List, p5.DescendantRemoving:Connect(markWatchedPageStale))
				end
			end
			
			local function updateSelectablePages(SelectedObject)
				-- upvalues: UserInputService (upval), getDisplayedPage (copy), v3 (ref), watch (copy), Flag (ref), v5 (ref), v4 (ref), findFirstSelectable (upval), SnappingFeedHiddenSelection (copy), t (copy)
				local Selected = if UserInputService:GetLastInputType() ~= Enum.UserInputType.Touch then select(2, getDisplayedPage()) else nil
				
				if Selected ~= v3 then
					watch(Selected)
				end
				local ClockTime = os.clock()
				
				if v3 and (Flag or ClockTime - v5 >= 0.25) then
					Flag = false
					v5 = ClockTime
					v4 = findFirstSelectable(v3) == nil
				end
				local v6 = if v4 then v3 else nil
				
				if v6 then
					v6.Selectable = true
					v6.SelectionImageObject = SnappingFeedHiddenSelection
					t[v6] = true
				end
				for i in t do
					if i ~= SelectedObject and i ~= v6 then
						i.Selectable = false
						i.SelectionImageObject = nil
						t[i] = nil
					end
				end
			end
			
			local function pageFrom(DisplayedIndex, Step, p6)
				-- upvalues: UserInputService (upval), GuiService (upval), findNextPageIndex (upval), PageFramesRef (upval), findFirstSelectable (upval), SnappingFeedHiddenSelection (copy), t (copy), SelectedCoreObject1 (ref), SelectedCoreObjects (copy), UseRefResult (upval)
				if UserInputService:GetFocusedTextBox() ~= nil or not (if p6 then GuiService.CoreGuiNavigationEnabled else GuiService.GuiNavigationEnabled) then return end
				local NextPageIndex = findNextPageIndex(PageFramesRef.current, DisplayedIndex, Step)
				local CurrentEntry = if NextPageIndex then PageFramesRef.current[NextPageIndex] else nil
				
				if NextPageIndex and CurrentEntry and CurrentEntry.Parent then
					local FirstSelectable = findFirstSelectable(CurrentEntry)
					
					if FirstSelectable == nil then
						CurrentEntry.Selectable = true
						CurrentEntry.SelectionImageObject = SnappingFeedHiddenSelection
						t[CurrentEntry] = true
					end
					local FirstSelectable1 = FirstSelectable or CurrentEntry
					
					if p6 then
						GuiService.SelectedCoreObject = FirstSelectable1
					else
						GuiService.SelectedObject = FirstSelectable1
					end
					SelectedCoreObject1 = FirstSelectable1
					
					for selectedCoreObject in SelectedCoreObjects do
						SelectedCoreObjects[selectedCoreObject] = FirstSelectable1
					end
					UseRefResult.current.scrollToIndex(NextPageIndex)
				end
			end
			
			function UseRefResult1.current(p7)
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
					pageFrom(if PageFramesRef.current[DisplayedIndex] then DisplayedIndex else PageIndex, p7, Flag)
					
					return
				end
			end
			
			local Config = nil
			local config = {
				[true] = GuiService.SelectedCoreObject,
				[false] = GuiService.SelectedObject
			}
			
			local function onSelectionChanged(SelectedCoreObject, Key)
				-- upvalues: config (copy), findPageIndex (upval), PageFramesRef (upval), UseRefResult (upval), UserInputService (upval), GuiService (upval), findFirstSelectable (upval), SnappingFeedHiddenSelection (copy), t (copy), SelectedCoreObject1 (ref), SelectedCoreObjects (copy)
				local Entry = config[Key]
				config[Key] = SelectedCoreObject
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
				local FirstSelectable = findFirstSelectable(CurrentEntry)
				
				if FirstSelectable == nil then
					CurrentEntry.Selectable = true
					CurrentEntry.SelectionImageObject = SnappingFeedHiddenSelection
					t[CurrentEntry] = true
				end
				local FirstSelectable1 = FirstSelectable or CurrentEntry
				
				if Key then
					GuiService.SelectedCoreObject = FirstSelectable1
				else
					GuiService.SelectedObject = FirstSelectable1
				end
				SelectedCoreObject1 = FirstSelectable1
				
				for selectedCoreObject in SelectedCoreObjects do
					SelectedCoreObjects[selectedCoreObject] = FirstSelectable1
				end
			end
			
			local _ = function(DisplayedIndex, p7): boolean
				-- upvalues: UseRefResult (upval), PageFramesRef (upval), UserInputService (upval), GuiService (upval), findFirstSelectable (upval), SnappingFeedHiddenSelection (copy), t (copy), SelectedCoreObject1 (ref), SelectedCoreObjects (copy)
				local DisplayedIndex1 = UseRefResult.current.getDisplayedIndex()
				local CurrentEntry = PageFramesRef.current[DisplayedIndex1]
				
				if CurrentEntry == nil or DisplayedIndex == DisplayedIndex1 then
					return false
				end
				if UserInputService:GetFocusedTextBox() == nil and (if p7 then GuiService.CoreGuiNavigationEnabled else GuiService.GuiNavigationEnabled) then
					local FirstSelectable = findFirstSelectable(CurrentEntry)
					
					if FirstSelectable == nil then
						CurrentEntry.Selectable = true
						CurrentEntry.SelectionImageObject = SnappingFeedHiddenSelection
						t[CurrentEntry] = true
					end
					local FirstSelectable1 = FirstSelectable or CurrentEntry
					
					if p7 then
						GuiService.SelectedCoreObject = FirstSelectable1
					else
						GuiService.SelectedObject = FirstSelectable1
					end
					SelectedCoreObject1 = FirstSelectable1
					
					for selectedCoreObject in SelectedCoreObjects do
						SelectedCoreObjects[selectedCoreObject] = FirstSelectable1
					end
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
				-- upvalues: GuiService (upval), Config (ref), findPageIndex (upval), PageFramesRef (upval), UseRefResult (upval), UserInputService (upval), findFirstSelectable (upval), SnappingFeedHiddenSelection (copy), t (copy), SelectedCoreObject1 (ref), SelectedCoreObjects (copy), RunService (upval), pageFrom (copy)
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
				Config = {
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
					if UserInputService:GetFocusedTextBox() == nil and (if Flag then GuiService.CoreGuiNavigationEnabled else GuiService.GuiNavigationEnabled) then
						local FirstSelectable = findFirstSelectable(CurrentEntry)
						
						if FirstSelectable == nil then
							CurrentEntry.Selectable = true
							CurrentEntry.SelectionImageObject = SnappingFeedHiddenSelection
							t[CurrentEntry] = true
						end
						local FirstSelectable1 = FirstSelectable or CurrentEntry
						
						if Flag then
							GuiService.SelectedCoreObject = FirstSelectable1
						else
							GuiService.SelectedObject = FirstSelectable1
						end
						SelectedCoreObject1 = FirstSelectable1
						
						for selectedCoreObject in SelectedCoreObjects do
							SelectedCoreObjects[selectedCoreObject] = FirstSelectable1
						end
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
					
					return
				end
			end
			
			local HeartbeatConnection = RunService.Heartbeat:Connect(function()
				-- upvalues: GuiService (upval), SelectedCoreObject1 (ref), updateSelectablePages (copy), Config (ref), findPageIndex (upval), PageFramesRef (upval), UseRefResult (upval), pageFrom (copy), isStillHeld (upval), UserInputService (upval)
				local SelectedCoreObject = GuiService.SelectedCoreObject
				local SelectedCoreObject2 = if SelectedCoreObject then SelectedCoreObject else GuiService.SelectedObject
				SelectedCoreObject1 = SelectedCoreObject2
				updateSelectablePages(SelectedCoreObject2)
				local Config1 = Config
				
				if Config1 == nil then return end
				local ClockTime = os.clock()
				local Flag = nil
				
				if SelectedCoreObject2 == Config1.lastSelection then
					if ClockTime - Config1.unmovedSince < (if Config1.isFirst then 0.25 else 0.6) then
						Flag = false
					else
						Config1.unmovedSince = ClockTime
						Config1.isFirst = false
						Flag = true
					end
				else
					Config1.lastSelection = SelectedCoreObject2
					Config1.unmovedSince = ClockTime
					Config1.isFirst = false
					Flag = false
				end
				if Config1.isReleased then
					if Flag or not Config1.isFirst then
						Config = nil
					end
					if Flag then
						local Step = Config1.step
						local SelectedCoreObject1 = GuiService.SelectedCoreObject
						local SelectedObject = nil
						local Flag1 = nil
						
						if SelectedCoreObject1 then
							SelectedObject = SelectedCoreObject1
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
					return
				else
					if Flag then
						if not isStillHeld(Config1, UserInputService) then
							Config = nil
							
							return
						end
						local Step = Config1.step
						local SelectedCoreObject3 = GuiService.SelectedCoreObject
						local SelectedObject = nil
						local Flag2 = nil
						
						if SelectedCoreObject3 then
							SelectedObject = SelectedCoreObject3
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
					
					return
				end
			end)
			local InputChangedConnection = UserInputService.InputChanged:Connect(function(Input)
				-- upvalues: t1 (copy), Steps (copy), SelectedCoreObjects (copy), SelectedCoreObject1 (ref), t2 (copy), Config (ref), GuiService (upval), findPageIndex (upval), PageFramesRef (upval), UseRefResult (upval), UserInputService (upval), findFirstSelectable (upval), SnappingFeedHiddenSelection (copy), t (copy)
				if Input.KeyCode ~= Enum.KeyCode.Thumbstick1 then return end
				local UserInputType = Input.UserInputType
				local Y: number = Input.Position.Y
				
				if math.abs(Y) < 0.2 then
					t1[UserInputType] = true
					Steps[UserInputType] = nil
				elseif t1[UserInputType] ~= false then
					t1[UserInputType] = false
					SelectedCoreObjects[UserInputType] = SelectedCoreObject1
				end
				local Step = if Y >= 0.7 then -1 elseif Y <= -0.7 then 1 else nil
				
				if Step == nil and Steps[UserInputType] ~= nil and t2[UserInputType] then
					SelectedCoreObjects[UserInputType] = SelectedCoreObject1
				end
				t2[UserInputType] = Step ~= nil
				local Config1 = Config
				local IsInputTypeMatch: boolean = Config1 ~= nil and (Config1.keyCode == nil and Config1.inputType == UserInputType)
				
				if Step == nil then
					if Config1 and IsInputTypeMatch then
						if Config1.isFirst then
							Config1.isReleased = true
						else
							Config = nil
						end
					end
				elseif Config1 == nil or not IsInputTypeMatch or Config1.step ~= Step or Config1.isReleased then
					local Step1 = Steps[UserInputType]
					
					if Step1 ~= nil and Step1 ~= Step then
						SelectedCoreObjects[UserInputType] = SelectedCoreObject1
					end
					Config = {
						keyCode = nil,
						isFirst = true,
						step = Step,
						inputType = UserInputType,
						lastSelection = SelectedCoreObjects[UserInputType],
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
						
						if CurrentEntry ~= nil and PageIndex ~= DisplayedIndex and (UserInputService:GetFocusedTextBox() == nil and (if Flag then GuiService.CoreGuiNavigationEnabled else GuiService.GuiNavigationEnabled)) then
							local FirstSelectable = findFirstSelectable(CurrentEntry)
							
							if FirstSelectable == nil then
								CurrentEntry.Selectable = true
								CurrentEntry.SelectionImageObject = SnappingFeedHiddenSelection
								t[CurrentEntry] = true
							end
							local FirstSelectable1 = FirstSelectable or CurrentEntry
							
							if Flag then
								GuiService.SelectedCoreObject = FirstSelectable1
							else
								GuiService.SelectedObject = FirstSelectable1
							end
							SelectedCoreObject1 = FirstSelectable1
							
							for selectedCoreObject in SelectedCoreObjects do
								SelectedCoreObjects[selectedCoreObject] = FirstSelectable1
							end
						end
					end
				end
				if Step ~= nil then
					Steps[UserInputType] = Step
				end
			end)
			local InputEndedConnection = UserInputService.InputEnded:Connect(function(Input)
				-- upvalues: Config (ref)
				local Config1 = Config
				
				if Config1 == nil or Input.UserInputType ~= Config1.inputType then return end
				if Input.KeyCode == Config1.keyCode then
					Config = nil
					
					return
				end
				if Config1.keyCode == nil and Input.KeyCode == Enum.KeyCode.Thumbstick1 then
					if Config1.isFirst then
						Config1.isReleased = true
						
						return
					end
					Config = nil
				end
			end)
			
			return function()
				-- upvalues: Connection (copy), Connection1 (copy), HeartbeatConnection (copy), InputBeganConnection (copy), InputChangedConnection (copy), InputEndedConnection (copy), List (ref), v3 (ref), Flag (ref), t (copy), SnappingFeedHiddenSelection (copy), UseRefResult1 (upval)
				Connection:Disconnect()
				Connection1:Disconnect()
				HeartbeatConnection:Disconnect()
				InputBeganConnection:Disconnect()
				InputChangedConnection:Disconnect()
				InputEndedConnection:Disconnect()
				
				for _, Connection2 in List do
					Connection2:Disconnect()
				end
				List = {}
				v3 = nil
				Flag = true
				
				for i in t do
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
	resolveThumbstickStep = function(p8: number)
		return if p8 >= 0.7 then -1 elseif p8 <= -0.7 then 1 else nil
	end,
	findNextPageIndex = findNextPageIndex,
	isStillHeld = isStillHeld,
	advanceHeld = function(p8, LastSelection, UnmovedSince): boolean
		if LastSelection ~= p8.lastSelection then
			p8.lastSelection = LastSelection
			p8.unmovedSince = UnmovedSince
			p8.isFirst = false
			
			return false
		elseif UnmovedSince - p8.unmovedSince < (if p8.isFirst then 0.25 else 0.6) then
			return false
		else
			p8.unmovedSince = UnmovedSince
			p8.isFirst = false
			
			return true
		end
	end
}