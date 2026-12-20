local _ = script:FindFirstAncestor("Games")

return table.freeze({
	UpdateUserVote = table.freeze({
		call = function(p1)
			return require(script.UpdateUserVote).call(p1)
		end
	})
})