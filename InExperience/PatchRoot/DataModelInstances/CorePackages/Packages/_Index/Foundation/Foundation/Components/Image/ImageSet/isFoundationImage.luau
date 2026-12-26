-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1): boolean
	return p1 ~= nil and (p1 ~= "" and p1:match("^%w+://.*$") == nil)
end