-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local UIBloxModule = require(Parent.UIBlox)
local InteractiveAlert = UIBloxModule.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBloxModule.App.Button.Enum.ButtonType
local UseStyleFunction = UIBloxModule.Core.Style.useStyle
local StyledTextLabel = UIBloxModule.App.Text.StyledTextLabel
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local RobloxAppNavigationModule = require(Parent.RobloxAppNavigation)
local UseNavigationPropsFunction = RobloxAppNavigationModule.useNavigationProps
local UseScreenSizeFunction = require(Parent.RobloxAppHooks).useScreenSize
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local TextKeysModule = require(ProfilePlatform.Common.TextKeys)
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local NavigateDownFunction = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if FFlagSignalsNavP3Dispatch then RobloxAppNavigationModule.NavigationCommands else nil
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local GetProfilePlatformModule = require(ProfilePlatform.Networking.getProfilePlatform)
local UseProfileWrapperContextModule = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local GetAvailableCommunityComponentsModule = require(ProfilePlatform.Hooks.getAvailableCommunityComponents)
local FFlagEnableGroupHeader = require(Parent.SharedFlags).FFlagEnableGroupHeader

return function(p1)
	-- upvalues: UseStyleFunction (copy), UseDispatchFunction (copy), UseNavigationFunction (copy), FFlagEnableGroupHeader (copy), UseProfileWrapperContextModule (copy), UseScreenSizeFunction (copy), UseLocalizationFunction (copy), TextKeysModule (copy), UseNavigationPropsFunction (copy), ReactModule (copy), AppPage (copy), UrlBuilder (copy), GetProfilePlatformModule (copy), GetAvailableCommunityComponentsModule (copy), FFlagSignalsNavP3Dispatch (copy), NavigationCommands (copy), NavigateDownFunction (copy), EnumsModule (copy), InteractiveAlert (copy), StyledTextLabel (copy), ButtonType (copy)
	local UseStyleResult = UseStyleFunction()
	local UseDispatchResult = UseDispatchFunction()
	local UseNavigationResult = UseNavigationFunction()
	local ProfileType = nil
	local ProfileId = nil
	
	if not FFlagEnableGroupHeader then
		local UseProfileWrapperContextModuleResult = UseProfileWrapperContextModule()
		ProfileType = UseProfileWrapperContextModuleResult.profileType
		ProfileId = UseProfileWrapperContextModuleResult.profileId
	end
	local UseScreenSizeResult = UseScreenSizeFunction()
	local OnClose = if FFlagEnableGroupHeader then p1.onClose else nil
	local UseLocalizationResult = UseLocalizationFunction({
		["continue"] = TextKeysModule.Continue,
		cancel = TextKeysModule.Cancel,
		verificationRequired = TextKeysModule.VerificationRequired,
		contentTextHigh = TextKeysModule.ContentTextHigh,
		contentTextMedium = TextKeysModule.ContentTextMedium,
		contentTextLow = TextKeysModule.ContentTextLow
	})
	local Data = nil
	Data = if FFlagEnableGroupHeader then { disabledReason = p1.disabledReason } else UseNavigationPropsFunction(function(_, p2)
		return { disabledReason = p2.disabledReason }
	end)
	local Map = {
		[EnumsModule.DisabledReasons.InsufficientVerificationLevelHigh] = UseLocalizationResult.contentTextHigh,
		[EnumsModule.DisabledReasons.InsufficientVerificationLevelMedium] = UseLocalizationResult.contentTextMedium,
		[EnumsModule.DisabledReasons.InsufficientVerificationLevelLow] = UseLocalizationResult.contentTextLow
	}
	
	return ReactModule.createElement(InteractiveAlert, {
		title = UseLocalizationResult.verificationRequired,
		screenSize = UseScreenSizeResult,
		middleContent = function()
			-- upvalues: ReactModule (upval), StyledTextLabel (upval), Map (copy), Data (ref), UseStyleResult (copy)
			return ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				AutomaticSize = Enum.AutomaticSize.XY
			}, {
				Content = ReactModule.createElement(StyledTextLabel, {
					layoutOrder = 1,
					fluidSizing = false,
					text = Map[Data.disabledReason],
					fontStyle = UseStyleResult.Font.Body,
					colorStyle = UseStyleResult.Theme.TextDefault,
					size = UDim2.fromScale(1, 0),
					automaticSize = Enum.AutomaticSize.Y
				})
			})
		end,
		buttonStackInfo = {
			buttons = {
				{
					buttonType = ButtonType.Secondary,
					props = {
						onActivated = ReactModule.useCallback(function()
							-- upvalues: UseNavigationResult (copy)
							UseNavigationResult.goBack()
						end, { UseNavigationResult }),
						text = UseLocalizationResult.cancel
					}
				},
				{
					buttonType = ButtonType.PrimarySystem,
					props = {
						onActivated = ReactModule.useCallback(function()
							-- upvalues: AppPage (upval), UrlBuilder (upval), UseLocalizationResult (copy), UseNavigationResult (copy), FFlagEnableGroupHeader (upval), OnClose (copy), UseDispatchResult (copy), GetProfilePlatformModule (upval), ProfileType (ref), ProfileId (ref), GetAvailableCommunityComponentsModule (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), NavigateDownFunction (upval)
							local Data = {
								name = AppPage.GenericWebPage,
								detail = UrlBuilder.static.settings.account(),
								extraProps = {
									title = UseLocalizationResult.verificationRequired,
									onClose = function()
										-- upvalues: UseNavigationResult (upval), FFlagEnableGroupHeader (upval), OnClose (upval), UseDispatchResult (upval), GetProfilePlatformModule (upval), ProfileType (upval), ProfileId (upval), GetAvailableCommunityComponentsModule (upval)
										UseNavigationResult.goBack()
										
										if not FFlagEnableGroupHeader then
											UseDispatchResult(GetProfilePlatformModule.API({
												includeComponentOrdering = true,
												profileType = ProfileType,
												profileId = ProfileId,
												components = GetAvailableCommunityComponentsModule()
											}))
										elseif OnClose then
											OnClose()
										end
									end
								}
							}
							
							if FFlagSignalsNavP3Dispatch then
								NavigationCommands.down(NavigationCommands.fromLegacyPage(Data))
							else
								UseDispatchResult(NavigateDownFunction(Data))
							end
						end, {
							UseDispatchResult,
							UseLocalizationResult,
							UseNavigationResult,
							OnClose
						}),
						text = UseLocalizationResult["continue"]
					}
				}
			},
			forcedFillDirection = Enum.FillDirection.Horizontal
		}
	})
end