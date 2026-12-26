-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CorePackages = game:GetService("CorePackages")
local CryoModule = require(CorePackages.Packages.Cryo)

return require(CorePackages.Packages.Rodux).createReducer({ toastTitle = nil, toastSubtitle = nil }, {
	[require(script.Parent.Parent.Actions.ShowToast).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, {
			toastTitle = p2.toastTitle,
			toastSubtitle = p2.toastSubtitle
		})
	end
})