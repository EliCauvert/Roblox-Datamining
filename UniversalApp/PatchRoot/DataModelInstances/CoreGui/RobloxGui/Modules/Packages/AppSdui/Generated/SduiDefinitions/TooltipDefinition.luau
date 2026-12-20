local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	local SduiTooltipModule = require(Parent.SduiSharedContent.Mappings.SduiTooltip)
	
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			component = require(Parent.Tooltip.Components.Tooltip).definition,
			nodeProps = { anchor = "children" },
			create = SduiTooltipModule.create,
			renderedInputs = function(p1, p2)
				-- upvalues: SduiTooltipModule (copy)
				local PropsResult = p1.props(p2)
				
				return {
					title = SduiTooltipModule.title(p1, p2),
					text = PropsResult.text,
					side = PropsResult.side,
					align = PropsResult.align,
					layoutOrder = PropsResult.layoutOrder,
					anchorRef = PropsResult.anchorRef,
					hoverDelay = PropsResult.hoverDelay,
					componentConfig = PropsResult.componentConfig,
					sduiContext = p1.sduiContext(p2),
					debugName = PropsResult.debugName,
					analyticsContext = PropsResult.analyticsContext,
					children = PropsResult.children
				}
			end
		})
	}
end