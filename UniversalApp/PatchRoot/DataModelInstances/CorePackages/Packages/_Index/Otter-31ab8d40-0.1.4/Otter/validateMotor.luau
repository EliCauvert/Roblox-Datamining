-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return function(p1)
	assert(typeof(p1) == "table")
	assert(typeof(p1.start) == "function")
	assert(typeof(p1.stop) == "function")
	assert(typeof(p1.step) == "function")
	assert(typeof(p1.setGoal) == "function")
	assert(typeof(p1.onStep) == "function")
	assert(typeof(p1.onComplete) == "function")
	assert(typeof(p1.destroy) == "function")
end