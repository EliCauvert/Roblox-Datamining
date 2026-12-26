-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1, p2, Url)
	assert(type(p2) == "number", "Expected beatInterval to be a number")
	p1:setRBXEventStream(string.format("%s%d", "heartbeat", p2), "pageHeartbeat", { url = Url })
end