local Parent = script:FindFirstAncestor("RobloxCoreScripts").Parent
local InExperienceAssemblyModule = require(Parent.InExperienceRoot.inExperienceAssembly)
local OpenRoseSheetModule = require(Parent.RoseChrome.openRoseSheet)
local Frozen = table.freeze({})

return function(p1)
	-- upvalues: InExperienceAssemblyModule (copy), Frozen (copy), OpenRoseSheetModule (copy)
	return InExperienceAssemblyModule({
		createRegistry = p1.create,
		createNavigationStructure = function()
			-- upvalues: p1 (copy), Frozen (upval)
			return p1.createNavigationStructure(Frozen)
		end,
		openRoseSheet = OpenRoseSheetModule
	})
end