local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local ReactModule = require(Parent.React)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local GameInviteModalFocusContextModule = require(GameInvite.Context.GameInviteModalFocusContext)
local IsSelectionOutsideModule = require(GameInvite.utils.isSelectionOutside)
local FocusRoot = FocusNavigationUtilsModule.FocusRoot
local Provider = FocusNavigationUtilsModule.FocusNavigableSurfaceRegistry.Provider
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local NewResult = nil

return function(p1)
	-- upvalues: NewResult (ref), ReactFocusNavigationModule (copy), ReactModule (copy), ContextActionService (copy), IsSelectionOutsideModule (copy), GuiService (copy), Provider (copy), GameInviteModalFocusContextModule (copy), FocusRoot (copy), FocusNavigableSurfaceIdentifierEnum (copy)
	if NewResult == nil then
		NewResult = ReactFocusNavigationModule.FocusNavigationService.new(ReactFocusNavigationModule.EngineInterface.CoreGui)
	end
	local UseStateResult, UseStateResult2 = ReactModule.useState(0)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(function(p2: number): number
			return p2 + 1
		end)
		
		return function()
			-- upvalues: UseStateResult2 (upval)
			UseStateResult2(function(p2: number): number
				return p2 - 1
			end)
		end
	end, {})
	local IsUseStateResultAbove = UseStateResult > 0
	local UseRefResult = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: IsUseStateResultAbove (copy), ContextActionService (upval), UseRefResult (copy), IsSelectionOutsideModule (upval), GuiService (upval)
		if IsUseStateResultAbove then
			ContextActionService:BindCoreAction("holdGameInviteModalBackForOverlay", function()
				-- upvalues: UseRefResult (upval), IsSelectionOutsideModule (upval), GuiService (upval)
				local Current = UseRefResult.current
				local Parent = Current and Current.Parent
				
				return if IsSelectionOutsideModule(Parent, GuiService.SelectedCoreObject) then Enum.ContextActionResult.Sink else Enum.ContextActionResult.Pass
			end, false, Enum.KeyCode.ButtonB)
			
			return function()
				-- upvalues: ContextActionService (upval)
				ContextActionService:UnbindCoreAction("holdGameInviteModalBackForOverlay")
			end
		else
			return nil
		end
	end, { IsUseStateResultAbove })
	
	return ReactModule.createElement(ReactFocusNavigationModule.FocusNavigationContext.Provider, { value = NewResult }, {
		FocusNavigationRegistryProvider = ReactModule.createElement(Provider, nil, {
			GameInviteModalFocusContext = ReactModule.createElement(GameInviteModalFocusContextModule.Provider, { value = UseResult }, {
				GameInviteFocusRoot = ReactModule.createElement(FocusRoot, {
					isIsolated = true,
					isAutoFocusRoot = true,
					surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
					isFocusable = not IsUseStateResultAbove
				}, {
					Modal = ReactModule.createElement(ReactModule.Fragment, nil, p1.children),
					ModalRootMarker = ReactModule.createElement("Folder", { ref = UseRefResult })
				})
			})
		})
	})
end