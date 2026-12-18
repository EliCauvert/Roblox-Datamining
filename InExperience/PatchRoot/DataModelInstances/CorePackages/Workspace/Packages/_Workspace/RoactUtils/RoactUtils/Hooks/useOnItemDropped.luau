local RoactUtils = script:FindFirstAncestor("RoactUtils")
local ReactModule = require(RoactUtils.Parent.React)
local KeptItemStateModule = require(RoactUtils.KeptItemState)

return function(p1, Current)
	-- upvalues: ReactModule (copy), KeptItemStateModule (copy)
	local UseContextResult = ReactModule.useContext(KeptItemStateModule.Context)
	local UseRefResult = ReactModule.useRef(Current)
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseRefResult (copy), Current (copy)
		UseRefResult.current = Current
	end, { Current })
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseRefResult (copy), UseContextResult (copy), p1 (copy), KeptItemStateModule (upval)
		local Flag = false
		
		local function runOnce()
			-- upvalues: Flag (ref), UseRefResult (upval)
			if not Flag then
				Flag = true
				UseRefResult.current()
			end
		end
		
		if UseContextResult == nil or p1 == nil or not KeptItemStateModule.setDisposer(UseContextResult, "onItemDropped/" .. p1, runOnce) then
			return runOnce
		else
			local Text = "onItemDropped/" .. p1
			
			return function()
				-- upvalues: KeptItemStateModule (upval), UseContextResult (copy), Text (copy), runOnce (copy), Flag (ref), UseRefResult (upval)
				if not KeptItemStateModule.isRecycleUnmount(UseContextResult) then
					KeptItemStateModule.clearDisposer(UseContextResult, Text, runOnce)
					
					if not Flag then
						Flag = true
						UseRefResult.current()
					end
				end
			end
		end
	end, { UseContextResult, p1 })
end