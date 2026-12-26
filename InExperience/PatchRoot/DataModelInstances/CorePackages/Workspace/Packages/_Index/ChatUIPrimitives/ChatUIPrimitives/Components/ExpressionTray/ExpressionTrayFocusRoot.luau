-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local GuiService = game:GetService("GuiService")
local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local ReactModule = require(Parent.React)
local UseDefaultFocusBehaviorFunction = require(Parent.ReactFocusNavigation).useDefaultFocusBehavior
local RestoreSelectionIfStrandedModule = require(ChatUIPrimitives.Hooks.restoreSelectionIfStranded)
local FFlagExpChatMemoizeExpressionTrayFocusRootRenderModule = require(ChatUIPrimitives.Flags.FFlagExpChatMemoizeExpressionTrayFocusRootRender)
local FFlagExpChatExpressionTrayRestoreGatedByInputModeModule = require(ChatUIPrimitives.Flags.FFlagExpChatExpressionTrayRestoreGatedByInputMode)

return function(p1)
	-- upvalues: Parent (copy), ReactModule (copy), FFlagExpChatExpressionTrayRestoreGatedByInputModeModule (copy), RestoreSelectionIfStrandedModule (copy), GuiService (copy), UseDefaultFocusBehaviorFunction (copy), FFlagExpChatMemoizeExpressionTrayFocusRootRenderModule (copy)
	local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
	local UseFocusRootFunction = FocusNavigationUtilsModule.useFocusRoot
	local UseLastInputModeFunction = FocusNavigationUtilsModule.useLastInputMode
	local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
	local UseRefResult = ReactModule.useRef(nil)
	local UseLastInputModeResult = UseLastInputModeFunction()
	local UseRefResult1 = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult1 (copy), p1 (copy), FFlagExpChatExpressionTrayRestoreGatedByInputModeModule (upval), UseLastInputModeResult (copy), RestoreSelectionIfStrandedModule (upval), GuiService (upval), UseRefResult (copy)
		if UseRefResult1.current and not p1.isOpen and (not FFlagExpChatExpressionTrayRestoreGatedByInputModeModule or UseLastInputModeResult == "Focus") then
			RestoreSelectionIfStrandedModule(GuiService, UseRefResult.current)
		end
		UseRefResult1.current = p1.isOpen
		
		return nil
	end, { p1.isOpen, UseLastInputModeResult })
	local UseDefaultFocusBehaviorResult, UseDefaultFocusBehaviorResult2 = UseDefaultFocusBehaviorFunction((UseFocusRootFunction({
		isAutoFocusRoot = true,
		shouldRestoreFocus = false,
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
		isFocusable = p1.isOpen
	})))
	
	if FFlagExpChatMemoizeExpressionTrayFocusRootRenderModule then
		local RenderFunction = p1.render
		
		return ReactModule.useMemo(function()
			-- upvalues: RenderFunction (copy), UseRefResult (copy), UseDefaultFocusBehaviorResult (copy), UseDefaultFocusBehaviorResult2 (copy)
			return RenderFunction({
				entryButtonRef = UseRefResult,
				defaultFocusRef = UseDefaultFocusBehaviorResult,
				containerRef = UseDefaultFocusBehaviorResult2
			})
		end, {
			RenderFunction,
			UseDefaultFocusBehaviorResult,
			UseDefaultFocusBehaviorResult2
		})
	else
		return p1.render({
			entryButtonRef = UseRefResult,
			defaultFocusRef = UseDefaultFocusBehaviorResult,
			containerRef = UseDefaultFocusBehaviorResult2
		})
	end
end