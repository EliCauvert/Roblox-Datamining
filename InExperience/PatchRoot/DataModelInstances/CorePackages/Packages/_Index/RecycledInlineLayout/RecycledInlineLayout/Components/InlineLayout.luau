-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 16.9ms ]]

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local Parent = RecycledInlineLayout.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local RunService = game:GetService("RunService")
local ViewRecyclerReactModule = require(Parent.ViewRecyclerReact)
local ReactiveModule = require(RecycledInlineLayout.Utils.Reactive)
local _ = require(RecycledInlineLayout.Types)
local ViewTypesModule = require(RecycledInlineLayout.Adapter.ViewTypes)
local FlattenModule = require(RecycledInlineLayout.Layout.flatten)
local LayoutModule = require(RecycledInlineLayout.Layout.layout)
local MeasureTextModule = require(RecycledInlineLayout.Measure.measureText)
local UiScaleModule = require(RecycledInlineLayout.Utils.uiScale)
local ReconcileModule = require(RecycledInlineLayout.Layout.Reconcile)
local WarnOnceModule = require(RecycledInlineLayout.Utils.warnOnce)
local Frozen = table.freeze({})

local function createSpanStore(Definition)
	-- upvalues: SignalsModule (copy)
	local Getters = {}
	local T = {}
	
	for i, Value in Definition.state do
		local Signal2
		Getters[i], Signal2 = SignalsModule.createSignal(Value)
		T[i] = Signal2
	end
	return {
		getters = Getters,
		set = function(p1, p2)
			-- upvalues: T (copy), Definition (copy)
			local Entry: (any) -> () = T[p1]
			assert(Entry ~= nil, `{Definition.name} has no Span state "{p1}"`)
			Entry(p2)
		end
	}
end

local function createLayoutController(Inputs, UseRectPlacementResult, Callback)
	-- upvalues: SignalsModule (copy), ReactModule (copy), createSpanStore (copy), ViewTypesModule (copy), ReactiveModule (copy), FlattenModule (copy), ReconcileModule (copy), LayoutModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(0)
	local Signal1, Signal2_1 = SignalsModule.createSignal(0)
	local SubscribeToBindingResults = {}
	local T = {}
	local T1 = {}
	local T2 = {}
	local T3 = {}
	local T4 = {}
	local T5 = {}
	local ReportSizes = {}
	local Tbl = {}
	local Sizes = {}
	local Signal3, Signal2_2 = SignalsModule.createSignal(0)
	local Flag = false
	local Data = nil
	
	local function sameLayoutProps(Props, Props1, p1): boolean
		for i, Prop in Props do
			if Prop.layout ~= "none" and not Prop.equals(Props1[i], p1[i]) then
				return false
			end
		end
		return true
	end
	
	local function reportedSize(p2, p3) --[[ Line: 148 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: T5 (copy), Tbl (copy), sameLayoutProps (copy)
		local Entry = T5[p2]
		local Entry1 = Tbl[p2]
		
		return if Entry == nil or Entry1 == nil or not sameLayoutProps(Entry1.definition.props, Entry.props, p3) then nil else Entry.size
	end
	
	local function scheduleRelayout()
		-- upvalues: Flag (ref), Signal2_2 (copy)
		if not Flag then
			Flag = true
			task.defer(function()
				-- upvalues: Flag (upval), Signal2_2 (upval)
				Flag = false
				Signal2_2(function(A: number): number
					return A + 1
				end)
			end)
		end
	end
	
	local function reporterFor(Key)
		-- upvalues: ReportSizes (copy), Tbl (copy), T5 (copy), sameLayoutProps (copy), Sizes (copy), Flag (ref), Signal2_2 (copy), reportedSize (copy)
		local ReportSize: (any) -> () = ReportSizes[Key]
		
		if ReportSize == nil then
			ReportSize = function(Size)
				-- upvalues: Tbl (upval), Key (copy), T5 (upval), sameLayoutProps (upval), Sizes (upval), Flag (upval), Signal2_2 (upval), reportedSize (upval)
				local v1 = Tbl[Key]
				
				if v1 == nil then return end
				local Props = v1.props
				local Size1 = reportedSize(Key, Props)
				T5[Key] = { size = Size, props = v1.props }
				
				if Size1 == Size or Size1 == nil and Sizes[Key] == Size then return end
				if not Flag then
					Flag = true
					task.defer(function()
						-- upvalues: Flag (upval), Signal2_2 (upval)
						Flag = false
						Signal2_2(function(A: number): number
							return A + 1
						end)
					end)
				end
			end
			
			ReportSizes[Key] = ReportSize
		end
		return ReportSize
	end
	
	local function syncSubscriptions(List)
		-- upvalues: SubscribeToBindingResults (copy), ReactModule (upval), Signal2_1 (copy)
		for i in List do
			if SubscribeToBindingResults[i] == nil then
				SubscribeToBindingResults[i] = ReactModule.__subscribeToBinding(i, function()
					-- upvalues: Signal2_1 (upval)
					Signal2_1(function(A: number): number
						return A + 1
					end)
				end)
			end
		end
		for i, SubscribeToBindingResult in SubscribeToBindingResults do
			if not List[i] then
				SubscribeToBindingResult()
				SubscribeToBindingResults[i] = nil
			end
		end
	end
	
	local function trampolineFor(Key) --[[ Line: 209 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: T4 (copy), T3 (copy)
		local Entry = T4[Key]
		
		if Entry == nil then
			Entry = function(...)
				-- upvalues: T3 (upval), Key (copy)
				local Entry = T3[Key]
				
				if Entry == nil then
					return nil
				else
					return Entry(...)
				end
			end
			
			T4[Key] = Entry
		end
		return Entry
	end
	
	local function withTrampolines(Key, Props, Tbl)
		-- upvalues: T4 (copy), T3 (copy), trampolineFor (copy)
		local v1 = nil
		
		for i, Prop in Props do
			if Prop.delivery == "callback" and Tbl[i] ~= nil then
				v1 = v1 or table.clone(Tbl)
				local Text: string = `{Key}\0{i}`
				v1[i] = trampolineFor(Text)
			end
		end
		return v1 or Tbl
	end
	
	local function recordCallbacks(Items)
		-- upvalues: T3 (copy), T4 (copy)
		local T = {}
		
		local function record(Key, Props, Props1)
			-- upvalues: T3 (upval), T (copy)
			for i, Prop in Props do
				if Prop.delivery == "callback" then
					local Text: string = `{Key}\0{i}`
					T3[Text] = Props1[i]
					T[Text] = true
				end
			end
		end
		
		for i, Item in Items do
			if Item.type == "Leaf" then
				record(Item.key, Item.definition.props, Item.props)
				
				for _, Span in Item.spans do
					record(Span.key, Span.definition.props, Span.props)
				end
			end
		end
		for i in T3 do
			if not T[i] then
				T3[i] = nil
				T4[i] = nil
			end
		end
	end
	
	local function rowsFor(Key, Rows, p2)
		-- upvalues: T2 (copy), ReactModule (upval)
		p2[Key] = true
		local Entry = T2[Key]
		
		if Entry == nil then
			local Binding, Binding2 = ReactModule.createBinding(Rows)
			Entry = { capacity = 0, binding = Binding, set = Binding2 }
			T2[Key] = Entry
		else
			Entry.set(Rows)
		end
		Entry.capacity = math.max(Entry.capacity, #Rows)
		
		return Entry
	end
	
	local function spanStoreFor(p2, p3)
		-- upvalues: T (copy), createSpanStore (upval)
		p3[p2.key] = true
		local Entry = T[p2.key]
		
		if Entry == nil then
			Entry = createSpanStore(p2.definition)
			T[p2.key] = Entry
		end
		return Entry
	end
	
	local function sameProps(List, p2, p3): boolean
		for i, Value in List do
			if not Value.equals(p2[i], p3[i]) then
				return false
			end
		end
		return true
	end
	
	local function cachedItem(Key, p4, p5)
		-- upvalues: T1 (copy)
		p5[Key] = true
		local Entry = T1[Key]
		
		if Entry ~= nil and Entry.specs == p4.specs and Entry.spanState == p4.spanState and Entry.rows == p4.rows and Entry.rowCapacity == p4.rowCapacity and Entry.reportSize == p4.reportSize then
			local Props = Entry.props
			local Props1 = p4.props
			local Flag = true
			
			for i, Spec in p4.specs do
				if not Spec.equals(Props[i], Props1[i]) then
					Flag = false
					break
				end
			end
			if Flag then
				return Entry
			end
		end
		T1[Key] = p4
		
		return p4
	end
	
	local function toSlots(RebindResult)
		-- upvalues: T (copy), createSpanStore (upval), rowsFor (copy), ViewTypesModule (upval), cachedItem (copy), withTrampolines (copy), Inputs (copy), Tbl (copy), ReportSizes (copy), T5 (copy), sameLayoutProps (copy), Sizes (copy), Flag (ref), Signal2_2 (copy), T1 (copy), T2 (copy)
		local Buffer = table.create(#RebindResult.fragments + #RebindResult.decorations)
		local T3 = {}
		local T4 = {}
		local T6 = {}
		
		for _, Decoration in RebindResult.decorations do
			local Span = Decoration.span
			T4[Span.key] = true
			local Entry = T[Span.key]
			
			if Entry == nil then
				Entry = createSpanStore(Span.definition)
				T[Span.key] = Entry
			end
			local RowsForResult = rowsFor(Decoration.key, Decoration.rows, T6)
			local Span1 = Decoration.span
			table.insert(Buffer, {
				zIndex = 1,
				key = Decoration.key,
				viewType = ViewTypesModule.getViewType(Decoration.definition),
				item = cachedItem(Decoration.key, {
					key = Decoration.key,
					kind = Decoration.definition.name,
					specs = Span1.definition.props,
					props = withTrampolines(Span1.key, Span1.definition.props, Span1.props),
					spanState = Entry.getters,
					setSpanState = Entry.set,
					rows = RowsForResult.binding,
					rowCapacity = RowsForResult.capacity,
					diagnostics = Inputs.emit
				}, T3),
				position = Decoration.position,
				size = Decoration.size
			})
		end
		for _, Fragment in RebindResult.fragments do
			local Data = {
				zIndex = 2,
				key = Fragment.key,
				viewType = ViewTypesModule.getViewType(Fragment.definition)
			}
			local Key = Fragment.key
			local Data1 = {
				key = Fragment.key,
				kind = Fragment.definition.name,
				specs = Fragment.definition.props,
				props = withTrampolines(Fragment.leafKey, Fragment.definition.props, Fragment.props)
			}
			local ReportSize = nil
			
			if Fragment.definition.split == nil and Tbl[Fragment.leafKey] ~= nil then
				local LeafKey = Fragment.leafKey
				ReportSize = ReportSizes[LeafKey]
				
				if ReportSize == nil then
					ReportSize = function(Size)
						-- upvalues: Tbl (upval), LeafKey (copy), T5 (upval), sameLayoutProps (upval), Sizes (upval), Flag (upval), Signal2_2 (upval)
						local v2 = Tbl[LeafKey]
						
						if v2 == nil then return end
						local Props = v2.props
						local Size1 = reportedSize(LeafKey, Props)
						T5[LeafKey] = { size = Size, props = v2.props }
						
						if Size1 == Size or Size1 == nil and Sizes[LeafKey] == Size then return end
						if not Flag then
							Flag = true
							task.defer(function()
								-- upvalues: Flag (upval), Signal2_2 (upval)
								Flag = false
								Signal2_2(function(A: number): number
									return A + 1
								end)
							end)
						end
					end
					
					ReportSizes[LeafKey] = ReportSize
				end
			else
				ReportSize = nil
			end
			Data1.reportSize = ReportSize
			Data1.diagnostics = Inputs.emit
			Data.item = cachedItem(Key, Data1, T3)
			Data.position = Fragment.position
			Data.size = Fragment.size
			table.insert(Buffer, Data)
		end
		for i in T1 do
			if not T3[i] then
				T1[i] = nil
			end
		end
		for i in T do
			if not T4[i] then
				T[i] = nil
			end
		end
		for i in T2 do
			if not T6[i] then
				T2[i] = nil
			end
		end
		return Buffer
	end
	
	return {
		run = function(p6, Small, Tokens)
			-- upvalues: Inputs (copy), Signal1 (copy), Signal3 (copy), ReactiveModule (upval), FlattenModule (upval), Tbl (copy), T5 (copy), ReportSizes (copy), Signal (copy), syncSubscriptions (copy), Data (ref), recordCallbacks (copy), ReconcileModule (upval), LayoutModule (upval), reportedSize (copy), Sizes (copy), UseRectPlacementResult (copy), toSlots (copy), Callback (copy)
			local ElementsResult = Inputs.elements(p6)
			local SizingResult = Inputs.sizing(p6)
			local AlignmentResult = Inputs.alignment(p6)
			local PaddingResult = Inputs.padding(p6)
			Signal1(p6)
			local SignalResult = Signal3(p6)
			local T = {}
			local FlattenModuleResult = FlattenModule(ElementsResult, function(Callback)
				-- upvalues: ReactiveModule (upval), T (copy), p6 (copy)
				if ReactiveModule.isBinding(Callback) then
					T[Callback] = true
					
					return Callback:getValue()
				elseif ReactiveModule.isSignal(Callback) then
					return Callback(p6)
				else
					return Callback
				end
			end)
			table.clear(Tbl)
			
			for _, Value in FlattenModuleResult do
				if Value.type == "Leaf" then
					Tbl[Value.key] = Value
				end
			end
			for i in T5 do
				if Tbl[i] == nil then
					T5[i] = nil
				end
			end
			for ReportSize in ReportSizes do
				if Tbl[ReportSize] == nil then
					ReportSizes[ReportSize] = nil
				end
			end
			local SignalResult1 = nil
			if SizingResult.fit then
				local MaxWidthFunction = SizingResult.maxWidth
				local Value = nil
				
				if ReactiveModule.isBinding(MaxWidthFunction) then
					T[MaxWidthFunction] = true
					Value = MaxWidthFunction:getValue()
				else
					Value = if ReactiveModule.isSignal(MaxWidthFunction) then MaxWidthFunction(p6) else MaxWidthFunction
				end
				SignalResult1 = Value or 0
			else
				SignalResult1 = Signal(p6)
			end
			syncSubscriptions(T)
			
			if SignalResult1 <= 0 then return end
			local Offset = if PaddingResult then PaddingResult.Offset else Small
			local IsWidthMatch = Data ~= nil and (Data.width == SignalResult1 or not Data.result.wrapped and (Data.result.naturalWidth <= SignalResult1 and (SizingResult.fit or (AlignmentResult == nil or AlignmentResult == Enum.HorizontalAlignment.Left))))
			local IsReportVersionMatch: boolean = Data ~= nil and (IsWidthMatch and (Data.fit == SizingResult.fit and (Data.mergeText == SizingResult.mergeText and (Data.alignment == AlignmentResult and Data.padding == Offset)) and Data.reportVersion == SignalResult))
			recordCallbacks(FlattenModuleResult)
			
			if IsReportVersionMatch and ReconcileModule.sameContent(Data.items, FlattenModuleResult) then
				Data.items = FlattenModuleResult
				Data.width = SignalResult1
				
				return
			end
			local RebindResult = nil
			if IsReportVersionMatch and not SizingResult.mergeText and not ReconcileModule.needsRelayout(Data.items, FlattenModuleResult) then
				RebindResult = ReconcileModule.rebind(Data.result, FlattenModuleResult)
			else
				RebindResult = LayoutModule(FlattenModuleResult, SignalResult1, {
					HorizontalAlignment = AlignmentResult,
					VerticalPadding = Offset,
					fitContent = SizingResult.fit,
					mergeText = SizingResult.mergeText
				}, {
					measureText = Inputs.latest.measureText,
					tokens = Tokens,
					reportedSize = reportedSize
				})
				Inputs.emit({ type = "layoutPass" })
				table.clear(Sizes)
				
				for _, Fragment in RebindResult.fragments do
					Sizes[Fragment.leafKey] = Fragment.size
				end
			end
			UseRectPlacementResult.sync((toSlots(RebindResult)))
			Callback({
				fit = SizingResult.fit,
				width = RebindResult.contentWidth,
				height = RebindResult.height
			})
			Data = {
				items = FlattenModuleResult,
				result = RebindResult,
				width = SignalResult1,
				fit = SizingResult.fit,
				mergeText = SizingResult.mergeText,
				alignment = AlignmentResult,
				padding = Offset,
				reportVersion = SignalResult
			}
		end,
		setWidth = Signal2,
		destroy = function()
			-- upvalues: SubscribeToBindingResults (copy)
			for _, SubscribeToBindingResult in SubscribeToBindingResults do
				SubscribeToBindingResult()
			end
			table.clear(SubscribeToBindingResults)
		end
	}
end

local function offsetWidth(Frame) --[[ Line: 504 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: UiScaleModule (copy)
	local UiScaleModuleResult = UiScaleModule(Frame)
	
	return if UiScaleModuleResult == 0 then 0 else Frame.AbsoluteSize.X / UiScaleModuleResult
end

local MemoResult = ReactModule.memo(function(p7)
	-- upvalues: FoundationModule (copy), ReactModule (copy), ViewRecyclerReactModule (copy), createLayoutController (copy), UiScaleModule (copy), RunService (copy), SignalsModule (copy), offsetWidth (copy)
	local Inputs = p7.inputs
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local UseRefResult = ReactModule.useRef(nil)
	local UseRectPlacementResult = ViewRecyclerReactModule.useRectPlacement(UseRefResult)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding({ fit = false, width = 0, height = 0 })
	local UseRefResult1 = ReactModule.useRef(nil)
	local Small = UseTokensResult.Gap.Small
	ReactModule.useLayoutEffect(function()
		-- upvalues: createLayoutController (upval), Inputs (copy), UseRectPlacementResult (copy), UseBindingResult2 (copy), UseRefResult1 (copy), UseRefResult (copy), UiScaleModule (upval), RunService (upval), SignalsModule (upval), Small (copy), UseTokensResult (copy), offsetWidth (upval)
		local LayoutController = createLayoutController(Inputs, UseRectPlacementResult, UseBindingResult2)
		UseRefResult1.current = LayoutController
		local Current = UseRefResult.current
		local Connection = nil
		
		if Current ~= nil then
			local OffsetWidthResult = offsetWidth(Current)
			LayoutController.setWidth(OffsetWidthResult)
			
			if OffsetWidthResult == 0 and not Current:IsDescendantOf(game) and not Inputs.sizing(false).fit then
				local Count = 0
				local Connection1 = nil
				Connection1 = RunService.Heartbeat:Connect(function()
					-- upvalues: Current (copy), UiScaleModule (upval), Count (ref), Connection1 (ref), Connection (ref), LayoutController (copy), offsetWidth (upval)
					local OffsetWidthResult = offsetWidth(Current)
					
					if Current:IsDescendantOf(game) then
						Count += 1
					end
					if OffsetWidthResult > 0 or Count > 60 then
						Connection1:Disconnect()
						Connection = nil
						LayoutController.setWidth(OffsetWidthResult)
					end
				end)
				Connection = Connection1
			end
		end
		local Effect = SignalsModule.createEffect(function(p8)
			-- upvalues: LayoutController (copy), Small (upval), UseTokensResult (upval)
			LayoutController.run(p8, Small, UseTokensResult)
		end)
		
		return function()
			-- upvalues: Connection (ref), Effect (copy), LayoutController (copy), UseRefResult1 (upval)
			if Connection ~= nil then
				Connection:Disconnect()
			end
			Effect()
			LayoutController.destroy()
			UseRefResult1.current = nil
		end
	end, { Inputs, UseRectPlacementResult, Small, UseTokensResult })
	ReactModule.useLayoutEffect(function()
		-- upvalues: Inputs (copy)
		Inputs.emit({ type = "hostRender" })
	end)
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: UseRefResult1 (copy), UiScaleModule (upval), offsetWidth (upval)
		local Current = UseRefResult1.current
		
		if Current ~= nil then
			local SetWidthFunction: (any) -> () = Current.setWidth
			SetWidthFunction(offsetWidth(Frame))
		end
	end, {})
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UseBindingResult:map(function(p8): UDim2
			return if p8.fit then UDim2.fromOffset(math.ceil(p8.width), p8.height) else UDim2.new(1, 0, 0, p8.height)
		end),
		ref = UseRefResult,
		[ReactModule.Change.AbsoluteSize] = UseResult
	})
end)

local function poolKind(ItemViewType) --[[ Line: 586 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ViewTypesModule (copy)
	return ViewTypesModule.getName(ItemViewType) or "unknown"
end

return function(p7)
	-- upvalues: WarnOnceModule (copy), Frozen (copy), ReactModule (copy), SignalsModule (copy), MeasureTextModule (copy), ViewTypesModule (copy), ViewRecyclerReactModule (copy), MemoResult (copy), poolKind (copy)
	local Elements = p7.elements
	
	if p7.Elements == nil then
		if Elements == nil then
			WarnOnceModule("RecycledInlineLayout: InlineLayout has no `elements`, so it shows nothing")
		end
	else
		WarnOnceModule("RecycledInlineLayout: InlineLayout ignores `Elements`, the old InlineLayout's prop; pass `elements`")
	end
	local Elements1 = Elements or Frozen
	local UseStateResult = ReactModule.useState(function()
		-- upvalues: SignalsModule (upval), Elements1 (ref), p7 (copy), MeasureTextModule (upval)
		local Signal, Signal2 = SignalsModule.createSignal(Elements1)
		local Signal1, Signal2_1 = SignalsModule.createSignal(p7.HorizontalAlignment)
		local Signal3, Signal2_2 = SignalsModule.createSignal(p7.VerticalPadding)
		local Signal4, Signal2_3 = SignalsModule.createSignal({
			fit = p7.width == "fit",
			maxWidth = p7.maxWidth,
			mergeText = p7.mergeText == true
		}, function(p8, p9): boolean
			return p8.fit == p9.fit and p8.maxWidth == p9.maxWidth and p8.mergeText == p9.mergeText
		end)
		local Latest = {
			diagnostics = p7.__diagnostics,
			measureText = p7.__measureText or MeasureTextModule
		}
		
		return {
			elements = Signal,
			setElements = Signal2,
			alignment = Signal1,
			setAlignment = Signal2_1,
			padding = Signal3,
			setPadding = Signal2_2,
			sizing = Signal4,
			setSizing = Signal2_3,
			latest = Latest,
			emit = function(HostRenderInfo)
				-- upvalues: Latest (copy)
				local DiagnosticsFunction: (any) -> () = Latest.diagnostics
				
				if DiagnosticsFunction ~= nil then
					DiagnosticsFunction(HostRenderInfo)
				end
			end
		}
	end)
	UseStateResult.latest.diagnostics = p7.__diagnostics
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseStateResult (copy), p7 (copy), MeasureTextModule (upval), Elements1 (ref)
		UseStateResult.latest.measureText = p7.__measureText or MeasureTextModule
		UseStateResult.setAlignment(p7.HorizontalAlignment)
		UseStateResult.setPadding(p7.VerticalPadding)
		UseStateResult.setSizing({
			fit = p7.width == "fit",
			maxWidth = p7.maxWidth,
			mergeText = p7.mergeText == true
		})
		UseStateResult.setElements(Elements1)
	end)
	local UseResult = ReactModule.useCallback(function(p8)
		-- upvalues: UseStateResult (copy), ViewTypesModule (upval), poolKind (upval)
		if p8.kind == "poolChanged" then
			UseStateResult.emit({
				type = "pool",
				action = p8.action,
				kind = poolKind(p8.itemViewType)
			})
		end
	end, {})
	local MaxPoolSize = p7.maxPoolSize or 8
	
	return (ReactModule.useMemo(function()
		-- upvalues: ReactModule (upval), ViewRecyclerReactModule (upval), MaxPoolSize (copy), UseResult (copy), MemoResult (upval), UseStateResult (copy)
		return ReactModule.createElement(ViewRecyclerReactModule.RecyclingScope, { maxPoolSize = MaxPoolSize, diagnostics = UseResult }, {
			Host = ReactModule.createElement(MemoResult, { inputs = UseStateResult })
		})
	end, { UseStateResult, MaxPoolSize, UseResult }))
end