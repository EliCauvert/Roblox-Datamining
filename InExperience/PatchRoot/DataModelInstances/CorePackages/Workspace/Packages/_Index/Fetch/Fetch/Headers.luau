-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Array = require(script.Parent.Parent.LuauPolyfill).Array
local Module = {}
Module.__index = Module

function Module.new(List)
	-- upvalues: Array (copy), Module (copy)
	local T = {}
	local HeaderList = nil
	
	if Array.isArray(List) then
		HeaderList = {}
		
		for _, Value in List do
			HeaderList[Value[1]] = Value[2]
		end
	else
		HeaderList = List or {}
	end
	T.headerList = HeaderList
	T.guard = "none"
	setmetatable(T, Module)
	
	return T
end

function Module:append(p1, p2)
	if self.guard == "immutable" then
		error("TypeError: tried to append header to immutable Headers object")
	end
	self.headerList[p1] = p2
end

function Module:delete(p1)
	if self.guard == "immutable" then
		error("TypeError: tried to delete key on immutable Headers object")
	end
	if self:has(p1) then
		self.headerList[p1] = nil
	end
end

function Module:get(p1)
	return self.headerList[p1]
end

function Module:has(p1): boolean
	return self.headerList[p1] ~= nil
end

function Module:set(p1, p2)
	if self.guard == "immutable" then
		error("TypeError: tried to set key on immutable Headers object")
	end
	self.headerList[p1] = p2
end

function Module:__iter()
	return next, self.headerList
end

return { Headers = Module }