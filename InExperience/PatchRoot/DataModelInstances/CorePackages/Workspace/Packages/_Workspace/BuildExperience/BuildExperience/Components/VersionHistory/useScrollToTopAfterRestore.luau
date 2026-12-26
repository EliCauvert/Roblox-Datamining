-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)

return function()
	-- upvalues: ReactModule (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy)
		local Current = UseRefResult.current
		
		if Current ~= nil then
			task.defer(function()
				-- upvalues: UseRefResult (upval), Current (copy)
				if UseRefResult.current == Current then
					Current.CanvasPosition = Vector2.new(0, 0)
				end
			end)
		end
	end, {})
	
	return ReactModule.useMemo(function()
		-- upvalues: UseRefResult (copy), UseResult (copy)
		return {
			scrollingFrameRef = UseRefResult,
			scrollToTopAfterRestore = UseResult
		}
	end, { UseRefResult, UseResult })
end