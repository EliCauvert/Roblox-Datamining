local _ = script:FindFirstAncestor("AppSdui").Parent

return function(p1, p2)
	local DisablePremiumEntrypoint = p1.experiments.policy("DisablePremiumEntrypoint", p2)
	
	if DisablePremiumEntrypoint == nil or DisablePremiumEntrypoint == false then
		DisablePremiumEntrypoint = p1.experiments.policy("DisablePremiumEntryPoint", p2)
	end
	return DisablePremiumEntrypoint ~= nil and DisablePremiumEntrypoint
end