local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local ViewRecyclerModule = require(Parent.ViewRecycler)
local SignalsReactModule = require(Parent.SignalsReact)
local SignalsModule = require(Parent.Signals)
local SizingModule = require(script.Parent.Parent.Sizing)
local BubbleItemFrameModule = require(script.Parent.Bubble.BubbleItemFrame)
local MessageBubbleItemModule = require(script.Parent.Bubble.MessageBubbleItem)
local DiscussionItemFrameModule = require(script.Parent.Discussion.DiscussionItemFrame)
local MessageDiscussionItemModule = require(script.Parent.Discussion.MessageDiscussionItem)
local InlineItemFrameModule = require(script.Parent.Inline.InlineItemFrame)
local MessageInlineItemModule = require(script.Parent.Inline.MessageInlineItem)
local SystemItemModule = require(script.Parent.SystemItem)
local TimestampItemModule = require(script.Parent.TimestampItem)
local DebugModule = require(script.Parent.Parent.Typing.Debug)
local TypingItemModule = require(script.Parent.TypingItem)
local _ = require(script.Parent.Parent.Typing.TypingTypes)
local GroupMessagesModule = require(script.Parent.groupMessages)
local IsScrollInputModule = require(script.Parent.isScrollInput)
local _ = require(script.Parent.MessageRenderedContext)
local ProjectMessageEnvelopeModule = require(script.Parent.projectMessageEnvelope)
local UseKeepEndOnResizeModule = require(script.Parent.useKeepEndOnResize)
local UseMessageListLayoutModule = require(script.Parent.useMessageListLayout)
local UsePropSignalModule = require(ChatUIPrimitives.Hooks.usePropSignal)
local FFlagExpChatMessageListScrollParityModule = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListScrollParity)
local FIntExpChatMessageListOverscanRowsModule = require(ChatUIPrimitives.Flags.FIntExpChatMessageListOverscanRows)
local FFlagExpChatTypingIndicators = require(Parent.SharedFlags).FFlagExpChatTypingIndicators
local _ = require(script.Parent.Parent.Types)
local CreateResult = ViewRecyclerModule.ChatPreset.create()
local EndReachedThreshold = { viewportFraction = 1 }

local function getRowKey(p1)
	return p1.id
end

local config = {
	hideWhilePending = true,
	readiness = ViewRecyclerModule.RecyclableViewReadiness.ReadyOnCommit
}

local function _(p1, p2)
	-- upvalues: ViewRecyclerModule (copy), ReactModule (copy), config (copy)
	return (ViewRecyclerModule.createRecyclableView(function(p3)
		-- upvalues: ReactModule (upval), p2 (copy), p1 (copy)
		return ReactModule.createElement(p2, {}, {
			Item = ReactModule.createElement(p1, { itemSignal = p3.itemSignal })
		})
	end, config))
end

local function HeaderFrame(p1)
	-- upvalues: ReactModule (copy)
	return ReactModule.createElement(ReactModule.Fragment, nil, p1.children)
end

local config1 = { kind = "header", id = "$header" }
local config2 = { kind = "endSpacer", id = "$endSpacer" }
local Component = require(script.Parent.HeaderItem).Component
local RecyclableView = ViewRecyclerModule.createRecyclableView(function(p1)
	-- upvalues: ReactModule (copy), HeaderFrame (copy), Component (copy)
	return ReactModule.createElement(HeaderFrame, {}, {
		Item = ReactModule.createElement(Component, { itemSignal = p1.itemSignal })
	})
end, config)
local RecyclableView1 = ViewRecyclerModule.createRecyclableView(function()
	-- upvalues: ReactModule (copy), FoundationModule (copy)
	return ReactModule.createElement(FoundationModule.View, {
		tag = "size-full-200",
		testId = "message-list-end-spacer"
	})
end, config)
local Config = if FFlagExpChatTypingIndicators then {
	inline = ViewRecyclerModule.createRecyclableView(function(p1)
		-- upvalues: ReactModule (copy), InlineItemFrameModule (copy), TypingItemModule (copy)
		return ReactModule.createElement(InlineItemFrameModule, {}, {
			Item = ReactModule.createElement(TypingItemModule, { itemSignal = p1.itemSignal })
		})
	end, config),
	bubble = ViewRecyclerModule.createRecyclableView(function(p1)
		-- upvalues: ReactModule (copy), BubbleItemFrameModule (copy), TypingItemModule (copy)
		return ReactModule.createElement(BubbleItemFrameModule, {}, {
			Item = ReactModule.createElement(TypingItemModule, { itemSignal = p1.itemSignal })
		})
	end, config),
	discussion = ViewRecyclerModule.createRecyclableView(function(p1)
		-- upvalues: ReactModule (copy), DiscussionItemFrameModule (copy), TypingItemModule (copy)
		return ReactModule.createElement(DiscussionItemFrameModule, {}, {
			Item = ReactModule.createElement(TypingItemModule, { itemSignal = p1.itemSignal })
		})
	end, config)
} else nil
local config3 = {
	inline = {
		message = ViewRecyclerModule.createRecyclableView(function(p1)
			-- upvalues: ReactModule (copy), InlineItemFrameModule (copy), MessageInlineItemModule (copy)
			return ReactModule.createElement(InlineItemFrameModule, {}, {
				Item = ReactModule.createElement(MessageInlineItemModule, { itemSignal = p1.itemSignal })
			})
		end, config),
		timestamp = ViewRecyclerModule.createRecyclableView(function(p1)
			-- upvalues: ReactModule (copy), InlineItemFrameModule (copy), TimestampItemModule (copy)
			return ReactModule.createElement(InlineItemFrameModule, {}, {
				Item = ReactModule.createElement(TimestampItemModule, { itemSignal = p1.itemSignal })
			})
		end, config),
		system = ViewRecyclerModule.createRecyclableView(function(p1)
			-- upvalues: ReactModule (copy), InlineItemFrameModule (copy), SystemItemModule (copy)
			return ReactModule.createElement(InlineItemFrameModule, {}, {
				Item = ReactModule.createElement(SystemItemModule, { itemSignal = p1.itemSignal })
			})
		end, config),
		header = RecyclableView,
		typing = if Config then Config.inline else nil
	},
	bubble = {
		message = ViewRecyclerModule.createRecyclableView(function(p1)
			-- upvalues: ReactModule (copy), BubbleItemFrameModule (copy), MessageBubbleItemModule (copy)
			return ReactModule.createElement(BubbleItemFrameModule, {}, {
				Item = ReactModule.createElement(MessageBubbleItemModule, { itemSignal = p1.itemSignal })
			})
		end, config),
		timestamp = ViewRecyclerModule.createRecyclableView(function(p1)
			-- upvalues: ReactModule (copy), BubbleItemFrameModule (copy), TimestampItemModule (copy)
			return ReactModule.createElement(BubbleItemFrameModule, {}, {
				Item = ReactModule.createElement(TimestampItemModule, { itemSignal = p1.itemSignal })
			})
		end, config),
		system = ViewRecyclerModule.createRecyclableView(function(p1)
			-- upvalues: ReactModule (copy), BubbleItemFrameModule (copy), SystemItemModule (copy)
			return ReactModule.createElement(BubbleItemFrameModule, {}, {
				Item = ReactModule.createElement(SystemItemModule, { itemSignal = p1.itemSignal })
			})
		end, config),
		header = RecyclableView,
		endSpacer = RecyclableView1,
		typing = if Config then Config.bubble else nil
	},
	discussion = {
		message = ViewRecyclerModule.createRecyclableView(function(p1)
			-- upvalues: ReactModule (copy), DiscussionItemFrameModule (copy), MessageDiscussionItemModule (copy)
			return ReactModule.createElement(DiscussionItemFrameModule, {}, {
				Item = ReactModule.createElement(MessageDiscussionItemModule, { itemSignal = p1.itemSignal })
			})
		end, config),
		system = ViewRecyclerModule.createRecyclableView(function(p1)
			-- upvalues: ReactModule (copy), DiscussionItemFrameModule (copy), SystemItemModule (copy)
			return ReactModule.createElement(DiscussionItemFrameModule, {}, {
				Item = ReactModule.createElement(SystemItemModule, { itemSignal = p1.itemSignal })
			})
		end, config),
		header = RecyclableView,
		endSpacer = RecyclableView1,
		typing = if Config then Config.discussion else nil
	}
}

return function(p1)
	-- upvalues: ReactModule (copy), SignalsModule (copy), ProjectMessageEnvelopeModule (copy), UsePropSignalModule (copy), GroupMessagesModule (copy), SignalsReactModule (copy), config3 (copy), SizingModule (copy), UseMessageListLayoutModule (copy), IsScrollInputModule (copy), FFlagExpChatTypingIndicators (copy), config1 (copy), config2 (copy), getRowKey (copy), FFlagExpChatMessageListScrollParityModule (copy), UseKeepEndOnResizeModule (copy), CreateResult (copy), ViewRecyclerModule (copy), FIntExpChatMessageListOverscanRowsModule (copy), EndReachedThreshold (copy), DebugModule (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), p1 (copy), ProjectMessageEnvelopeModule (upval)
		local t = {}
		
		return SignalsModule.createComputed(function(p2)
			-- upvalues: p1 (upval), t (ref), ProjectMessageEnvelopeModule (upval)
			local t1 = {}
			local List = {}
			
			for _, Source in p1.getMessageEnvelopes(p2) do
				local Entry = t[Source.stableId]
				local ProjectMessageEnvelopeModuleResult = if Entry == nil or Entry.source ~= Source then ProjectMessageEnvelopeModule(Source) else Entry.rendered
				t1[Source.stableId] = {
					source = Source,
					rendered = ProjectMessageEnvelopeModuleResult
				}
				table.insert(List, ProjectMessageEnvelopeModuleResult)
			end
			t = t1
			
			return List
		end)
	end, { p1.getMessageEnvelopes })
	local UsePropSignalModuleResult = UsePropSignalModule(p1.maxGroupSize)
	local UsePropSignalModuleResult1 = UsePropSignalModule(p1.maxGroupGapMs)
	local UsePropSignalModuleResult2 = UsePropSignalModule(p1.groupingEnabled)
	local IsNotDiscussion = p1.displayMode ~= "discussion"
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), UseMemoResult (copy), UsePropSignalModuleResult2 (copy), GroupMessagesModule (upval), UsePropSignalModuleResult (copy), UsePropSignalModuleResult1 (copy), IsNotDiscussion (copy)
		local t = {}
		
		return SignalsModule.createComputed(function(p2)
			-- upvalues: UseMemoResult (upval), UsePropSignalModuleResult2 (upval), GroupMessagesModule (upval), t (ref), UsePropSignalModuleResult (upval), UsePropSignalModuleResult1 (upval), IsNotDiscussion (upval)
			local UseMemoResultResult = UseMemoResult(p2)
			local UngroupedRowsResult = if UsePropSignalModuleResult2(p2) == false then GroupMessagesModule.ungroupedRows(UseMemoResultResult, t) else GroupMessagesModule.groupMessages(UseMemoResultResult, UsePropSignalModuleResult(p2), UsePropSignalModuleResult1(p2), t, { shouldInsertTimestampRows = IsNotDiscussion })
			t = UngroupedRowsResult
			
			return UngroupedRowsResult
		end)
	end, {
		UseMemoResult,
		UsePropSignalModuleResult,
		UsePropSignalModuleResult1,
		UsePropSignalModuleResult2,
		IsNotDiscussion
	})))
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: config3 (upval), p1 (copy)
		local Entry = config3[p1.displayMode]
		
		if Entry == nil then
			error("Invalid display mode: " .. p1.displayMode)
		end
		local Entry1 = Entry[p2.kind]
		
		if Entry1 == nil then
			error("Invalid row kind: " .. p2.kind)
		end
		return Entry1
	end, { p1.displayMode })
	local UseMeasuredResult = SizingModule.useMeasured()
	local UseResolvedSizingResult = SizingModule.useResolvedSizing(if UseMeasuredResult then UseMeasuredResult.density else "regular", if UseMeasuredResult then UseMeasuredResult.widthUnits else 1)
	local UseMessageListLayoutModuleResult = UseMessageListLayoutModule(if p1.displayMode == "discussion" then UseResolvedSizingResult.discussion.estimatedRowHeight else nil)
	local ScrollBarThickness = UseResolvedSizingResult.list.scrollBarThickness
	local ScrollBarInset = UseResolvedSizingResult.list.scrollBarInset
	local ScrollBarColor = UseResolvedSizingResult.list.scrollBarColor
	local OnUserScrollInputFunction = p1.onUserScrollInput
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: ScrollBarThickness (copy), ScrollBarInset (copy), ScrollBarColor (copy), OnUserScrollInputFunction (copy), ReactModule (upval), IsScrollInputModule (upval)
		local config = {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = ScrollBarThickness,
			VerticalScrollBarInset = ScrollBarInset,
			ScrollBarImageColor3 = ScrollBarColor
		}
		
		if OnUserScrollInputFunction ~= nil then
			config[ReactModule.Event.InputBegan] = function(_, p2)
				-- upvalues: IsScrollInputModule (upval), OnUserScrollInputFunction (copy)
				if IsScrollInputModule(p2, false) then
					OnUserScrollInputFunction()
				end
			end
			
			config[ReactModule.Event.InputChanged] = function(_, p2)
				-- upvalues: IsScrollInputModule (upval), OnUserScrollInputFunction (copy)
				if IsScrollInputModule(p2, true) then
					OnUserScrollInputFunction()
				end
			end
		end
		return config
	end, {
		ScrollBarThickness,
		OnUserScrollInputFunction,
		ScrollBarInset,
		ScrollBarColor
	})
	local v1 = nil
	
	if FFlagExpChatTypingIndicators then
		local TypingStore = p1.typingStore
		local TypingChannel = if TypingStore then p1.typingChannel else nil
		local UseMemoResult2 = ReactModule.useMemo(function()
			-- upvalues: TypingStore (copy), TypingChannel (copy)
			return if TypingStore == nil or TypingChannel == nil then nil else {
				kind = "typing",
				id = "$typing",
				store = TypingStore,
				channel = TypingChannel
			}
		end, { TypingStore, TypingChannel })
		v1 = if SignalsReactModule.useSignalState((ReactModule.useMemo(function()
			-- upvalues: TypingStore (copy), TypingChannel (copy), SignalsModule (upval)
			local HeldTypersResult = if TypingStore and TypingChannel then TypingStore.heldTypers(TypingChannel) else nil
			
			return SignalsModule.createComputed(function(p2): boolean
				-- upvalues: HeldTypersResult (copy)
				return HeldTypersResult ~= nil and HeldTypersResult(p2).phase ~= "hidden"
			end)
		end, { TypingStore, TypingChannel }))) then UseMemoResult2 else nil
	end
	local HasHeader = p1.header ~= nil
	local IsBubble: boolean = p1.displayMode == "bubble" or p1.displayMode == "discussion"
	local UseMemoResult3 = ReactModule.useMemo(function()
		-- upvalues: UseSignalStateResult (copy), HasHeader (copy), IsBubble (copy), v1 (ref), config1 (upval), config2 (upval), getRowKey (upval)
		local Copy = if HasHeader or IsBubble or v1 then table.clone(UseSignalStateResult) else UseSignalStateResult
		
		if HasHeader then
			table.insert(Copy, 1, config1)
		end
		if v1 then
			table.insert(Copy, v1)
		end
		if IsBubble then
			table.insert(Copy, config2)
		end
		return { items = Copy, getItemKey = getRowKey }
	end, { UseSignalStateResult, HasHeader, IsBubble, v1 })
	local UseRefResult = ReactModule.useRef(nil)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseRefResult1 = ReactModule.useRef(p1.initialScrollPosition)
	
	if FFlagExpChatMessageListScrollParityModule then
		UseKeepEndOnResizeModule(UseStateResult, UseRefResult)
	end
	local OnNearOldestMessage = p1.onNearOldestMessage
	local OnNearNewestMessage = p1.onNearNewestMessage
	local UseMemoResult4 = ReactModule.useMemo(function()
		-- upvalues: CreateResult (upval), UseRefResult1 (copy), ViewRecyclerModule (upval), UseRefResult (copy), UseStateResult2 (copy), UseMemoResult1 (copy), UseMemoResult3 (copy), UseMessageListLayoutModuleResult (copy), UseResult (copy), FIntExpChatMessageListOverscanRowsModule (upval), OnNearOldestMessage (copy), EndReachedThreshold (upval), OnNearNewestMessage (copy)
		local Copy = table.clone(CreateResult)
		
		if UseRefResult1.current == "start" then
			Copy.initialScrollAlignment = ViewRecyclerModule.ScrollAlignment.Start
		end
		Copy.listRef = UseRefResult
		Copy.scrollingFrameRef = UseStateResult2
		Copy.scrollingFrameProps = UseMemoResult1
		Copy.data = UseMemoResult3
		Copy.layout = UseMessageListLayoutModuleResult
		Copy.axis = ViewRecyclerModule.Axis.Y
		Copy.itemType = UseResult
		Copy.overscan = FIntExpChatMessageListOverscanRowsModule
		
		if OnNearOldestMessage ~= nil then
			Copy.onStartReached = OnNearOldestMessage
			Copy.startReachedThreshold = EndReachedThreshold
		end
		if OnNearNewestMessage ~= nil then
			Copy.onEndReached = OnNearNewestMessage
			Copy.endReachedThreshold = EndReachedThreshold
		end
		return Copy
	end, {
		UseMemoResult3, UseMessageListLayoutModuleResult, UseResult, UseMemoResult1,
		OnNearOldestMessage, OnNearNewestMessage
	})
	local TypingChannel1 = p1.typingChannel
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (copy), TypingChannel1 (copy), DebugModule (upval)
		if UseStateResult ~= nil and TypingChannel1 ~= nil then
			DebugModule.registerScroll(TypingChannel1, UseStateResult)
		end
	end, { UseStateResult, TypingChannel1 })
	local UseRefResult2 = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), UseRefResult2 (copy), UseRefResult1 (copy)
		local Current = UseRefResult.current
		
		if UseRefResult2.current or Current == nil then return end
		UseRefResult2.current = true
		
		if UseRefResult1.current == "start" then
			Current.scrollToStart()
			
			return
		end
	end, { UseStateResult })
	local OnCanvasPositionChangedFunction = p1.onCanvasPositionChanged
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (copy), OnCanvasPositionChangedFunction (copy)
		if UseStateResult == nil or OnCanvasPositionChangedFunction == nil then
			return nil
		else
			local function report()
				-- upvalues: OnCanvasPositionChangedFunction (copy), UseStateResult (copy)
				OnCanvasPositionChangedFunction(UseStateResult.CanvasPosition)
			end
			
			OnCanvasPositionChangedFunction(UseStateResult.CanvasPosition)
			local Connection = UseStateResult:GetPropertyChangedSignal("CanvasPosition"):Connect(report)
			
			return function()
				-- upvalues: Connection (copy)
				Connection:Disconnect()
			end
		end
	end, { UseStateResult, OnCanvasPositionChangedFunction })
	
	return {
		sizing = UseResolvedSizingResult,
		isMeasured = UseMeasuredResult ~= nil,
		listProps = UseMemoResult4
	}
end