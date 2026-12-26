-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local LoggerModule = require(Squads.Logger)
local DependenciesModule = require(Squads.dependencies)
local React = DependenciesModule.React
local Foundation = DependenciesModule.Foundation
local UseLocalizationFunction = DependenciesModule.Hooks.useLocalization
local UseSelectorFunction = DependenciesModule.Hooks.useSelector
local UseDispatchFunction = DependenciesModule.Hooks.useDispatch
local UseCurrentSquadIdFunction = require(Parent.SquadsCore.Hooks).useCurrentSquadId
local ButtonSize = Foundation.Enums.ButtonSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local Image = Foundation.Image
local EnumsModule = require(Parent.SquadsCore.Enums)
local GetRbxthumbWithTypeSizeAndOptionsFunction = require(Parent.UserLib).Utils.getRbxthumbWithTypeSizeAndOptions
local Constants = require(Parent.UserLib).Utils.Constants
local CreateExperienceInviteModule = require(Squads.Thunks.CreateExperienceInvite)
local UseIsExperienceInviteRetryBlockedFunction = require(Parent.SquadsCore.Hooks).useIsExperienceInviteRetryBlocked
local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local EventNamesModule = require(Parent.SquadsCore.EventNames)
local SquadToastActionsAndStates = EnumsModule.SquadToastActionsAndStates
local SquadExperienceInviteSource = EnumsModule.SquadExperienceInviteSource
local SquadRegroupEntryPoint = EnumsModule.SquadRegroupEntryPoint
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local RegroupTextTruncationFix = game:DefineFastFlag("RegroupTextTruncationFix", false)
local FFlagSquadsEnableFoundationTestIdsModule = require(Squads.Flags.FFlagSquadsEnableFoundationTestIds)
local FFlagUseSignalsForSquadExperienceInvite = DependenciesModule.SharedFlags.FFlagUseSignalsForSquadExperienceInvite
local GetSquadExperienceInviteStoreFunction = require(Parent.SquadsCore.Stores).GetSquadExperienceInviteStore
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local UseGetPresenceByUserIdFunction = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId

return function(p1)
	-- upvalues: UseDispatchFunction (copy), React (copy), SquadExternalContractContext (copy), UseLocalizationFunction (copy), FFlagUseSignalsForSquadExperienceInvite (copy), UseSignalStateFunction (copy), GetSquadExperienceInviteStoreFunction (copy), UseSelectorFunction (copy), UseCurrentSquadIdFunction (copy), UseIsExperienceInviteRetryBlockedFunction (copy), UseGetPresenceByUserIdFunction (copy), GetRbxthumbWithTypeSizeAndOptionsFunction (copy), Constants (copy), Foundation (copy), FFlagSquadsEnableFoundationTestIdsModule (copy), Image (copy), RegroupTextTruncationFix (copy), ButtonSize (copy), ButtonVariant (copy), LoggerModule (copy), CreateExperienceInviteModule (copy), SquadExperienceInviteSource (copy), EventNamesModule (copy), RbxAnalyticsService (copy), SquadToastActionsAndStates (copy), SquadRegroupEntryPoint (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseContextResult = React.useContext(SquadExternalContractContext)
	local UseLocalizationResult = UseLocalizationFunction({
		Title = "Notifications.SquadRegroupPrompt.ToastLabel.ContinuePlayingTogether",
		Body = "Notifications.SquadRegroupPrompt.ToastLabel.JoinANewServer",
		Join = "Notifications.SquadRegroupPrompt.ToastAction.Join"
	})
	local UseResult = React.useCallback(function(p2)
		return p2.Squad and (p2.Squad.Squad and p2.Squad.Squad.currentExperienceInvite)
	end, {})
	local UseSignalStateResult = if FFlagUseSignalsForSquadExperienceInvite then UseSignalStateFunction(GetSquadExperienceInviteStoreFunction(false).getHasCurrentExperienceInvite) else UseSelectorFunction(UseResult) ~= nil
	local UseCurrentSquadIdResult = UseCurrentSquadIdFunction()
	local UseIsExperienceInviteRetryBlockedResult = UseIsExperienceInviteRetryBlockedFunction(UseCurrentSquadIdResult)
	local UseGetPresenceByUserIdResult = UseGetPresenceByUserIdFunction((tostring(p1.localUserId)))
	local RootPlaceId = if UseGetPresenceByUserIdResult and UseGetPresenceByUserIdResult.rootPlaceId ~= "" then UseGetPresenceByUserIdResult.rootPlaceId else nil
	local UniverseId = if UseGetPresenceByUserIdResult and UseGetPresenceByUserIdResult.universeId ~= "" then UseGetPresenceByUserIdResult.universeId elseif UseGetPresenceByUserIdResult and UseGetPresenceByUserIdResult.gameId ~= "" then UseGetPresenceByUserIdResult.gameId else nil
	local RbxthumbWithTypeSizeAndOptions = if UniverseId == nil then nil else GetRbxthumbWithTypeSizeAndOptionsFunction(tostring(UniverseId), Constants.RbxthumbTypes.GameIcon, 150, false)
	
	return React.createElement(Foundation.View, {
		tag = "align-y-center row auto-none size-full radius-medium gap-medium gui-object-defaults padding-x-xlarge padding-y-medium",
		testId = if FFlagSquadsEnableFoundationTestIdsModule then "--social-squad-lobby-regroup-row" else nil
	}, {
		Thumbnail = if RbxthumbWithTypeSizeAndOptions then React.createElement(Image, {
			tag = "radius-small bg-surface-100 size-1000",
			LayoutOrder = 1,
			Image = RbxthumbWithTypeSizeAndOptions,
			testId = if FFlagSquadsEnableFoundationTestIdsModule then "--social-squad-lobby-regroup-row--thumbnail" else nil
		}) else nil,
		TextContainer = React.createElement(Foundation.View, {
			tag = "auto-y fill col gap-xsmall align-x-left gui-object-defaults",
			LayoutOrder = 2
		}, {
			Title = React.createElement(Foundation.Text, {
				LayoutOrder = 1,
				tag = {
					["auto-y text-align-x-left text-no-wrap text-title-medium content-emphasis"] = true,
					["size-full-0 text-truncate-end"] = RegroupTextTruncationFix
				},
				Text = UseLocalizationResult.Title,
				testId = if FFlagSquadsEnableFoundationTestIdsModule then "--social-squad-lobby-regroup-row--title" else nil
			}),
			Body = React.createElement(Foundation.Text, {
				LayoutOrder = 2,
				tag = {
					["auto-y content-default text-body-medium text-align-x-left text-no-wrap gui-object-defaults"] = true,
					["size-full-0 text-truncate-end"] = RegroupTextTruncationFix
				},
				Text = UseLocalizationResult.Body,
				testId = if FFlagSquadsEnableFoundationTestIdsModule then "--social-squad-lobby-regroup-row--body" else nil
			})
		}),
		JoinButton = React.createElement(Foundation.Button, {
			LayoutOrder = 3,
			text = UseLocalizationResult.Join,
			size = ButtonSize.Medium,
			variant = ButtonVariant.Standard,
			isDisabled = UseSignalStateResult or UseIsExperienceInviteRetryBlockedResult,
			testId = if FFlagSquadsEnableFoundationTestIdsModule then "--social-squad-lobby-regroup-row--join-button" else nil,
			onActivated = React.useCallback(function()
				-- upvalues: RootPlaceId (copy), LoggerModule (upval), UseDispatchResult (copy), CreateExperienceInviteModule (upval), UseContextResult (copy), SquadExperienceInviteSource (upval), EventNamesModule (upval), UseCurrentSquadIdResult (copy), p1 (copy), UseGetPresenceByUserIdResult (copy), RbxAnalyticsService (upval), SquadToastActionsAndStates (upval), SquadRegroupEntryPoint (upval)
				if RootPlaceId == nil then
					LoggerModule:warning("SquadRegroupEventReceiver: Join clicked but rootPlaceId is missing from local presence")
				else
					UseDispatchResult(CreateExperienceInviteModule(tostring(RootPlaceId), UseContextResult, SquadExperienceInviteSource.Regroup)):andThen(function(Result)
						-- upvalues: UseContextResult (upval), EventNamesModule (upval), UseCurrentSquadIdResult (upval), p1 (upval), UseGetPresenceByUserIdResult (upval), RbxAnalyticsService (upval), SquadToastActionsAndStates (upval), SquadRegroupEntryPoint (upval)
						UseContextResult.fireSquadAnalytics(EventNamesModule.SquadRegroupButtonClicked, {
							clientTimestamp = os.time(),
							squadId = UseCurrentSquadIdResult,
							initiatorId = p1.localUserId,
							gameInstanceId = UseGetPresenceByUserIdResult and UseGetPresenceByUserIdResult.gameId,
							rootPlaceId = UseGetPresenceByUserIdResult and UseGetPresenceByUserIdResult.rootPlaceId,
							placeId = UseGetPresenceByUserIdResult and UseGetPresenceByUserIdResult.placeId,
							universeId = UseGetPresenceByUserIdResult and UseGetPresenceByUserIdResult.universeId,
							playSessionId = RbxAnalyticsService:GetPlaySessionId(),
							experienceInviteId = Result,
							button = SquadToastActionsAndStates.RegroupJoin,
							entryPoint = SquadRegroupEntryPoint.SquadLobbyButton
						})
					end)
				end
			end, {
				UseDispatchResult, CreateExperienceInviteModule, RootPlaceId, UseContextResult,
				UseCurrentSquadIdResult, p1.localUserId, UseGetPresenceByUserIdResult
			})
		})
	})
end