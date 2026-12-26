-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.6ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local _ = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local SocialCarouselModule = require(Parent.SocialCarousel)
local ViewRecyclerModule = require(Parent.ViewRecycler)
local ChatLandingModalContainerModule = require(script.Parent.ChatLandingModal.ChatLandingModalContainer)
local ConversationGroupsEntryContainerModule = require(script.Parent.ConversationGroupsEntryContainer)
local ConversationListItemKindModule = require(script.Parent.ConversationListItemKind)
local _ = require(script.Parent.ConversationListTrailingItems)
local ConversationRowModule = require(script.Parent.ConversationRow.ConversationRow)
local ConversationRowBindingHostModule = require(script.Parent.ConversationRow.ConversationRowBindingHost)
local UseMarkedRowRefModule = require(script.Parent.ConversationRow.useMarkedRowRef)
local PartyQuickStartContainerModule = require(script.Parent.PartyQuickStartContainer)
local UseChatPagePaddingModule = require(AppChat.Contexts.ChatPagePadding.useChatPagePadding)
local FFlagAppChatUseBindingViewRecyclerConversationRowModule = require(AppChat.Flags.FFlagAppChatUseBindingViewRecyclerConversationRow)
local FFlagFriendsChatSuggestedUsers = require(Parent.SharedFlags).FFlagFriendsChatSuggestedUsers
local Constants = SocialCarouselModule.Constants
local Text = FoundationModule.Text
local View = FoundationModule.View
local Data = {
	readiness = ViewRecyclerModule.RecyclableViewReadiness.ReadyOnCommit
}

local function selectCanvasSize(ItemSignalResult): UDim2
	return UDim2.new(1, 0, 0, ItemSignalResult.height)
end

local function selectCanvasBackgroundStyle(p1)
	return p1.backgroundStyle
end

local function SuggestedUserItemView(p1)
	-- upvalues: SignalsReactModule (copy), UseChatPagePaddingModule (copy), ReactModule (copy), View (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(p1.itemSignal)
	local RenderSuggestedUserFunction = SignalsReactModule.useSignalState(UseSignalStateResult.presentationSignal).renderSuggestedUser
	local UseChatPagePaddingModuleResult = UseChatPagePaddingModule()
	
	return ReactModule.createElement(View, {
		tag = "size-full-0 auto-y",
		padding = {
			left = UDim.new(0, UseChatPagePaddingModuleResult.left),
			right = UDim.new(0, UseChatPagePaddingModuleResult.right)
		}
	}, {
		[UseSignalStateResult.id] = if RenderSuggestedUserFunction == nil then nil else RenderSuggestedUserFunction(UseSignalStateResult.suggestedUser)
	})
end

local RecyclableView = ViewRecyclerModule.createRecyclableView(function(p1)
	-- upvalues: SignalsReactModule (copy), UseMarkedRowRefModule (copy), ReactModule (copy), ConversationRowModule (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(p1.itemSignal)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(UseSignalStateResult.presentationSignal)
	
	return ReactModule.createElement(ConversationRowModule, {
		ref = UseMarkedRowRefModule(p1.itemSignal),
		conversationId = UseSignalStateResult.id,
		entryHeight = UseSignalStateResult1.entryHeight,
		isSquadEnabled = UseSignalStateResult1.isSquadEnabled,
		isWideMode = UseSignalStateResult1.isWideMode,
		onActivated = UseSignalStateResult1.onActivated,
		onSquadJoinButtonActivated = UseSignalStateResult1.onSquadJoinButtonActivated,
		fireImpressionEvent = UseSignalStateResult1.fireImpressionEvent,
		fireClickEvent = UseSignalStateResult1.fireClickEvent,
		showBackground = UseSignalStateResult1.showBackground,
		localUserId = UseSignalStateResult1.localUserId,
		debugCellValue = if UseSignalStateResult1.isDebugEnabled then UseSignalStateResult.id else nil,
		hideDivider = UseSignalStateResult.hideDivider
	})
end, Data)
local RecyclableView1 = ViewRecyclerModule.createRecyclableView(function(p1)
	-- upvalues: ReactModule (copy), ConversationRowBindingHostModule (copy)
	return ReactModule.createElement(ConversationRowBindingHostModule, { itemSignal = p1.itemSignal })
end)
local RecyclableView2 = ViewRecyclerModule.createRecyclableView(function(p1)
	-- upvalues: SignalsReactModule (copy), selectCanvasSize (copy), ReactModule (copy), View (copy)
	return ReactModule.createElement(View, {
		BorderSizePixel = 0,
		Size = SignalsReactModule.useSignalBinding(function(p2)
			-- upvalues: selectCanvasSize (upval), p1 (copy)
			return selectCanvasSize(p1.itemSignal(p2))
		end),
		backgroundStyle = SignalsReactModule.useSignalBinding(function(p2)
			-- upvalues: p1 (copy)
			return p1.itemSignal(p2).backgroundStyle
		end)
	})
end)
local RecyclableView3 = ViewRecyclerModule.createRecyclableView(function(p1)
	-- upvalues: SignalsReactModule (copy), ConversationListItemKindModule (copy), UseChatPagePaddingModule (copy), ReactModule (copy), View (copy), Text (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(p1.itemSignal)
	local IsKindMatch = UseSignalStateResult.kind == ConversationListItemKindModule.SectionHeader
	local UseChatPagePaddingModuleResult = UseChatPagePaddingModule()
	
	return ReactModule.createElement(View, {
		tag = "size-full-0 auto-y padding-y-small",
		padding = {
			left = UDim.new(0, UseChatPagePaddingModuleResult.left),
			right = UDim.new(0, UseChatPagePaddingModuleResult.right)
		}
	}, {
		Text = ReactModule.createElement(Text, {
			tag = {
				["size-full-0 auto-y text-wrap text-align-x-left"] = true,
				["text-title-medium content-emphasis"] = IsKindMatch,
				["text-body-small content-default"] = not IsKindMatch
			},
			Text = UseSignalStateResult.text
		})
	})
end, Data)
local Frozen = table.freeze({
	[ConversationListItemKindModule.CanvasBottomPadding] = RecyclableView2,
	[ConversationListItemKindModule.CanvasTopPadding] = RecyclableView2,
	[ConversationListItemKindModule.ChatLandingModal] = ViewRecyclerModule.createRecyclableView(function(_)
		-- upvalues: ReactModule (copy), ChatLandingModalContainerModule (copy)
		return ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y
		}, {
			ChatLandingModal = ReactModule.createElement(ChatLandingModalContainerModule)
		})
	end),
	[ConversationListItemKindModule.Conversation] = if FFlagAppChatUseBindingViewRecyclerConversationRowModule then RecyclableView1 else RecyclableView,
	[ConversationListItemKindModule.GroupLink] = ViewRecyclerModule.createRecyclableView(function(p1)
		-- upvalues: SignalsReactModule (copy), ReactModule (copy), ConversationGroupsEntryContainerModule (copy)
		return ReactModule.createElement(ConversationGroupsEntryContainerModule, {
			entryHeight = SignalsReactModule.useSignalState(p1.itemSignal).entryHeight
		})
	end, Data),
	[ConversationListItemKindModule.QuickStartLink] = ViewRecyclerModule.createRecyclableView(function(p1)
		-- upvalues: SignalsReactModule (copy), ReactModule (copy), PartyQuickStartContainerModule (copy)
		return ReactModule.createElement(PartyQuickStartContainerModule, {
			entryHeight = SignalsReactModule.useSignalState(p1.itemSignal).entryHeight
		})
	end, Data),
	[ConversationListItemKindModule.SectionHeader] = RecyclableView3,
	[ConversationListItemKindModule.SocialCarousel] = ViewRecyclerModule.createRecyclableView(function(p1)
		-- upvalues: SignalsReactModule (copy), ReactModule (copy), SocialCarouselModule (copy), Constants (copy)
		local UseSignalStateResult = SignalsReactModule.useSignalState(p1.itemSignal)
		
		return ReactModule.createElement(SocialCarouselModule.Entry, {
			roduxKey = "ChatAppReducer",
			hideCarouselHeader = true,
			customTileList = UseSignalStateResult.customTileList,
			source = if UseSignalStateResult.isInExperience then Constants.ANALYTICS.SRC.PARTY_PAGE_IN_EXP else Constants.ANALYTICS.SRC.PARTY_PAGE_UA,
			unifiedLogging = UseSignalStateResult.unifiedLogging
		})
	end, Data),
	[ConversationListItemKindModule.StatusText] = RecyclableView3,
	[ConversationListItemKindModule.SuggestedUser] = ViewRecyclerModule.createRecyclableView(SuggestedUserItemView, Data),
	[ConversationListItemKindModule.SuggestedUserPlaceholder] = if FFlagFriendsChatSuggestedUsers then ViewRecyclerModule.createRecyclableView(SuggestedUserItemView, Data) else nil
})

return table.freeze({
	canvasBottomPadding = function(Height, BackgroundStyle)
		-- upvalues: ConversationListItemKindModule (copy)
		return {
			id = "CanvasBottomPadding",
			kind = ConversationListItemKindModule.CanvasBottomPadding,
			height = Height,
			backgroundStyle = BackgroundStyle
		}
	end,
	canvasTopPadding = function(Height, BackgroundStyle)
		-- upvalues: ConversationListItemKindModule (copy)
		return {
			id = "CanvasTopPadding",
			kind = ConversationListItemKindModule.CanvasTopPadding,
			height = Height,
			backgroundStyle = BackgroundStyle
		}
	end,
	chatLandingModal = function()
		-- upvalues: ConversationListItemKindModule (copy)
		return {
			id = "UnfilteredThreadsFtux",
			kind = ConversationListItemKindModule.ChatLandingModal
		}
	end,
	conversation = function(p1, PresentationSignal, HideDivider)
		-- upvalues: ConversationListItemKindModule (copy)
		return {
			id = tostring(p1),
			kind = ConversationListItemKindModule.Conversation,
			presentationSignal = PresentationSignal,
			hideDivider = HideDivider
		}
	end,
	getItemKey = function(p1)
		return p1.id
	end,
	getItemType = function(p1)
		-- upvalues: Frozen (copy)
		local FrozenEntry = Frozen[p1.kind]
		assert(FrozenEntry ~= nil, `ConversationListViewRecycler: unknown item kind "{tostring(p13.kind)}"`)
		
		return FrozenEntry
	end,
	groupLink = function(EntryHeight)
		-- upvalues: ConversationListItemKindModule (copy)
		return {
			id = "ConversationGroupsEntryContainer",
			kind = ConversationListItemKindModule.GroupLink,
			entryHeight = EntryHeight
		}
	end,
	quickStart = function(EntryHeight)
		-- upvalues: ConversationListItemKindModule (copy)
		return {
			id = "PartyQuickStartContainer",
			kind = ConversationListItemKindModule.QuickStartLink,
			entryHeight = EntryHeight
		}
	end,
	socialCarousel = function(CustomTileList, IsInExperience, UnifiedLogging)
		-- upvalues: ConversationListItemKindModule (copy)
		return {
			id = "SocialCarousel",
			kind = ConversationListItemKindModule.SocialCarousel,
			customTileList = CustomTileList,
			isInExperience = IsInExperience,
			unifiedLogging = UnifiedLogging
		}
	end,
	suggestedUser = function(SuggestedUser, PresentationSignal)
		return {
			id = SuggestedUser.id,
			kind = SuggestedUser.kind,
			suggestedUser = SuggestedUser,
			presentationSignal = PresentationSignal
		}
	end
})