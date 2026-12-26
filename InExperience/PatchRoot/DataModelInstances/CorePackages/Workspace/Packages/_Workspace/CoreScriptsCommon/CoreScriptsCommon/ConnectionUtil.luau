-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	local Meta = setmetatable({}, Module)
	Meta.connections = {}
	
	return Meta
end

function Module:connect(p1, Signal, Callback)
	if self.connections[p1] then
		self.connections[p1]()
	end
	local Connection = Signal:Connect(Callback)
	
	self.connections[p1] = function()
		-- upvalues: Connection (copy)
		Connection:Disconnect()
	end
end

function Module:connectManual(p1, p2)
	if self.connections[p1] then
		self.connections[p1]()
	end
	self.connections[p1] = p2
end

function Module:disconnect(p1)
	if self.connections[p1] then
		self.connections[p1]()
		self.connections[p1] = nil
	end
end

function Module:disconnectAll()
	for _, Connection in pairs(self.connections) do
		Connection()
	end
	self.connections = {}
end

return Module