local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local UseTokensFunction = require(Parent.Foundation).Hooks.useTokens
local RoactNavigationModule = require(Parent.RoactNavigation)
local _ = require(Parent.Signals)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local FFlagAvatarWorkshopSwitchToR15PromptModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopSwitchToR15Prompt)
local AvatarWorkshopPolicyProviderModule = require(AvatarWorkshop.Components.AvatarWorkshopPolicyProvider)
local WorkshopWindowContextModule = require(AvatarWorkshop.Contexts.WorkshopWindowContext)
local RespawnDialogContainerModule = require(AvatarWorkshop.Components.Modals.RespawnDialogContainer)
local SwitchToR15DialogContainerModule = if FFlagAvatarWorkshopSwitchToR15PromptModule then require(AvatarWorkshop.Components.Modals.SwitchToR15DialogContainer) else nil
local GetAvatarStateStoreModule = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local GetUiStateStoreModule = require(AvatarWorkshop.Stores.Getters.getUiStateStore)
local _ = require(AvatarWorkshop.Stores.Creators.createUiStateStore)
local RespawnAvatarModule = require(AvatarWorkshop.Utils.respawnAvatar)
local FFlagAvatarWorkshopGamepadSupportModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopGamepadSupport)
local AppContainer = RoactNavigationModule.createAppContainer((require(AvatarWorkshop.Navigation.Navigators.WorkshopNavigator)))
local NewResult = if FFlagAvatarWorkshopGamepadSupportModule then ReactFocusNavigationModule.FocusNavigationService.new(ReactFocusNavigationModule.EngineInterface.CoreGui) else nil

return function(p1)
	-- upvalues: UseTokensFunction (copy), UseSignalStateFunction (copy), GetAvatarStateStoreModule (copy), GetUiStateStoreModule (copy), FFlagAvatarWorkshopSwitchToR15PromptModule (copy), ReactModule (copy), RespawnAvatarModule (copy), AvatarWorkshopPolicyProviderModule (copy), WorkshopWindowContextModule (copy), AppContainer (copy), RespawnDialogContainerModule (copy), SwitchToR15DialogContainerModule (copy), FFlagAvatarWorkshopGamepadSupportModule (copy), ReactFocusNavigationModule (copy), NewResult (copy), FocusNavigationUtilsModule (copy)
	local UseTokensResult = UseTokensFunction()
	local UseSignalStateResult = UseSignalStateFunction(GetAvatarStateStoreModule)
	local UseSignalStateResult1 = UseSignalStateFunction(GetUiStateStoreModule)
	local UseSignalStateResult2 = UseSignalStateFunction(UseSignalStateResult1.getIsRespawnDialogOpen)
	local UseSignalStateResult3 = if FFlagAvatarWorkshopSwitchToR15PromptModule then UseSignalStateFunction(UseSignalStateResult1.getR15Prompt) else nil
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult (copy)
		UseSignalStateResult.loadCurrentAvatar()
	end, { UseSignalStateResult })
	local SetIsRespawnDialogOpenFunction = UseSignalStateResult1.setIsRespawnDialogOpen
	ReactModule.useEffect(function()
		-- upvalues: SetIsRespawnDialogOpenFunction (copy)
		return function()
			-- upvalues: SetIsRespawnDialogOpenFunction (upval)
			SetIsRespawnDialogOpenFunction(false)
		end
	end, { SetIsRespawnDialogOpenFunction })
	
	if FFlagAvatarWorkshopSwitchToR15PromptModule then
		local SetR15PromptFunction = UseSignalStateResult1.setR15Prompt
		ReactModule.useEffect(function()
			-- upvalues: SetR15PromptFunction (copy)
			return function()
				-- upvalues: SetR15PromptFunction (upval)
				SetR15PromptFunction(nil)
			end
		end, { SetR15PromptFunction })
	end
	local GetRespawnBehaviourFunction = p1.getRespawnBehaviour
	local RespawnBehaviorChangedEvent = p1.respawnBehaviorChangedEvent
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		-- upvalues: GetRespawnBehaviourFunction (copy)
		return GetRespawnBehaviourFunction ~= nil and GetRespawnBehaviourFunction()
	end)
	ReactModule.useEffect(function()
		-- upvalues: RespawnBehaviorChangedEvent (copy), UseStateResult2 (copy), GetRespawnBehaviourFunction (copy)
		local EventConnection = if RespawnBehaviorChangedEvent then RespawnBehaviorChangedEvent.Event:Connect(UseStateResult2) else nil
		
		if GetRespawnBehaviourFunction then
			UseStateResult2((GetRespawnBehaviourFunction()))
		end
		return function()
			-- upvalues: EventConnection (copy)
			if EventConnection then
				EventConnection:Disconnect()
			end
		end
	end, { RespawnBehaviorChangedEvent, GetRespawnBehaviourFunction })
	local Frame = ReactModule.createElement("Frame", {
		Active = true,
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = UseTokensResult.Color.Surface.Surface_100.Color3,
		BackgroundTransparency = UseTokensResult.Color.Surface.Surface_100.Transparency
	}, {
		Corner = ReactModule.createElement("UICorner", {
			CornerRadius = UDim.new(0, UseTokensResult.Radius.Medium)
		}),
		Navigation = ReactModule.createElement(AvatarWorkshopPolicyProviderModule, nil, ReactModule.createElement(WorkshopWindowContextModule.Provider, {
			value = ReactModule.useMemo(function()
				-- upvalues: p1 (copy), UseStateResult (copy), GetRespawnBehaviourFunction (copy), RespawnAvatarModule (upval)
				return {
					verticalLayout = p1.verticalLayout,
					onClose = p1.onClose,
					respawnEnabled = UseStateResult,
					respawn = function()
						-- upvalues: GetRespawnBehaviourFunction (upval), RespawnAvatarModule (upval)
						if GetRespawnBehaviourFunction then
							RespawnAvatarModule(GetRespawnBehaviourFunction)
						end
					end
				}
			end, {
				p1.verticalLayout,
				p1.onClose,
				UseStateResult,
				GetRespawnBehaviourFunction
			})
		}, {
			Navigator = ReactModule.createElement(AppContainer),
			RespawnDialog = if UseSignalStateResult2 then ReactModule.createElement(RespawnDialogContainerModule) else nil,
			SwitchToR15Dialog = if FFlagAvatarWorkshopSwitchToR15PromptModule and UseSignalStateResult3 then ReactModule.createElement(SwitchToR15DialogContainerModule) else nil
		}))
	})
	
	return if FFlagAvatarWorkshopGamepadSupportModule then ReactModule.createElement(ReactFocusNavigationModule.FocusNavigationContext.Provider, { value = NewResult }, {
		Registry = ReactModule.createElement(FocusNavigationUtilsModule.FocusNavigableSurfaceRegistry.Provider, nil, Frame)
	}) else Frame
end