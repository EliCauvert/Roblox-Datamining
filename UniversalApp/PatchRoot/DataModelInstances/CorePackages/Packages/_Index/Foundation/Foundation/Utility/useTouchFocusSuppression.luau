local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local UserInputService = require(Foundation.Utility.Wrappers.Services).UserInputService

return function(Current)
	-- upvalues: ReactModule (copy), UserInputService (copy)
	local UseRefResult = ReactModule.useRef(Current)
	UseRefResult.current = Current
	local UseRefResult1 = ReactModule.useRef(false)
	local UseRefResult2 = ReactModule.useRef(0)
	ReactModule.useEffect(function()
		-- upvalues: Current (copy), UserInputService (upval), UseRefResult1 (copy)
		if not Current then
			return nil
		end
		local Success, Result = pcall(function()
			-- upvalues: UserInputService (upval)
			return UserInputService.TouchStarted
		end)
		
		if Success and Result then
			local Connection = Result:Connect(function()
				-- upvalues: UseRefResult1 (upval)
				UseRefResult1.current = false
			end)
			
			return function()
				-- upvalues: Connection (copy)
				Connection:Disconnect()
			end
		else
			return nil
		end
	end, { Current })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), UseRefResult1 (copy), UseRefResult2 (copy)
		if UseRefResult.current then
			UseRefResult1.current = true
			UseRefResult2.current += 1
			local Current = UseRefResult2.current
			task.delay(0.3, function()
				-- upvalues: UseRefResult2 (upval), Current (copy), UseRefResult1 (upval)
				if UseRefResult2.current == Current then
					UseRefResult1.current = false
				end
			end)
			
			return
		end
	end, {})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult1 (copy)
		UseRefResult1.current = false
	end, {})
	local UseResult2 = ReactModule.useCallback(function(): boolean
		-- upvalues: UseRefResult1 (copy)
		if UseRefResult1.current then
			UseRefResult1.current = false
			
			return true
		else
			return false
		end
	end, {})
	
	return ReactModule.useMemo(function()
		-- upvalues: UseResult (copy), UseResult1 (copy), UseResult2 (copy)
		return {
			suppress = UseResult,
			clear = UseResult1,
			consumeSuppression = UseResult2
		}
	end, { UseResult, UseResult1, UseResult2 })
end