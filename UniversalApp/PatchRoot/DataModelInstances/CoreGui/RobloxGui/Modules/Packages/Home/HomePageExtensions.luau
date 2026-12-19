local Home = script:FindFirstAncestor("Home")
local BuildHomeContextualFeaturesModule = require(Home.buildHomeContextualFeatures)
local GetRuntimeHostFunction = require(Home.Parent.Host.RuntimeHost).getRuntimeHost
local ReadDeviceAppThemeModule = require(Home.readDeviceAppTheme)
local config = {
	refresh = true,
	retry = true,
	store = true,
	external = true,
	pull = true,
	["tab-retap"] = true
}

return {
	requestFields = function(_, p1)
		-- upvalues: GetRuntimeHostFunction (copy), BuildHomeContextualFeaturesModule (copy), ReadDeviceAppThemeModule (copy), config (copy)
		local RuntimeHost = GetRuntimeHostFunction()
		local Cause = if p1 then p1.cause else "mount"
		local Success, Result = pcall(RuntimeHost.device.systemInfo)
		
		return {
			contextual_features = BuildHomeContextualFeaturesModule(if Success and typeof(Result) == "table" then Result else {}, ReadDeviceAppThemeModule(RuntimeHost), config[Cause] == true, if p1 then p1.input else nil)
		}
	end
}