local _ = require(script:FindFirstAncestor("AuthCommon").Common.Types)

return {
	new = function()
		return {}
	end,
	fromJSON = function(p1)
		return {
			name = p1.name,
			code = p1.code,
			prefix = p1.prefix,
			localizedName = p1.localizedName,
			isDefault = p1.isDefault
		}
	end
}