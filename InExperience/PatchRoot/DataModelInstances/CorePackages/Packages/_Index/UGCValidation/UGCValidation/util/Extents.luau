-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	local Meta = setmetatable({}, Module)
	Meta.min = Vector3.new(1e999, 1e999, 1e999)
	Meta.max = Vector3.new(-1e999, -1e999, -1e999)
	
	return Meta
end

function Module:fromMinMax(Vector1)
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	local Data = { X = self.X, Y = self.Y, Z = self.Z }
	local Data1 = { X = Vector1.X, Y = Vector1.Y, Z = Vector1.Z }
	
	for _, Value in { "X", "Y", "Z" } do
		if Data1[Value] ~= -math.huge and Data[Value] ~= math.huge and Data1[Value] < Data[Value] then
			local Entry = Data[Value]
			Data[Value] = Data1[Value]
			Data1[Value] = Entry
		end
	end
	NewModule.min = Vector3.new(Data.X, Data.Y, Data.Z)
	NewModule.max = Vector3.new(Data1.X, Data1.Y, Data1.Z)
	
	return NewModule
end

function Module:unionExtents(p1)
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	NewModule.min = self.min:Min(p1.min)
	NewModule.max = self.max:Max(p1.max)
	
	return NewModule
end

function Module:intersectExtents(p1)
	-- upvalues: Module (copy)
	local Config = { X = math.huge, Y = math.huge, Z = math.huge }
	local Config1 = { X = -math.huge, Y = -math.huge, Z = -math.huge }
	
	for _, Value in { "X", "Y", "Z" } do
		if not (self.max[Value] < self.min[Value] or p1.max[Value] < p1.min[Value]) then
			local Largest = math.max(self.min[Value], p1.min[Value])
			local Smallest = math.min(self.max[Value], p1.max[Value])
			
			if Largest <= Smallest then
				Config[Value] = Largest
				Config1[Value] = Smallest
			end
		end
	end
	local NewModule = Module.new()
	NewModule.min = Vector3.new(Config.X, Config.Y, Config.Z)
	NewModule.max = Vector3.new(Config1.X, Config1.Y, Config1.Z)
	
	return NewModule
end

function Module:expandToInclude(p2)
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	NewModule.min = self.min:Min(p2)
	NewModule.max = self.max:Max(p2)
	
	return NewModule
end

function Module:isValid(): boolean
	for _, Value in { "X", "Y", "Z" } do
		if self.max[Value] < self.min[Value] then
			return false
		end
	end
	return true
end

function Module.size(p2)
	return if p2:isValid() then p2.max - p2.min else nil
end

function Module.center(p2)
	return if p2:isValid() then (p2.max + p2.min) / 2 else nil
end

return Module