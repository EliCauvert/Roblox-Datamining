-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ReactModule = require(script:FindFirstAncestor("ReactUtils").Parent.React)

return function()
	-- upvalues: ReactModule (copy)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	ReactModule.useEffect(function()
		-- upvalues: UseBindingResult2 (copy), UseBindingResult (copy)
		local SpawnedThread = task.spawn(function()
			-- upvalues: UseBindingResult2 (upval), UseBindingResult (upval)
			while true do
				local Elapsed = task.wait()
				UseBindingResult2(UseBindingResult:getValue() + Elapsed)
			end
		end)
		
		return function()
			-- upvalues: SpawnedThread (copy)
			task.cancel(SpawnedThread)
		end
	end, {})
	
	return UseBindingResult
end