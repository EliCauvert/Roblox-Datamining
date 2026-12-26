-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local SharedFlagsModule = require(Parent.SharedFlags)
local SignalsReactModule = require(Parent.SignalsReact)
local FFlagEnableArgus = SharedFlagsModule.FFlagEnableArgus
local GetMomentsCapabilitiesModule = require(Parent.MomentsCommon.GetMomentsCapabilities)

return function()
	-- upvalues: SignalsReactModule (copy), GetMomentsCapabilitiesModule (copy), FFlagEnableArgus (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(GetMomentsCapabilitiesModule(false).getHasMomentsAccess)
	
	return FFlagEnableArgus and UseSignalStateResult
end