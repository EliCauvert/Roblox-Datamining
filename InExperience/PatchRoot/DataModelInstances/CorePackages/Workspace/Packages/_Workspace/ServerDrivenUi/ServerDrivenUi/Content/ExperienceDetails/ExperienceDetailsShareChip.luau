-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local SignalsReactModule = require(Parent.SignalsReact)
local Game = require(Parent.DataHydration).Game
local LocalizationModule = require(Parent.Localization)
local SduiChip = require(Parent.SduiFoundation).SduiChip
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local UseExperienceDetailsShareModule = require(ServerDrivenUi.Content.ExperienceDetails.Hooks.useExperienceDetailsShare)

return ReactModule.memo(function(p1)
	-- upvalues: UseLocalizationFunction (copy), SignalsReactModule (copy), Game (copy), UseExperienceDetailsShareModule (copy), ReactModule (copy), SduiChip (copy), FoundationModule (copy)
	local LayoutOrder = p1.layoutOrder
	local UniverseId = p1.universeId
	local UseLocalizationResult = UseLocalizationFunction({ share = "Feature.SocialShare.Action.Share" })
	local UseSignalStateResult = SignalsReactModule.useSignalState(Game.getGameInfoStore(false).getAndFetchGameInfo(UniverseId).data)
	
	return ReactModule.createElement(SduiChip, {
		text = UseLocalizationResult.share,
		leadingIconName = FoundationModule.Enums.IconName.ArrowThickToRight,
		onActivated = UseExperienceDetailsShareModule(UniverseId, UseSignalStateResult and UseSignalStateResult.rootPlaceId or nil, "ExperienceDetailsShareChip"),
		layoutOrder = LayoutOrder
	})
end)