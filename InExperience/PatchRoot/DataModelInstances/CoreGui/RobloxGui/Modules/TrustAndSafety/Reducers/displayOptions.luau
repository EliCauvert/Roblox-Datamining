-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local CorePackages = game:GetService("CorePackages")
local RoduxModule = require(CorePackages.Packages.Rodux)
local CryoModule = require(CorePackages.Packages.Cryo)

return RoduxModule.createReducer({ inputType = nil, screenSize = Vector2.new(0, 0) }, {
	[require(script.Parent.Parent.Actions.SetScreenSize).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { screenSize = p2.screenSize })
	end
})