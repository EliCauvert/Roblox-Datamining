-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local InGameMenuDependenciesModule = require(game:GetService("CorePackages").Packages.InGameMenuDependencies)
local Rodux = InGameMenuDependenciesModule.Rodux
local Cryo = InGameMenuDependenciesModule.Cryo
local Parent = script.Parent.Parent

return Rodux.createReducer({
	dialogOpen = false,
	reportSentOpen = false,
	userId = nil,
	userName = nil
}, {
	[require(Parent.Actions.OpenReportDialog).name] = function(p1, p2)
		return {
			dialogOpen = true,
			reportSentOpen = p1.reportSentOpen,
			userId = p2.userId,
			userName = p2.userName
		}
	end,
	[require(Parent.Actions.SetCurrentPage).name] = function(p1, _)
		-- upvalues: Cryo (copy)
		return Cryo.Dictionary.join(p1, { dialogOpen = false })
	end,
	[require(Parent.Actions.CloseReportDialog).name] = function(p1, _)
		-- upvalues: Cryo (copy)
		return Cryo.Dictionary.join(p1, { dialogOpen = false })
	end,
	[require(Parent.Actions.OpenReportSentDialog).name] = function(p1, _)
		-- upvalues: Cryo (copy)
		return Cryo.Dictionary.join(p1, { reportSentOpen = true })
	end,
	[require(Parent.Actions.CloseReportSentDialog).name] = function(p1, _)
		-- upvalues: Cryo (copy)
		return Cryo.Dictionary.join(p1, { reportSentOpen = false })
	end
})