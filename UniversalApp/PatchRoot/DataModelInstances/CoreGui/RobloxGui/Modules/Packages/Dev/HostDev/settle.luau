return function(p1)
	local Success, Result = pcall(p1)
	
	for _ = 1, 600 do
		if Success then return end
		task.wait()
		Success, Result = pcall(p1)
	end
	if not Success then
		error(Result, 0)
	end
end