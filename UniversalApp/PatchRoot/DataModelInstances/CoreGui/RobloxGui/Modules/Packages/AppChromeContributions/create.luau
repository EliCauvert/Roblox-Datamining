local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local GetStoreModule = require(Parent.DesignTokens.getStore)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local BannerStackModule = require(script.Parent.bannerStack)
local StickyShortcutBarModule = require(script.Parent.stickyShortcutBar)

return function(p1, p2)
	-- upvalues: GetStoreModule (copy), GetRuntimeHostFunction (copy), Parent (copy), StickyShortcutBarModule (copy), HostFlagsModule (copy), BannerStackModule (copy)
	local StoreModule = GetStoreModule()
	local HasDrawer = p1.drawer ~= nil
	
	return {
		screenTop = {
			getHeight = function(p3)
				-- upvalues: Parent (upval)
				local GetResult = require(Parent.AppBanners.Generated.StateStores.AppTopBannerStateStore).get()
				
				return if GetResult.getExpanded(p3) then GetResult.getContentHeight(p3) else 0
			end
		},
		headerBelowRow = {
			getHeight = function(p3)
				-- upvalues: Parent (upval), BannerStackModule (upval)
				return BannerStackModule.stackHeight(BannerStackModule.shownBanners(p3, require(Parent.AppBanners.Generated.StateStores.BannerContainerStateStore).get().getKinds(p3)))
			end
		},
		subtab = { getHeight = p2.subtabRowHeight },
		screenBottom = {
			getShown = function(p3)
				-- upvalues: GetRuntimeHostFunction (upval), Parent (upval), StickyShortcutBarModule (upval), HostFlagsModule (upval)
				local RuntimeHost = GetRuntimeHostFunction()
				local v1 = require(Parent.Adaptivity.Input.getInputStore)()
				
				return StickyShortcutBarModule.isShown({
					hasFocusSelection = require(Parent.AppFocus.createFocusManager).getFocusManager().getSelection(p3) ~= nil,
					preferredInput = v1.getPreferredInput(p3),
					isLandscape = RuntimeHost.getDisplayStore().getIsLandscape(p3),
					isSignedIn = RuntimeHost.identity.signInState(p3) == "signedIn",
					isMicroGamepadPreferred = v1.getIsMicroGamepadPreferred(p3),
					touchEnabled = v1.getTouchEnabled(p3),
					portraitHidesOnTouchOnly = HostFlagsModule().FFlagUnifyShortcutBarQA
				})
			end,
			getHeight = function(p3)
				-- upvalues: StoreModule (copy)
				return StoreModule.getTokens(p3).Size.Size_1200
			end
		},
		navigationLeading = {
			getShown = function(_)
				-- upvalues: HasDrawer (copy)
				return HasDrawer
			end
		},
		navigationTrailing = {
			getShown = function(p3): boolean
				-- upvalues: GetRuntimeHostFunction (upval)
				return GetRuntimeHostFunction().experiments.policy("ShowStudioCTA", p3 or false) == true
			end
		}
	}
end