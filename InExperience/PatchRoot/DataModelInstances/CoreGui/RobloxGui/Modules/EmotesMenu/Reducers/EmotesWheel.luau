-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local CorePackages = game:GetService("CorePackages")
local CryoModule = require(CorePackages.Packages.Cryo)
local RoduxModule = require(CorePackages.Packages.Rodux)
local Actions = script.Parent.Parent.Actions
local FocusSegmentModule = require(Actions.FocusSegment)
local HideMenuModule = require(Actions.HideMenu)
local Config = { focusedSegmentIndex = 0 }

return RoduxModule.createReducer(Config, {
	[FocusSegmentModule.name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { focusedSegmentIndex = p2.segmentIndex })
	end,
	[HideMenuModule.name] = function(p1, _)
		-- upvalues: CryoModule (copy), Config (copy)
		return CryoModule.Dictionary.join(p1, Config)
	end
})