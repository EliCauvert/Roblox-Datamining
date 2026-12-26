-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = script:FindFirstAncestor("AppChat").Parent

return function(p1)
	if typeof(p1) == "DateTime" then
		return p1.UnixTimestamp
	elseif type(p1) == "table" and p1.GetUnixTimestamp ~= nil then
		return p1:GetUnixTimestamp()
	else
		return nil
	end
end