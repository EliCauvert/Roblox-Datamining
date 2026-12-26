-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Chrome = script:FindFirstAncestor("Chrome")
local ReactModule = require(Chrome.Parent.React)
local _ = require(Chrome.Common.Types)

return function(p1)
	-- upvalues: ReactModule (copy)
	local GetResult = if p1 == nil then nil else p1:get()
	local UseStateResult, UseStateResult2 = ReactModule.useState(GetResult)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseStateResult2 (copy), UseStateResult (copy)
		if p1 == nil then return end
		local Connection = p1:connect(function(p2)
			-- upvalues: UseStateResult2 (upval)
			UseStateResult2(p2)
		end)
		
		if UseStateResult ~= p1:get() then
			UseStateResult2(p1:get())
		end
		return function()
			-- upvalues: Connection (copy)
			Connection:disconnect()
		end
	end, { p1 })
	
	return UseStateResult
end