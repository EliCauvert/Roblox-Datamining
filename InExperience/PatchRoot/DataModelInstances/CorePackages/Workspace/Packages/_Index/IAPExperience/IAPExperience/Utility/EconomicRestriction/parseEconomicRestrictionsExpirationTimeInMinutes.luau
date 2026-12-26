-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1)
	return if p1 then p1.ExpirationTimeInMinutes or (p1.expirationTimeInMinutes or p1.timeoutMinutes) else nil
end