-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return {
	getMode = function(p1, p2)
		return if p1 == nil then p2 else p1.mode
	end,
	shouldShowInlineAvatars = function(p1): boolean
		return p1 ~= nil and (p1.mode == "inline" and p1.showAvatars == true)
	end
}