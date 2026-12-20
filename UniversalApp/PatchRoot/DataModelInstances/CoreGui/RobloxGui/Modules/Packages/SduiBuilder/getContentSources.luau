local AfterInstall = require(script.Parent.AppSduiInstaller).readAfterInstall((require(script:FindFirstAncestor("SduiBuilder").Parent.Data.hostScopedRegistry)("SduiBuilder.contentSourceRegistry", function(p1, _)
	return p1
end)))

return {
	getContentSources = AfterInstall,
	getHydrationSource = function(p1)
		-- upvalues: AfterInstall (copy)
		local GetResult = AfterInstall().get(p1)
		
		return if GetResult == nil or GetResult.kind ~= "hydration" then nil else GetResult
	end,
	getClientSource = function(p1)
		-- upvalues: AfterInstall (copy)
		local GetResult = AfterInstall().get(p1)
		
		return if GetResult == nil or GetResult.kind ~= "client" then nil else GetResult
	end,
	forEachHydrationWriter = function(Callback: (any, any) -> ())
		-- upvalues: AfterInstall (copy)
		local AfterInstallResult = AfterInstall()
		
		for _, value in AfterInstallResult.keys() do
			local GetResult = AfterInstallResult.get(value)
			
			if GetResult ~= nil and GetResult.kind == "hydration" and GetResult.write ~= nil then
				Callback(GetResult.hydrationKey or value, GetResult.write)
			end
		end
	end
}