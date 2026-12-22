local SendBackToTopClickFunction = require(script.Parent.Parent.Generated.BackToTopTelemetry).sendBackToTopClick

return table.freeze({
	backToTopClickEvent = function(p1)
		-- upvalues: SendBackToTopClickFunction (copy)
		SendBackToTopClickFunction(p1)
	end
})