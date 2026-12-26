-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local ReactUtils = script:FindFirstAncestor("ReactUtils")
local ReactModule = require(ReactUtils.Parent.React)
local LuauAnalyzeErrorModule = require(ReactUtils.LUAU_ANALYZE_ERROR)

return function(p1)
	-- upvalues: ReactModule (copy), LuauAnalyzeErrorModule (copy)
	local UseRefResult = ReactModule.useRef(p1 or {})
	assert(UseRefResult.current ~= nil, LuauAnalyzeErrorModule)
	local UseStateResult, UseStateResult2 = ReactModule.useState(#UseRefResult.current)
	
	return {
		push = ReactModule.useCallback(function(p2)
			-- upvalues: UseRefResult (copy), UseStateResult2 (copy)
			table.insert(UseRefResult.current, p2)
			UseStateResult2(#UseRefResult.current)
		end, {}),
		pop = ReactModule.useCallback(function()
			-- upvalues: UseRefResult (copy), UseStateResult2 (copy)
			local Removed = table.remove(UseRefResult.current)
			UseStateResult2(#UseRefResult.current)
			
			return Removed
		end, {}),
		getTop = ReactModule.useCallback(function()
			-- upvalues: UseRefResult (copy)
			return UseRefResult.current[#UseRefResult.current]
		end, {}),
		clear = ReactModule.useCallback(function()
			-- upvalues: UseRefResult (copy), UseStateResult2 (copy)
			table.clear(UseRefResult.current)
			UseStateResult2(0)
		end, {}),
		size = UseStateResult
	}
end