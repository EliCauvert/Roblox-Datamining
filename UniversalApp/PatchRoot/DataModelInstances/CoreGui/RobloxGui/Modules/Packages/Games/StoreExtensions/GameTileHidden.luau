local _ = script:FindFirstAncestor("Games").Parent

return {
	api = function(p1, _)
		return {
			setGameHidden = function(p2, p3)
				-- upvalues: p1 (copy)
				p1.hiddenGamesMap.set(p2, p3)
			end
		}
	end
}