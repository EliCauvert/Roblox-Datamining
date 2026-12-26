-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local CorePackages = game:GetService("CorePackages")
local RoduxModule = require(CorePackages.Packages.Rodux)
local CryoModule = require(CorePackages.Packages.Cryo)
local Parent = script.Parent.Parent

return (RoduxModule.createReducer({ addedAssets = nil, removedAssets = nil }, {
	[require(Parent.Actions.AddAnalyticsInfo).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, p2.info)
	end,
	[require(Parent.Actions.CloseOpenPrompt).name] = function(_, _)
		return {}
	end
}))