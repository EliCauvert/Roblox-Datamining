-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.5ms ]]

local Module = {}

function Module.new(...)
	-- upvalues: Module (copy)
	local Meta = setmetatable({}, Module)
	Meta.data = {}
	local List = { ... }
	
	if #List == 1 and typeof(List[1]) == "table" then
		if getmetatable(List[1]) == Module then
			List = List[1].data
		else
			List = List[1]
		end
	end
	for _, Value in List do
		if typeof(Value) == "number" then
			table.insert(Meta.data, Value)
		else
			error("arg to FloatVector.new() not a number")
		end
	end
	return Meta
end

function Module:getSize(): number
	return #self.data
end

function Module:checkCompatible(p1): boolean
	-- upvalues: Module (copy)
	if typeof(self) ~= typeof(Module) or typeof(p1) ~= typeof(Module) then
		error("vector operation on non-vector type")
		
		return false
	elseif #self.data == #p1.data then
		return true
	else
		error("operating on vectors of different dimension")
		
		return false
	end
end

function Module.__index(p1, p2)
	-- upvalues: Module (copy)
	return if typeof(p2) == "number" then p1.data[p2] else Module[p2]
end

function Module:__newindex(p1, p2)
	if typeof(p1) == "number" then
		self.data[p1] = p2
	else
		rawset(self, p1, p2)
	end
end

function Module:__add(p1)
	-- upvalues: Module (copy)
	Module.checkCompatible(self, p1)
	local NewEntries = {}
	
	for i = 1, #self.data do
		table.insert(NewEntries, self.data[i] + p1.data[i])
	end
	return Module.new(NewEntries)
end

function Module:__sub(p2)
	-- upvalues: Module (copy)
	Module.checkCompatible(self, p2)
	local EntryDeltas = {}
	
	for i = 1, #self.data do
		table.insert(EntryDeltas, self.data[i] - p2.data[i])
	end
	return Module.new(EntryDeltas)
end

function Module:__mul(p3)
	-- upvalues: Module (copy)
	if typeof(self) == typeof(Module) and typeof(p3) == "number" then
		local List = {}
		
		for _, Entry in self.data do
			table.insert(List, Entry * p3)
		end
		return Module.new(List)
	else
		Module.checkCompatible(self, p3)
		local ScaledEntries = {}
		
		for i = 1, #self.data do
			table.insert(ScaledEntries, self.data[i] * p3.data[i])
		end
		return Module.new(ScaledEntries)
	end
end

function Module:__div(p4)
	-- upvalues: Module (copy)
	if typeof(self) == typeof(Module) and typeof(p4) == "number" then
		local List = {}
		
		for _, Entry in self.data do
			table.insert(List, Entry / p4)
		end
		return Module.new(List)
	else
		Module.checkCompatible(self, p4)
		local EntryRatios = {}
		
		for i = 1, #self.data do
			table.insert(EntryRatios, self.data[i] / p4.data[i])
		end
		return Module.new(EntryRatios)
	end
end

function Module:dot(p5): number
	-- upvalues: Module (copy)
	Module.checkCompatible(self, p5)
	local NewEntry = 0
	
	for i = 1, #self.data do
		NewEntry += self.data[i] * p5.data[i]
	end
	return NewEntry
end

function Module:cross(p6)
	-- upvalues: Module (copy)
	Module.checkCompatible(self, p6)
	
	if #self.data == 3 and #p6.data == 3 then
		return Module.new(self.data[2] * p6.data[3] - self.data[3] * p6.data[2], self.data[3] * p6.data[1] - self.data[1] * p6.data[3], self.data[1] * p6.data[2] - self.data[2] * p6.data[1])
	else
		error("cross product is only defined for two 3 dimensional vectors")
		
		return nil
	end
end

function Module.magnitude(p6): number
	local Value = 0
	
	for _, Entry in p6.data do
		Value += Entry ^ 2
	end
	return (math.sqrt(Value))
end

function Module:fuzzyEq(p7, p8): boolean
	-- upvalues: Module (copy)
	if not Module.checkCompatible(self, p7) then
		return false
	end
	local p9 = p8 or 0.00001
	
	for i = 1, #self.data do
		if p9 < math.abs(self.data[i] - p7.data[i]) then
			return false
		end
	end
	return true
end

return Module