-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local _ = AppChat.Parent
local ParseIsoDateUnixMillisModule = require(AppChat.Utils.parseIsoDateUnixMillis)

return function(p1)
	-- upvalues: ParseIsoDateUnixMillisModule (copy)
	if typeof(p1) == "DateTime" then
		return p1.UnixTimestampMillis
	elseif type(p1) == "string" then
		return ParseIsoDateUnixMillisModule(p1)
	else
		return if type(p1) == "table" and p1.GetUnixTimestamp ~= nil then math.round(p1:GetUnixTimestamp() * 1000) else nil
	end
end