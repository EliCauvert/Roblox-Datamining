-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(p1): boolean
	return p1.existing and (p1.new.lastUpdated and p1.existing.lastUpdated and math.floor((p1.existing.lastUpdated:GetUnixTimestamp())) < math.floor((p1.new.lastUpdated:GetUnixTimestamp())) or p1.new.hasUnreadMessages and not p1.existing.hasUnreadMessages) or false
end