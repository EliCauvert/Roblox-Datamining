-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local ReactModule = require(script:FindFirstAncestor("AppChat").Parent.React)

local function isSelectionWithin(Ancestor, p1, Object) --[[ Line: 15 | Recovered 1 call inlined by the compiler ]]
	return p1 or Object ~= nil and Object:IsDescendantOf(Ancestor)
end

return {
	useDescendantSelected = function()
		-- upvalues: ReactModule (copy), isSelectionWithin (copy)
		local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
		local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
		local UseResult = ReactModule.useCallback(function(p1)
			-- upvalues: UseStateResult2 (copy)
			UseStateResult2(p1)
		end, {})
		ReactModule.useEffect(function()
			-- upvalues: UseStateResult2_1 (copy), UseStateResult (copy), isSelectionWithin (upval)
			UseStateResult2_1(false)
			
			if not UseStateResult then return end
			local SelectionChangedConnection = UseStateResult.SelectionChanged:Connect(function(p1, _, p2)
				-- upvalues: UseStateResult2_1 (upval), UseStateResult (upval), isSelectionWithin (upval)
				UseStateResult2_1(isSelectionWithin(UseStateResult, p1, p2))
			end)
			
			return function()
				-- upvalues: SelectionChangedConnection (copy)
				SelectionChangedConnection:Disconnect()
			end
		end, { UseStateResult })
		
		return UseStateResult1, UseResult
	end
}