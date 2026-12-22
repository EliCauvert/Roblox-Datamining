local RunAppSduiInstallerOnceFunction = require(script.Parent.AppSduiInstaller).runAppSduiInstallerOnce
local Frozen = table.freeze({
	getDependencies = function(_)
		return nil
	end,
	getImageData = function(_)
		return nil
	end
})
local SduiBuilderEnvironment = require(script:FindFirstAncestor("SduiBuilder").Parent.Host.hostScoped)("SduiBuilder.environment", function(_)
	local config = {
		installed = nil,
		dispose = function() end
	}
	
	function config.dispose()
		-- upvalues: config (copy)
		config.installed = nil
	end
	
	return config
end)

return {
	setSduiAppFunctions = function(Installed)
		-- upvalues: SduiBuilderEnvironment (copy)
		SduiBuilderEnvironment.get().installed = Installed
	end,
	getSduiAppFunctions = function()
		-- upvalues: RunAppSduiInstallerOnceFunction (copy), SduiBuilderEnvironment (copy), Frozen (copy)
		RunAppSduiInstallerOnceFunction()
		
		return SduiBuilderEnvironment.get().installed or Frozen
	end
}