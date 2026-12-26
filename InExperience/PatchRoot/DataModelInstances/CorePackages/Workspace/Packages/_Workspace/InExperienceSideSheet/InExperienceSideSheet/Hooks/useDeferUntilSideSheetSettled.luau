-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local ReactModule = require(InExperienceSideSheet.Parent.React)
local GetSideSheetAnimationDurationModule = require(InExperienceSideSheet.Utils.getSideSheetAnimationDuration)

return function(p1, Current)
	-- upvalues: ReactModule (copy), GetSideSheetAnimationDurationModule (copy)
	local UseRefResult = ReactModule.useRef(nil)
	
	if p1 then
		if UseRefResult.current == nil then
			UseRefResult.current = Current
		end
	else
		UseRefResult.current = nil
	end
	local IsCurrent = UseRefResult.current == true
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseStateResult2 (copy), UseStateResult (copy), IsCurrent (copy), GetSideSheetAnimationDurationModule (upval)
		if not p1 then
			UseStateResult2(false)
			
			return nil
		elseif UseStateResult or not IsCurrent then
			return nil
		else
			local Flag = false
			task.delay(GetSideSheetAnimationDurationModule(), function()
				-- upvalues: Flag (ref), UseStateResult2 (upval)
				if not Flag then
					UseStateResult2(true)
				end
			end)
			
			return function()
				-- upvalues: Flag (ref)
				Flag = true
			end
		end
	end, { p1, IsCurrent, UseStateResult })
	
	return not p1 or (UseStateResult or not IsCurrent)
end