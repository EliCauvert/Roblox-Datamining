local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local CryoModule = require(Parent.Cryo)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local GetTextSizeFunction = require(Parent.Style).GetTextSize
local ConstantsModule = require(AppChat.Constants)
local GetShareLinkV2StoreModule = require(AppChat.Stores.GetShareLinkV2Store)
local AssetCardOpenActionContextModule = require(script.Parent.AssetCardView.AssetCardOpenActionContext)
local AttachedLinkCardsTextModule = require(script.Parent.AttachedLinkCardsText)
local ChatConversationTelemetryEventsModule = require(script.Parent.ChatConversationTelemetryEvents)
local ChatConversationTelemetryLayerModule = require(AppChat.Telemetry.Layers.ChatConversationTelemetryLayer)
local ChatMessageContainerConstantsModule = require(script.Parent.ChatMessageContainerConstants)
local GameAssetCardModule = require(script.Parent.ShareLinkComponents.GameCardComponents.GameAssetCard)
local _ = require(script.Parent.Grouping.MessageGroupShape)
local PlaceIdContainerModule = require(script.Parent.ShareLinkComponents.GameCardComponents.PlaceIdContainer)
local PlainTextModule = require(script.Parent.PlainText)
local ShareLinkContainerModule = require(script.Parent.ShareLinkComponents.ShareLinkContainer)
local ShareLinkV2PresentationModule = require(script.Parent.ShareLinkComponents.ShareLinkV2Presentation)
local _ = require(script.Parent.Utils.attachTextToLinkCard)
local GetShareLinkV2PresentationModule = require(script.Parent.ShareLinkComponents.getShareLinkV2Presentation)
local ToMessageGroupShapeModule = require(script.Parent.Grouping.toMessageGroupShape)
local UseTelemetryModule = require(AppChat.Telemetry.useTelemetry)
local UseScaledValueFunction = FoundationModule.Hooks.useScaledValue
local BUBBLEPADDING = ChatMessageContainerConstantsModule.BUBBLE_PADDING
local TEXTBUBBLEXPADDING = ChatMessageContainerConstantsModule.TEXT_BUBBLE_X_PADDING
local TEXTBUBBLEXWIDEADDITIONALPADDING = ChatMessageContainerConstantsModule.TEXT_BUBBLE_X_WIDE_ADDITIONAL_PADDING

local function useCardPresentations(Cards)
	-- upvalues: GetShareLinkV2StoreModule (copy), ReactModule (copy), CryoModule (copy), SignalsModule (copy), GetShareLinkV2PresentationModule (copy), ShareLinkV2PresentationModule (copy), SignalsReactModule (copy)
	local ShareLinkV2StoreModule = GetShareLinkV2StoreModule(false)
	
	return SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: CryoModule (upval), Cards (copy), ShareLinkV2StoreModule (copy), SignalsModule (upval), GetShareLinkV2PresentationModule (upval), ShareLinkV2PresentationModule (upval)
		local MapResult = CryoModule.List.map(Cards, function(p1)
			-- upvalues: ShareLinkV2StoreModule (upval)
			local ShareLink = p1.shareLink
			
			return if ShareLink and ShareLink.version == 2 then ShareLinkV2StoreModule.getAndFetchClassification(ShareLink.linkId) else false
		end)
		
		return SignalsModule.createComputed(function(p1)
			-- upvalues: CryoModule (upval), MapResult (copy), GetShareLinkV2PresentationModule (upval), ShareLinkV2PresentationModule (upval)
			return CryoModule.List.map(MapResult, function(p2)
				-- upvalues: GetShareLinkV2PresentationModule (upval), p1 (copy), ShareLinkV2PresentationModule (upval)
				return if p2 then GetShareLinkV2PresentationModule(p2.data(p1), p2.status(p1)) else ShareLinkV2PresentationModule.Card
			end)
		end)
	end, { ShareLinkV2StoreModule, Cards })))
end

return function(p1)
	-- upvalues: UseScaledValueFunction (copy), ConstantsModule (copy), useCardPresentations (copy), ShareLinkV2PresentationModule (copy), ReactModule (copy), ToMessageGroupShapeModule (copy), CryoModule (copy), UseTelemetryModule (copy), ChatConversationTelemetryLayerModule (copy), ChatConversationTelemetryEventsModule (copy), TEXTBUBBLEXPADDING (copy), BUBBLEPADDING (copy), TEXTBUBBLEXWIDEADDITIONALPADDING (copy), GetTextSizeFunction (copy), PlainTextModule (copy), AttachedLinkCardsTextModule (copy), GameAssetCardModule (copy), ShareLinkContainerModule (copy), PlaceIdContainerModule (copy), FoundationModule (copy), AssetCardOpenActionContextModule (copy)
	local RowProps = p1.rowProps
	local LinkCards = p1.linkCards
	local Cards = LinkCards.cards
	local UseScaledValueResult = UseScaledValueFunction(ConstantsModule.AssetCard.WIDTH)
	local UseCardPresentationsResult = useCardPresentations(Cards)
	local List = {}
	
	for i, value in UseCardPresentationsResult do
		if value ~= ShareLinkV2PresentationModule.Fallback then
			table.insert(List, i)
		end
	end
	local HasTextBesideLinks = LinkCards.hasTextBesideLinks or #List < #Cards
	local v1 = #List + (if HasTextBesideLinks then 1 else 0)
	local HasTail = RowProps.hasTail
	local IsLastMessageInMessageGroup = RowProps.isLastMessageInMessageGroup
	local IsIncoming = RowProps.isIncoming
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: ToMessageGroupShapeModule (upval), HasTail (copy), IsLastMessageInMessageGroup (copy), IsIncoming (copy), v1 (copy), CryoModule (upval)
		local MessageGroupShapeModule = ToMessageGroupShapeModule(HasTail, IsLastMessageInMessageGroup, false, IsIncoming)
		local Buffer = table.create(v1)
		
		for i = 1, v1 do
			Buffer[i] = CryoModule.Dictionary.join(MessageGroupShapeModule, { joinedAbove = i > 1, joinedBelow = i < v1 })
		end
		return Buffer
	end, { v1, HasTail, IsLastMessageInMessageGroup, IsIncoming })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: CryoModule (upval), Cards (copy)
		return CryoModule.List.map(Cards, function()
			return { current = nil }
		end)
	end, { Cards })
	local UseTelemetryModuleResult = UseTelemetryModule(ChatConversationTelemetryLayerModule.Context)
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: UseMemoResult1 (copy), Cards (copy), UseTelemetryModuleResult (copy), ChatConversationTelemetryEventsModule (upval)
		local CurrentFunction: () -> () = UseMemoResult1[p2].current
		
		if CurrentFunction ~= nil then
			local Card = Cards[p2]
			UseTelemetryModuleResult.emit(ChatConversationTelemetryEventsModule.AttachedLinkCardLinkClicked, {
				placeId = Card.placeId,
				shareLinkId = if Card.shareLink then Card.shareLink.linkId else nil
			})
			CurrentFunction()
			
			return
		end
	end, { UseMemoResult1, Cards, UseTelemetryModuleResult })
	
	if #List == 0 then
		local Joined = table.concat((CryoModule.List.map(LinkCards.text, function(p2)
			return p2.text
		end)))
		
		return ReactModule.createElement(PlainTextModule, CryoModule.Dictionary.join(RowProps, {
			text = Joined,
			maxWidth = GetTextSizeFunction(Joined, RowProps.textSize, RowProps.font, Vector2.new(RowProps.parentWidth - (TEXTBUBBLEXPADDING + BUBBLEPADDING) * 2 - (if RowProps.wideMode then TEXTBUBBLEXWIDEADDITIONALPADDING else 0), 10000)).X + BUBBLEPADDING * 2
		}))
	end
	local Elements = {}
	
	if HasTextBesideLinks then
		Elements.Text = ReactModule.createElement(AttachedLinkCardsTextModule, {
			LayoutOrder = 1,
			text = LinkCards.text,
			cardPresentations = UseCardPresentationsResult,
			onLinkActivated = UseResult,
			groupShape = UseMemoResult[1]
		})
	end
	for i1, value1 in List do
		local Card = Cards[value1]
		local LayoutOrder = i1 + (if HasTextBesideLinks then 1 else 0)
		local UseMemoResultEntry = UseMemoResult[LayoutOrder]
		local BubbleRef = if i1 == 1 then RowProps.bubbleRef else nil
		Elements[`Card{value1}`] = ReactModule.createElement(FoundationModule.View, {
			tag = "auto-y",
			Size = UDim2.fromOffset(UseScaledValueResult, 0),
			LayoutOrder = LayoutOrder
		}, {
			OpenAction = ReactModule.createElement(AssetCardOpenActionContextModule.Provider, { value = UseMemoResult1[value1] }, {
				Card = if UseCardPresentationsResult[value1] == ShareLinkV2PresentationModule.Loading then ReactModule.createElement(GameAssetCardModule, { isLoading = true, groupShape = UseMemoResultEntry }) else ReactModule.createElement(if Card.shareLink then ShareLinkContainerModule else PlaceIdContainerModule, CryoModule.Dictionary.join(p1.cardProps, {
					placeId = Card.placeId or CryoModule.None,
					isEarlyTesting = Card.isEarlyTesting or CryoModule.None,
					shareLink = Card.shareLink or CryoModule.None,
					attachedLinkCards = CryoModule.None,
					groupShape = UseMemoResultEntry,
					mediaRef = BubbleRef or CryoModule.None
				}))
			})
		})
	end
	return ReactModule.createElement(FoundationModule.View, {
		tag = "col auto-y",
		testId = "AttachedLinkCards",
		Size = UDim2.fromOffset(UseScaledValueResult, 0),
		LayoutOrder = RowProps.LayoutOrder
	}, Elements)
end