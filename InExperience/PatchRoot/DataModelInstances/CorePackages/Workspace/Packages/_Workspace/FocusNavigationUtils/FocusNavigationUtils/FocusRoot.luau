-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local FocusNavigationUtils = script:FindFirstAncestor("FocusNavigationUtils")
local Parent = FocusNavigationUtils.Parent
local GuiService = game:GetService("GuiService")
local ReactModule = require(Parent.React)
local CryoModule = require(Parent.Cryo)
local UseFocusRootModule = require(script.Parent.useFocusRoot)
local BaseFocusRootModule = require(FocusNavigationUtils.BaseFocusRoot)
local FFlagFocusRootUseHooksModule = require(script.Parent.FFlagFocusRootUseHooks)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local _ = require(FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum)
local UseFocusNavigableSurfaceRegistryConnectionModule = require(FocusNavigationUtils.useFocusNavigableSurfaceRegistryConnection)
local UseAutoFocusModule = require(FocusNavigationUtils.useAutoFocus)
local UseDescendantHasFocusModule = require(FocusNavigationUtils.useDescendantHasFocus)
local UseLastInputModeModule = require(FocusNavigationUtils.useLastInputMode)
local Properties = {
	BackgroundTransparency = 1,
	SelectionGroup = true,
	Size = UDim2.fromScale(1, 1)
}
local T = {}
local SelectionBehaviorInfo = {
	SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
	SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
	SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
	SelectionBehaviorUp = Enum.SelectionBehavior.Stop
}

local function useWrappedFrameProps(p1, p2, Ref)
	-- upvalues: ReactModule (copy), T (copy), CryoModule (copy), SelectionBehaviorInfo (copy), Properties (copy)
	return ReactModule.useMemo(function()
		-- upvalues: p2 (copy), T (upval), p1 (copy), CryoModule (upval), SelectionBehaviorInfo (upval), Properties (upval), Ref (copy)
		local JoinResult = p2 or T
		
		if p1 then
			JoinResult = CryoModule.Dictionary.join(SelectionBehaviorInfo, JoinResult)
		end
		return CryoModule.Dictionary.join(Properties, JoinResult, { ref = Ref })
	end, { p1, p2, Ref })
end

return function(p1)
	-- upvalues: FFlagFocusRootUseHooksModule (copy), UseFocusRootModule (copy), ReactModule (copy), BaseFocusRootModule (copy), T (copy), ReactFocusNavigationModule (copy), UseFocusNavigableSurfaceRegistryConnectionModule (copy), UseDescendantHasFocusModule (copy), UseAutoFocusModule (copy), UseLastInputModeModule (copy), GuiService (copy), CryoModule (copy), SelectionBehaviorInfo (copy), Properties (copy)
	if FFlagFocusRootUseHooksModule then
		return ReactModule.createElement(BaseFocusRootModule, {
			ref = UseFocusRootModule(p1),
			isIsolated = p1.isIsolated,
			frameProps = p1.frameProps
		}, p1.children)
	else
		local UseStateResult = nil
		local UseStateResult2
		UseStateResult, UseStateResult2 = ReactModule.useState(if p1.frameProps and p1.frameProps.ref then p1.frameProps.ref.current else nil)
		local UseEventMapResult = ReactFocusNavigationModule.useEventMap(p1.eventMap or T, UseStateResult2)
		local UseEventHandlerMapResult = ReactFocusNavigationModule.useEventHandlerMap(p1.eventHandlers or T, UseEventMapResult)
		local NoIsFocusable = p1.isFocusable == nil or p1.isFocusable
		local NoShouldRestoreFocus = p1.shouldRestoreFocus == nil or p1.shouldRestoreFocus
		local UseMostRecentFocusBehaviorResult = ReactFocusNavigationModule.useMostRecentFocusBehavior(UseEventHandlerMapResult)
		local UseMostRecentFocusBehaviorResult1 = if NoShouldRestoreFocus then UseMostRecentFocusBehaviorResult else UseEventHandlerMapResult
		UseFocusNavigableSurfaceRegistryConnectionModule(UseStateResult, p1.surfaceIdentifier, NoIsFocusable)
		local UseDescendantHasFocusModuleResult = UseDescendantHasFocusModule(UseStateResult)
		local UseAutoFocusModuleResult = UseAutoFocusModule({ UseStateResult }, 0.1)
		local IsFocus = UseLastInputModeModule() == "Focus"
		local NoUseDescendantHasFocusModuleResult: boolean = p1.isAutoFocusRoot and (NoIsFocusable and (IsFocus and (UseStateResult and not UseDescendantHasFocusModuleResult)))
		ReactModule.useEffect(function()
			-- upvalues: NoUseDescendantHasFocusModuleResult (copy), UseAutoFocusModuleResult (copy)
			local UseAutoFocusModuleResultResult = if NoUseDescendantHasFocusModuleResult then UseAutoFocusModuleResult() else nil
			
			return function()
				-- upvalues: UseAutoFocusModuleResultResult (ref)
				if UseAutoFocusModuleResultResult then
					UseAutoFocusModuleResultResult.cancel()
				end
			end
		end, {
			NoUseDescendantHasFocusModuleResult,
			UseAutoFocusModuleResult
		})
		local UseRefResult = ReactModule.useRef(UseStateResult)
		ReactModule.useEffect(function()
			-- upvalues: UseStateResult (ref), UseRefResult (copy)
			if UseStateResult then
				UseRefResult.current = UseStateResult
			end
		end, { UseStateResult })
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult (copy), GuiService (upval)
			return function()
				-- upvalues: UseRefResult (upval), GuiService (upval)
				if not UseRefResult.current then return end
				local SelectedCoreObject = GuiService.SelectedCoreObject
				
				if not SelectedCoreObject then return end
				if SelectedCoreObject:IsDescendantOf(UseRefResult.current) or not SelectedCoreObject:IsDescendantOf(game) then
					GuiService.SelectedCoreObject = nil
				end
			end
		end, {})
		local IsIsolated = p1.isIsolated
		local FrameProps = p1.frameProps
		local UseMemoResult = ReactModule.useMemo(function()
			-- upvalues: FrameProps (copy), T (upval), IsIsolated (copy), CryoModule (upval), SelectionBehaviorInfo (upval), Properties (upval), UseMostRecentFocusBehaviorResult1 (copy)
			local JoinResult = FrameProps or T
			
			if IsIsolated then
				JoinResult = CryoModule.Dictionary.join(SelectionBehaviorInfo, JoinResult)
			end
			return CryoModule.Dictionary.join(Properties, JoinResult, { ref = UseMostRecentFocusBehaviorResult1 })
		end, {
			IsIsolated,
			FrameProps,
			UseMostRecentFocusBehaviorResult1
		})
		
		return ReactModule.createElement("Frame", UseMemoResult, p1.children)
	end
end