-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.9ms ]]

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact084
local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local ReactModule = require(ViewRecyclerReact.Parent.React)
local RecyclableViewContextModule = require(ViewRecyclerReact.ReactAdapter.Private.RecyclableViewContext)
local SignalsModule = require(ViewRecyclerReact.Parent.Signals)

local function initialize(Callback) --[[ Line: 38 | Recovered 6 calls inlined by the compiler ]]
	return if type(Callback) == "function" then Callback() else Callback
end

local function useRecyclableViewContext() --[[ Line: 42 | Recovered 5 calls inlined by the compiler ]]
	-- upvalues: ReactModule (copy), RecyclableViewContextModule (copy)
	local UseContextResult = ReactModule.useContext(RecyclableViewContextModule)
	assert(type(UseContextResult) == "table", "Recycling hooks must be called within a Recyclable view")
	
	return UseContextResult
end

local UseRecyclingMethods = {
	useRecyclingItem = function()
		-- upvalues: ReactModule (copy), RecyclableViewContextModule (copy), useRecyclableViewContext (copy)
		return useRecyclableViewContext().itemSignal
	end,
	useRecyclingAssignment = function()
		-- upvalues: ReactModule (copy), RecyclableViewContextModule (copy), useRecyclableViewContext (copy)
		return useRecyclableViewContext().assignmentSignal
	end,
	useRecyclingIndex = function()
		-- upvalues: ReactModule (copy), RecyclableViewContextModule (copy), useRecyclableViewContext (copy)
		return useRecyclableViewContext().indexSignal
	end
}

local function sameValues(p1, List): boolean
	if #p1 ~= #List then
		return false
	end
	for i, Value in List do
		if p1[i] ~= Value then
			return false
		end
	end
	return true
end

local Callback: ((any) -> any)? = nil
local Callback1: ((any, any) -> any)? = nil
local Callback2: ((any) -> any)? = nil

if FFlagViewRecyclerReact084 then
	Callback = function(List)
		-- upvalues: ReactModule (copy), RecyclableViewContextModule (copy), useRecyclableViewContext (copy)
		local Buffer = table.create(#(List or {}) + 1)
		Buffer[1] = useRecyclableViewContext().itemKeySignal
		
		if List ~= nil then
			for _, Value in List do
				table.insert(Buffer, Value)
			end
		end
		return Buffer
	end
	
	Callback1 = function(List, p2)
		local Buffer = table.create(#List)
		
		for i, Value in List do
			Buffer[i] = Value(p2)
		end
		return Buffer
	end
else
	Callback2 = function(List)
		-- upvalues: ReactModule (copy), RecyclableViewContextModule (copy), SignalsModule (copy), useRecyclableViewContext (copy)
		local ItemKeySignal = useRecyclableViewContext().itemKeySignal
		local Buffer = table.create(#(List or {}) + 1)
		Buffer[1] = ItemKeySignal
		
		if List ~= nil then
			for _, Value in List do
				table.insert(Buffer, Value)
			end
		end
		local Buffer1 = table.create(#Buffer)
		
		for i, Value1 in Buffer do
			Buffer1[i] = Value1(false)
		end
		local UseStateResult, UseStateResult2 = ReactModule.useState(function()
			-- upvalues: Buffer1 (copy)
			return { token = {}, values = Buffer1 }
		end)
		local Values = UseStateResult.values
		local Flag = nil
		
		if #Values == #Buffer1 then
			Flag = true
			
			for i1, Value2 in Buffer1 do
				if Values[i1] ~= Value2 then
					Flag = false
					break
				end
			end
		else
			Flag = false
		end
		if not Flag then
			UseStateResult = { token = {}, values = Buffer1 }
			UseStateResult2(UseStateResult)
		end
		ReactModule.useLayoutEffect(function()
			-- upvalues: SignalsModule (upval), Buffer (copy), UseStateResult2 (copy)
			return SignalsModule.createEffect(function(p3)
				-- upvalues: Buffer (upval), UseStateResult2 (upval)
				local Buffer1 = table.create(#Buffer)
				
				for i, Value in Buffer do
					Buffer1[i] = Value(p3)
				end
				UseStateResult2(function(p4)
					-- upvalues: Buffer1 (copy)
					local Values = p4.values
					local Flag = nil
					
					if #Values == #Buffer1 then
						Flag = true
						
						for i, Value in Buffer1 do
							if Values[i] ~= Value then
								Flag = false
								break
							end
						end
					else
						Flag = false
					end
					return if Flag then p4 else { token = {}, values = Buffer1 }
				end)
			end)
		end, Buffer)
		
		return UseStateResult.token
	end
end
function UseRecyclingMethods.useRecyclingState(InitialState, p3, ResetCallback)
	-- upvalues: FFlagViewRecyclerReact084 (copy), Callback (ref), Callback1 (ref), Callback2 (ref), ReactModule (copy), SignalsModule (copy), initialize (copy)
	local v1 = nil
	local v2 = nil
	local Token = nil
	
	if FFlagViewRecyclerReact084 then
		v1 = Callback(p3)
		v2 = Callback1(v1, false)
	else
		Token = Callback2(p3)
	end
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		-- upvalues: FFlagViewRecyclerReact084 (upval), Token (ref), v2 (ref), InitialState (copy), initialize (upval)
		return {
			token = if FFlagViewRecyclerReact084 then {} else Token,
			values = if FFlagViewRecyclerReact084 then v2 else nil,
			value = initialize(InitialState)
		}
	end)
	local IsNotTokenMatch = nil
	
	if FFlagViewRecyclerReact084 then
		local Values = UseStateResult.values
		local v3 = v2
		local Flag = nil
		
		if #Values == #v3 then
			Flag = true
			
			for i, Value in v3 do
				if Values[i] ~= Value then
					Flag = false
					break
				end
			end
		else
			Flag = false
		end
		IsNotTokenMatch = not Flag
	else
		IsNotTokenMatch = UseStateResult.token ~= Token
	end
	if IsNotTokenMatch then
		UseStateResult = {
			token = if FFlagViewRecyclerReact084 then {} else Token,
			values = if FFlagViewRecyclerReact084 then v2 else nil,
			value = initialize(InitialState)
		}
		UseStateResult2(UseStateResult)
	end
	local UseRefResult = nil
	
	if FFlagViewRecyclerReact084 then
		UseRefResult = ReactModule.useRef({
			initialState = InitialState,
			resetCallback = ResetCallback
		})
		ReactModule.useLayoutEffect(function()
			-- upvalues: UseRefResult (ref), InitialState (copy), ResetCallback (copy)
			UseRefResult.current = {
				initialState = InitialState,
				resetCallback = ResetCallback
			}
		end)
		ReactModule.useLayoutEffect(function()
			-- upvalues: SignalsModule (upval), Callback1 (upval), v1 (ref), UseStateResult2 (copy), UseRefResult (ref), initialize (upval)
			return SignalsModule.createEffect(function(p4)
				-- upvalues: Callback1 (upval), v1 (upval), UseStateResult2 (upval), UseRefResult (upval), initialize (upval)
				local CallbackResult = Callback1(v1, p4)
				UseStateResult2(function(p5)
					-- upvalues: CallbackResult (copy), UseRefResult (upval), initialize (upval)
					local Values = p5.values
					local Flag = nil
					
					if #Values == #CallbackResult then
						Flag = true
						
						for i, Value in CallbackResult do
							if Values[i] ~= Value then
								Flag = false
								break
							end
						end
					else
						Flag = false
					end
					if Flag then
						return p5
					else
						local InitialState = UseRefResult.current.initialState
						
						return {
							token = {},
							values = CallbackResult,
							value = initialize(InitialState)
						}
					end
				end)
			end)
		end, v1)
		Token = UseStateResult.token
	end
	local UseRefResult1 = ReactModule.useRef(false)
	local UseRefResult2 = if FFlagViewRecyclerReact084 then nil else ReactModule.useRef(ResetCallback)
	ReactModule.useLayoutEffect(function()
		-- upvalues: FFlagViewRecyclerReact084 (upval), UseRefResult1 (copy), UseRefResult (ref), UseRefResult2 (ref), ResetCallback (copy)
		if not FFlagViewRecyclerReact084 then
			UseRefResult2.current = ResetCallback
		elseif not UseRefResult1.current then
			UseRefResult1.current = true
		else
			local ResetCallbackFunction: () -> () = UseRefResult.current.resetCallback
			
			if ResetCallbackFunction ~= nil then
				ResetCallbackFunction()
			end
		end
	end, {
		if FFlagViewRecyclerReact084 then Token else ResetCallback
	})
	local v4 = nil
	
	if not FFlagViewRecyclerReact084 then
		ReactModule.useLayoutEffect(function()
			-- upvalues: UseRefResult1 (copy), UseRefResult2 (ref)
			if UseRefResult1.current then
				local CurrentFunction: () -> () = UseRefResult2.current
				
				if CurrentFunction ~= nil then
					CurrentFunction()
				end
			else
				UseRefResult1.current = true
			end
		end, { Token })
		v4 = Token
	end
	local UseResult = ReactModule.useCallback(function(Callback)
		-- upvalues: UseStateResult2 (copy), FFlagViewRecyclerReact084 (upval), Token (ref), v4 (ref)
		UseStateResult2(function(p4)
			-- upvalues: FFlagViewRecyclerReact084 (upval), Token (upval), v4 (upval), Callback (copy)
			return if p4.token == (if FFlagViewRecyclerReact084 then Token else v4) then {
				token = p4.token,
				values = if FFlagViewRecyclerReact084 then p4.values else nil,
				value = if type(Callback) == "function" then Callback(p4.value) else Callback
			} else p4
		end)
	end, { if FFlagViewRecyclerReact084 then Token else v4 })
	
	return UseStateResult.value, UseResult
end

function UseRecyclingMethods.useRecyclingSignal(InitialState, p4, Callback3)
	-- upvalues: FFlagViewRecyclerReact084 (copy), Callback (ref), Callback2 (ref), ReactModule (copy), SignalsModule (copy), Callback1 (ref), initialize (copy)
	local v5 = nil
	local CommittedToken = nil
	
	if FFlagViewRecyclerReact084 then
		v5 = Callback(p4)
	else
		CommittedToken = Callback2(p4)
	end
	local UseStateResult = ReactModule.useState(function()
		-- upvalues: SignalsModule (upval), InitialState (copy), FFlagViewRecyclerReact084 (upval), Callback1 (upval), v5 (ref), CommittedToken (ref), initialize (upval)
		local Signal, Signal2 = SignalsModule.createSignal(initialize(InitialState))
		
		return {
			getter = Signal,
			setter = Signal2,
			values = if FFlagViewRecyclerReact084 then Callback1(v5, false) else nil,
			unmounted = not FFlagViewRecyclerReact084 and nil,
			committedToken = if FFlagViewRecyclerReact084 then nil else CommittedToken
		}
	end)
	local UseRefResult = nil
	local UseRefResult1 = nil
	local CommittedToken1 = nil
	
	if FFlagViewRecyclerReact084 then
		UseRefResult = ReactModule.useRef({ initialState = InitialState, resetCallback = Callback3 })
		ReactModule.useLayoutEffect(function()
			-- upvalues: UseRefResult (ref), InitialState (copy), Callback3 (copy)
			UseRefResult.current = { initialState = InitialState, resetCallback = Callback3 }
		end)
		ReactModule.useLayoutEffect(function()
			-- upvalues: UseStateResult (copy)
			UseStateResult.unmounted = false
			
			return function()
				-- upvalues: UseStateResult (upval)
				UseStateResult.unmounted = true
			end
		end, { UseStateResult })
		ReactModule.useLayoutEffect(function()
			-- upvalues: SignalsModule (upval), Callback1 (upval), v5 (ref), UseStateResult (copy), UseRefResult (ref), initialize (upval)
			return SignalsModule.createEffect(function(p5)
				-- upvalues: Callback1 (upval), v5 (upval), UseStateResult (upval), UseRefResult (upval), initialize (upval)
				local CallbackResult = Callback1(v5, p5)
				local Values = UseStateResult.values
				local Flag = nil
				
				if #Values == #CallbackResult then
					Flag = true
					
					for i, Value in CallbackResult do
						if Values[i] ~= Value then
							Flag = false
							break
						end
					end
				else
					Flag = false
				end
				if Flag then return end
				UseStateResult.values = CallbackResult
				local InitialState = UseRefResult.current.initialState
				UseStateResult.setter(initialize(InitialState))
				local ResetCallbackFunction: () -> () = UseRefResult.current.resetCallback
				
				if ResetCallbackFunction ~= nil then
					ResetCallbackFunction()
				end
			end)
		end, v5)
	else
		UseRefResult1 = ReactModule.useRef(false)
		ReactModule.useLayoutEffect(function()
			-- upvalues: UseRefResult1 (ref), UseStateResult (copy), CommittedToken (ref), InitialState (copy), Callback3 (copy), initialize (upval)
			if UseRefResult1.current then
				UseStateResult.committedToken = CommittedToken
				UseStateResult.setter(initialize(InitialState))
				
				if Callback3 ~= nil then
					Callback3()
				end
			else
				UseRefResult1.current = true
			end
		end, { CommittedToken })
		CommittedToken1 = CommittedToken
	end
	local UseResult = ReactModule.useCallback(function(p5)
		-- upvalues: FFlagViewRecyclerReact084 (upval), UseStateResult (copy), CommittedToken1 (ref)
		if if FFlagViewRecyclerReact084 then not UseStateResult.unmounted else UseStateResult.committedToken == CommittedToken1 then
			UseStateResult.setter(p5)
		end
	end, if FFlagViewRecyclerReact084 then { UseStateResult } else { CommittedToken1, UseStateResult })
	
	return UseStateResult.getter, UseResult
end

return table.freeze(UseRecyclingMethods)