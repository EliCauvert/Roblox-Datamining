-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local _ = require(Parent.MomentsTypes)
local SharedFlagsModule = require(Parent.SharedFlags)
local SignalsModule = require(Parent.Signals)

return function()
	-- upvalues: SignalsModule (copy), SharedFlagsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal({})
	local T = {}
	local T1 = {}
	local T2 = {}
	local T3 = {}
	local T4 = if SharedFlagsModule.FFlagMomentsPostFeedbackListener then {} else nil
	local T5 = {}
	local T6 = {}
	local T7 = {}
	local v1 = nil
	
	local function forgetCardFields(Id) --[[ Line: 89 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: v1 (ref)
		if v1 ~= nil then
			v1[Id] = nil
		end
	end
	
	local function add(p1)
		-- upvalues: T5 (ref), SharedFlagsModule (upval), v1 (ref), T6 (ref), T (ref), T1 (ref), T4 (ref), Signal (copy), Signal2 (copy), forgetCardFields (copy)
		if T5[p1.id] then return end
		T5[p1.id] = true
		
		if SharedFlagsModule.FFlagMomentsPostFeedbackListener then
			local Id = p1.id
			forgetCardFields(Id)
		end
		if p1.cardType == "Live" then
			T6[p1.id] = true
		end
		T[p1.id] = nil
		T1[p1.id] = nil
		
		if not SharedFlagsModule.FFlagMomentsPostFeedbackListener or T4 == nil or not T4[p1.id] then
			local Copy = table.clone(Signal(false))
			table.insert(Copy, 1, p1)
			Signal2(Copy)
		end
	end
	
	local function dismiss(Id)
		-- upvalues: Signal (copy), Signal2 (copy)
		local List = {}
		
		for _, Value in Signal(false) do
			if Value.id ~= Id then
				table.insert(List, Value)
			end
		end
		Signal2(List)
	end
	
	return {
		getCards = Signal,
		add = add,
		markUploading = function(Key)
			-- upvalues: T5 (ref), T1 (ref)
			if not T5[Key] then
				T1[Key] = true
			end
		end,
		isUploading = function(p1): boolean
			-- upvalues: T1 (ref)
			return T1[p1] == true
		end,
		awaitLiveCard = function(Key)
			-- upvalues: T1 (ref), T5 (ref), T (ref)
			T1[Key] = nil
			
			if not T5[Key] then
				T[Key] = true
			end
		end,
		isAwaitingLiveCard = function(p1): boolean
			-- upvalues: T (ref)
			return T[p1] == true
		end,
		setCardFields = function(p1)
			-- upvalues: v1 (ref)
			local v2 = v1 or {}
			v2[p1.id] = p1
			v1 = v2
		end,
		getCardFields = function(p1)
			-- upvalues: v1 (ref)
			return if v1 == nil then nil else v1[p1]
		end,
		markToastHiddenFor = function(Key)
			-- upvalues: T2 (ref)
			T2[Key] = true
		end,
		hadToastHidden = function(p1): boolean
			-- upvalues: T2 (ref)
			return T2[p1] == true
		end,
		markToastProbablySpentFor = function(Key)
			-- upvalues: T3 (ref)
			T3[Key] = true
		end,
		hadToastProbablySpent = function(p1): boolean
			-- upvalues: T3 (ref)
			return T3[p1] == true
		end,
		markToastSeenFor = function(Id): string
			-- upvalues: T4 (ref), T7 (ref), Signal (copy), dismiss (copy)
			if T4 == nil then
				return "none"
			end
			T4[Id] = true
			
			if T7[Id] then
				return "kept"
			end
			for _, Value in Signal(false) do
				if Value.id == Id then
					dismiss(Id)
					
					return "removed"
				end
			end
			return "none"
		end,
		stopAwaitingLiveCard = function(Key, p1)
			-- upvalues: T1 (ref), SharedFlagsModule (upval), v1 (ref), T (ref), T2 (ref), add (copy)
			T1[Key] = nil
			
			if SharedFlagsModule.FFlagMomentsPostFeedbackListener and v1 ~= nil then
				v1[Key] = nil
			end
			if not T[Key] then return end
			T[Key] = nil
			
			if p1 ~= nil and T2[Key] then
				add(p1)
			end
		end,
		dismiss = dismiss,
		hasHadLiveCard = function(p1): boolean
			-- upvalues: T6 (ref)
			return T6[p1] == true
		end,
		hasHadCard = function(p1): boolean
			-- upvalues: T5 (ref)
			return T5[p1] == true
		end,
		markShown = function(Key): boolean
			-- upvalues: T7 (ref)
			if T7[Key] then
				return false
			else
				T7[Key] = true
				
				return true
			end
		end,
		reset = function()
			-- upvalues: T (ref), T1 (ref), T2 (ref), T3 (ref), T4 (ref), SharedFlagsModule (upval), T5 (ref), T6 (ref), T7 (ref), v1 (ref), Signal2 (copy)
			T = {}
			T1 = {}
			T2 = {}
			T3 = {}
			T4 = if SharedFlagsModule.FFlagMomentsPostFeedbackListener then {} else nil
			T5 = {}
			T6 = {}
			T7 = {}
			v1 = nil
			Signal2({})
		end
	}
end