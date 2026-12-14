local Parent = script.Parent
local ReactModule = require(Parent.React)
local REACTMEMOCACHESENTINEL = require(Parent.Shared).ReactSymbols.REACT_MEMO_CACHE_SENTINEL

local function createMemoCacheSlot(p1)
	-- upvalues: REACTMEMOCACHESENTINEL (copy)
	return table.create(p1, REACTMEMOCACHESENTINEL)
end

local function useMemoFallback(p1)
	-- upvalues: ReactModule (copy), createMemoCacheSlot (copy)
	return ReactModule.useMemo(function()
		-- upvalues: createMemoCacheSlot (upval), p1 (copy)
		return createMemoCacheSlot(p1)
	end, {})
end

local COMPILERRUNTIME = ReactModule.__COMPILER_RUNTIME
local C = if COMPILERRUNTIME == nil then nil else COMPILERRUNTIME.c
local Cg = if COMPILERRUNTIME == nil then nil else COMPILERRUNTIME.cg
local Cc = if COMPILERRUNTIME == nil then nil else COMPILERRUNTIME.cc
local Jsx = if COMPILERRUNTIME == nil then nil else COMPILERRUNTIME.jsx
local El = if COMPILERRUNTIME == nil then nil else COMPILERRUNTIME.el
local Els = if COMPILERRUNTIME == nil then nil else COMPILERRUNTIME.els
local Am = if COMPILERRUNTIME == nil then nil else COMPILERRUNTIME.am
local P = if COMPILERRUNTIME == nil then nil else COMPILERRUNTIME.P
local PK = if COMPILERRUNTIME == nil then nil else COMPILERRUNTIME.PK

local function _(p1)
	return coroutine.wrap(function()
		-- upvalues: p1 (copy)
		for i, value, value1, value2, value3, value4, value5, value6 in p1 do
			coroutine.yield(i, value, value1, value2, value3, value4, value5, value6)
		end
	end)
end

local function uncachedMemoCache(p2, _)
	-- upvalues: REACTMEMOCACHESENTINEL (copy)
	return table.create(p2, REACTMEMOCACHESENTINEL)
end

local function unsupportedClassMemoCache(_)
	error("React Compiler class memo caching requires a renderer with native cc support.", 2)
end

local function fallbackEl(p2, p3, p4, _)
	-- upvalues: Jsx (copy), ReactModule (copy)
	local Jsx1 = Jsx or ReactModule.createElement
	
	return if p4 == nil then Jsx1(p2, p3) else Jsx1(p2, p3, p4)
end

local function fallbackEls(p2, p3, p4, _)
	-- upvalues: ReactModule (copy)
	return if p4 == nil then ReactModule.createElement(p2, p3) else ReactModule.createElement(p2, p3, p4)
end

local function fallbackAm(p2, _)
	return p2
end

return {
	c = C or useMemoFallback,
	cg = Cg or uncachedMemoCache,
	cc = Cc or unsupportedClassMemoCache,
	iterate = function(Callback, p2, p3)
		if type(Callback) == "function" then
			return Callback, p2, p3
		elseif type(Callback) == "table" and getmetatable(Callback) == nil then
			return next, Callback, nil
		else
			return coroutine.wrap(function()
				-- upvalues: Callback (copy)
				for i, value, value1, value2, value3, value4, value5, value6 in Callback do
					coroutine.yield(i, value, value1, value2, value3, value4, value5, value6)
				end
			end), nil, nil
		end
	end,
	jsx = Jsx or ReactModule.createElement,
	el = El or fallbackEl,
	els = Els or fallbackEls,
	am = Am or fallbackAm,
	P = P or table.freeze({ plain = true, diffAll = true }),
	PK = PK or table.freeze({ plainKeys = true, diffAll = true }),
	MEMO_CACHE_SENTINEL = REACTMEMOCACHESENTINEL,
	createMemoCacheSlot = createMemoCacheSlot,
	createMemoCache = function()
		return { index = 1, data = {}, sizes = {} }
	end,
	cloneMemoCache = function(MemoCache)
		local Buffer = table.create(#MemoCache.data)
		
		for i, entry in MemoCache.data do
			Buffer[i] = table.clone(entry)
		end
		return {
			index = 1,
			data = Buffer,
			sizes = table.clone(MemoCache.sizes)
		}
	end,
	shareMemoCache = function(MemoCache)
		return {
			index = 1,
			data = MemoCache.data,
			sizes = MemoCache.sizes
		}
	end,
	resetMemoCache = function(p4)
		p4.index = 1
	end
}