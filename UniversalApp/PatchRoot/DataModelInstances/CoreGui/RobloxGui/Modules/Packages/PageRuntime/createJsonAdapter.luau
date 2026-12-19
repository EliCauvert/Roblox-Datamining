local _ = script:FindFirstAncestor("PageRuntime").Parent

return function()
	return table.freeze({
		encoding = "json",
		decode = function(p1, _)
			return p1
		end,
		apply = function(p1, _)
			return p1
		end,
		snapshot = function(p1)
			return p1
		end,
		recover = function(p1)
			return p1
		end
	})
end