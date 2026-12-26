-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Module = {
	Initiated = "Initiated",
	Pending = "Pending",
	Cancelled = "Cancelled",
	Failed = "Failed",
	Completed = "Completed"
}
local Map = {
	[0] = Module.Initiated,
	[1] = Module.Pending,
	[2] = Module.Cancelled,
	[3] = Module.Failed,
	[4] = Module.Completed
}

function Module.fromValue(p1)
	-- upvalues: Map (copy), Module (copy)
	if p1 == nil then
		return nil
	end
	if type(p1) == "number" then
		return Map[p1]
	end
	if type(p1) == "string" then
		for _, Value in pairs(Module) do
			if Value == p1 then
				return p1
			end
		end
	end
	return nil
end

return Module