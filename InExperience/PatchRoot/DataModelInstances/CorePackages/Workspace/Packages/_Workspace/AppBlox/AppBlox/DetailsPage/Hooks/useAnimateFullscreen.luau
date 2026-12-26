-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("AppBlox").Parent
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)

return function(p1, p2, p3)
	-- upvalues: ReactModule (copy), ReactOtterModule (copy)
	local Enabled = p2 ~= nil
	local A: number = if p1 and Enabled then 0 else 1
	local UseStateResult, UseStateResult2 = ReactModule.useState(A)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(A, (ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_1 (copy)
		UseStateResult2_1(false)
	end, {})))
	ReactModule.useEffect(function()
		-- upvalues: A (copy), UseStateResult (copy), UseStateResult2 (copy), UseStateResult2_1 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), p3 (copy)
		if A == UseStateResult then
			return nil
		else
			UseStateResult2(A)
			UseStateResult2_1(true)
			UseAnimatedBindingResult2(ReactOtterModule.spring(A, p3))
			
			return nil
		end
	end, { A, UseStateResult, p3 })
	
	return if UseStateResult1 then Enabled else p1 and Enabled, UseAnimatedBindingResult
end