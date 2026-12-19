local Parent = script:FindFirstAncestor("Components").StudioCta.Parent.Parent.Parent
local GetLocalizationStoreFunction = require(Parent.Localization.createLocalizationStore).getLocalizationStore
local TooltipModule = require(Parent.Tooltip.Components.Tooltip)

return function(p1)
	-- upvalues: TooltipModule (copy), GetLocalizationStoreFunction (copy)
	return {
		tooltip = p1.createChild(TooltipModule.definition, function(p2)
			-- upvalues: GetLocalizationStoreFunction (upval)
			local LocalizationStore = GetLocalizationStoreFunction()
			
			return {
				side = "Top",
				title = LocalizationStore.getText("CommonUI.Features.StudioCTA.Tooltip.Title")(p2),
				text = LocalizationStore.getText("CommonUI.Features.StudioCTA.Tooltip.Body")(p2)
			}
		end)
	}
end