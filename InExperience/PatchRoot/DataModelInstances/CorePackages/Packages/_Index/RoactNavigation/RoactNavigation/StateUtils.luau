-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local LuauPolyfillModule = require(script.Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object
local Module = {
	get = function(p1, Key)
		for _, Route in p1.routes do
			if Route.key == Key then
				return Route
			end
		end
		return nil
	end,
	indexOf = function(p2, Key)
		for i, Route in p2.routes do
			if Route.key == Key then
				return i
			end
		end
		return nil
	end,
	has = function(p3, Key): boolean
		for _, Route in p3.routes do
			if Route.key == Key then
				return true
			end
		end
		return false
	end
}

function Module.push(Tbl, p4)
	-- upvalues: Module (copy), Array (copy), Object (copy)
	assert(Module.indexOf(Tbl, p4.key) == nil, ("should not push route with duplicated key %s"):format(p4.key))
	local ConcatResult = Array.concat(Tbl.routes, { p4 })
	
	return Object.assign(table.clone(Tbl), { index = #ConcatResult, routes = ConcatResult })
end

function Module.pop(Tbl)
	-- upvalues: Object (copy)
	if Tbl.index <= 1 then
		return Tbl
	else
		local Copy = table.clone(Tbl.routes)
		table.remove(Copy, #Copy)
		
		return Object.assign(table.clone(Tbl), { index = #Copy, routes = Copy })
	end
end

function Module.jumpToIndex(Tbl, Index)
	-- upvalues: Object (copy)
	if Index == Tbl.index then
		return Tbl
	else
		assert(Tbl.routes[Index] ~= nil, ("invalid index %d to jump to"):format(Index))
		
		return Object.assign(table.clone(Tbl), { index = Index })
	end
end

function Module.jumpTo(p4, p5)
	-- upvalues: Module (copy)
	local IndexOfResult = Module.indexOf(p4, p5)
	assert(IndexOfResult ~= nil, ("attempt to jump to unknown key \"%s\""):format(p5))
	
	return Module.jumpToIndex(p4, IndexOfResult)
end

function Module.back(p4)
	-- upvalues: Module (copy)
	local IndexDelta = p4.index - 1
	
	if p4.routes[IndexDelta] then
		return Module.jumpToIndex(p4, IndexDelta)
	else
		return p4
	end
end

function Module.forward(p4)
	-- upvalues: Module (copy)
	local NewIndex = p4.index + 1
	
	if p4.routes[NewIndex] then
		return Module.jumpToIndex(p4, NewIndex)
	else
		return p4
	end
end

function Module.replaceAndPrune(p4, p5, p6)
	-- upvalues: Module (copy), Object (copy)
	local IndexOfResult = Module.indexOf(p4, p5)
	local ReplaceAtIndexResult = Module.replaceAtIndex(p4, IndexOfResult, p6)
	
	return Object.assign(table.clone(ReplaceAtIndexResult), {
		routes = { unpack(ReplaceAtIndexResult.routes, 1, IndexOfResult) }
	})
end

function Module.replaceAt(p4, p5, p6, p7)
	-- upvalues: Module (copy)
	local IndexOfResult = Module.indexOf(p4, p5)
	local Index = if p7 then p4.index else IndexOfResult
	local ReplaceAtIndexResult = Module.replaceAtIndex(p4, IndexOfResult, p6)
	ReplaceAtIndexResult.index = Index
	
	return ReplaceAtIndexResult
end

function Module.replaceAtIndex(Tbl, Index, Route)
	-- upvalues: Object (copy)
	assert(Tbl.routes[Index] ~= nil, ("invalid index %d for replacing route %s"):format(Index, Route.key))
	
	if Tbl.routes[Index] == Route and Index == Tbl.index then
		return Tbl
	else
		local Copy = table.clone(Tbl.routes)
		Copy[Index] = Route
		
		return Object.assign(table.clone(Tbl), { index = Index, routes = Copy })
	end
end

function Module.reset(Tbl, Routes, p4)
	-- upvalues: Object (copy)
	assert(type(Routes) == "table" and #Routes > 0, "invalid routes to replace")
	local CountRoutes = if p4 then p4 else #Routes
	
	if #Tbl.routes == #Routes and Tbl.index == CountRoutes then
		local Flag = true
		
		for i = 1, #Routes do
			if Tbl.routes[i] == Routes[i] then
				continue
			end
			Flag = false
			break
		end
		if Flag then
			return Tbl
		end
	end
	assert(Routes[CountRoutes] ~= nil, ("invalid index %d to reset"):format(CountRoutes))
	
	return Object.assign(table.clone(Tbl), { index = CountRoutes, routes = Routes })
end

return Module