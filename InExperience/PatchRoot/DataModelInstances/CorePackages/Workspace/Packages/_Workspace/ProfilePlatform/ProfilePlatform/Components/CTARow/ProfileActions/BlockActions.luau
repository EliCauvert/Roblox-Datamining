-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ButtonVariant = require(Parent.Foundation).Enums.ButtonVariant
local Images = require(Parent.UIBlox).App.ImageSet.Images
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SetCurrentToastMessageFunction = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local MyUserBlockingNetworkingModule = require(ProfilePlatform.Networking.myUserBlockingNetworking)
local RefreshProfilePlatformActionInfoModule = require(ProfilePlatform.Networking.refreshProfilePlatformActionInfo)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local _ = require(ProfilePlatform.Components.CTARow.Types)
local EventNamesModule = require(ProfilePlatform.Analytics.EventNames)
local ConstantsModule = require(ProfilePlatform.Common.Constants)
local ProfileTypes = EnumsModule.ProfileTypes
local FFlagProfileBlockingModalAboveSplitPaneModule = require(ProfilePlatform.Flags.FFlagProfileBlockingModalAboveSplitPane)
local SplitPaneModule = if FFlagProfileBlockingModalAboveSplitPaneModule then require(Parent.SplitPane) else nil
local UserBlockingErrors = ConstantsModule.USER_BLOCKING_ERRORS

local function isProfileAboveSplitPane() --[[ Line: 26 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: SplitPaneModule (copy)
	return SplitPaneModule.SplitPaneVariant.getProfileRoutePresentation(SplitPaneModule.SplitPaneStore.getStore().getSupportPaneModeIfActive(false)).rendersAboveSplitPane
end

return {
	[EnumsModule.ProfileActions.Block] = function(p1)
		-- upvalues: EnumsModule (copy), ProfileTypes (copy), EventNamesModule (copy), AppPage (copy), SetCurrentToastMessageFunction (copy), Images (copy), RefreshProfilePlatformActionInfoModule (copy), FFlagProfileBlockingModalAboveSplitPaneModule (copy), SplitPaneModule (copy), isProfileAboveSplitPane (copy)
		return {
			text = p1.localized[EnumsModule.ProfileActions.Block],
			onActivated = {
				[ProfileTypes.User] = function()
					-- upvalues: p1 (copy), EventNamesModule (upval), AppPage (upval), SetCurrentToastMessageFunction (upval), Images (upval), RefreshProfilePlatformActionInfoModule (upval), FFlagProfileBlockingModalAboveSplitPaneModule (upval), SplitPaneModule (upval), isProfileAboveSplitPane (upval)
					p1.analytics.fireAnalyticsEvent(EventNamesModule.ContextualMenuButtonBlock, { buttonSurface = p1.buttonSurface })
					p1.navigation.push(AppPage.BlockingModal, {
						navProps = {
							userId = p1.profileId,
							onBlockSuccess = function()
								-- upvalues: p1 (upval), SetCurrentToastMessageFunction (upval), Images (upval), RefreshProfilePlatformActionInfoModule (upval)
								p1.dispatch(SetCurrentToastMessageFunction({
									isLocalized = true,
									toastMessage = p1.localized.userBlockedToast,
									toastIcon = Images["icons/actions/block"]
								}))
								p1.dispatch(RefreshProfilePlatformActionInfoModule(p1.profileId, p1.actionsComponentRequest))
							end,
							presentInOverlay = if FFlagProfileBlockingModalAboveSplitPaneModule then isProfileAboveSplitPane() else nil
						}
					})
				end
			}
		}
	end,
	[EnumsModule.ProfileActions.Unblock] = function(p1)
		-- upvalues: ButtonVariant (copy), EnumsModule (copy), ProfileTypes (copy), EventNamesModule (copy), MyUserBlockingNetworkingModule (copy), RefreshProfilePlatformActionInfoModule (copy), UserBlockingErrors (copy), SetCurrentToastMessageFunction (copy)
		return {
			variant = ButtonVariant.Standard,
			text = p1.localized[EnumsModule.ProfileActions.Unblock],
			onActivated = {
				[ProfileTypes.User] = function()
					-- upvalues: p1 (copy), EventNamesModule (upval), MyUserBlockingNetworkingModule (upval), RefreshProfilePlatformActionInfoModule (upval), UserBlockingErrors (upval), SetCurrentToastMessageFunction (upval)
					p1.analytics.fireAnalyticsEvent(EventNamesModule.CTAButtonUnblock, { buttonSurface = p1.buttonSurface })
					
					return p1.dispatch(MyUserBlockingNetworkingModule.UnblockUserById.API({ userId = p1.profileId, currentUserId = p1.localUserId })):andThen(function()
						-- upvalues: p1 (upval), RefreshProfilePlatformActionInfoModule (upval)
						return p1.dispatch(RefreshProfilePlatformActionInfoModule(p1.profileId, p1.actionsComponentRequest))
					end):catch(function(Err)
						-- upvalues: UserBlockingErrors (upval), p1 (upval), SetCurrentToastMessageFunction (upval)
						if Err ~= nil and tonumber(Err.Body) == UserBlockingErrors.PARENT_BLOCKED_TARGET_USER_ERROR then
							p1.dispatch(SetCurrentToastMessageFunction({
								isLocalized = true,
								toastMessage = p1.localized.unblockTargetParentManagedToast
							}))
							
							return
						end
						if Err ~= nil and tonumber(Err.Body) == UserBlockingErrors.UNBLOCK_TARGET_NOT_BLOCKED_ERROR then
							p1.dispatch(SetCurrentToastMessageFunction({
								isLocalized = true,
								toastMessage = p1.localized.unblockTargetNotBlockedToast
							}))
							
							return
						end
						if Err == nil or tonumber(Err.Body) ~= UserBlockingErrors.UNBLOCK_TARGET_BLOCKED_ON_PLATFORM then
							p1.dispatch(SetCurrentToastMessageFunction({
								isLocalized = true,
								toastMessage = p1.localized.somethingIsWrongToast
							}))
						else
							p1.dispatch(SetCurrentToastMessageFunction({
								isLocalized = true,
								toastMessage = p1.localized.blockedOnPlatformToast
							}))
						end
					end)
				end
			}
		}
	end
}