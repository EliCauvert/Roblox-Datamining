-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1): string
	return if typeof(p1) == "table" and p1.errorMessage then `HTTP {tostring(p1.responseCode)}: {p1.errorMessage}` else tostring(p1)
end