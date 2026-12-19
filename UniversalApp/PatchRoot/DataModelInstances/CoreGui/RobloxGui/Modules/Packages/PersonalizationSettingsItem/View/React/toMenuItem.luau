local FoundationModule = require(script:FindFirstAncestor("PersonalizationSettingsItem").Parent.Foundation)

return function(p1)
	-- upvalues: FoundationModule (copy)
	return {
		id = p1.id,
		icon = FoundationModule.Enums.IconName.Gear,
		text = p1.text,
		onActivated = function()
			-- upvalues: p1 (copy)
			p1.onActivated()
		end
	}
end