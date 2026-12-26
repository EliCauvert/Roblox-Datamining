-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Home = script:FindFirstAncestor("Home")
local Parent = Home.Parent
local ReactModule = require(Parent.React)
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local BuildHomeSortDropDownOptionsModule = require(Home.HomeSortDetailPage.buildHomeSortDropDownOptions)
local HomeConstantsModule = require(Home.HomeConstants)

return function()
	-- upvalues: SduiSharedUtilitiesModule (copy), HomeConstantsModule (copy), ReactModule (copy), BuildHomeSortDropDownOptionsModule (copy)
	local UseInputDataResult = SduiSharedUtilitiesModule.useInputData(HomeConstantsModule.ConfigKey, HomeConstantsModule.ContentIdentifier)
	
	return ReactModule.useMemo(function()
		-- upvalues: BuildHomeSortDropDownOptionsModule (upval), UseInputDataResult (copy)
		return BuildHomeSortDropDownOptionsModule(UseInputDataResult)
	end, { UseInputDataResult })
end