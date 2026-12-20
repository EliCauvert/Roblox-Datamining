local React = script:FindFirstAncestor("React")
local Parent = React.Parent.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local NodeFunction = require(Parent.SduiRenderer.createSduiNode).node
local SignalsReactModule = require(Parent.SignalsReact)
local SduiErrorComponentModule = require(React.SduiErrorComponent)
local GetSduiComponentViewsModule = require(React.getSduiComponentViews)
local MemoResult = nil
MemoResult = TypedReactModule.memo(function(p1)
	-- upvalues: NodeFunction (copy), SignalsReactModule (copy), GetSduiComponentViewsModule (copy), SduiErrorsModule (copy), TypedReactModule (copy), SduiErrorComponentModule (copy), MemoResult (ref)
	local NodeResult = NodeFunction(p1.node)
	local UseSignalStateResult = SignalsReactModule.useSignalState(NodeResult.view)
	local GetResult = GetSduiComponentViewsModule().get(NodeResult.componentType)
	local Status = UseSignalStateResult.status
	local Props = UseSignalStateResult.props
	local Nested = UseSignalStateResult.nested
	local Lists = UseSignalStateResult.lists
	local Component = UseSignalStateResult.component
	local Slots = UseSignalStateResult.slots
	local SlotLists = UseSignalStateResult.slotLists
	
	if Status == "filtered" or Status == "invalid" then
		return nil
	end
	if Status == "unregistered" or GetResult == nil then
		local SduiContextResult = NodeResult.sduiContext(false)
		SduiContextResult.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.NoComponentRegistered, {
			componentType = NodeResult.componentType,
			name = if typeof(Props.debugName) == "string" then Props.debugName else nil
		}, SduiContextResult.appPage)
		
		return TypedReactModule.createElement(SduiErrorComponentModule)
	end
	local Definition = NodeResult.definition
	
	if Definition == nil or Definition.mapping == nil or Definition.mapping.passThrough then
		if next(Nested) == nil and next(Lists) == nil and not p1.props then
			return TypedReactModule.createElement(GetResult.component, Props)
		end
		local Elements = {}
		
		for i6, prop2 in Props do
			Elements[i6] = prop2
		end
		for i7, Node1 in Nested do
			Elements[i7] = TypedReactModule.createElement(MemoResult, { node = Node1 })
		end
		for i8, list in Lists do
			local Elements1 = {}
			
			for i9, Node2 in list do
				Elements1[i9] = TypedReactModule.createElement(MemoResult, { node = Node2 })
			end
			Elements[i8] = Elements1
		end
		if p1.props then
			for i4, prop in p1.props do
				Elements[i4] = prop
			end
		end
		return TypedReactModule.createElement(GetResult.component, Elements)
	else
		local Elements = {}
		
		if Definition.mapping.viewOnly then
			local ViewProps = UseSignalStateResult.viewProps
			
			if ViewProps == nil then
				return nil
			end
			for i, viewProp in ViewProps do
				Elements[i] = viewProp
			end
		else
			if Component == nil then
				return nil
			end
			Elements.viewModel = Component
		end
		for i1, slot in Slots do
			Elements[i1] = TypedReactModule.createElement(MemoResult, { node = slot })
		end
		for i2, slotList in SlotLists do
			local Elements1 = {}
			
			for i3, Node in slotList do
				Elements1[i3] = TypedReactModule.createElement(MemoResult, { node = Node })
			end
			Elements[i2] = Elements1
		end
		if p1.props then
			for i5, prop1 in p1.props do
				Elements[i5] = prop1
			end
		end
		return TypedReactModule.createElement(GetResult.component, Elements)
	end
end)

return MemoResult