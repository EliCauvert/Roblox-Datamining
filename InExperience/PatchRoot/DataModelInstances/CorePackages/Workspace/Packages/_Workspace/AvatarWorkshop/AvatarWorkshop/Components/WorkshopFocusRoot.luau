local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local GuiService = game:GetService("GuiService")
local ReactModule = require(Parent.React)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local BindBackActionModule = require(AvatarWorkshop.Utils.bindBackAction)
local WorkshopDialogRegistryModule = require(AvatarWorkshop.Utils.workshopDialogRegistry)
local UseFocusRootFunction = FocusNavigationUtilsModule.useFocusRoot
local UseLastInputModeFunction = FocusNavigationUtilsModule.useLastInputMode
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local UseMostRecentOrDefaultFocusBehaviorFunction = ReactFocusNavigationModule.useMostRecentOrDefaultFocusBehavior

local function isFocusable(Object, Gui): boolean
	if not Object:IsA("GuiButton") and not Object:IsA("TextBox") or not Object.Selectable then
		return false
	end
	local Gui1 = Object
	while Gui1 and Gui1 ~= Gui do
		if Gui1:IsA("GuiObject") and not Gui1.Visible then
			return false
		end
		Gui1 = Gui1.Parent
	end
	return true
end

local function useFirstSelectable(Content, PageKey)
	-- upvalues: ReactModule (copy), isFocusable (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseStateResult2 (copy)
		return UseStateResult2
	end, { UseStateResult2 })
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy), Content (copy), isFocusable (upval)
		UseMemoResult(nil)
		
		if Content then
			local AncestryChangedConnection = nil
			
			local function _()
				-- upvalues: AncestryChangedConnection (ref)
				if AncestryChangedConnection then
					AncestryChangedConnection:Disconnect()
					AncestryChangedConnection = nil
				end
			end
			
			local function findTarget()
				-- upvalues: AncestryChangedConnection (ref), Content (upval), isFocusable (upval), UseMemoResult (upval), findTarget (copy)
				if AncestryChangedConnection then
					AncestryChangedConnection:Disconnect()
					AncestryChangedConnection = nil
				end
				for _, descendant in Content:GetDescendants() do
					if isFocusable(descendant, Content) then
						UseMemoResult(descendant)
						AncestryChangedConnection = descendant.AncestryChanged:Connect(function()
							-- upvalues: UseMemoResult (upval), findTarget (upval)
							UseMemoResult(nil)
							findTarget()
						end)
						
						return
					end
				end
				UseMemoResult(nil)
			end
			
			findTarget()
			local DescendantAddedConnection = Content.DescendantAdded:Connect(function()
				-- upvalues: AncestryChangedConnection (ref), findTarget (copy)
				if not AncestryChangedConnection then
					findTarget()
				end
			end)
			
			return function()
				-- upvalues: AncestryChangedConnection (ref), DescendantAddedConnection (copy)
				if AncestryChangedConnection then
					AncestryChangedConnection:Disconnect()
					AncestryChangedConnection = nil
				end
				DescendantAddedConnection:Disconnect()
			end
		else
			return nil
		end
	end, { Content, PageKey, UseMemoResult })
	
	return UseStateResult
end

return function(p1)
	-- upvalues: ReactModule (copy), BindBackActionModule (copy), WorkshopDialogRegistryModule (copy), GuiService (copy), UseFocusRootFunction (copy), FocusNavigableSurfaceIdentifierEnum (copy), UseMostRecentOrDefaultFocusBehaviorFunction (copy), useFirstSelectable (copy), UseLastInputModeFunction (copy)
	local UseRefResult = ReactModule.useRef(p1.onBack)
	UseRefResult.current = p1.onBack
	local UseRefResult1 = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: BindBackActionModule (upval), WorkshopDialogRegistryModule (upval), UseRefResult (copy), GuiService (upval), UseRefResult1 (copy)
		return BindBackActionModule(function()
			-- upvalues: WorkshopDialogRegistryModule (upval), UseRefResult (upval)
			local TopResult = WorkshopDialogRegistryModule.top()
			
			if not TopResult then
				UseRefResult.current()
			elseif TopResult.onClose then
				TopResult.onClose()
				
				return
			end
		end, function(): boolean
			-- upvalues: WorkshopDialogRegistryModule (upval), GuiService (upval), UseRefResult1 (upval)
			local Selection = WorkshopDialogRegistryModule.getSelection()
			
			if Selection == nil and GuiService.MenuIsOpen then
				return false
			else
				local Current = UseRefResult1.current
				local TopResult = WorkshopDialogRegistryModule.top()
				local IsDescendantOf = TopResult ~= nil and (Selection ~= nil and Selection:IsDescendantOf(TopResult.dialog))
				
				return if Selection == nil or IsDescendantOf or Current ~= nil and Selection:IsDescendantOf(Current) then TopResult ~= nil or Current ~= nil else false
			end
		end)
	end, {})
	local UseMostRecentOrDefaultFocusBehaviorResult, UseMostRecentOrDefaultFocusBehaviorResult2 = UseMostRecentOrDefaultFocusBehaviorFunction((UseFocusRootFunction({
		shouldRestoreFocus = false,
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay
	})))
	local UseFirstSelectableResult = useFirstSelectable(p1.content, p1.pageKey)
	local UseLastInputModeResult = UseLastInputModeFunction()
	ReactModule.useEffect(function()
		-- upvalues: UseMostRecentOrDefaultFocusBehaviorResult (copy), UseFirstSelectableResult (copy)
		UseMostRecentOrDefaultFocusBehaviorResult(UseFirstSelectableResult)
	end, {
		UseMostRecentOrDefaultFocusBehaviorResult,
		UseFirstSelectableResult
	})
	ReactModule.useEffect(function()
		-- upvalues: WorkshopDialogRegistryModule (upval), UseLastInputModeResult (copy)
		return WorkshopDialogRegistryModule.setIsGamepadActive(function(): boolean
			-- upvalues: UseLastInputModeResult (upval)
			return UseLastInputModeResult == "Focus"
		end)
	end, { UseLastInputModeResult })
	local UseRefResult2 = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: GuiService (upval), UseRefResult1 (copy), p1 (copy), UseRefResult2 (copy)
		local function remember()
			-- upvalues: GuiService (upval), UseRefResult1 (upval), p1 (upval), UseRefResult2 (upval)
			local SelectedCoreObject = GuiService.SelectedCoreObject
			local Current = UseRefResult1.current
			local Content = p1.content
			
			if SelectedCoreObject and Current and Content and SelectedCoreObject:IsDescendantOf(Content) then
				UseRefResult2.current = SelectedCoreObject
			end
		end
		
		local SelectedCoreObject = GuiService.SelectedCoreObject
		local Current = UseRefResult1.current
		local Content = p1.content
		
		if SelectedCoreObject and Current and Content and SelectedCoreObject:IsDescendantOf(Content) then
			UseRefResult2.current = SelectedCoreObject
		end
		local Connection = GuiService:GetPropertyChangedSignal("SelectedCoreObject"):Connect(remember)
		
		return function()
			-- upvalues: Connection (copy)
			Connection:Disconnect()
		end
	end, { p1.content })
	
	local function focusPageTarget()
		-- upvalues: UseLastInputModeResult (copy), WorkshopDialogRegistryModule (upval), UseRefResult1 (copy), p1 (copy), UseRefResult2 (copy), GuiService (upval), UseFirstSelectableResult (copy)
		if UseLastInputModeResult ~= "Focus" or WorkshopDialogRegistryModule.isRestoring() then return end
		local Selection = WorkshopDialogRegistryModule.getSelection()
		local TopResult = WorkshopDialogRegistryModule.top()
		
		if TopResult then
			local Current = UseRefResult1.current
			local IsDescendantOf = Selection ~= nil and Selection:IsDescendantOf(TopResult.dialog)
			
			if (Selection == nil or Current ~= nil and Selection:IsDescendantOf(Current)) and not IsDescendantOf then
				WorkshopDialogRegistryModule.focusFirstControl(TopResult.dialog)
				
				return
			end
		elseif Selection == nil and p1.content then
			local Current = UseRefResult2.current
			
			if Current and Current:IsDescendantOf(p1.content) then
				GuiService.SelectedCoreObject = Current
				
				return
			end
			if UseFirstSelectableResult and UseFirstSelectableResult:IsDescendantOf(p1.content) then
				GuiService.SelectedCoreObject = UseFirstSelectableResult
			end
		end
	end
	
	ReactModule.useEffect(function()
		-- upvalues: focusPageTarget (copy)
		focusPageTarget()
	end, { UseFirstSelectableResult, UseLastInputModeResult })
	ReactModule.useEffect(function()
		-- upvalues: GuiService (upval), focusPageTarget (copy), WorkshopDialogRegistryModule (upval)
		local Connection = GuiService:GetPropertyChangedSignal("SelectedCoreObject"):Connect(focusPageTarget)
		local SubscribeResult = WorkshopDialogRegistryModule.subscribe(focusPageTarget)
		
		return function()
			-- upvalues: Connection (copy), SubscribeResult (copy)
			Connection:Disconnect()
			SubscribeResult()
		end
	end, {
		UseFirstSelectableResult,
		UseLastInputModeResult,
		p1.content
	})
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		SelectionGroup = true,
		ref = ReactModule.useCallback(function(Current)
			-- upvalues: UseRefResult1 (copy), UseMostRecentOrDefaultFocusBehaviorResult2 (copy)
			UseRefResult1.current = Current
			
			if typeof(UseMostRecentOrDefaultFocusBehaviorResult2) == "function" then
				UseMostRecentOrDefaultFocusBehaviorResult2(Current)
				
				return
			end
			if typeof(UseMostRecentOrDefaultFocusBehaviorResult2) == "table" then
				UseMostRecentOrDefaultFocusBehaviorResult2.current = Current
			end
		end, { UseMostRecentOrDefaultFocusBehaviorResult2 }),
		Size = UDim2.fromScale(1, 1),
		SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
		SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
		SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
		SelectionBehaviorRight = Enum.SelectionBehavior.Stop
	}, p1.children)
end