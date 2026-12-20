return function(Enabled)
	if Enabled ~= true then
		task.wait()
		
		return
	end
	local CurrentThread = coroutine.running()
	
	for _ = 1, 4 do
		task.defer(CurrentThread)
		coroutine.yield()
	end
end