local GetTypeFunction = require(script.Parent.Parent.JestGetType).getType
local ReplaceableModule = {}
ReplaceableModule.__index = ReplaceableModule

function ReplaceableModule.new(Object)
	-- upvalues: GetTypeFunction (copy), ReplaceableModule (copy)
	local config = { object = Object, type = GetTypeFunction(Object) }
	
	if config.type ~= "table" then
		error("Type " .. config.type .. " is not supported in Replaceable!")
	end
	setmetatable(config, ReplaceableModule)
	
	return config
end

function ReplaceableModule.isReplaceable(p1, p2): boolean
	-- upvalues: GetTypeFunction (copy)
	local Type = GetTypeFunction(p1)
	
	return Type == GetTypeFunction(p2) and Type == "table"
end

function ReplaceableModule:forEach(Callback: (any, any, any) -> ())
	for i, value in self.object do
		Callback(value, i, self.object)
	end
end

function ReplaceableModule:get(p1)
	return self.object[p1]
end

function ReplaceableModule:set(p1, p2)
	self.object[p1] = p2
end

return ReplaceableModule