local SduiBuilderAppSduiInstaller = require(script:FindFirstAncestor("SduiBuilder").Parent.Host.hostScoped)("SduiBuilder.appSduiInstaller", function(_)
	local config = {
		installer = nil,
		isStarted = false,
		dispose = function() end
	}
	
	function config.dispose()
		-- upvalues: config (copy)
		config.installer = nil
		config.isStarted = false
	end
	
	return config
end)

return {
	registerAppSdui = function(Installer)
		-- upvalues: SduiBuilderAppSduiInstaller (copy)
		local GetResult = SduiBuilderAppSduiInstaller.get()
		GetResult.installer = Installer
		GetResult.isStarted = false
	end,
	runAppSduiInstallerOnce = function()
		-- upvalues: SduiBuilderAppSduiInstaller (copy)
		local GetResult = SduiBuilderAppSduiInstaller.get()
		local InstallerFunction: () -> () = GetResult.installer
		
		if InstallerFunction ~= nil and not GetResult.isStarted then
			GetResult.isStarted = true
			InstallerFunction()
		end
	end,
	readAfterInstall = function(Callback)
		-- upvalues: SduiBuilderAppSduiInstaller (copy)
		return function()
			-- upvalues: SduiBuilderAppSduiInstaller (upval), Callback (copy)
			local GetResult = SduiBuilderAppSduiInstaller.get()
			local InstallerFunction: () -> () = GetResult.installer
			
			if InstallerFunction ~= nil and not GetResult.isStarted then
				GetResult.isStarted = true
				InstallerFunction()
			end
			return Callback()
		end
	end
}