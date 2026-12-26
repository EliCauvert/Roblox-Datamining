-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local GuiService = game:GetService("GuiService")
local ReactModule = require(game:GetService("CorePackages").Packages.React)

return function(Callback, p1)
	-- upvalues: ReactModule (copy), GuiService (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	ReactModule.useEffect(function()
		-- upvalues: Callback (copy), UseStateResult2 (copy)
		local CallbackResult = if Callback then Callback() else nil
		UseStateResult2(if CallbackResult then CallbackResult.PageTitleCloseButton else nil)
	end, { Callback, p1 })
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (copy), UseStateResult2_1 (copy), GuiService (upval)
		if UseStateResult then
			local function updateIsSelected() --[[ Line: 35 | Recovered 1 call inlined by the compiler ]]
				-- upvalues: UseStateResult2_1 (upval), GuiService (upval), UseStateResult (upval)
				UseStateResult2_1(GuiService.SelectedCoreObject == UseStateResult)
			end
			
			updateIsSelected()
			local Connection = GuiService:GetPropertyChangedSignal("SelectedCoreObject"):Connect(updateIsSelected)
			
			return function()
				-- upvalues: Connection (copy)
				Connection:Disconnect()
			end
		else
			UseStateResult2_1(false)
			
			return nil
		end
	end, { UseStateResult })
	
	return UseStateResult, UseStateResult1
end