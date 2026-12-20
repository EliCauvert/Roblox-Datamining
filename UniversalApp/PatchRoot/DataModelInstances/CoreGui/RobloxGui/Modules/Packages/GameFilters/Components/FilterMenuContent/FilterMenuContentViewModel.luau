local Parent = script:FindFirstAncestor("Components").Parent.Parent
local GetInputStoreModule = require(Parent.Adaptivity.Input.getInputStore)

return function(p1)
	-- upvalues: Parent (copy), GetInputStoreModule (copy)
	local GetLocalizationStoreFunction = require(Parent.Localization.createLocalizationStore).getLocalizationStore
	local GetIsDirectionalFunction = GetInputStoreModule().getIsDirectional
	
	return {
		title = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).title
		end,
		options = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).options
		end,
		selectedOptionId = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).selectedOptionId
		end,
		isApplyEnabled = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).isApplyEnabled
		end,
		applyText = GetLocalizationStoreFunction().getText("CommonUI.Messages.Action.Apply"),
		showCloseButton = function(p2): boolean
			-- upvalues: GetIsDirectionalFunction (copy)
			return not GetIsDirectionalFunction(p2)
		end,
		onSelectedOptionChanged = function(p2)
			-- upvalues: p1 (copy)
			p1.peekInputs().onSelectedOptionChanged(p2)
		end,
		onApply = function()
			-- upvalues: p1 (copy)
			p1.peekInputs().onApply()
		end,
		onClose = function()
			-- upvalues: p1 (copy)
			p1.peekInputs().onClose()
		end
	}
end