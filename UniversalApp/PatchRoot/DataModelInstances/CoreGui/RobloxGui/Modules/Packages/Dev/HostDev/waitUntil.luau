return function(Callback, p1, p2, Callback1: () -> ())
	for _ = 1, p2 or 600 do
		if Callback() then return end
		if Callback1 == nil then
			task.wait()
		else
			Callback1()
		end
	end
	if not Callback() then
		error(`waitUntil timed out: {p1}`, 2)
	end
end