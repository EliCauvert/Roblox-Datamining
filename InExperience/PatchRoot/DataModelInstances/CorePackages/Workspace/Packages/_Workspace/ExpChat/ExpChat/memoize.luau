-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local function captureSize(...)
	return { ... }, select("#", ...)
end

return function(Callback)
	-- upvalues: captureSize (copy)
	assert(type(Callback) == "function", "memoize requires a function to memoize")
	local List = nil
	local v1 = nil
	local v2 = nil
	local v3 = nil
	
	return function(...)
		-- upvalues: v1 (ref), List (ref), v2 (ref), v3 (ref), captureSize (upval), Callback (copy)
		local Selected = select("#", ...)
		while Selected > 0 and select(Selected, ...) == nil do
			Selected -= 1
		end
		if Selected ~= v1 then
			List = { ... }
			v1 = Selected
			v2, v4 = captureSize(Callback(...))
			
			return unpack(v2, 1, v3)
		end
		for i = 1, v1 do
			if select(i, ...) == List[i] then
				continue
			end
			List = { ... }
			v2, v4 = captureSize(Callback(...))
			break
		end
		return unpack(v2, 1, v3)
	end
end