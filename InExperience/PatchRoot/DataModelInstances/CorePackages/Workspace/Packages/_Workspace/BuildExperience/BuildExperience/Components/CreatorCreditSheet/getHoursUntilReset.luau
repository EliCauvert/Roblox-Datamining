-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(p1, p2)
	local _DateTime = DateTime.fromIsoDate(p1)
	
	return if _DateTime == nil then nil else math.max(0, (math.ceil((_DateTime.UnixTimestamp - (p2 or DateTime.now().UnixTimestamp)) / 3600)))
end