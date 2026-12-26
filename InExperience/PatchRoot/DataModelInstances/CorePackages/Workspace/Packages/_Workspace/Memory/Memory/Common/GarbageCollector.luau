-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

function trigger()
	return collectgarbage("collect")
end

return {
	collect = function()
		pcall(trigger)
		pcall(trigger)
		task.wait()
	end
}