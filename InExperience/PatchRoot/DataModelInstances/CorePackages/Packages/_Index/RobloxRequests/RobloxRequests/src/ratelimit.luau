-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Module = {}
Module.__index = Module

local function log(p1)
	return p1
end

if not Module.ratelimit then
	Module.ratelimit = {}
end
function Module.get(Id, Rate, Window_size)
	-- upvalues: Module (copy)
	local Meta = setmetatable({}, Module)
	
	if not Module.ratelimit[Id] then
		Module.ratelimit[Id] = {}
		Module.ratelimit[Id].windows = {}
	end
	Module.ratelimit[Id].window_size = Window_size
	Module.ratelimit[Id].rate = Rate
	Meta.id = Id
	Meta.window_size = Module.ratelimit[Id].window_size
	Meta.rate = Module.ratelimit[Id].rate
	local _ = Meta.id
	
	return Meta
end

function Module.window(p1): number
	return (math.floor(tick() / p1.window_size))
end

function Module.progress(p1)
	return tick() % p1.window_size / p1.window_size
end

function Module.increment(p1)
	-- upvalues: Module (copy)
	local WindowResult = p1:window()
	
	if not Module.ratelimit[p1.id].windows[WindowResult] then
		Module.ratelimit[p1.id].windows[WindowResult] = 0
	end
	Module.ratelimit[p1.id].windows[WindowResult] += 1
	
	return Module.ratelimit[p1.id].windows[WindowResult]
end

function Module.weighted(p1, p2)
	-- upvalues: Module (copy)
	local ProgressResult: number = p1:progress()
	local WindowResult: number = p1:window()
	
	return ((Module.ratelimit[p1.id].windows[WindowResult] or 0) + (p2 or 0)) * ProgressResult + (Module.ratelimit[p1.id].windows[WindowResult - 1] or 0) * (1 - ProgressResult)
end

function Module.consumption(p1)
	return p1:weighted() / p1.rate
end

function Module.request(p1): boolean
	local WeightedResult = p1:weighted(1)
	
	if p1.rate < WeightedResult then
		return false
	else
		p1:increment()
		
		return true
	end
end

return Module