-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local Parent = SocialUpsell.Parent
local ReactModule = require(Parent.React)
local RoduxModule = require(Parent.Rodux)
local FoundationModule = require(Parent.Foundation)
local InputHandlersModule = require(Parent.InputHandlers)
local SignalsReactModule = require(Parent.SignalsReact)
local ReactRobloxModule = require(Parent.ReactRoblox)
local RoactRoduxModule = require(Parent.RoactRodux)
local CreateLazyComponentFunction = require(Parent.RoactUtils).Components.createLazyComponent
local Localization = require(Parent.InExperienceLocales).Localization
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local NewLocalization = Localization.new(game:GetService("LocalizationService").RobloxLocaleId)
local GetOverlayStoreModule = require(SocialUpsell.Store.getOverlayStore)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local FocusRoot = FocusNavigationUtilsModule.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local Provider = FocusNavigationUtilsModule.FocusNavigableSurfaceRegistry.Provider
local FocusNavigationEventNameEnum = FocusNavigationUtilsModule.FocusNavigationEventNameEnum
local FoundationProvider = FoundationModule.FoundationProvider
local UseOverlayFunction = FoundationModule.Hooks.useOverlay
local OverlayTypes = require(SocialUpsell.Constants).OVERLAY_TYPES
local _ = require(SocialUpsell.Types)
local Map = {
	[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}

function OverlayContent(_)
	-- upvalues: UseOverlayFunction (copy), SignalsReactModule (copy), GetOverlayStoreModule (copy), ReactModule (copy), OverlayTypes (copy), CreateLazyComponentFunction (copy), SocialUpsell (copy), FocusNavigationEventNameEnum (copy), InputHandlersModule (copy), ReactRobloxModule (copy), FocusRoot (copy), Map (copy), FocusNavigableSurfaceIdentifierEnum (copy)
	local UseOverlayResult = UseOverlayFunction()
	local UseSignalStateResult = SignalsReactModule.useSignalState(GetOverlayStoreModule(false).getCurrentOverlay)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: OverlayTypes (upval), CreateLazyComponentFunction (upval), SocialUpsell (upval)
		return {
			[OverlayTypes.SocialUpsell] = {
				Component = CreateLazyComponentFunction(function()
					-- upvalues: SocialUpsell (upval)
					return require(SocialUpsell.Components.InAppSocialUpsellOverlayWrapper)
				end)
			}
		}
	end, {})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: FocusNavigationEventNameEnum (upval), InputHandlersModule (upval), GetOverlayStoreModule (upval)
		return {
			[FocusNavigationEventNameEnum.NavigateBack] = {
				handler = InputHandlersModule.onRelease(function(p1)
					-- upvalues: GetOverlayStoreModule (upval)
					GetOverlayStoreModule(false).dismissCurrentOverlay()
					p1:cancel()
				end)
			}
		}
	end, {})
	
	if UseOverlayResult and UseSignalStateResult and UseSignalStateResult.overlayType and UseMemoResult[UseSignalStateResult.overlayType] then
		return ReactRobloxModule.createPortal(ReactModule.createElement(FocusRoot, {
			isAutoFocusRoot = true,
			isIsolated = true,
			shouldRestoreFocus = true,
			eventHandlers = UseMemoResult1,
			eventMap = Map,
			surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay
		}, {
			Content = ReactModule.createElement(UseMemoResult[UseSignalStateResult.overlayType].Component, UseSignalStateResult.overlayProps or {})
		}), UseOverlayResult)
	else
		return nil
	end
end

return function(_)
	-- upvalues: ReactModule (copy), ReactFocusNavigationModule (copy), RoactRoduxModule (copy), RoduxModule (copy), LocalizationProvider (copy), NewLocalization (copy), FoundationProvider (copy), Provider (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: ReactFocusNavigationModule (upval)
		return ReactFocusNavigationModule.FocusNavigationService.new(ReactFocusNavigationModule.EngineInterface.CoreGui)
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy)
		return function()
			-- upvalues: UseMemoResult (upval)
			if UseMemoResult then
				UseMemoResult:teardown()
			end
		end
	end, { UseMemoResult })
	
	return ReactModule.createElement(RoactRoduxModule.StoreProvider, {
		store = RoduxModule.Store.new(RoduxModule.createReducer({}, {}), nil, { RoduxModule.thunkMiddleware })
	}, {
		LocalizationProvider = ReactModule.createElement(LocalizationProvider, { localization = NewLocalization }, {
			FoundationProvider = ReactModule.createElement(FoundationProvider, nil, {
				FocusProvider = ReactModule.createElement(ReactFocusNavigationModule.FocusNavigationContext.Provider, { value = UseMemoResult }, {
					FocusNavigationRegistryProvider = ReactModule.createElement(Provider, nil, { Content = ReactModule.createElement(OverlayContent) })
				})
			})
		})
	})
end