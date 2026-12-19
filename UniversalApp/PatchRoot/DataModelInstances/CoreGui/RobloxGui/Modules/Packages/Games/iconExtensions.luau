return {
	useAlternate = require(script.Parent.useGameIconsFromEdge),
	keepItem = function(p1): boolean
		return p1.state ~= "Pending"
	end
}