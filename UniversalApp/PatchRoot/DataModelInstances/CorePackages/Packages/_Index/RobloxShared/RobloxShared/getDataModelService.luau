return function(ServiceName)
	local Success, Result = pcall(function()
		-- upvalues: ServiceName (copy)
		local ServiceName1 = game:GetService(ServiceName)
		local _ = ServiceName1.Name
		
		return ServiceName1
	end)
	
	return Success and Result or nil
end