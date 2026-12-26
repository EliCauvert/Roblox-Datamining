-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.3ms ]]

local UserInputService = game:GetService("UserInputService")
local SocialCommon = script:FindFirstAncestor("SocialCommon")
local Parent = SocialCommon.Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.Foundation)
local IsTenFootInterfaceFunction = require(Parent.AppCommonLib).isTenFootInterface
local FFlagAppChatSearchFieldReleaseFocusOnConsoleKeyboardModule = require(SocialCommon.Flags.FFlagAppChatSearchFieldReleaseFocusOnConsoleKeyboard)
local InputHandlersModule = require(Parent.InputHandlers)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local FocusNavigationEventNameEnum = require(Parent.FocusNavigationUtils).FocusNavigationEventNameEnum
local _ = require(script.Parent.SearchFieldView)

return function(Frame)
	-- upvalues: ReactModule (copy), InputHandlersModule (copy), ReactFocusNavigationModule (copy), FocusNavigationEventNameEnum (copy), UserInputService (copy), FFlagAppChatSearchFieldReleaseFocusOnConsoleKeyboardModule (copy), IsTenFootInterfaceFunction (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local OnExitFunction = Frame.onExit
	local OnChangedFunction = Frame.onChanged
	local UseRefResult1 = ReactModule.useRef(Enum.KeyCode.None)
	local UseRefResult2 = ReactModule.useRef(false)
	local UseResult = ReactModule.useCallback(function(Input)
		-- upvalues: UseRefResult1 (copy), UseRefResult2 (copy)
		UseRefResult1.current = if Input then Input.KeyCode else Enum.KeyCode.None
		UseRefResult2.current = false
	end, {})
	local UseResult1 = ReactModule.useCallback(InputHandlersModule.onRelease(function(p1)
		-- upvalues: UseRefResult1 (copy), OnExitFunction (copy)
		local Current = UseRefResult1.current
		local IsKeyCodeMatch: boolean = Current ~= Enum.KeyCode.None and (p1.eventData ~= nil and p1.eventData.KeyCode == Current)
		
		if not IsKeyCodeMatch and OnExitFunction == nil then return end
		p1:cancel()
		
		if IsKeyCodeMatch then
			UseRefResult1.current = Enum.KeyCode.None
		else
			OnExitFunction()
		end
	end), { OnExitFunction or false })
	local UseRefResult3 = ReactModule.useRef(nil)
	local UseEventResult = ReactFocusNavigationModule.useEventHandler(FocusNavigationEventNameEnum.NavigateBack, UseResult1, nil, UseRefResult3)
	local UseResult2 = ReactModule.useCallback(function(): boolean
		-- upvalues: UserInputService (upval), UseRefResult3 (copy)
		local FocusedTextBox = UserInputService:GetFocusedTextBox()
		local Current = UseRefResult3.current
		
		if FocusedTextBox and Current and not FocusedTextBox:IsDescendantOf(Current) then
			FocusedTextBox:ReleaseFocus()
			
			return true
		else
			return false
		end
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UserInputService (upval), UseRefResult3 (copy), UseResult2 (copy), UseRefResult (copy)
		local InputBeganConnection = UserInputService.InputBegan:Connect(function(Input)
			-- upvalues: UseRefResult3 (upval), UserInputService (upval), UseResult2 (upval), UseRefResult (upval)
			local Current = UseRefResult3.current
			local FocusedTextBox = UserInputService:GetFocusedTextBox()
			
			if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch or not Current or not FocusedTextBox or FocusedTextBox:IsDescendantOf(Current) then return end
			local BasePlayerGui = Current:FindFirstAncestorWhichIsA("BasePlayerGui")
			
			if not BasePlayerGui then return end
			for _, Value in BasePlayerGui:GetGuiObjectsAtPosition(Input.Position.X, Input.Position.Y) do
				if Value.Active then
					if Value:IsDescendantOf(Current) and UseResult2() and UseRefResult.current then
						UseRefResult.current.focus()
					end
					break
				end
			end
		end)
		
		return function()
			-- upvalues: InputBeganConnection (copy)
			InputBeganConnection:Disconnect()
		end
	end, { UseResult2 })
	local UseFocusGuiObjectResult = ReactFocusNavigationModule.useFocusGuiObject()
	local UseContextResult = ReactModule.useContext(ReactFocusNavigationModule.FocusNavigationContext)
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult3 (copy), UseContextResult (copy), UseFocusGuiObjectResult (copy)
		if UseRefResult3.current and UseContextResult and UseContextResult.focusedGuiObject:getValue() ~= nil then
			UseFocusGuiObjectResult(UseRefResult3.current)
		end
	end, { UseFocusGuiObjectResult, UseContextResult })
	local UseResult4 = ReactModule.useCallback(function(p1)
		-- upvalues: UseResult3 (copy), FFlagAppChatSearchFieldReleaseFocusOnConsoleKeyboardModule (upval), IsTenFootInterfaceFunction (upval), UseRefResult2 (copy), UseRefResult (copy), OnChangedFunction (copy)
		if p1 == "" then
			UseResult3()
			
			if not (FFlagAppChatSearchFieldReleaseFocusOnConsoleKeyboardModule and IsTenFootInterfaceFunction()) then
				UseRefResult2.current = true
				
				if UseRefResult.current then
					UseRefResult.current.focus()
				end
			end
		end
		OnChangedFunction(p1)
	end, { OnChangedFunction, UseResult3 })
	local OnFocusGainedFunction = Frame.onFocusGained
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult2 (copy), OnFocusGainedFunction (copy)
		if UseRefResult2.current then
			UseRefResult2.current = false
			
			return
		end
		if OnFocusGainedFunction then
			OnFocusGainedFunction()
		end
	end, { OnFocusGainedFunction })
	
	if FFlagAppChatSearchFieldReleaseFocusOnConsoleKeyboardModule and IsTenFootInterfaceFunction() then
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult3 (copy)
			local Current = UseRefResult3.current
			
			if Current == nil then return end
			local TextBox = Current:FindFirstChildWhichIsA("TextBox", true)
			
			if TextBox == nil then return end
			local ReturnPressedFromOnScreenKeyboardConnection = TextBox.ReturnPressedFromOnScreenKeyboard:Connect(function()
				-- upvalues: TextBox (copy)
				TextBox:ReleaseFocus()
			end)
			
			return function()
				-- upvalues: ReturnPressedFromOnScreenKeyboardConnection (copy)
				ReturnPressedFromOnScreenKeyboardConnection:Disconnect()
			end
		end, {})
	end
	local ShouldAutoFocus = Frame.shouldAutoFocus or false
	ReactModule.useEffect(function()
		-- upvalues: ShouldAutoFocus (copy), UseResult3 (copy), UseResult2 (copy), UseRefResult (copy)
		if ShouldAutoFocus then
			UseResult3()
			UseResult2()
			
			if UseRefResult.current then
				UseRefResult.current.focus()
			end
		end
	end, { ShouldAutoFocus, UseResult3, UseResult2 })
	
	return {
		text = Frame.text,
		placeholder = Frame.placeholder,
		onChanged = UseResult4,
		onFocusGained = if OnFocusGainedFunction then UseResult5 else nil,
		onFocusLost = UseResult,
		inputRef = UseRefResult,
		containerRef = UseEventResult,
		testId = Frame.testId,
		LayoutOrder = Frame.LayoutOrder
	}
end