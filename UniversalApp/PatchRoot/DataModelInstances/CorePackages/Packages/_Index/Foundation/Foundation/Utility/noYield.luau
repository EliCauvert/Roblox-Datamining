-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(Callback)
	local Thread = coroutine.create(Callback)
	
	return (function(Thread, p1, ...)
		if not p1 then
			return nil
		elseif coroutine.status(Thread) == "dead" then
			return ...
		else
			return nil
		end
	end)(Thread, coroutine.resume(Thread))
end