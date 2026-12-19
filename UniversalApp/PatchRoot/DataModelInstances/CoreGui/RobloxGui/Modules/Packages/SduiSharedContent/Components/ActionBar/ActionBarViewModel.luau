local Parent = script:FindFirstAncestor("Components").Parent.Parent
local SignalsModule = require(Parent.Signals)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local FindAnalyticsFieldModule = require(Parent.SduiBuilder.findAnalyticsField)
local DeclaresFocusModule = require(Parent.PageRuntime.declaresFocus)
local ChildNodesFunction = require(Parent.SduiRenderer.createSduiNode).childNodes
local Frozen = table.freeze({})
local Frozen1 = table.freeze({})

local function _(p1)
	-- upvalues: FindAnalyticsFieldModule (copy), Frozen (copy)
	return FindAnalyticsFieldModule("componentType", p1.analyticsData or Frozen) or p1.componentType
end

return function(p1)
	-- upvalues: SignalsModule (copy), Frozen1 (copy), TypedTutilsModule (copy), ChildNodesFunction (copy), FindAnalyticsFieldModule (copy), Frozen (copy), DeclaresFocusModule (copy)
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: p1 (copy), Frozen1 (upval)
		local InputsResult = p1.inputs(p2)
		
		return {
			items = InputsResult.items or Frozen1,
			sduiContext = InputsResult.sduiContext,
			inherited = InputsResult.inherited,
			debugName = InputsResult.debugName
		}
	end, TypedTutilsModule.shallowEqual)
	local ChildNodesResult = ChildNodesFunction(p1, function(p2)
		-- upvalues: Computed (copy)
		return Computed(p2).items
	end, {
		identity = function(p2, p3): string
			-- upvalues: FindAnalyticsFieldModule (upval), Frozen (upval)
			local ComponentType = FindAnalyticsFieldModule("componentType", p2.analyticsData or Frozen) or p2.componentType
			
			return if ComponentType == nil then `Item_{p3}` else `Item_{p3}_{ComponentType}`
		end,
		inputs = function(Config, LayoutOrder)
			-- upvalues: FindAnalyticsFieldModule (upval), Frozen (upval), Computed (copy)
			if (FindAnalyticsFieldModule("componentType", Config.analyticsData or Frozen) or Config.componentType) == nil then
				return nil
			else
				local ComputedResult = Computed(false)
				local DebugName = ComputedResult.debugName
				
				return {
					config = Config,
					sduiContext = ComputedResult.sduiContext,
					debugName = if DebugName then `{DebugName}.Item_{LayoutOrder}` else `Item_{LayoutOrder}`,
					extraLocalProps = { layoutOrder = LayoutOrder },
					inherited = ComputedResult.inherited
				}
			end
		end
	})
	p1.defaultFocus({
		from = function(p2)
			-- upvalues: ChildNodesResult (copy), p1 (copy)
			local List = {}
			
			for _, value in ChildNodesResult(p2) do
				table.insert(List, { viewModel = value.viewModel })
			end
			local Footer = p1.inputs(p2).footer
			
			if Footer ~= nil then
				table.insert(List, { viewModel = Footer })
			end
			return List
		end,
		eligible = DeclaresFocusModule
	})
	
	return { rows = ChildNodesResult, inputs = p1.inputs }
end