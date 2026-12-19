local _ = script:FindFirstAncestor("Host").Parent
local RuntimeHostModule = require(script.Parent.RuntimeHost)

return function(p1)
	-- upvalues: RuntimeHostModule (copy)
	return if RuntimeHostModule.getRuntimeHost().experiments.policy("CoreContentAppMode", p1) == "Kids" then "Kids" else nil
end