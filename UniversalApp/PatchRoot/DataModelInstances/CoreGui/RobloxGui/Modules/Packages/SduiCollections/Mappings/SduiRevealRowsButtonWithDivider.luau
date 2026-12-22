local Parent = script:FindFirstAncestor("SduiCollections").Parent
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local SignalsModule = require(Parent.Signals)

local function _(p1, p2, p3)
	-- upvalues: ChildNodeFunction (copy), SignalsModule (copy)
	return ChildNodeFunction(p1, SignalsModule.createComputed(function(p4)
		-- upvalues: p3 (copy), p2 (copy)
		local CtaComponent = p3.configs(p2, p4).ctaComponent
		
		return if CtaComponent == nil then nil else {
			debugName = "SduiRevealRowsButtonWithDivider.CtaComponent",
			config = CtaComponent,
			sduiContext = p2.sduiContext(p4),
			extraLocalProps = { onActivated = p2.props(p4).onActivated }
		}
	end))
end

return table.freeze({
	create = function(_, p1)
		-- upvalues: ChildNodeFunction (copy), SignalsModule (copy)
		return {
			inputs = function(p2, p3)
				local PropsResult = p2.props(p3)
				
				return {
					layoutOrder = PropsResult.layoutOrder,
					zIndex = PropsResult.zIndex
				}
			end,
			slotNodes = function(p2, p3)
				-- upvalues: p1 (copy), ChildNodeFunction (upval), SignalsModule (upval)
				return {
					ctaComponent = ChildNodeFunction(p2, SignalsModule.createComputed(function(p4)
						-- upvalues: p1 (copy), p3 (copy)
						local CtaComponent = p1.configs(p3, p4).ctaComponent
						
						return if CtaComponent == nil then nil else {
							debugName = "SduiRevealRowsButtonWithDivider.CtaComponent",
							config = CtaComponent,
							sduiContext = p3.sduiContext(p4),
							extraLocalProps = { onActivated = p3.props(p4).onActivated }
						}
					end))
				}
			end
		}
	end
})