-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local GuiService = game:GetService("GuiService")
local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local ReactModule = require(Parent.React)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local ResponsiveModule = require(Parent.Responsive)
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local UseBackButtonBindingFunction = SduiSharedUtilitiesModule.useBackButtonBinding
local UseFocusNavigableSurfaceRegistryConnectionFunction = FocusNavigationUtilsModule.useFocusNavigableSurfaceRegistryConnection

return function(Callback)
	-- upvalues: ResponsiveModule (copy), ReactModule (copy), GuiService (copy), UseBackButtonBindingFunction (copy), UseFocusNavigableSurfaceRegistryConnectionFunction (copy), FocusNavigableSurfaceIdentifierEnum (copy), ReactFocusNavigationModule (copy)
	local IsUseLastInputResultMatch = ResponsiveModule.useLastInput() == ResponsiveModule.Input.Directional
	local UseRefResult = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: Callback (copy), IsUseLastInputResultMatch (copy), UseRefResult (copy), GuiService (upval)
		Callback(false)
		
		if IsUseLastInputResultMatch and UseRefResult.current then
			GuiService.SelectedCoreObject = UseRefResult.current
		end
	end, { IsUseLastInputResultMatch, Callback })
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseBackButtonBindingResult = UseBackButtonBindingFunction(UseResult)
	UseFocusNavigableSurfaceRegistryConnectionFunction(UseStateResult, FocusNavigableSurfaceIdentifierEnum.ContextualMenu, true)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseResult1 = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult1 (copy), UseStateResult2_1 (copy)
		UseRefResult1.current = Current
		UseStateResult2_1(Current)
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult1 (copy), IsUseLastInputResultMatch (copy), GuiService (upval)
		if UseStateResult1 and IsUseLastInputResultMatch then
			GuiService.SelectedCoreObject = UseStateResult1
		end
	end, { UseStateResult1, IsUseLastInputResultMatch })
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseRefResult1 (copy)
		return {
			onDescendantFocusChanged = nil,
			getTargets = function()
				-- upvalues: UseRefResult1 (upval)
				local Current = UseRefResult1.current
				
				return if Current then { Current } else {}
			end
		}
	end, {})
	local UseResult2 = ReactModule.useCallback(function(Gui)
		-- upvalues: UseStateResult2 (copy), UseBackButtonBindingResult (copy)
		local Gui1 = if Gui and Gui:IsA("GuiObject") then Gui else nil
		UseStateResult2(Gui1)
		UseBackButtonBindingResult(Gui1)
	end, { UseBackButtonBindingResult })
	
	return {
		chipRef = UseRefResult,
		closeMenu = UseResult,
		menuRef = ReactFocusNavigationModule.useContainerFocusBehavior(UseMemoResult, UseResult2),
		setFocusedItemRef = UseResult1
	}
end