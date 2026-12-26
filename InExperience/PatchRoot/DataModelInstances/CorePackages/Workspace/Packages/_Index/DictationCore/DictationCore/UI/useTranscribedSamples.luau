-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local ReactModule = require(script:FindFirstAncestor("DictationCore").Parent.React)

return function()
	-- upvalues: ReactModule (copy)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding({})
	local UseRefResult = ReactModule.useRef(nil)
	
	return {
		binding = UseBindingResult,
		begin = function(p1)
			-- upvalues: UseRefResult (copy)
			UseRefResult.current = UseRefResult.current or p1
		end,
		commit = function(EndIdx)
			-- upvalues: UseRefResult (copy), UseBindingResult (copy), UseBindingResult2 (copy)
			local Current = UseRefResult.current
			UseRefResult.current = nil
			
			if not (Current == nil or EndIdx < Current) then
				local Copy = table.clone(UseBindingResult:getValue())
				table.insert(Copy, { startIdx = Current, endIdx = EndIdx })
				UseBindingResult2(Copy)
			end
		end,
		reset = function()
			-- upvalues: UseRefResult (copy), UseBindingResult2 (copy)
			UseRefResult.current = nil
			UseBindingResult2({})
		end
	}
end