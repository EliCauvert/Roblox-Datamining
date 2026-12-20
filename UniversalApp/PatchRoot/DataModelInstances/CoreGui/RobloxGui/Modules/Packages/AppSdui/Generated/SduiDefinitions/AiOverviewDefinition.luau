local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	local SduiAiOverviewModule = require(Parent.SduiSharedContent.Mappings.SduiAiOverview)
	
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			component = require(Parent.SduiSharedContent.Components.AiOverview).definition,
			nested = { "descriptionComponent", "titleComponent" },
			lists = { "content", "footer" },
			nestedChildProps = SduiAiOverviewModule.nestedChildProps,
			renderedInputs = function(p1, p2)
				-- upvalues: SduiAiOverviewModule (copy)
				local PropsResult = p1.props(p2)
				local Content = p1.lists("content", p2)
				local Content1 = nil
				
				if Content ~= nil then
					Content1 = {}
					
					for _, value in Content do
						Content1[value.identity] = value.viewModel
					end
				end
				local Footer = p1.lists("footer", p2)
				local Footer1 = nil
				
				if Footer ~= nil then
					Footer1 = {}
					
					for _, value1 in Footer do
						Footer1[value1.identity] = value1.viewModel
					end
				end
				return {
					titleComponent = p1.nested("titleComponent", p2),
					descriptionComponent = p1.nested("descriptionComponent", p2),
					compactHeight = PropsResult.compactHeight,
					content = Content1,
					footer = Footer1,
					backgroundStyle = PropsResult.backgroundStyle,
					layoutOrder = PropsResult.layoutOrder,
					testId = PropsResult.testId,
					headerGap = PropsResult.headerGap,
					sectionGap = PropsResult.sectionGap,
					startRow = SduiAiOverviewModule.startRow(p1, p2),
					componentConfig = PropsResult.componentConfig,
					sduiContext = p1.sduiContext(p2),
					debugName = PropsResult.debugName,
					analyticsContext = PropsResult.analyticsContext,
					children = PropsResult.children,
					index = PropsResult.index
				}
			end
		})
	}
end