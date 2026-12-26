-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ReactModule = require(script:FindFirstAncestor("ExpChat").Parent.React)
local ParentModule = require(script.Parent)
local ClientSettingsUtilityModule = require(script.Parent.ClientSettingsUtility)

return function(p1)
	-- upvalues: ReactModule (copy), ParentModule (copy), ClientSettingsUtilityModule (copy)
	local UseContextResult = ReactModule.useContext(ParentModule)
	local UseStateResult, UseStateResult2 = ReactModule.useState({
		BackgroundColor3 = ClientSettingsUtilityModule.getBackgroundColor(p1, UseContextResult),
		BackgroundTransparency = ClientSettingsUtilityModule.getBackgroundTransparency(p1, UseContextResult)
	})
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy), ClientSettingsUtilityModule (upval), p1 (copy), UseContextResult (copy)
		UseStateResult2({
			BackgroundColor3 = ClientSettingsUtilityModule.getBackgroundColor(p1, UseContextResult),
			BackgroundTransparency = ClientSettingsUtilityModule.getBackgroundTransparency(p1, UseContextResult)
		})
	end, { p1, UseContextResult })
	
	return UseStateResult
end