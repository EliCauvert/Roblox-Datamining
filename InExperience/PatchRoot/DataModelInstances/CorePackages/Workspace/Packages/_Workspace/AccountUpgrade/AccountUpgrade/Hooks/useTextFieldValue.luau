-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ReactModule = require(script:FindFirstAncestor("AccountUpgrade").Parent.React)

return function(p1, Callback)
	-- upvalues: ReactModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(p1 or "")
	local UseRefResult = ReactModule.useRef(UseStateResult)
	
	return {
		value = UseStateResult,
		valueRef = UseRefResult,
		onChanged = ReactModule.useCallback(function(Current)
			-- upvalues: UseRefResult (copy), UseStateResult2 (copy), Callback (copy)
			UseRefResult.current = Current
			UseStateResult2(Current)
			Callback(Current)
		end, { Callback })
	}
end