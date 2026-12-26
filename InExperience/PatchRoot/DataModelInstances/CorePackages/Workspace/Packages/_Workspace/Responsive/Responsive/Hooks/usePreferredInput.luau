-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Responsive = script:FindFirstAncestor("Responsive")
local ReactModule = require(Responsive.Parent.React)
local InputModeModule = require(Responsive.InputMode)

return function()
	-- upvalues: ReactModule (copy), InputModeModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(InputModeModule.preferred)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy), InputModeModule (upval)
		UseStateResult2(InputModeModule.preferred)
		local ConnectResult = InputModeModule.connect(function()
			-- upvalues: UseStateResult2 (upval), InputModeModule (upval)
			UseStateResult2(InputModeModule.preferred)
		end)
		
		return function()
			-- upvalues: ConnectResult (copy)
			ConnectResult:disconnect()
		end
	end, {})
	
	return UseStateResult or ""
end