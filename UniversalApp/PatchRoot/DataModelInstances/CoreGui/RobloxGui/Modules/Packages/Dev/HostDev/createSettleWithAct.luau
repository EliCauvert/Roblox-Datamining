return function(Callback)
	return function(p1)
		-- upvalues: Callback (copy)
		local Success, Result = pcall(p1)
		
		for _ = 1, 600 do
			if Success then return end
			Callback(function()
				task.wait()
			end)
			Success, Result = pcall(p1)
		end
		if not Success then
			error(Result, 0)
		end
	end
end