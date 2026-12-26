-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local DepFunction = require(Parent.optimism).dep
local Slot = require(Parent.wry.context).Slot
local _ = require(script.Parent.Parent.core.cache)
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Set = LuauPolyfillModule.Set
local WeakMap = LuauPolyfillModule.WeakMap
local Callback = nil
local NewSlot = Slot.new()
local NewWeakMap = WeakMap.new()

local function getCacheInfo(p1)
	-- upvalues: NewWeakMap (copy), Set (copy), DepFunction (copy)
	local GetResult = NewWeakMap:get(p1)
	
	if not GetResult then
		GetResult = { vars = Set.new(), dep = DepFunction() }
		NewWeakMap:set(p1, GetResult)
	end
	return GetResult
end

local Module = {
	cacheSlot = NewSlot,
	forgetCache = function(p1)
		-- upvalues: getCacheInfo (copy)
		getCacheInfo(p1).vars:forEach(function(p2)
			-- upvalues: p1 (copy)
			return p2:forgetCache(p1)
		end)
	end,
	recallCache = function(p1)
		-- upvalues: getCacheInfo (copy)
		getCacheInfo(p1).vars:forEach(function(p2)
			-- upvalues: p1 (copy)
			return p2:attachCache(p1)
		end)
	end,
	makeVar = function(Item)
		-- upvalues: Set (copy), getCacheInfo (copy), Callback (ref), Array (copy), NewSlot (copy)
		local NewSet = Set.new()
		local NewSet1 = Set.new()
		local v1 = nil
		local Callback1 = nil
		v1 = setmetatable({}, {
			__call = function(_, ...)
				-- upvalues: Item (ref), NewSet (copy), getCacheInfo (upval), v1 (ref), Callback (upval), Array (upval), NewSet1 (copy), NewSlot (upval), Callback1 (ref)
				if select("#", ...) >= 1 then
					local Item1 = ({ ... })[1]
					
					if Item ~= Item1 then
						Item = Item1
						NewSet:forEach(function(p1)
							-- upvalues: getCacheInfo (upval), v1 (upval), Callback (upval)
							getCacheInfo(p1).dep:dirty(v1)
							Callback(p1)
						end)
						local FromResult = Array.from(NewSet1)
						NewSet1:clear()
						Array.forEach(FromResult, function(Callback: (any) -> ())
							-- upvalues: Item (upval)
							Callback(Item)
						end)
					end
				else
					local Value = NewSlot:getValue()
					
					if Value then
						Callback1(Value)
						getCacheInfo(Value).dep(v1)
					end
				end
				return Item
			end
		})
		
		function v1:onNextChange(p1)
			-- upvalues: NewSet1 (copy)
			NewSet1:add(p1)
			
			return function()
				-- upvalues: NewSet1 (upval), p1 (copy)
				NewSet1:delete(p1)
			end
		end
		
		Callback1 = function(p1)
			-- upvalues: NewSet (copy), getCacheInfo (upval), v1 (ref)
			NewSet:add(p1)
			getCacheInfo(p1).vars:add(v1)
			
			return v1
		end
		
		function v1:attachCache(p1)
			-- upvalues: Callback1 (ref)
			return Callback1(p1)
		end
		
		function v1:forgetCache(p1)
			-- upvalues: NewSet (copy)
			return NewSet:delete(p1)
		end
		
		return v1
	end
}

Callback = function(p1)
	if p1.broadcastWatches ~= nil then
		p1:broadcastWatches()
	end
end

return Module