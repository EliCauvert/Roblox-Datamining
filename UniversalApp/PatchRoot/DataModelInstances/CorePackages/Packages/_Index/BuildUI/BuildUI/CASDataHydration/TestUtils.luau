return {
	waitUntil = function(p1, p2)
		local NewClockTime = os.clock() + (p2 or 5)
		while not p1() do
			if NewClockTime <= os.clock() then
				error(`waitUntil timed out after {p2 or 5}s`, 2)
			end
			task.wait()
		end
	end,
	DeferredLuaHelpers = {
		waitForEvents = function()
			task.wait()
			task.wait()
		end
	}
}