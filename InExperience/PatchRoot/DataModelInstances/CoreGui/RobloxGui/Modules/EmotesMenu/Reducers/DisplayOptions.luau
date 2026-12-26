-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local CorePackages = game:GetService("CorePackages")
local CryoModule = require(CorePackages.Packages.Cryo)
local RoduxModule = require(CorePackages.Packages.Rodux)
local Actions = script.Parent.Parent.Actions

return RoduxModule.createReducer({
	menuVisible = false,
	guiInset = 0,
	errorVisible = false,
	errorText = ""
}, {
	[require(Actions.ShowMenu).name] = function(p1, _)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { menuVisible = true })
	end,
	[require(Actions.HideMenu).name] = function(p1, _)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { menuVisible = false })
	end,
	[require(Actions.ShowError).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { errorVisible = true, errorText = p2.errorText })
	end,
	[require(Actions.HideError).name] = function(p1, _)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { errorVisible = false })
	end,
	[require(Actions.SetGuiInset).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { guiInset = p2.guiInset })
	end
})