-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local PromiseModule = require(script:FindFirstAncestor("InExperienceShop").Parent.Promise)

return {
	getPassOwnership = function(_, _)
		-- upvalues: PromiseModule (copy)
		return PromiseModule.resolve(false)
	end
}