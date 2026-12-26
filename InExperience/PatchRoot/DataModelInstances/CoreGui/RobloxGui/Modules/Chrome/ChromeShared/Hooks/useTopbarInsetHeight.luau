-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local GuiService = game:GetService("GuiService")
local ReactModule = require(game:GetService("CorePackages").Packages.React)

return function()
	-- upvalues: ReactModule (copy), GuiService (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(GuiService.TopbarInset.Height)
	ReactModule.useEffect(function()
		-- upvalues: GuiService (upval), UseStateResult2 (copy)
		local Connection = GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(function()
			-- upvalues: UseStateResult2 (upval), GuiService (upval)
			UseStateResult2(GuiService.TopbarInset.Height)
		end)
		
		return function()
			-- upvalues: Connection (copy)
			Connection:Disconnect()
		end
	end, {})
	
	return UseStateResult
end