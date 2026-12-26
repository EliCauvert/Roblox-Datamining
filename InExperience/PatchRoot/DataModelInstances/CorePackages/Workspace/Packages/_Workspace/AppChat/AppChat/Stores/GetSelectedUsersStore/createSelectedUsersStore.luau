-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local SignalsModule = require(Parent.Signals)
local Signal = require(Parent.AppCommonLib).Signal
local ArraySet = require(AppChat.DataStructures).ArraySet

return function()
	-- upvalues: SignalsModule (copy), ArraySet (copy), Signal (copy)
	local Signal1, Signal2 = SignalsModule.createSignal(0)
	local Signal3, Signal2_1 = SignalsModule.createSignal(ArraySet.new({}))
	local Computed = SignalsModule.createComputed(function(p1): boolean
		-- upvalues: Signal3 (copy), Signal1 (copy)
		local SignalResult = Signal3(p1)
		local SignalResult1 = Signal1(p1)
		
		return SignalResult:size() < SignalResult1
	end)
	local Computed1 = SignalsModule.createComputed(function(p1)
		-- upvalues: Signal3 (copy)
		return Signal3(p1):size()
	end)
	local Computed2 = SignalsModule.createComputed(function(p1)
		-- upvalues: Signal3 (copy)
		return Signal3(p1):toArray()
	end)
	local NewSignal = Signal.new()
	local T = {}
	local T1 = {}
	
	local function emitMaxSizeExceeded() --[[ Line: 66 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: NewSignal (ref)
		NewSignal:fire()
	end
	
	local function addUserId(p1): boolean
		-- upvalues: Signal3 (copy), Computed (copy), NewSignal (ref), Signal2_1 (copy), emitMaxSizeExceeded (copy)
		if Signal3(false):has(p1) then
			return true
		elseif Computed(false) then
			Signal2_1(function(p2)
				-- upvalues: p1 (copy)
				local Copy = p2:clone()
				Copy:add(p1)
				
				return Copy
			end)
			
			return true
		else
			emitMaxSizeExceeded()
			
			return false
		end
	end
	
	return {
		setMaxSize = function(p1)
			-- upvalues: Signal2 (copy)
			Signal2(function(_)
				-- upvalues: p1 (copy)
				return p1
			end)
		end,
		getSelectedUserIdsCount = function()
			-- upvalues: Computed1 (copy)
			return Computed1
		end,
		getSelectedUserIdAtIndex = function(Key)
			-- upvalues: T (ref), SignalsModule (upval), Signal3 (copy)
			if not T[Key] then
				T[Key] = SignalsModule.createComputed(function(p1)
					-- upvalues: Signal3 (upval), Key (copy)
					return Signal3(p1):at(Key)
				end)
			end
			return T[Key]
		end,
		getIsUserSelected = function(Key)
			-- upvalues: T1 (ref), SignalsModule (upval), Signal3 (copy)
			if not T1[Key] then
				T1[Key] = SignalsModule.createComputed(function(p1)
					-- upvalues: Signal3 (upval), Key (copy)
					return Signal3(p1):has(Key)
				end)
			end
			return T1[Key]
		end,
		getMaxSize = function()
			-- upvalues: Signal1 (copy)
			return Signal1
		end,
		getSelectedUserIdsArray = function()
			-- upvalues: Computed2 (copy)
			return Computed2
		end,
		addUserId = addUserId,
		removeUserId = function(p1)
			-- upvalues: Signal2_1 (copy)
			Signal2_1(function(p2)
				-- upvalues: p1 (copy)
				if p2:has(p1) then
					local Copy = p2:clone()
					Copy:remove(p1)
					
					return Copy
				else
					return p2
				end
			end)
		end,
		toggleUserId = function(p1)
			-- upvalues: Signal3 (copy), Signal2_1 (copy), addUserId (copy)
			if Signal3(false):has(p1) then
				Signal2_1(function(p2)
					-- upvalues: p1 (copy)
					if p2:has(p1) then
						local Copy = p2:clone()
						Copy:remove(p1)
						
						return Copy
					else
						return p2
					end
				end)
				
				return true
			else
				return (addUserId(p1))
			end
		end,
		clearStore = function()
			-- upvalues: NewSignal (ref), Signal (upval), T (ref), T1 (ref), Signal2_1 (copy), ArraySet (upval)
			NewSignal = Signal.new()
			T = {}
			T1 = {}
			Signal2_1(function(_)
				-- upvalues: ArraySet (upval)
				return ArraySet.new({})
			end)
		end,
		onMaxSizeExceeded = function(p1)
			-- upvalues: NewSignal (ref)
			local Connection = NewSignal:connect(p1)
			
			return function()
				-- upvalues: Connection (copy)
				Connection:disconnect()
			end
		end,
		hasUserId = function(p1)
			-- upvalues: Signal3 (copy)
			return Signal3(false):has(p1)
		end,
		getCount = function()
			-- upvalues: Signal3 (copy)
			return Signal3(false):size()
		end
	}
end