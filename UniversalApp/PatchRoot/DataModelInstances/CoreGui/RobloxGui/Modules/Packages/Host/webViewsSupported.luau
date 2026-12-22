local _ = script:FindFirstAncestor("Host").Parent
local RuntimeHostModule = require(script.Parent.RuntimeHost)

return function(p1): boolean
	-- upvalues: RuntimeHostModule (copy)
	if game:GetService("RunService"):IsStudio() then
		return not RuntimeHostModule.getRuntimeHost().flags.FFlagDisableWebViewSupportInStudio
	else
		local RuntimeHost = RuntimeHostModule.getRuntimeHost()
		local EnableWebViewSupport = RuntimeHost.experiments.policy("EnableWebViewSupport", p1)
		
		return if EnableWebViewSupport == nil then RuntimeHost.getDisplayStore().getDevice(false) ~= "VR" else EnableWebViewSupport == true
	end
end