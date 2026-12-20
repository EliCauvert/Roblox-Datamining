return function(Callback)
	return function()
		-- upvalues: Callback (copy)
		Callback(function()
			task.wait()
		end)
	end
end