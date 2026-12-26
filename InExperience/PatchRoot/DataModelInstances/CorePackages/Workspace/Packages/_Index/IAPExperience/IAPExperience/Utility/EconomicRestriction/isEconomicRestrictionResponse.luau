-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(p1): boolean
	return p1 ~= nil and (type(p1) == "table" and (if p1.failureReason == nil then p1.FailureReason ~= nil and p1.ExpirationTimeInMinutes ~= nil else p1.expirationTimeInMinutes ~= nil or p1.FailureReason ~= nil and p1.ExpirationTimeInMinutes ~= nil))
end