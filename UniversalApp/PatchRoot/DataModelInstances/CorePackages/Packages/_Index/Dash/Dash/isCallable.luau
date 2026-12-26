-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(Callback): boolean
	return type(Callback) == "function" or (if type(Callback) == "table" and getmetatable(Callback) then getmetatable(Callback).__call ~= nil else false)
end