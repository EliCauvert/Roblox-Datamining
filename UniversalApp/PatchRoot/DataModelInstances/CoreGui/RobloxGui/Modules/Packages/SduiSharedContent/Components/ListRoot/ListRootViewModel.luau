local Parent = script:FindFirstAncestor("Components").Parent.Parent
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local AddSduiErrorContextFieldsModule = require(Parent.SduiBuilder.addSduiErrorContextFields)
local FindAnalyticsFieldModule = require(Parent.SduiBuilder.findAnalyticsField)
local ChildNodesFunction = require(Parent.SduiRenderer.createSduiNode).childNodes
local SignalsModule = require(Parent.Signals)
local Frozen = table.freeze({})
local Frozen1 = table.freeze({})

local function _(p1)
	-- upvalues: FindAnalyticsFieldModule (copy), Frozen (copy)
	return FindAnalyticsFieldModule("componentType", p1.analyticsData or Frozen) or p1.componentType
end

return function(p1)
	-- upvalues: SignalsModule (copy), Frozen1 (copy), ChildNodesFunction (copy), FindAnalyticsFieldModule (copy), Frozen (copy), AddSduiErrorContextFieldsModule (copy), SduiErrorsModule (copy)
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: p1 (copy), Frozen1 (upval)
		return p1.inputs(p2).items or Frozen1
	end)
	local Computed1 = SignalsModule.createComputed(function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).sduiContext
	end)
	local ChildNodesResult = ChildNodesFunction(p1, function(p2)
		-- upvalues: Computed1 (copy), Computed (copy)
		Computed1(p2)
		
		return Computed(p2)
	end, {
		identity = function(p2, p3): string
			-- upvalues: FindAnalyticsFieldModule (upval), Frozen (upval)
			local ComponentType = FindAnalyticsFieldModule("componentType", p2.analyticsData or Frozen) or p2.componentType
			
			return if ComponentType == nil then `Item_{p3}` else `Item_{p3}_{ComponentType}`
		end,
		inputs = function(Config, Index)
			-- upvalues: FindAnalyticsFieldModule (upval), Frozen (upval), p1 (copy)
			local ComponentType = FindAnalyticsFieldModule("componentType", Config.analyticsData or Frozen) or Config.componentType
			
			if ComponentType == nil then
				return nil
			else
				local PeekInputsResult = p1.peekInputs()
				local DebugName = PeekInputsResult.debugName
				
				return {
					config = Config,
					sduiContext = PeekInputsResult.sduiContext,
					debugName = if DebugName then `{DebugName}.Item_{Index}` else `Item_{Index}`,
					extraLocalProps = { index = Index, layoutOrder = Index },
					localAnalyticsData = {
						itemPosition = Index,
						itemComponentType = ComponentType,
						componentType = ComponentType
					},
					inherited = PeekInputsResult.inherited
				}
			end
		end
	})
	p1.whileAttached(function(p2)
		-- upvalues: p1 (copy), FindAnalyticsFieldModule (upval), Frozen (upval), AddSduiErrorContextFieldsModule (upval), SduiErrorsModule (upval)
		p2.effect(function(p3)
			-- upvalues: p1 (upval), FindAnalyticsFieldModule (upval), Frozen (upval), AddSduiErrorContextFieldsModule (upval), SduiErrorsModule (upval)
			local InputsResult = p1.inputs(p3)
			local SduiContext = InputsResult.sduiContext
			local Items = InputsResult.items or {}
			for i, item in Items do
				if (FindAnalyticsFieldModule("componentType", item.analyticsData or Frozen) or item.componentType) == nil then
					local config = {
						name = InputsResult.debugName,
						message = `Nil componentType in SduiListRoot at index {i}`
					}
					AddSduiErrorContextFieldsModule(config, item.errorContext)
					SduiContext.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.NilComponentType, config, SduiContext.appPage)
				end
			end
		end)
	end)
	
	return { rows = ChildNodesResult, inputs = p1.inputs }
end