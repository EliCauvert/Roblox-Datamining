-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CorePackages = game:GetService("CorePackages")
local _ = require(CorePackages.Packages.Cryo)

return require(CorePackages.Packages.Rodux).createReducer({ name = "", description = "" }, {
	[require(script.Parent.Parent.Actions.SetPlaceInfo).name] = function(_, p1)
		return { name = p1.name, description = p1.description }
	end
})