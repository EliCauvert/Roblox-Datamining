-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.7ms ]]

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local Parent = RecycledInlineLayout.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local ViewRecyclerReactModule = require(Parent.ViewRecyclerReact)
local ReportSizeContextModule = require(RecycledInlineLayout.Adapter.ReportSizeContext)
local ReactiveModule = require(RecycledInlineLayout.Utils.Reactive)
local _ = require(RecycledInlineLayout.Types)
local PoolsModule = require(RecycledInlineLayout.Definitions.pools)
local UseTestIdModule = require(RecycledInlineLayout.Utils.useTestId)
local T = {}

local function warnStateBinding(p1, p2) --[[ Line: 43 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: T (copy)
	local Text: string = `{p1}.{p2}`
	
	if not T[Text] then
		T[Text] = true
		warn(`RecycledInlineLayout: {Text} is delivered as state, which doesn't follow a Binding; pass a plain value or a Signal`)
	end
end

local function readState(Callback, Enabled)
	-- upvalues: ReactiveModule (copy)
	if ReactiveModule.isBinding(Callback) then
		return Callback:getValue()
	elseif ReactiveModule.isSignal(Callback) then
		return Callback(Enabled)
	else
		return Callback
	end
end

local function sameState(p1, p2): boolean
	-- upvalues: ReactiveModule (copy), readState (copy)
	if p1.specs ~= p2.specs then
		return false
	end
	for i, Spec in p1.specs do
		if Spec.delivery == "state" then
			local Property = p1.props[i]
			
			if not Spec.equals(if ReactiveModule.isBinding(Property) then Property:getValue() elseif ReactiveModule.isSignal(Property) then Property(false) else Property, readState(p2.props[i], false)) then
				return false
			end
		end
	end
	return true
end

local function createWiring(NoSplit, List)
	-- upvalues: ReactModule (copy), ReactiveModule (copy), SignalsModule (copy), sameState (copy)
	local ViewProps = {}
	local T = {}
	local Tbl = {}
	local Properties = {}
	local SetSpanState = nil
	local ReportSize = nil
	local v1 = nil
	local v2 = nil
	
	local function bindingFor(Key) --[[ Line: 92 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: T (copy), ReactModule (upval), ViewProps (copy)
		if T[Key] == nil then
			local Binding, Binding2 = ReactModule.createBinding(nil)
			ViewProps[Key] = Binding
			T[Key] = Binding2
		end
		return T[Key]
	end
	
	local function callbackFor(Key) --[[ Line: 101 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: ViewProps (copy), Properties (copy)
		if ViewProps[Key] == nil then
			ViewProps[Key] = function(...)
				-- upvalues: Properties (upval), Key (copy)
				local Property = Properties[Key]
				
				if Property == nil then
					return nil
				else
					return Property(...)
				end
			end
		end
	end
	
	if List ~= nil then
		for i, Value in List do
			if Value.delivery ~= "binding" then
				if Value.delivery == "callback" and ViewProps[i] == nil then
					ViewProps[i] = function(...)
						-- upvalues: Properties (copy), i (copy)
						local Property = Properties[i]
						
						if Property == nil then
							return nil
						else
							return Property(...)
						end
					end
				end
				continue
			end
			local _ = bindingFor(i)
		end
	end
	local function forward(SpanStateName, Callback1, Callback: (any) -> (), Subscribed)
		-- upvalues: Tbl (copy), ReactiveModule (upval), ReactModule (upval), SignalsModule (upval)
		local Entry = Tbl[SpanStateName]
		
		if Entry ~= nil and Entry.raw == Callback1 and (Entry.subscribed or not Subscribed) then return end
		if Entry ~= nil and Entry.disconnect ~= nil then
			Entry.disconnect()
		end
		local Effect = nil
		
		if ReactiveModule.isBinding(Callback1) then
			Callback(Callback1:getValue())
			
			if Subscribed then
				Effect = ReactModule.__subscribeToBinding(Callback1, Callback)
			end
		elseif ReactiveModule.isSignal(Callback1) then
			if Subscribed then
				Effect = SignalsModule.createEffect(function(p3)
					-- upvalues: Callback (copy), Callback1 (copy)
					Callback(Callback1(p3))
				end)
			else
				Callback(Callback1(false))
			end
		else
			Callback(Callback1)
		end
		Tbl[SpanStateName] = {
			raw = Callback1,
			disconnect = Effect,
			subscribed = Subscribed
		}
	end
	
	local v3 = if NoSplit then function(p3)
		-- upvalues: v2 (ref), ReportSize (ref)
		v2 = p3
		
		if ReportSize ~= nil then
			ReportSize(p3)
		end
	end else nil
	
	return {
		viewProps = ViewProps,
		assign = function(p3, Subscribed)
			-- upvalues: v1 (ref), ReportSize (ref), forward (copy), T (copy), ReactModule (upval), ViewProps (copy), Properties (copy), List (copy), v2 (ref), sameState (upval), SetSpanState (ref), bindingFor (copy), callbackFor (copy)
			local v4 = v1
			v1 = p3
			ReportSize = p3.reportSize
			
			for i, Spec in p3.specs do
				local Property = p3.props[i]
				
				if Spec.delivery ~= "binding" then
					if Spec.delivery == "callback" then
						Properties[i] = Property
						callbackFor(i)
					end
					continue
				end
				forward(i, Property, bindingFor(i), Subscribed)
			end
			if List ~= nil then
				for i, Value in List do
					if p3.specs[i] == nil then
						if Value.delivery == "binding" then
							local Raw = nil
							forward(i, Raw, bindingFor(i), Subscribed)
						elseif Value.delivery == "callback" then
							Properties[i] = nil
						end
					end
				end
			end
			if p3.rows ~= nil then
				local Str = "rows"
				local Rows = p3.rows
				forward(Str, Rows, bindingFor("rows"), Subscribed)
			end
			if p3.reportSize ~= nil and v2 ~= nil and v4 ~= nil and v4.reportSize ~= p3.reportSize and sameState(v4, p3) then
				p3.reportSize(v2)
			end
			local SpanState = p3.spanState
			
			if SpanState ~= nil then
				local SpanState1 = ViewProps.spanState
				
				if SpanState1 == nil then
					SpanState1 = {}
					ViewProps.spanState = SpanState1
				end
				for i, Value in SpanState do
					local SpanStateName: string = `spanState.{i}`
					local Entry = T[SpanStateName]
					
					if Entry == nil then
						local Binding2
						SpanState1[i], Binding2 = ReactModule.createBinding(Value(false))
						T[SpanStateName] = Binding2
						Entry = Binding2
					end
					forward(SpanStateName, Value, Entry, Subscribed)
				end
				SetSpanState = p3.setSpanState
				
				if ViewProps.setSpanState == nil then
					function ViewProps.setSpanState(p4, p5)
						-- upvalues: SetSpanState (upval)
						if SetSpanState ~= nil then
							SetSpanState(p4, p5)
						end
					end
				end
			end
		end,
		disconnectAll = function()
			-- upvalues: ReportSize (ref), T (copy), Tbl (copy)
			ReportSize = nil
			
			if T.testId ~= nil then
				T.testId(nil)
			end
			for _, Value in Tbl do
				if Value.disconnect ~= nil then
					Value.disconnect()
				end
			end
			table.clear(Tbl)
		end,
		getReporter = function()
			-- upvalues: v3 (copy)
			return v3
		end
	}
end

local function isState(p4, p5): boolean
	local v5 = p4[p5]
	
	return v5 ~= nil and v5.delivery == "state"
end

local function stateEquals(p4, p5): boolean
	if p4 == nil or p5 == nil or p4.values.rowCapacity ~= p5.values.rowCapacity then
		return false
	end
	for i, Spec in p4.specs do
		if Spec.delivery == "state" then
			local Spec1 = p5.specs[i]
			
			if Spec1 == nil or Spec1.delivery ~= "state" or not Spec.equals(p4.values[i], p5.values[i]) then
				return false
			end
		end
	end
	for i, Spec in p5.specs do
		if Spec.delivery == "state" then
			local Spec2 = p4.specs[i]
			
			if Spec2 == nil or Spec2.delivery ~= "state" then
				return false
			end
		end
	end
	return true
end

local function createViewType(p6, p7, p8)
	-- upvalues: ReactModule (copy), createWiring (copy), SignalsModule (copy), ReactiveModule (copy), T (copy), stateEquals (copy), SignalsReactModule (copy), ViewRecyclerReactModule (copy), UseTestIdModule (copy), ReportSizeContextModule (copy), warnStateBinding (copy)
	local IsString = typeof(p6) == "string"
	
	return ViewRecyclerReactModule.createRecyclableView(function(p9)
		-- upvalues: ReactModule (upval), createWiring (upval), p7 (copy), p8 (copy), SignalsModule (upval), ReactiveModule (upval), T (upval), stateEquals (upval), SignalsReactModule (upval), ViewRecyclerReactModule (upval), IsString (copy), UseTestIdModule (upval), ReportSizeContextModule (upval), p6 (copy), warnStateBinding (upval)
		local ItemSignalFunction = p9.itemSignal
		local UseStateResult = ReactModule.useState(function()
			-- upvalues: createWiring (upval), p7 (upval), p8 (upval), ItemSignalFunction (copy)
			local v5 = createWiring(p7, p8)
			v5.assign(ItemSignalFunction(false), false)
			
			return v5
		end)
		local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
			-- upvalues: SignalsModule (upval), ItemSignalFunction (copy), ReactiveModule (upval), T (upval), stateEquals (upval), warnStateBinding (upval)
			return SignalsModule.createComputed(function(p10)
				-- upvalues: ItemSignalFunction (upval), ReactiveModule (upval), T (upval), warnStateBinding (upval)
				local ItemSignalResult = ItemSignalFunction(p10)
				local Values = {}
				
				for i, Spec in ItemSignalResult.specs do
					if Spec.delivery == "state" then
						local Property = ItemSignalResult.props[i]
						
						if Spec.layout == "none" and ReactiveModule.isBinding(Property) then
							warnStateBinding(ItemSignalResult.kind, i)
						end
						Values[i] = if ReactiveModule.isBinding(Property) then Property:getValue() elseif ReactiveModule.isSignal(Property) then Property(p10) else Property
					end
				end
				Values.rowCapacity = ItemSignalResult.rowCapacity
				
				return { specs = ItemSignalResult.specs, values = Values }
			end, stateEquals)
		end, { ItemSignalFunction })))
		local UseRecyclingAssignmentResult = ViewRecyclerReactModule.useRecyclingAssignment()
		ReactModule.useLayoutEffect(function()
			-- upvalues: SignalsModule (upval), UseRecyclingAssignmentResult (copy), UseStateResult (copy), ItemSignalFunction (copy)
			local Effect = SignalsModule.createEffect(function(p10)
				-- upvalues: UseRecyclingAssignmentResult (upval), UseStateResult (upval), ItemSignalFunction (upval)
				if UseRecyclingAssignmentResult(p10) == nil then
					UseStateResult.disconnectAll()
				else
					UseStateResult.assign(ItemSignalFunction(p10), true)
				end
			end)
			
			return function()
				-- upvalues: Effect (copy), UseStateResult (upval)
				Effect()
				UseStateResult.disconnectAll()
			end
		end, { ItemSignalFunction, UseRecyclingAssignmentResult })
		ReactModule.useLayoutEffect(function()
			-- upvalues: ItemSignalFunction (copy)
			local ItemSignalResult = ItemSignalFunction(false)
			
			if ItemSignalResult.diagnostics ~= nil then
				ItemSignalResult.diagnostics({
					type = "viewRender",
					kind = ItemSignalResult.kind,
					key = ItemSignalResult.key
				})
			end
		end)
		local Copy = table.clone(UseStateResult.viewProps)
		
		for i, Value in UseSignalStateResult.values do
			Copy[i] = Value
		end
		local UseRefResult = ReactModule.useRef(nil)
		
		if IsString then
			UseTestIdModule(Copy.testId, { UseRefResult })
			Copy.testId = nil
			Copy.ref = UseRefResult
		end
		return ReactModule.createElement(ReportSizeContextModule.Provider, { value = UseStateResult.getReporter() or false }, { View = ReactModule.createElement(p6, Copy) })
	end)
end

local Meta = setmetatable({}, { __mode = "k" })
local Meta1 = setmetatable({}, { __mode = "k" })

return {
	getViewType = function(p10)
		-- upvalues: Meta (copy), PoolsModule (copy), ReactModule (copy), createWiring (copy), SignalsModule (copy), ReactiveModule (copy), T (copy), stateEquals (copy), SignalsReactModule (copy), ViewRecyclerReactModule (copy), UseTestIdModule (copy), ReportSizeContextModule (copy), Meta1 (copy)
		local Pool = if p10.pool == nil then p10 else p10.pool
		local Entry = Meta[Pool]
		
		if Entry == nil then
			local GetResult = if p10.pool == nil then nil else PoolsModule.get(p10.pool)
			
			if GetResult == nil then
				local View1 = p10.view
				local NoSplit: boolean = p10.measure ~= nil and p10.split == nil
				local IsString1 = typeof(View1) == "string"
				local v5 = nil
				Entry = ViewRecyclerReactModule.createRecyclableView(function(p11)
					-- upvalues: ReactModule (upval), createWiring (upval), NoSplit (copy), v5 (copy), SignalsModule (upval), ReactiveModule (upval), T (upval), stateEquals (upval), SignalsReactModule (upval), ViewRecyclerReactModule (upval), IsString1 (copy), UseTestIdModule (upval), ReportSizeContextModule (upval), View1 (copy)
					local ItemSignalFunction = p11.itemSignal
					local UseStateResult = ReactModule.useState(function()
						-- upvalues: createWiring (upval), NoSplit (upval), v5 (upval), ItemSignalFunction (copy)
						local v6 = createWiring(NoSplit, v5)
						v6.assign(ItemSignalFunction(false), false)
						
						return v6
					end)
					local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
						-- upvalues: SignalsModule (upval), ItemSignalFunction (copy), ReactiveModule (upval), T (upval), stateEquals (upval), warnStateBinding (upval)
						return SignalsModule.createComputed(function(p12)
							-- upvalues: ItemSignalFunction (upval), ReactiveModule (upval), T (upval), warnStateBinding (upval)
							local ItemSignalResult = ItemSignalFunction(p12)
							local Values = {}
							
							for i, Spec in ItemSignalResult.specs do
								if Spec.delivery == "state" then
									local Property = ItemSignalResult.props[i]
									
									if Spec.layout == "none" and ReactiveModule.isBinding(Property) then
										warnStateBinding(ItemSignalResult.kind, i)
									end
									Values[i] = if ReactiveModule.isBinding(Property) then Property:getValue() elseif ReactiveModule.isSignal(Property) then Property(p12) else Property
								end
							end
							Values.rowCapacity = ItemSignalResult.rowCapacity
							
							return { specs = ItemSignalResult.specs, values = Values }
						end, stateEquals)
					end, { ItemSignalFunction })))
					local UseRecyclingAssignmentResult = ViewRecyclerReactModule.useRecyclingAssignment()
					ReactModule.useLayoutEffect(function()
						-- upvalues: SignalsModule (upval), UseRecyclingAssignmentResult (copy), UseStateResult (copy), ItemSignalFunction (copy)
						local Effect = SignalsModule.createEffect(function(p12)
							-- upvalues: UseRecyclingAssignmentResult (upval), UseStateResult (upval), ItemSignalFunction (upval)
							if UseRecyclingAssignmentResult(p12) == nil then
								UseStateResult.disconnectAll()
							else
								UseStateResult.assign(ItemSignalFunction(p12), true)
							end
						end)
						
						return function()
							-- upvalues: Effect (copy), UseStateResult (upval)
							Effect()
							UseStateResult.disconnectAll()
						end
					end, { ItemSignalFunction, UseRecyclingAssignmentResult })
					ReactModule.useLayoutEffect(function()
						-- upvalues: ItemSignalFunction (copy)
						local ItemSignalResult = ItemSignalFunction(false)
						
						if ItemSignalResult.diagnostics ~= nil then
							ItemSignalResult.diagnostics({
								type = "viewRender",
								kind = ItemSignalResult.kind,
								key = ItemSignalResult.key
							})
						end
					end)
					local Copy = table.clone(UseStateResult.viewProps)
					
					for i, Value in UseSignalStateResult.values do
						Copy[i] = Value
					end
					local UseRefResult = ReactModule.useRef(nil)
					
					if IsString1 then
						UseTestIdModule(Copy.testId, { UseRefResult })
						Copy.testId = nil
						Copy.ref = UseRefResult
					end
					return ReactModule.createElement(ReportSizeContextModule.Provider, { value = UseStateResult.getReporter() or false }, { View = ReactModule.createElement(View1, Copy) })
				end)
				Meta1[Entry] = p10.name
			else
				local View = GetResult.view
				local Atomic = GetResult.atomic
				local Specs = GetResult.specs
				local IsString = typeof(View) == "string"
				Entry = ViewRecyclerReactModule.createRecyclableView(function(p12)
					-- upvalues: ReactModule (upval), createWiring (upval), Atomic (copy), Specs (copy), SignalsModule (upval), ReactiveModule (upval), T (upval), stateEquals (upval), SignalsReactModule (upval), ViewRecyclerReactModule (upval), IsString (copy), UseTestIdModule (upval), ReportSizeContextModule (upval), View (copy)
					local ItemSignalFunction = p12.itemSignal
					local UseStateResult = ReactModule.useState(function()
						-- upvalues: createWiring (upval), Atomic (upval), Specs (upval), ItemSignalFunction (copy)
						local v6 = createWiring(Atomic, Specs)
						v6.assign(ItemSignalFunction(false), false)
						
						return v6
					end)
					local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
						-- upvalues: SignalsModule (upval), ItemSignalFunction (copy), ReactiveModule (upval), T (upval), stateEquals (upval), warnStateBinding (upval)
						return SignalsModule.createComputed(function(p13)
							-- upvalues: ItemSignalFunction (upval), ReactiveModule (upval), T (upval), warnStateBinding (upval)
							local ItemSignalResult = ItemSignalFunction(p13)
							local Values = {}
							
							for i, Spec in ItemSignalResult.specs do
								if Spec.delivery == "state" then
									local Property = ItemSignalResult.props[i]
									
									if Spec.layout == "none" and ReactiveModule.isBinding(Property) then
										warnStateBinding(ItemSignalResult.kind, i)
									end
									Values[i] = if ReactiveModule.isBinding(Property) then Property:getValue() elseif ReactiveModule.isSignal(Property) then Property(p13) else Property
								end
							end
							Values.rowCapacity = ItemSignalResult.rowCapacity
							
							return { specs = ItemSignalResult.specs, values = Values }
						end, stateEquals)
					end, { ItemSignalFunction })))
					local UseRecyclingAssignmentResult = ViewRecyclerReactModule.useRecyclingAssignment()
					ReactModule.useLayoutEffect(function()
						-- upvalues: SignalsModule (upval), UseRecyclingAssignmentResult (copy), UseStateResult (copy), ItemSignalFunction (copy)
						local Effect = SignalsModule.createEffect(function(p13)
							-- upvalues: UseRecyclingAssignmentResult (upval), UseStateResult (upval), ItemSignalFunction (upval)
							if UseRecyclingAssignmentResult(p13) == nil then
								UseStateResult.disconnectAll()
							else
								UseStateResult.assign(ItemSignalFunction(p13), true)
							end
						end)
						
						return function()
							-- upvalues: Effect (copy), UseStateResult (upval)
							Effect()
							UseStateResult.disconnectAll()
						end
					end, { ItemSignalFunction, UseRecyclingAssignmentResult })
					ReactModule.useLayoutEffect(function()
						-- upvalues: ItemSignalFunction (copy)
						local ItemSignalResult = ItemSignalFunction(false)
						
						if ItemSignalResult.diagnostics ~= nil then
							ItemSignalResult.diagnostics({
								type = "viewRender",
								kind = ItemSignalResult.kind,
								key = ItemSignalResult.key
							})
						end
					end)
					local Copy = table.clone(UseStateResult.viewProps)
					
					for i, Value in UseSignalStateResult.values do
						Copy[i] = Value
					end
					local UseRefResult = ReactModule.useRef(nil)
					
					if IsString then
						UseTestIdModule(Copy.testId, { UseRefResult })
						Copy.testId = nil
						Copy.ref = UseRefResult
					end
					return ReactModule.createElement(ReportSizeContextModule.Provider, { value = UseStateResult.getReporter() or false }, { View = ReactModule.createElement(View, Copy) })
				end)
				Meta1[Entry] = table.concat(GetResult.names, "+")
			end
			Meta[Pool] = Entry
		end
		return Entry
	end,
	getName = function(p12)
		-- upvalues: Meta1 (copy)
		return Meta1[p12]
	end
}