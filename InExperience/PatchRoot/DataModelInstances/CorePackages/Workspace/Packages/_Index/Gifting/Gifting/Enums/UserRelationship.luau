-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Module = {
	Unknown = "Unknown",
	Friend = "Friend",
	NonFriend = "NonFriend"
}
local T = {}

for _, Value in pairs(Module) do
	T[Value] = true
end
function Module.fromValue(p1)
	-- upvalues: T (copy)
	return if p1 == nil or not T[p1] then nil else p1
end

return Module