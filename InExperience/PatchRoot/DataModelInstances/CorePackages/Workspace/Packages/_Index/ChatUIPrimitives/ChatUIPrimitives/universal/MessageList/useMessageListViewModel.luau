-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.0ms ]]

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local ViewRecyclerModule = require(Parent.ViewRecycler)
local SignalsReactModule = require(Parent.SignalsReact)
local SignalsModule = require(Parent.Signals)
local SizingModule = require(script.Parent.Parent.Sizing)
local DisplayModule = require(script.Parent.Display)
local BubbleItemFrameModule = require(script.Parent.Bubble.BubbleItemFrame)
local MessageBubbleItemModule = require(script.Parent.Bubble.MessageBubbleItem)
local DiscussionItemFrameModule = require(script.Parent.Discussion.DiscussionItemFrame)
local MessageDiscussionItemModule = require(script.Parent.Discussion.MessageDiscussionItem)
local InlineItemFrameModule = require(script.Parent.Inline.InlineItemFrame)
local MessageInlineItemModule = require(script.Parent.Inline.MessageInlineItem)
local SystemInlineItemModule = require(script.Parent.Inline.SystemInlineItem)
local SystemItemModule = require(script.Parent.SystemItem)
local TimestampItemModule = require(script.Parent.TimestampItem)
local GroupMessagesModule = require(script.Parent.groupMessages)
local IsScrollInputModule = require(script.Parent.isScrollInput)
local _ = require(script.Parent.MessageRenderedContext)
local ProjectMessageEnvelopeModule = require(script.Parent.projectMessageEnvelope)
local UseKeepEndOnResizeModule = require(script.Parent.useKeepEndOnResize)
local UseMessageListLayoutModule = require(script.Parent.useMessageListLayout)
local UsePropSignalModule = require(ChatUIPrimitives.Hooks.usePropSignal)
local FFlagExpChatMessageListScrollParityModule = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListScrollParity)
local FFlagExpChatMessageListInlineMetricsModule = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListInlineMetrics)
local FIntExpChatMessageListOverscanRowsModule = require(ChatUIPrimitives.Flags.FIntExpChatMessageListOverscanRows)
local _ = require(script.Parent.Parent.Types)
local CreateResult = ViewRecyclerModule.ChatPreset.create()
local EndReachedThreshold = { viewportFraction = 1 }

local function getRowKey(p1)
	return p1.id
end

local Data = {
	hideWhilePending = true,
	readiness = ViewRecyclerModule.RecyclableViewReadiness.ReadyOnCommit
}

local function createItemView(p1, p2)
	-- upvalues: ViewRecyclerModule (copy), ReactModule (copy), Data (copy)
	return (ViewRecyclerModule.createRecyclableView(function(p3)
		-- upvalues: ReactModule (upval), p2 (copy), p1 (copy)
		return ReactModule.createElement(p2, {}, {
			Item = ReactModule.createElement(p1, { itemSignal = p3.itemSignal })
		})
	end, Data))
end

local function HeaderFrame(p1)
	-- upvalues: ReactModule (copy)
	return ReactModule.createElement(ReactModule.Fragment, nil, p1.children)
end

local HeaderInfo = { kind = "header", id = "$header" }
local EndSpacerInfo = { kind = "endSpacer", id = "$endSpacer" }
local Component = require(script.Parent.HeaderItem).Component
local RecyclableView = ViewRecyclerModule.createRecyclableView(function(p1)
	-- upvalues: ReactModule (copy), HeaderFrame (copy), Component (copy)
	return ReactModule.createElement(HeaderFrame, {}, {
		Item = ReactModule.createElement(Component, { itemSignal = p1.itemSignal })
	})
end, Data)
local RecyclableView1 = ViewRecyclerModule.createRecyclableView(function()
	-- upvalues: ReactModule (copy), FoundationModule (copy)
	return ReactModule.createElement(FoundationModule.View, {
		tag = "size-full-200",
		testId = "message-list-end-spacer"
	})
end, Data)
local SystemInlineItemModule1 = if FFlagExpChatMessageListInlineMetricsModule then SystemInlineItemModule else SystemItemModule
local Data1 = {
	inline = {
		message = ViewRecyclerModule.createRecyclableView(function(p1)
			-- upvalues: ReactModule (copy), InlineItemFrameModule (copy), MessageInlineItemModule (copy)
			return ReactModule.createElement(InlineItemFrameModule, {}, {
				Item = ReactModule.createElement(MessageInlineItemModule, { itemSignal = p1.itemSignal })
			})
		end, Data),
		timestamp = ViewRecyclerModule.createRecyclableView(function(p1)
			-- upvalues: ReactModule (copy), InlineItemFrameModule (copy), TimestampItemModule (copy)
			return ReactModule.createElement(InlineItemFrameModule, {}, {
				Item = ReactModule.createElement(TimestampItemModule, { itemSignal = p1.itemSignal })
			})
		end, Data),
		system = ViewRecyclerModule.createRecyclableView(function(p1)
			-- upvalues: ReactModule (copy), InlineItemFrameModule (copy), SystemInlineItemModule1 (copy)
			return ReactModule.createElement(InlineItemFrameModule, {}, {
				Item = ReactModule.createElement(SystemInlineItemModule1, { itemSignal = p1.itemSignal })
			})
		end, Data),
		header = RecyclableView
	},
	bubble = {
		message = ViewRecyclerModule.createRecyclableView(function(p1)
			-- upvalues: ReactModule (copy), BubbleItemFrameModule (copy), MessageBubbleItemModule (copy)
			return ReactModule.createElement(BubbleItemFrameModule, {}, {
				Item = ReactModule.createElement(MessageBubbleItemModule, { itemSignal = p1.itemSignal })
			})
		end, Data),
		timestamp = ViewRecyclerModule.createRecyclableView(function(p1)
			-- upvalues: ReactModule (copy), BubbleItemFrameModule (copy), TimestampItemModule (copy)
			return ReactModule.createElement(BubbleItemFrameModule, {}, {
				Item = ReactModule.createElement(TimestampItemModule, { itemSignal = p1.itemSignal })
			})
		end, Data),
		system = ViewRecyclerModule.createRecyclableView(function(p1)
			-- upvalues: ReactModule (copy), BubbleItemFrameModule (copy), SystemItemModule (copy)
			return ReactModule.createElement(BubbleItemFrameModule, {}, {
				Item = ReactModule.createElement(SystemItemModule, { itemSignal = p1.itemSignal })
			})
		end, Data),
		header = RecyclableView,
		endSpacer = RecyclableView1
	},
	discussion = {
		message = ViewRecyclerModule.createRecyclableView(function(p1)
			-- upvalues: ReactModule (copy), DiscussionItemFrameModule (copy), MessageDiscussionItemModule (copy)
			return ReactModule.createElement(DiscussionItemFrameModule, {}, {
				Item = ReactModule.createElement(MessageDiscussionItemModule, { itemSignal = p1.itemSignal })
			})
		end, Data),
		system = ViewRecyclerModule.createRecyclableView(function(p1)
			-- upvalues: ReactModule (copy), DiscussionItemFrameModule (copy), SystemItemModule (copy)
			return ReactModule.createElement(DiscussionItemFrameModule, {}, {
				Item = ReactModule.createElement(SystemItemModule, { itemSignal = p1.itemSignal })
			})
		end, Data),
		header = RecyclableView,
		endSpacer = RecyclableView1
	}
}

return function(p1)
	-- upvalues: ReactModule (copy), SignalsModule (copy), ProjectMessageEnvelopeModule (copy), UsePropSignalModule (copy), FFlagExpChatMessageListInlineMetricsModule (copy), DisplayModule (copy), GroupMessagesModule (copy), SignalsReactModule (copy), Data1 (copy), SizingModule (copy), UseMessageListLayoutModule (copy), IsScrollInputModule (copy), HeaderInfo (copy), EndSpacerInfo (copy), getRowKey (copy), FFlagExpChatMessageListScrollParityModule (copy), UseKeepEndOnResizeModule (copy), CreateResult (copy), ViewRecyclerModule (copy), FIntExpChatMessageListOverscanRowsModule (copy), EndReachedThreshold (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), p1 (copy), ProjectMessageEnvelopeModule (upval)
		local T = {}
		
		return SignalsModule.createComputed(function(p2)
			-- upvalues: p1 (upval), T (ref), ProjectMessageEnvelopeModule (upval)
			local T1 = {}
			local List = {}
			
			for _, Source in p1.getMessageEnvelopes(p2) do
				local Entry = T[Source.stableId]
				local ProjectMessageEnvelopeModuleResult = if Entry == nil or Entry.source ~= Source then ProjectMessageEnvelopeModule(Source) else Entry.rendered
				T1[Source.stableId] = {
					source = Source,
					rendered = ProjectMessageEnvelopeModuleResult
				}
				table.insert(List, ProjectMessageEnvelopeModuleResult)
			end
			T = T1
			
			return List
		end)
	end, { p1.getMessageEnvelopes })
	local UsePropSignalModuleResult = UsePropSignalModule(p1.maxGroupSize)
	local UsePropSignalModuleResult1 = UsePropSignalModule(p1.maxGroupGapMs)
	local UsePropSignalModuleResult2 = UsePropSignalModule(p1.groupingEnabled)
	local Mode = if FFlagExpChatMessageListInlineMetricsModule then DisplayModule.getMode(p1.display, p1.displayMode) else p1.displayMode
	local IsNotDiscussion = Mode ~= "discussion"
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), UseMemoResult (copy), UsePropSignalModuleResult2 (copy), GroupMessagesModule (upval), UsePropSignalModuleResult (copy), UsePropSignalModuleResult1 (copy), IsNotDiscussion (copy)
		local T = {}
		
		return SignalsModule.createComputed(function(p2)
			-- upvalues: UseMemoResult (upval), UsePropSignalModuleResult2 (upval), GroupMessagesModule (upval), T (ref), UsePropSignalModuleResult (upval), UsePropSignalModuleResult1 (upval), IsNotDiscussion (upval)
			local UseMemoResultResult = UseMemoResult(p2)
			local UngroupedRowsResult = if UsePropSignalModuleResult2(p2) == false then GroupMessagesModule.ungroupedRows(UseMemoResultResult, T) else GroupMessagesModule.groupMessages(UseMemoResultResult, UsePropSignalModuleResult(p2), UsePropSignalModuleResult1(p2), T, { shouldInsertTimestampRows = IsNotDiscussion })
			T = UngroupedRowsResult
			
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
		-- upvalues: Mode (copy), Data1 (upval)
		local Entry = if Mode == "inline" or Mode == "bubble" or Mode == "discussion" then Data1[Mode] else nil
		
		if Entry == nil then
			error("Invalid display mode: " .. tostring(Mode))
		end
		local Entry1 = Entry[p2.kind]
		
		if Entry1 == nil then
			error("Invalid row kind: " .. p2.kind)
		end
		return Entry1
	end, { Mode })
	local UseMeasuredResult = SizingModule.useMeasured()
	local UseResolvedSizingResult = SizingModule.useResolvedSizing(if UseMeasuredResult then UseMeasuredResult.density else "regular", if UseMeasuredResult then UseMeasuredResult.widthUnits else 1)
	local UseMessageListLayoutModuleResult = UseMessageListLayoutModule(if Mode == "discussion" then UseResolvedSizingResult.discussion.estimatedRowHeight else nil)
	local ScrollBarThickness = UseResolvedSizingResult.list.scrollBarThickness
	local ScrollBarInset = UseResolvedSizingResult.list.scrollBarInset
	local ScrollBarColor = UseResolvedSizingResult.list.scrollBarColor
	local OnUserScrollInputFunction = p1.onUserScrollInput
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: ScrollBarThickness (copy), ScrollBarInset (copy), ScrollBarColor (copy), OnUserScrollInputFunction (copy), ReactModule (upval), IsScrollInputModule (upval)
		local Properties = {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = ScrollBarThickness,
			VerticalScrollBarInset = ScrollBarInset,
			ScrollBarImageColor3 = ScrollBarColor
		}
		
		if OnUserScrollInputFunction ~= nil then
			Properties[ReactModule.Event.InputBegan] = function(_, p2)
				-- upvalues: IsScrollInputModule (upval), OnUserScrollInputFunction (copy)
				if IsScrollInputModule(p2, false) then
					OnUserScrollInputFunction()
				end
			end
			
			Properties[ReactModule.Event.InputChanged] = function(_, p2)
				-- upvalues: IsScrollInputModule (upval), OnUserScrollInputFunction (copy)
				if IsScrollInputModule(p2, true) then
					OnUserScrollInputFunction()
				end
			end
		end
		return Properties
	end, {
		ScrollBarThickness,
		OnUserScrollInputFunction,
		ScrollBarInset,
		ScrollBarColor
	})
	local HasHeader = p1.header ~= nil
	local IsBubble: boolean = Mode == "bubble" or Mode == "discussion"
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: UseSignalStateResult (copy), HasHeader (copy), IsBubble (copy), HeaderInfo (upval), EndSpacerInfo (upval), getRowKey (upval)
		local Copy = if HasHeader or IsBubble then table.clone(UseSignalStateResult) else UseSignalStateResult
		
		if HasHeader then
			table.insert(Copy, 1, HeaderInfo)
		end
		if IsBubble then
			table.insert(Copy, EndSpacerInfo)
		end
		return { items = Copy, getItemKey = getRowKey }
	end, { UseSignalStateResult, HasHeader, IsBubble })
	local UseRefResult = ReactModule.useRef(nil)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseRefResult1 = ReactModule.useRef(p1.initialScrollPosition)
	
	if FFlagExpChatMessageListScrollParityModule then
		UseKeepEndOnResizeModule(UseStateResult, UseRefResult)
	end
	local OnNearOldestMessage = p1.onNearOldestMessage
	local OnNearNewestMessage = p1.onNearNewestMessage
	local UseMemoResult3 = ReactModule.useMemo(function()
		-- upvalues: CreateResult (upval), UseRefResult1 (copy), ViewRecyclerModule (upval), UseRefResult (copy), UseStateResult2 (copy), UseMemoResult1 (copy), UseMemoResult2 (copy), UseMessageListLayoutModuleResult (copy), UseResult (copy), FIntExpChatMessageListOverscanRowsModule (upval), OnNearOldestMessage (copy), EndReachedThreshold (upval), OnNearNewestMessage (copy)
		local Copy = table.clone(CreateResult)
		
		if UseRefResult1.current == "start" then
			Copy.initialScrollAlignment = ViewRecyclerModule.ScrollAlignment.Start
		end
		Copy.listRef = UseRefResult
		Copy.scrollingFrameRef = UseStateResult2
		Copy.scrollingFrameProps = UseMemoResult1
		Copy.data = UseMemoResult2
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
		UseMemoResult2, UseMessageListLayoutModuleResult, UseResult, UseMemoResult1,
		OnNearOldestMessage, OnNearNewestMessage
	})
	local UseRefResult2 = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), UseRefResult2 (copy), UseRefResult1 (copy)
		local Current = UseRefResult.current
		
		if UseRefResult2.current or Current == nil then return end
		UseRefResult2.current = true
		
		if UseRefResult1.current == "start" then
			Current.scrollToStart()
		end
	end, { UseStateResult })
	local OnCanvasPositionChangedFunction = p1.onCanvasPositionChanged
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (copy), OnCanvasPositionChangedFunction (copy)
		if UseStateResult == nil or OnCanvasPositionChangedFunction == nil then
			return nil
		else
			local function report() --[[ Line: 362 | Recovered 1 call inlined by the compiler ]]
				-- upvalues: OnCanvasPositionChangedFunction (copy), UseStateResult (copy)
				OnCanvasPositionChangedFunction(UseStateResult.CanvasPosition)
			end
			
			report()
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
		listProps = UseMemoResult3
	}
end