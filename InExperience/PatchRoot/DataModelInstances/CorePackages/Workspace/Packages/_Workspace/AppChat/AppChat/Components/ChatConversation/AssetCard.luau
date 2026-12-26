-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.8ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local RoactModule = require(Parent.Roact)
local ReactModule = require(Parent.React)
local CryoModule = require(Parent.Cryo)
local ChatBubbleContainerModule = require(script.Parent.Bubble.ChatBubbleContainer)
local ConstantsModule = require(AppChat.Constants)
local FoundationModule = require(Parent.Foundation)
local UseScaledValueFunction = FoundationModule.Hooks.useScaledValue
local GetTextSizeFunction = require(Parent.Style).GetTextSize
local PlaceIdContainerModule = require(AppChat.Components.ChatConversation.ShareLinkComponents.GameCardComponents.PlaceIdContainer)
local GameCardContainerModule = require(AppChat.Components.ChatConversation.ShareLinkComponents.GameCardComponents.GameCardContainer)
local ShareLinkContainerModule = require(AppChat.Components.ChatConversation.ShareLinkComponents.ShareLinkContainer)
local ShareLinkV2PresentationModule = require(AppChat.Components.ChatConversation.ShareLinkComponents.ShareLinkV2Presentation)
local UseShareLinkV2PresentationModule = require(AppChat.Components.ChatConversation.ShareLinkComponents.useShareLinkV2Presentation)
local PlainTextModule = require(script.Parent.PlainText)
local ChatMessageContainerConstantsModule = require(script.Parent.ChatMessageContainerConstants)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local ChatBubbleEnumModule = require(script.Parent.Bubble.ChatBubbleEnum)
local RepliedToMarkerModule = require(script.Parent.Bubble.RepliedToMarker)
local ToMessageGroupShapeModule = require(script.Parent.Grouping.toMessageGroupShape)
local IsAssetCardClassificationModule = require(AppChat.Components.ChatConversation.ShareLinkComponents.isAssetCardClassification)
local GetShareLinkV2StoreModule = require(AppChat.Stores.GetShareLinkV2Store)
local FFlagAppChatShareLinkV2FallbacksModule = require(AppChat.Flags.FFlagAppChatShareLinkV2Fallbacks)
local FFlagAppChatFullPlaintextBeforeGameCardsModule = require(AppChat.Flags.FFlagAppChatFullPlaintextBeforeGameCards)
local FFlagAppChatIntrinsicAssetCardHeightModule = require(AppChat.Flags.FFlagAppChatIntrinsicAssetCardHeight)
local FFlagAppChatResolveShareLinkV2Module = require(AppChat.Flags.FFlagAppChatResolveShareLinkV2)
local FFlagAppChatPlusReferralAssetCardModule = require(AppChat.Flags.FFlagAppChatPlusReferralAssetCard)
local FFlagAppChatMomentAssetCardModule = require(AppChat.Flags.FFlagAppChatMomentAssetCard)
local FFlagAppChatGameAssetCardModule = require(AppChat.Flags.FFlagAppChatGameAssetCard)
local FFlagAppChatGenericShareLinkCardModule = require(AppChat.Flags.FFlagAppChatGenericShareLinkCard)
local BubblePadding = ChatMessageContainerConstantsModule.BUBBLE_PADDING
local TextBubbleXPadding = ChatMessageContainerConstantsModule.TEXT_BUBBLE_X_PADDING
local TextBubbleXWideAdditionalPadding = ChatMessageContainerConstantsModule.TEXT_BUBBLE_X_WIDE_ADDITIONAL_PADDING
local Data = {
	hasTail = false,
	innerPadding = 0,
	isIncoming = false,
	isPending = true,
	isUnfiltered = false,
	isLastMessageInMessageGroup = false,
	maxWidth = 0,
	parentWidth = 0,
	wideMode = false,
	additionalProps = {
		shareLink = nil,
		placeId = nil,
		universeId = nil,
		senderUserId = nil,
		onDetailsOpened = function() end,
		openGameDetailsPage = function() end
	}
}
local Signal = SignalsModule.createSignal(nil)

local function useRendersAssetCardView(ShareLink)
	-- upvalues: FFlagAppChatResolveShareLinkV2Module (copy), GetShareLinkV2StoreModule (copy), ReactModule (copy), SignalsReactModule (copy), Signal (copy), FFlagAppChatGameAssetCardModule (copy), IsAssetCardClassificationModule (copy)
	local LinkId = if FFlagAppChatResolveShareLinkV2Module and ShareLink and ShareLink.version == 2 then ShareLink.linkId else nil
	local ShareLinkV2StoreModule = GetShareLinkV2StoreModule(false)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: LinkId (copy), ShareLinkV2StoreModule (copy)
		return if LinkId then ShareLinkV2StoreModule.getAndFetchClassification(LinkId) else nil
	end, { ShareLinkV2StoreModule, LinkId or "" })
	local UseSignalStateResult = SignalsReactModule.useSignalState(if UseMemoResult then UseMemoResult.data else Signal)
	
	if LinkId == nil then
		return FFlagAppChatGameAssetCardModule
	else
		return IsAssetCardClassificationModule(UseSignalStateResult)
	end
end

local function renderAssetCardViewRow(Frame, Card)
	-- upvalues: ReactModule (copy), FoundationModule (copy), ChatBubbleEnumModule (copy), RepliedToMarkerModule (copy)
	return ReactModule.createElement(FoundationModule.View, {
		tag = "auto-xy",
		testId = "AssetCardRow",
		layout = {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = if Frame.isIncoming then Enum.HorizontalAlignment.Left else Enum.HorizontalAlignment.Right,
			Padding = UDim.new(0, ChatBubbleEnumModule.REPLIED_TO_MARKER_GAP)
		},
		LayoutOrder = Frame.LayoutOrder
	}, {
		Card = ReactModule.createElement(FoundationModule.View, { tag = "auto-xy", LayoutOrder = 1 }, { Card = Card }),
		RepliedToMarker = if Frame.isRepliedTo then ReactModule.createElement(RepliedToMarkerModule, {
			isIncoming = Frame.isIncoming,
			layoutOrder = if Frame.isIncoming then 0 else 2
		}) else nil
	})
end

return function(p1)
	-- upvalues: CryoModule (copy), Data (copy), ShareLinkContainerModule (copy), PlaceIdContainerModule (copy), GameCardContainerModule (copy), UseScaledValueFunction (copy), ConstantsModule (copy), FFlagAppChatShareLinkV2FallbacksModule (copy), UseShareLinkV2PresentationModule (copy), FFlagAppChatPlusReferralAssetCardModule (copy), FFlagAppChatMomentAssetCardModule (copy), FFlagAppChatGameAssetCardModule (copy), FFlagAppChatGenericShareLinkCardModule (copy), useRendersAssetCardView (copy), ReactModule (copy), ToMessageGroupShapeModule (copy), ShareLinkV2PresentationModule (copy), FFlagAppChatFullPlaintextBeforeGameCardsModule (copy), TextBubbleXPadding (copy), BubblePadding (copy), TextBubbleXWideAdditionalPadding (copy), GetTextSizeFunction (copy), RoactModule (copy), PlainTextModule (copy), renderAssetCardViewRow (copy), ChatBubbleContainerModule (copy), FFlagAppChatIntrinsicAssetCardHeightModule (copy)
	local UnionResult = CryoModule.Dictionary.union(Data, p1)
	local UnionResult1 = CryoModule.Dictionary.union(Data.additionalProps, UnionResult.additionalProps)
	local ShareLinkContainerModule1 = if UnionResult1.shareLink then ShareLinkContainerModule else UnionResult1.placeId and PlaceIdContainerModule or GameCardContainerModule
	local IsPending = UnionResult.isPending
	local UseScaledValueResult = UseScaledValueFunction(ConstantsModule.GameCard.THUMBNAIL_WIDTH)
	local UseScaledValueResult1 = UseScaledValueFunction(ConstantsModule.GameCard.THUMBNAIL_HEIGHT + ConstantsModule.GameCard.FOOTER_HEIGHT)
	local Fallback = nil
	
	if FFlagAppChatShareLinkV2FallbacksModule then
		local ShareLink = UnionResult1.shareLink
		Fallback = UseShareLinkV2PresentationModule(if ShareLink and ShareLink.version == 2 then ShareLink.linkId else nil)
	end
	local v1 = false
	local UseMemoResult = nil
	
	if FFlagAppChatPlusReferralAssetCardModule or FFlagAppChatMomentAssetCardModule or FFlagAppChatGameAssetCardModule or FFlagAppChatGenericShareLinkCardModule then
		v1 = useRendersAssetCardView(UnionResult1.shareLink)
		UseMemoResult = ReactModule.useMemo(function()
			-- upvalues: ToMessageGroupShapeModule (upval), UnionResult (copy)
			return ToMessageGroupShapeModule(UnionResult.hasTail, UnionResult.isLastMessageInMessageGroup, UnionResult.isRepliedTo, UnionResult.isIncoming)
		end, {
			UnionResult.hasTail,
			UnionResult.isLastMessageInMessageGroup,
			UnionResult.isRepliedTo,
			UnionResult.isIncoming
		})
	end
	if Fallback == ShareLinkV2PresentationModule.Fallback then
		local Url = UnionResult1.shareLink.url
		
		if FFlagAppChatFullPlaintextBeforeGameCardsModule or Url == nil then
			return nil
		else
			return RoactModule.createElement(PlainTextModule, {
				text = Url,
				font = UnionResult.font,
				textSize = UnionResult.textSize,
				innerPadding = UnionResult.innerPadding,
				maxWidth = GetTextSizeFunction(Url, UnionResult.textSize, UnionResult.font, Vector2.new(UnionResult.parentWidth - (TextBubbleXPadding + BubblePadding) * 2 - (if UnionResult.wideMode then TextBubbleXWideAdditionalPadding else 0), 10000)).X + BubblePadding * 2,
				hasTail = UnionResult.hasTail,
				isIncoming = UnionResult.isIncoming,
				isPending = UnionResult.isPending,
				isUnfiltered = UnionResult.isUnfiltered,
				isRepliedTo = UnionResult.isRepliedTo,
				isPressed = UnionResult.isPressed,
				isLastMessageInMessageGroup = UnionResult.isLastMessageInMessageGroup,
				bubbleRef = UnionResult.bubbleRef,
				LayoutOrder = UnionResult.LayoutOrder,
				[RoactModule.Change.AbsoluteSize] = UnionResult[RoactModule.Change.AbsoluteSize]
			})
		end
	else
		UnionResult1.isStartOfGroup = UnionResult.hasTail
		UnionResult1.isIncoming = UnionResult.isIncoming
		UnionResult1.isUnfiltered = UnionResult.isUnfiltered
		UnionResult1.isPending = UnionResult.isPending
		UnionResult1.isRepliedTo = UnionResult.isRepliedTo
		
		if v1 then
			return renderAssetCardViewRow(UnionResult, RoactModule.createElement(ShareLinkContainerModule1, CryoModule.Dictionary.join(UnionResult1, {
				groupShape = UseMemoResult,
				mediaRef = UnionResult.bubbleRef
			})))
		else
			return RoactModule.createElement(ChatBubbleContainerModule, {
				hasTail = UnionResult.hasTail,
				isIncoming = UnionResult.isIncoming,
				isPending = IsPending,
				isAssetCard = true,
				LayoutOrder = UnionResult.LayoutOrder,
				padding = 0,
				isLastMessageInMessageGroup = UnionResult.isLastMessageInMessageGroup or Data.isLastMessageInMessageGroup,
				bubbleRef = UnionResult.bubbleRef,
				[RoactModule.Change.AbsoluteSize] = UnionResult[RoactModule.Change.AbsoluteSize]
			}, {
				AssetCard = RoactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					Size = if FFlagAppChatIntrinsicAssetCardHeightModule then UDim2.fromOffset(UseScaledValueResult or 256, 0) else UDim2.fromOffset(UseScaledValueResult or 256, UseScaledValueResult1 or 208),
					AutomaticSize = Enum.AutomaticSize.XY
				}, {
					Card = RoactModule.createElement(ShareLinkContainerModule1, UnionResult1)
				})
			})
		end
	end
end