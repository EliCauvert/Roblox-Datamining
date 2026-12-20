local _ = script:FindFirstAncestor("Games").Parent

return {
	create = function(_)
		return {
			keepItems = function(p1): boolean
				return p1.imageId ~= nil
			end
		}
	end
}