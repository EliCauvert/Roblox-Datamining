local Games = script:FindFirstAncestor("Games")
local _ = Games.Parent
local IconExtensionsModule = require(Games.iconExtensions)

return {
	create = function(_)
		-- upvalues: IconExtensionsModule (copy)
		return {
			useAlternate = IconExtensionsModule.useAlternate,
			keepItem = IconExtensionsModule.keepItem
		}
	end
}