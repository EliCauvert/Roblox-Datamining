local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			component = require(Parent.DiscoverySdui.Components.AgeCheckUpsellRow).definition,
			lists = { "content", "leading", "trailing" },
			renderedInputs = function(p1, p2)
				local PropsResult = p1.props(p2)
				local Leading = p1.lists("leading", p2)
				local Leading1 = nil
				
				if Leading ~= nil then
					Leading1 = {}
					
					for _, value in Leading do
						Leading1[value.identity] = value.viewModel
					end
				end
				local Content = p1.lists("content", p2)
				local Content1 = nil
				
				if Content ~= nil then
					Content1 = {}
					
					for _, value1 in Content do
						Content1[value1.identity] = value1.viewModel
					end
				end
				local Trailing = p1.lists("trailing", p2)
				local Trailing1 = nil
				
				if Trailing ~= nil then
					Trailing1 = {}
					
					for _, value2 in Trailing do
						Trailing1[value2.identity] = value2.viewModel
					end
				end
				return {
					leading = Leading1,
					content = Content1,
					trailing = Trailing1,
					layoutOrder = PropsResult.layoutOrder,
					position = PropsResult.position,
					zIndex = PropsResult.zIndex,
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