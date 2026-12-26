-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(p1)
	return if p1 then p1.getScreenProps("isVisible", false) or not p1.getScreenProps("wideMode", false) else false
end