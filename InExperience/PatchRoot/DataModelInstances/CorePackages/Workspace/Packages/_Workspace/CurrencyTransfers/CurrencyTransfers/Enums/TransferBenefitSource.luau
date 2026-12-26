-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Module = { Free = "Free", RobloxSubscription = "RobloxSubscription" }
local Map = { [1] = Module.RobloxSubscription, [2] = Module.Free }
local Data = {
	robloxsubscription = Module.RobloxSubscription,
	free = Module.Free
}

function Module.fromValue(Text: string)
	-- upvalues: Map (copy), Data (copy)
	return if type(Text) == "number" then Map[Text] elseif type(Text) == "string" then Data[string.lower(Text)] else nil
end

return Module