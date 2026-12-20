local SduiBuilderTemplateBundle = require(script:FindFirstAncestor("SduiBuilder").Parent.Host.hostScoped)("SduiBuilder.templateBundle", function(_)
	local config = { bundle = nil, dispose = function() end }
	
	function config.dispose()
		-- upvalues: config (copy)
		config.bundle = nil
	end
	
	return config
end)

return (table.freeze({
	set = function(Bundle)
		-- upvalues: SduiBuilderTemplateBundle (copy)
		SduiBuilderTemplateBundle.get().bundle = Bundle
	end,
	get = function()
		-- upvalues: SduiBuilderTemplateBundle (copy)
		return SduiBuilderTemplateBundle.get().bundle
	end
}))