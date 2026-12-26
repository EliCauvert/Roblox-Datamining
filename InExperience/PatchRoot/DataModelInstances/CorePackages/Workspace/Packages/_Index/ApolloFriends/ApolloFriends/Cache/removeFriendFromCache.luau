-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function(p1, p2)
	p1.cache:evict({
		id = p1.cache:identify({
			__typename = "Friend",
			id = p2.userId,
			targetUserId = p2.targetUserId
		})
	})
	p1.cache:gc()
end