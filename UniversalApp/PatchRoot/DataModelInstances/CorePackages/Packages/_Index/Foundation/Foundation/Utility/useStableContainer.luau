-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ReactModule = require(script:FindFirstAncestor("Foundation").Parent.React)

return function()
	-- upvalues: ReactModule (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		return Instance.new("Folder")
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy)
		return function()
			-- upvalues: UseMemoResult (upval)
			UseMemoResult:Destroy()
		end
	end, { UseMemoResult })
	
	return UseMemoResult, (ReactModule.useCallback(function(Parent)
		-- upvalues: UseMemoResult (copy)
		UseMemoResult.Parent = Parent
	end, { UseMemoResult }))
end