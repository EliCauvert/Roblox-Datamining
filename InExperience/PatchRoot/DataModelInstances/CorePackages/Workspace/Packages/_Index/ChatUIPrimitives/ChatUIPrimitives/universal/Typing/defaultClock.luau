local _ = require(script.Parent.TypingTypes)

return {
	now = os.clock,
	delay = function(Delay, p1)
		local DelayedThread = task.delay(Delay, p1)
		
		return function()
			-- upvalues: DelayedThread (copy)
			if coroutine.status(DelayedThread) == "suspended" then
				task.cancel(DelayedThread)
			end
		end
	end
}