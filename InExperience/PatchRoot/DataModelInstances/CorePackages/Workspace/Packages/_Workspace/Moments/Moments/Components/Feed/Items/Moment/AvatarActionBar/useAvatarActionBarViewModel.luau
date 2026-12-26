-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.3ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local LocalizationModule = require(Parent.Localization)
local SharedFlagsModule = require(Parent.SharedFlags)
local SignalsReactModule = require(Parent.SignalsReact)
local LocalizationService = game:GetService("LocalizationService")
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local UseSignalStateFunction = SignalsReactModule.useSignalState
local CreateAppActiveDurationTimerModule = require(Moments.Analytics.createAppActiveDurationTimer)
local UseAvatarLookModule = require(Moments.Hooks.useAvatarLook)
local FeedContextModule = require(Moments.Components.Feed.FeedContext)
local MomentContextModule = require(script.Parent.Parent.MomentContext)
local SignalActionTypeModule = require(Moments.Enums.SignalActionType)
local UseMomentsHostFunction = require(Moments.MomentsHostContext).useMomentsHost
local _ = require(script.Parent.AvatarActionBar)
local FFlagAXEnableUnifiedLoggingAvatarMoment = SharedFlagsModule.FFlagAXEnableUnifiedLoggingAvatarMoment
local FFlagMomentsAvatarRecommendationActions = SharedFlagsModule.FFlagMomentsAvatarRecommendationActions
local FFlagMomentsRenderAvatarPostsInFeed = SharedFlagsModule.FFlagMomentsRenderAvatarPostsInFeed
local FFlagMomentsHideUnavailableAvatarActionBarModule = require(Moments.Flags.FFlagMomentsHideUnavailableAvatarActionBar)
local FFlagMomentsAvatarActionBarOutfitThumbnailModule = require(Moments.Flags.FFlagMomentsAvatarActionBarOutfitThumbnail)

local function getLookThumbnail(LookId): string --[[ Line: 36 | Recovered 1 call inlined by the compiler ]]
	return `rbxthumb://type=Look&id={LookId}&w={150}&h={150}`
end

local function getOutfitThumbnail(OutfitId): string --[[ Line: 41 | Recovered 1 call inlined by the compiler ]]
	return `rbxthumb://type=Outfit&id={OutfitId}&w={150}&h={150}&includeBackground=true`
end

return function(Frame)
	-- upvalues: MomentContextModule (copy), FFlagMomentsRenderAvatarPostsInFeed (copy), UseMomentsHostFunction (copy), FFlagMomentsAvatarRecommendationActions (copy), FeedContextModule (copy), UseAvatarLookModule (copy), UseSignalStateFunction (copy), UseLocalizationFunction (copy), FFlagMomentsHideUnavailableAvatarActionBarModule (copy), FFlagMomentsAvatarActionBarOutfitThumbnailModule (copy), LocalizationModule (copy), LocalizationService (copy), FFlagAXEnableUnifiedLoggingAvatarMoment (copy), CreateAppActiveDurationTimerModule (copy), SignalActionTypeModule (copy), getOutfitThumbnail (copy), getLookThumbnail (copy)
	local Store = MomentContextModule.useMoment().store
	local Data = Store.getData(false)
	local Outfit = if FFlagMomentsRenderAvatarPostsInFeed and Data.kind == "avatar" then Data.outfit else nil
	local OutfitId = if Data.kind == "experience" then Data.outfitId elseif Outfit == nil or Outfit.source.type ~= "outfit" then nil else Outfit.source.id
	local OpenAvatarLookTryOnFunction = UseMomentsHostFunction().openAvatarLookTryOn
	local UseFeedOptionalResult = if FFlagMomentsAvatarRecommendationActions then FeedContextModule.useFeedOptional() else nil
	local UseAvatarLookModuleResult = UseAvatarLookModule(OutfitId)
	local UseSignalStateResult = UseSignalStateFunction(Store.getIsModerated)
	local Data1 = if Outfit == nil or Outfit.source.type ~= "look" then nil else {
		lookId = Outfit.source.id,
		totalPrice = Outfit.price,
		itemCount = Outfit.itemCount
	}
	local Data1_1 = Data1 or UseAvatarLookModuleResult.look
	local UseLocalizationResult = UseLocalizationFunction({
		shop = "Feature.Avatar.Action.Shop",
		itemCount = {
			"Feature.Catalog.Label.TotalItemsParenthesis",
			itemCount = if Data1_1 == nil then 0 else Data1_1.itemCount
		}
	})
	local LookId = if Data1_1 == nil then nil else Data1_1.lookId
	
	return {
		LayoutOrder = Frame.LayoutOrder,
		hasLookError = FFlagMomentsHideUnavailableAvatarActionBarModule and (Data.kind == "avatar" and Data1 == nil and UseAvatarLookModuleResult.status == "Unavailable"),
		isLoading = Data1 == nil and UseAvatarLookModuleResult.status ~= "Ready",
		thumbnailImage = if FFlagMomentsAvatarActionBarOutfitThumbnailModule and OutfitId ~= nil then getOutfitThumbnail(OutfitId) elseif LookId == nil then nil else getLookThumbnail(LookId),
		priceText = if Data1_1 == nil or Data1_1.totalPrice == nil then nil else LocalizationModule.NumberLocalization.localize(Data1_1.totalPrice, LocalizationService.RobloxLocaleId),
		itemCountText = UseLocalizationResult.itemCount,
		shopText = UseLocalizationResult.shop,
		showShopButton = OpenAvatarLookTryOnFunction ~= nil,
		isShopDisabled = UseSignalStateResult,
		onShop = function()
			-- upvalues: OpenAvatarLookTryOnFunction (copy), LookId (copy), FFlagMomentsAvatarRecommendationActions (upval), Data (copy), UseFeedOptionalResult (copy), FFlagAXEnableUnifiedLoggingAvatarMoment (upval), OutfitId (copy), CreateAppActiveDurationTimerModule (upval), SignalActionTypeModule (upval)
			if OpenAvatarLookTryOnFunction ~= nil and LookId ~= nil then
				if FFlagMomentsAvatarRecommendationActions then
					local function logAvatarAction(AvatarOutfitBuyScreenOpen, p1)
						-- upvalues: Data (upval), UseFeedOptionalResult (upval)
						local FeedItemId = Data.feedItemId
						
						if UseFeedOptionalResult == nil or FeedItemId == nil or FeedItemId == "" then return end
						local Success, Result = pcall(function()
							-- upvalues: UseFeedOptionalResult (upval), AvatarOutfitBuyScreenOpen (copy), FeedItemId (copy), Data (upval), p1 (copy)
							UseFeedOptionalResult.logAction(AvatarOutfitBuyScreenOpen, {
								itemId = FeedItemId,
								tracingId = Data.feedSessionId,
								contentType = Data.contentType
							}, p1)
						end)
						
						if not Success then
							warn("Failed to log avatar recommendation action event", Result)
						end
					end
					
					OpenAvatarLookTryOnFunction(LookId, {
						feedItemId = if FFlagAXEnableUnifiedLoggingAvatarMoment then Data.feedItemId else nil,
						feedSessionId = if FFlagAXEnableUnifiedLoggingAvatarMoment then Data.feedSessionId else nil,
						outfitId = if FFlagAXEnableUnifiedLoggingAvatarMoment then OutfitId else nil,
						startDurationTimer = CreateAppActiveDurationTimerModule,
						onAvatarOutfitTryOn = function(AvatarOutfitTryOnDurationSeconds)
							-- upvalues: logAvatarAction (copy), SignalActionTypeModule (upval)
							logAvatarAction(SignalActionTypeModule.AvatarOutfitTryOn, {
								avatarOutfitTryOnDurationSeconds = AvatarOutfitTryOnDurationSeconds
							})
						end,
						onAvatarOutfitBuyScreenOpen = function(AvatarOutfitBuyScreenOpenDurationSeconds)
							-- upvalues: logAvatarAction (copy), SignalActionTypeModule (upval)
							logAvatarAction(SignalActionTypeModule.AvatarOutfitBuyScreenOpen, {
								avatarOutfitBuyScreenOpenDurationSeconds = AvatarOutfitBuyScreenOpenDurationSeconds
							})
						end,
						onPurchase = function(RobuxSpent)
							-- upvalues: logAvatarAction (copy), SignalActionTypeModule (upval)
							logAvatarAction(SignalActionTypeModule.Purchase, if RobuxSpent == nil then {} else { robuxSpent = RobuxSpent })
						end
					})
					
					return
				end
				if FFlagAXEnableUnifiedLoggingAvatarMoment then
					OpenAvatarLookTryOnFunction(LookId, {
						feedItemId = Data.feedItemId,
						feedSessionId = Data.feedSessionId,
						outfitId = OutfitId
					})
					
					return
				end
				OpenAvatarLookTryOnFunction(LookId)
			end
		end
	}
end