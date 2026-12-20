local SendButtonClickFunction = require(script.Parent.Generated.NavigationTelemetry).sendButtonClick

return table.freeze({
	logButtonClick = function(p1, Btn, Cstm)
		-- upvalues: SendButtonClickFunction (copy)
		local config = { btn = Btn }
		
		if Cstm ~= nil then
			config.cstm = Cstm
		end
		SendButtonClickFunction(p1, config)
	end
})