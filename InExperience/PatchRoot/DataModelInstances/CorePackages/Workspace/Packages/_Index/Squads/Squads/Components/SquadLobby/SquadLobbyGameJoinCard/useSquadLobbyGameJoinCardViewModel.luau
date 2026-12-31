local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local _ = require(Parent.GameJoinCard)
local UserCtaAction = require(Parent.UserCtaCommon).Enums.UserCtaAction
local UseGetPresenceByUserIdFunction = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local UseSquadLobbyJoinDialogViewModelModule = require(Squads.Components.SquadLobby.SquadLobbyJoinDialog.useSquadLobbyJoinDialogViewModel)
local SquadLobbyJoinCardFriendRowModule = require(script.Parent.SquadLobbyJoinCardFriendRow)
local IsPresenceJoinableModule = require(Squads.Common.isPresenceJoinable)
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local InputSize = FoundationModule.Enums.InputSize

local function noop() end

return function(p1)
	-- upvalues: UseSquadLobbyJoinDialogViewModelModule (copy), UseGetPresenceByUserIdFunction (copy), UserCtaAction (copy), ButtonVariant (copy), InputSize (copy), noop (copy), IsPresenceJoinableModule (copy), ReactModule (copy), SquadLobbyJoinCardFriendRowModule (copy)
	local UseSquadLobbyJoinDialogViewModelModuleResult = UseSquadLobbyJoinDialogViewModelModule(p1)
	local UseGetPresenceByUserIdResult = UseGetPresenceByUserIdFunction(p1.userId)
	local Text: string = if UseGetPresenceByUserIdResult and UseGetPresenceByUserIdResult.universeId then tostring(UseGetPresenceByUserIdResult.universeId) else ""
	local Actions = {
		{
			keepOpenOnActivate = true,
			id = UserCtaAction.JoinExperience,
			text = UseSquadLobbyJoinDialogViewModelModuleResult.joinText,
			variant = ButtonVariant.Emphasis,
			inputSize = InputSize.Medium,
			width = UDim.new(1, 0),
			onActivated = UseSquadLobbyJoinDialogViewModelModuleResult.onJoin
		}
	}
	local OnViewProfileFunction = UseSquadLobbyJoinDialogViewModelModuleResult.onViewProfile
	
	if UseSquadLobbyJoinDialogViewModelModuleResult.viewProfileText and OnViewProfileFunction then
		table.insert(Actions, {
			keepOpenOnActivate = true,
			id = UserCtaAction.ViewProfile,
			text = UseSquadLobbyJoinDialogViewModelModuleResult.viewProfileText,
			variant = ButtonVariant.Standard,
			inputSize = InputSize.Medium,
			width = UDim.new(1, 0),
			onActivated = OnViewProfileFunction
		})
	end
	return {
		canUsePlatformChat = false,
		isLoading = false,
		disableAppTelemetry = true,
		showCloseButton = true,
		userId = p1.userId,
		universeId = Text,
		playerName = UseSquadLobbyJoinDialogViewModelModuleResult.playerName or "",
		experienceName = UseSquadLobbyJoinDialogViewModelModuleResult.experienceName,
		bannerImageUrl = UseSquadLobbyJoinDialogViewModelModuleResult.gameImage,
		onClose = p1.onClose,
		onJoin = UseSquadLobbyJoinDialogViewModelModuleResult.onJoin,
		onViewProfile = if OnViewProfileFunction then function(_)
			-- upvalues: OnViewProfileFunction (copy)
			OnViewProfileFunction()
		end else nil,
		onChat = noop,
		isInExperience = IsPresenceJoinableModule(UseGetPresenceByUserIdResult),
		actions = Actions,
		details = if p1.isWideMode then ReactModule.createElement(SquadLobbyJoinCardFriendRowModule, {
			userId = UseSquadLobbyJoinDialogViewModelModuleResult.userId,
			playerName = UseSquadLobbyJoinDialogViewModelModuleResult.playerName,
			isPlayingText = UseSquadLobbyJoinDialogViewModelModuleResult.isPlayingText,
			experienceName = UseSquadLobbyJoinDialogViewModelModuleResult.experienceName,
			testId = `--social-squad-lobby-join-card-{p0.userId}--friend-row`
		}) else nil
	}
end