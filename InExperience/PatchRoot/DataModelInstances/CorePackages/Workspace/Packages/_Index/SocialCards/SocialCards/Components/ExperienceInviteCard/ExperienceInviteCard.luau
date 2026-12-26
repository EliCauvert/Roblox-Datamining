-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local Parent = script.Parent
local SocialCards = Parent:FindFirstAncestor("SocialCards")
local Parent1 = SocialCards.Parent
local LocalizationModule = require(Parent1.Localization)
local ReactModule = require(Parent1.React)
local SignalsModule = require(Parent1.Signals)
local InviteCardViewModule = require(Parent.InviteCardView)
local InviteTypesModule = require(Parent.InviteTypes)
local ParseExperienceInviteModule = require(Parent.parseExperienceInvite)
local UseInviteCardViewModelModule = require(Parent.useInviteCardViewModel)
local UseJoinConfirmationModule = require(Parent.useJoinConfirmation)
local FFlagExperienceInviteJoinConfirmationModule = require(SocialCards.Flags.FFlagExperienceInviteJoinConfirmation)
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization

local function ConnectedInviteCard(p1)
	-- upvalues: ReactModule (copy), SignalsModule (copy), UseInviteCardViewModelModule (copy), FFlagExperienceInviteJoinConfirmationModule (copy), UseJoinConfirmationModule (copy), InviteTypesModule (copy), InviteCardViewModule (copy)
	local UniverseId = p1.universeId
	local ActorId = p1.actorId
	local ShareLinkId = p1.shareLinkId
	local UseInviteCardViewModelModuleResult = UseInviteCardViewModelModule(ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), UniverseId (copy), ActorId (copy), ShareLinkId (copy)
		return (SignalsModule.createSignal({
			universeId = UniverseId,
			actorId = ActorId,
			shareLinkId = ShareLinkId
		}))
	end, { UniverseId, ActorId, ShareLinkId }), p1.conversationId)
	local UseJoinConfirmationModuleResult = if FFlagExperienceInviteJoinConfirmationModule then UseJoinConfirmationModule(if UseInviteCardViewModelModuleResult.status == InviteTypesModule.InviteCardStatus.Ready then UseInviteCardViewModelModuleResult.onJoin else nil, p1) else nil
	
	if UseJoinConfirmationModuleResult == nil then
		return ReactModule.createElement(InviteCardViewModule, UseInviteCardViewModelModuleResult)
	else
		local Copy = table.clone(UseInviteCardViewModelModuleResult)
		Copy.onJoin = UseJoinConfirmationModuleResult.onJoin
		
		return ReactModule.createElement(ReactModule.Fragment, nil, {
			Card = ReactModule.createElement(InviteCardViewModule, Copy),
			JoinConfirmation = UseJoinConfirmationModuleResult.dialog
		})
	end
end

local function UnavailableInviteCard()
	-- upvalues: UseLocalizationFunction (copy), ReactModule (copy), InviteCardViewModule (copy), InviteTypesModule (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		unavailable = "Feature.Chat.Label.Unavailable",
		join = "Common.VisitGame.Label.Play"
	})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: ReactModule (upval), UseLocalizationResult (copy)
		return {
			thumbnail = ReactModule.createBinding(""),
			title = ReactModule.createBinding(UseLocalizationResult.unavailable),
			description = ReactModule.createBinding("")
		}
	end, { UseLocalizationResult.unavailable })
	
	return ReactModule.createElement(InviteCardViewModule, {
		status = InviteTypesModule.InviteCardStatus.Unavailable,
		thumbnail = UseMemoResult.thumbnail,
		title = UseMemoResult.title,
		description = UseMemoResult.description,
		joinText = UseLocalizationResult.join
	})
end

return function(p1)
	-- upvalues: ParseExperienceInviteModule (copy), ReactModule (copy), UnavailableInviteCard (copy), ConnectedInviteCard (copy)
	local ParseExperienceInviteModuleResult = ParseExperienceInviteModule(p1)
	
	if ParseExperienceInviteModuleResult == nil then
		return ReactModule.createElement(UnavailableInviteCard)
	else
		return ReactModule.createElement(ConnectedInviteCard, {
			universeId = ParseExperienceInviteModuleResult.universeId,
			actorId = ParseExperienceInviteModuleResult.actorId,
			shareLinkId = ParseExperienceInviteModuleResult.shareLinkId,
			conversationId = p1.conversationId
		})
	end
end