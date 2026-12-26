-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local UseStableSignalModule = require(ChatUIPrimitives.Hooks.useStableSignal)

return function(p1)
	-- upvalues: ReactModule (copy), UseStableSignalModule (copy), SignalsExperimentalModule (copy), SignalsModule (copy)
	local UseRefResult = ReactModule.useRef({})
	local UseRefResult1 = ReactModule.useRef({})
	local UseRefResult2 = ReactModule.useRef(0)
	local MaxSlots = p1.maxSlots or 50
	local UseRefResult3 = ReactModule.useRef(p1.createSlotElement)
	UseRefResult3.current = p1.createSlotElement
	local UseStableSignalModuleResult, UseStableSignalModuleResult2 = UseStableSignalModule({})
	
	local function publishChildrenFromCache()
		-- upvalues: UseRefResult (copy), UseRefResult1 (copy), UseStableSignalModuleResult2 (copy)
		local Elements = {}
		
		for _, Value in UseRefResult.current do
			Elements[Value.stableKey] = Value.element
		end
		for _, Value1 in UseRefResult1.current do
			Elements[Value1.stableKey] = Value1.element
		end
		UseStableSignalModuleResult2(Elements)
	end
	
	local function rebuildElementsFromFactory()
		-- upvalues: UseRefResult3 (copy), UseRefResult (copy), UseRefResult1 (copy), publishChildrenFromCache (copy)
		local CurrentFunction = UseRefResult3.current
		
		for _, Value in UseRefResult.current do
			Value.element = CurrentFunction({
				getMessageId = Value.getMessageId,
				getLayoutOrder = Value.getLayoutOrder
			})
		end
		for _, Value1 in UseRefResult1.current do
			Value1.element = CurrentFunction({
				getMessageId = Value1.getMessageId,
				getLayoutOrder = Value1.getLayoutOrder
			})
		end
		publishChildrenFromCache()
	end
	
	local function reconcile(p2)
		-- upvalues: SignalsExperimentalModule (upval), UseRefResult (copy), UseRefResult1 (copy), MaxSlots (copy), UseRefResult2 (copy), SignalsModule (upval), UseRefResult3 (copy), publishChildrenFromCache (copy)
		SignalsExperimentalModule.batch(function()
			-- upvalues: UseRefResult (upval), UseRefResult1 (upval), p2 (copy), MaxSlots (upval), UseRefResult2 (upval), SignalsModule (upval), UseRefResult3 (upval), publishChildrenFromCache (upval)
			local Current = UseRefResult.current
			local Current1 = UseRefResult1.current
			local Flag = false
			local Count = #p2
			local Largest = math.max(1, Count - MaxSlots + 1)
			local T = {}
			
			for i = Largest, Count do
				T[p2[i]] = true
			end
			for i, Value in Current do
				if not T[i] then
					Value.setMessageId(nil)
					Current1[#Current1 + 1] = Value
					Current[i] = nil
				end
			end
			for i = Largest, Count do
				local v1 = p2[i]
				
				if not Current[v1] then
					local CurrentEntry = nil
					if #Current1 > 0 then
						CurrentEntry = Current1[#Current1]
						Current1[#Current1] = nil
						CurrentEntry.setMessageId(v1)
					else
						UseRefResult2.current += 1
						local Text = "slot-" .. UseRefResult2.current
						local Signal, Signal2 = SignalsModule.createSignal(v1)
						local Signal1, Signal2_1 = SignalsModule.createSignal(0)
						CurrentEntry = {
							stableKey = Text,
							getMessageId = Signal,
							setMessageId = Signal2,
							getLayoutOrder = Signal1,
							setLayoutOrder = Signal2_1,
							element = UseRefResult3.current({ getMessageId = Signal, getLayoutOrder = Signal1 })
						}
						Flag = true
					end
					Current[v1] = CurrentEntry
				end
			end
			local A = 0
			
			for i1 = Largest, Count do
				local CurrentEntry = Current[p2[i1]]
				
				if CurrentEntry ~= nil then
					local LayoutOrder = CurrentEntry.getLayoutOrder(false)
					
					if LayoutOrder <= A then
						LayoutOrder = A + 1
						CurrentEntry.setLayoutOrder(LayoutOrder)
					end
					A = LayoutOrder
				end
			end
			if Flag then
				publishChildrenFromCache()
			end
		end)
	end
	
	local UseRefResult4 = ReactModule.useRef(false)
	
	if not UseRefResult4.current then
		UseRefResult4.current = true
		local MessageIdsSignalResult = p1.messageIdsSignal()
		SignalsExperimentalModule.batch(function()
			-- upvalues: UseRefResult (copy), UseRefResult1 (copy), MessageIdsSignalResult (copy), MaxSlots (copy), UseRefResult2 (copy), SignalsModule (upval), UseRefResult3 (copy), publishChildrenFromCache (copy)
			local Current = UseRefResult.current
			local Current1 = UseRefResult1.current
			local Flag = false
			local Count = #MessageIdsSignalResult
			local Largest = math.max(1, Count - MaxSlots + 1)
			local T = {}
			
			for i = Largest, Count do
				T[MessageIdsSignalResult[i]] = true
			end
			for i, Value in Current do
				if not T[i] then
					Value.setMessageId(nil)
					Current1[#Current1 + 1] = Value
					Current[i] = nil
				end
			end
			for i = Largest, Count do
				local v2 = MessageIdsSignalResult[i]
				
				if not Current[v2] then
					local CurrentEntry = nil
					if #Current1 > 0 then
						CurrentEntry = Current1[#Current1]
						Current1[#Current1] = nil
						CurrentEntry.setMessageId(v2)
					else
						UseRefResult2.current += 1
						local Text = "slot-" .. UseRefResult2.current
						local Signal, Signal2 = SignalsModule.createSignal(v2)
						local Signal1, Signal2_1 = SignalsModule.createSignal(0)
						CurrentEntry = {
							stableKey = Text,
							getMessageId = Signal,
							setMessageId = Signal2,
							getLayoutOrder = Signal1,
							setLayoutOrder = Signal2_1,
							element = UseRefResult3.current({ getMessageId = Signal, getLayoutOrder = Signal1 })
						}
						Flag = true
					end
					Current[v2] = CurrentEntry
				end
			end
			local A = 0
			
			for i1 = Largest, Count do
				local CurrentEntry = Current[MessageIdsSignalResult[i1]]
				
				if CurrentEntry ~= nil then
					local LayoutOrder = CurrentEntry.getLayoutOrder(false)
					
					if LayoutOrder <= A then
						LayoutOrder = A + 1
						CurrentEntry.setLayoutOrder(LayoutOrder)
					end
					A = LayoutOrder
				end
			end
			if Flag then
				publishChildrenFromCache()
			end
		end)
	end
	ReactModule.useEffect(function()
		-- upvalues: SignalsModule (upval), p1 (copy), SignalsExperimentalModule (upval), UseRefResult (copy), UseRefResult1 (copy), MaxSlots (copy), UseRefResult2 (copy), UseRefResult3 (copy), publishChildrenFromCache (copy)
		return (SignalsModule.createEffect(function(p3)
			-- upvalues: p1 (upval), SignalsExperimentalModule (upval), UseRefResult (upval), UseRefResult1 (upval), MaxSlots (upval), UseRefResult2 (upval), SignalsModule (upval), UseRefResult3 (upval), publishChildrenFromCache (upval)
			local MessageIdsSignalResult = p1.messageIdsSignal(p3)
			SignalsExperimentalModule.batch(function()
				-- upvalues: UseRefResult (upval), UseRefResult1 (upval), MessageIdsSignalResult (copy), MaxSlots (upval), UseRefResult2 (upval), SignalsModule (upval), UseRefResult3 (upval), publishChildrenFromCache (upval)
				local Current = UseRefResult.current
				local Current1 = UseRefResult1.current
				local Flag = false
				local Count = #MessageIdsSignalResult
				local Largest = math.max(1, Count - MaxSlots + 1)
				local T = {}
				
				for i = Largest, Count do
					T[MessageIdsSignalResult[i]] = true
				end
				for i, Value in Current do
					if not T[i] then
						Value.setMessageId(nil)
						Current1[#Current1 + 1] = Value
						Current[i] = nil
					end
				end
				for i = Largest, Count do
					local v3 = MessageIdsSignalResult[i]
					
					if not Current[v3] then
						local CurrentEntry = nil
						if #Current1 > 0 then
							CurrentEntry = Current1[#Current1]
							Current1[#Current1] = nil
							CurrentEntry.setMessageId(v3)
						else
							UseRefResult2.current += 1
							local Text = "slot-" .. UseRefResult2.current
							local Signal, Signal2 = SignalsModule.createSignal(v3)
							local Signal1, Signal2_1 = SignalsModule.createSignal(0)
							CurrentEntry = {
								stableKey = Text,
								getMessageId = Signal,
								setMessageId = Signal2,
								getLayoutOrder = Signal1,
								setLayoutOrder = Signal2_1,
								element = UseRefResult3.current({ getMessageId = Signal, getLayoutOrder = Signal1 })
							}
							Flag = true
						end
						Current[v3] = CurrentEntry
					end
				end
				local A = 0
				
				for i1 = Largest, Count do
					local CurrentEntry = Current[MessageIdsSignalResult[i1]]
					
					if CurrentEntry ~= nil then
						local LayoutOrder = CurrentEntry.getLayoutOrder(false)
						
						if LayoutOrder <= A then
							LayoutOrder = A + 1
							CurrentEntry.setLayoutOrder(LayoutOrder)
						end
						A = LayoutOrder
					end
				end
				if Flag then
					publishChildrenFromCache()
				end
			end)
		end))
	end, {
		p1.messageIdsSignal,
		UseStableSignalModuleResult2,
		MaxSlots
	})
	local UseRefResult5 = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult5 (copy), rebuildElementsFromFactory (copy)
		if UseRefResult5.current then
			rebuildElementsFromFactory()
		else
			UseRefResult5.current = true
		end
	end, { p1.createSlotElement })
	
	return UseStableSignalModuleResult
end