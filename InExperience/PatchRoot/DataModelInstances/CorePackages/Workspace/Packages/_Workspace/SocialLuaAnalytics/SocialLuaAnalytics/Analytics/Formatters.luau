-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return {
	formatRecommendationContextType = require(script.formatRecommendationContextType),
	formatPresence = require(script.formatPresence),
	createDiagMetricString = require(script.createDiagMetricString),
	repeatValue = function(p1, p2): string
		return table.concat(table.create(p2, (tostring(p1))), ",")
	end
}