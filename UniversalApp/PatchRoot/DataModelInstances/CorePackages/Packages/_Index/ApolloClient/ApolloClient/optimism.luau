-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.9ms ]]

local Parent = script.Parent
local LuauPolyfillModule = require(Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Set = LuauPolyfillModule.Set
local Boolean = LuauPolyfillModule.Boolean
local Object = LuauPolyfillModule.Object
local Trie = require(Parent.wry.trie).Trie
local Cache = require(script.cache).Cache
local Entry = require(script.entry).Entry
local ParentEntrySlot = require(script.context).parentEntrySlot
local ContextModule = require(script.context)
local BindContext = ContextModule.bindContext
local NoContext = ContextModule.noContext
local SetTimeout = ContextModule.setTimeout
local Dep = require(script.dep).dep

local function makeDefaultMakeCacheKeyFunction()
	-- upvalues: Trie (copy)
	local NewTrie = Trie.new(true)
	
	return function(_, ...)
		-- upvalues: NewTrie (copy)
		return NewTrie:lookupArray({ ... })
	end
end

local NewTrie = Trie.new(true)
local _ = require(script.initTypes)
local NewSet = Set.new()

return {
	bindContext = BindContext,
	noContext = NoContext,
	setTimeout = SetTimeout,
	dep = Dep,
	defaultMakeCacheKey = function(_, ...)
		-- upvalues: NewTrie (copy)
		return NewTrie:lookupArray({ ... })
	end,
	KeyTrie = Trie,
	wrap = function(Callback1, p1, p2)
		-- upvalues: Cache (copy), Boolean (copy), Trie (copy), Entry (copy), Array (copy), NewSet (copy), ParentEntrySlot (copy), Object (copy)
		local v1 = p1
		
		if v1 == nil then
			v1 = {}
		end
		local NewCache = Cache.new(Boolean.toJSBoolean(v1.max) and v1.max or 65536, function(p3)
			return p3:dispose()
		end)
		local KeyArgsFunction = v1.keyArgs
		local MakeCacheKey = if Boolean.toJSBoolean(v1.makeCacheKey) then v1.makeCacheKey else nil
		
		if not MakeCacheKey then
			local NewTrie = Trie.new(true)
			
			MakeCacheKey = function(_, ...)
				-- upvalues: NewTrie (copy)
				return NewTrie:lookupArray({ ... })
			end
		end
		if p2 ~= nil then
			local Callback = Callback1
			
			Callback1 = function(...)
				-- upvalues: Callback (copy), p2 (copy)
				return Callback(p2, ...)
			end
		end
		local Meta = setmetatable({}, {
			__call = function(_, p3, ...)
				-- upvalues: p2 (copy), MakeCacheKey (copy), KeyArgsFunction (copy), Callback1 (ref), NewCache (copy), Entry (upval), v1 (ref), Array (upval), NewSet (upval), ParentEntrySlot (upval)
				local List = nil
				List = if p2 == nil then { p3, ... } else { ... }
				local CacheKey = MakeCacheKey(nil, table.unpack((function()
					-- upvalues: KeyArgsFunction (upval), List (ref)
					if KeyArgsFunction then
						return KeyArgsFunction(nil, table.unpack(List))
					else
						return List
					end
				end)()))
				
				if CacheKey == nil then
					return Callback1(table.unpack(List))
				end
				local GetResult = NewCache:get(CacheKey)
				
				if GetResult == nil then
					GetResult = Entry.new(Callback1)
					NewCache:set(CacheKey, GetResult)
					GetResult.subscribe = v1.subscribe
					
					function GetResult.forget()
						-- upvalues: NewCache (upval), CacheKey (copy)
						return NewCache:delete(CacheKey)
					end
				end
				local RecomputeResult = GetResult:recompute((Array.slice(List)))
				NewCache:set(CacheKey, GetResult)
				NewSet:add(NewCache)
				
				if not ParentEntrySlot:hasValue() then
					NewSet:forEach(function(p4)
						return p4:clean()
					end)
					NewSet:clear()
				end
				return RecomputeResult
			end,
			__index = function(p3, p4)
				-- upvalues: NewCache (copy)
				return if p4 == "size" then NewCache.map.size else rawget(p3, p4)
			end,
			__newindex = function(p3, p4, p5)
				if p4 == "size" then
					error("attempt to update a read-only table", 2)
				end
				rawset(p3, p4, p5)
			end
		})
		
		local function asMethod(Callback)
			return function(_, ...)
				-- upvalues: Callback (copy)
				return Callback(...)
			end
		end
		
		local function dirtyKey(p3) --[[ Line: 219 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: NewCache (copy), Boolean (upval)
			local GetResult = NewCache:get(p3)
			
			if Boolean.toJSBoolean(GetResult) then
				GetResult:setDirty()
			end
		end
		
		function Meta:dirtyKey(...)
			-- upvalues: dirtyKey (copy)
			return dirtyKey(...)
		end
		
		local function v27(...)
			-- upvalues: MakeCacheKey (copy), NewCache (copy), Boolean (upval), dirtyKey (copy)
			dirtyKey(MakeCacheKey(nil, ...))
		end
		
		function Meta:dirty(...)
			-- upvalues: v27 (copy)
			return v27(...)
		end
		
		local function peekKey(p3)
			-- upvalues: NewCache (copy), Boolean (upval)
			local GetResult = NewCache:get(p3)
			
			if not Boolean.toJSBoolean(GetResult) then return end
			return GetResult:peek()
		end
		
		function Meta:peekKey(...)
			-- upvalues: peekKey (copy)
			return peekKey(...)
		end
		
		local function v29(...)
			-- upvalues: peekKey (copy), MakeCacheKey (copy)
			return peekKey(MakeCacheKey(nil, ...))
		end
		
		function Meta:peek(...)
			-- upvalues: v29 (copy)
			return v29(...)
		end
		
		local function forgetKey(p3)
			-- upvalues: NewCache (copy)
			return NewCache:delete(p3)
		end
		
		function Meta:forgetKey(...)
			-- upvalues: forgetKey (copy)
			return forgetKey(...)
		end
		
		local function v31(...)
			-- upvalues: forgetKey (copy), MakeCacheKey (copy)
			return forgetKey(MakeCacheKey(nil, ...))
		end
		
		function Meta:forget(...)
			-- upvalues: v31 (copy)
			return v31(...)
		end
		
		Meta.makeCacheKey = MakeCacheKey
		
		if Boolean.toJSBoolean(KeyArgsFunction) then
			local function v32(...)
				-- upvalues: MakeCacheKey (copy), KeyArgsFunction (copy)
				return MakeCacheKey(nil, table.unpack(KeyArgsFunction(...)))
			end
			
			function Meta:getKey(...)
				-- upvalues: v32 (copy)
				return v32(...)
			end
		else
			Meta.getKey = MakeCacheKey
		end
		return Object.freeze(Meta)
	end
}