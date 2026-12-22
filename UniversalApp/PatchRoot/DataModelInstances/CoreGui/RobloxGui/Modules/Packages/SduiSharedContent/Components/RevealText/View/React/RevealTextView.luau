local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local _ = Components.RevealText
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local SduiTextModule = require(Parent.SduiFoundation.Generated.View.React.Components.SduiText)
local _UDim2 = UDim2.fromScale(1, 1)
local list = { "content-", "bg-", "stroke-" }
local list1 = { "padding" }
local TextStyle = { Transparency = 1, Color3 = Color3.new(0, 0, 0) }

local function _(Text: string, List): boolean
	for _, value in List do
		if string.sub(Text, 1, #value) == value then
			return true
		end
	end
	return false
end

local function withoutClasses(Text: string, List)
	if Text == nil then
		return nil
	end
	if typeof(Text) == "table" then
		local t = {}
		local Flag = nil
		
		for i, value in Text do
			Flag = false
			
			for _, value1 in List do
				if string.sub(i, 1, #value1) == value1 then
					Flag = true
					break
				end
			end
			if not Flag then
				t[i] = value
			end
		end
		return t
	else
		local List1 = {}
		local Flag = nil
		
		for i1 in string.gmatch(Text, "%S+") do
			Flag = false
			
			for _, value2 in List do
				if string.sub(i1, 1, #value2) == value2 then
					Flag = true
					break
				end
			end
			if not Flag then
				table.insert(List1, i1)
			end
		end
		return table.concat(List1, " ")
	end
end

return function(p1)
	-- upvalues: UseViewModelModule (copy), withoutClasses (copy), list (copy), list1 (copy), TypedReactModule (copy), SduiTextModule (copy), _UDim2 (copy), TextStyle (copy)
	local UseViewModelModuleResult = UseViewModelModule(p1.viewModel)
	local UseViewModelModuleResultResult = UseViewModelModuleResult(p1.viewModel.inputs)
	
	return TypedReactModule.createElement(SduiTextModule, {
		testId = "--reveal-text-sizer",
		anchorPoint = UseViewModelModuleResultResult.anchorPoint,
		layoutOrder = UseViewModelModuleResultResult.layoutOrder,
		position = UseViewModelModuleResultResult.position,
		size = UseViewModelModuleResultResult.size,
		onActivated = UseViewModelModuleResultResult.onActivated,
		text = UseViewModelModuleResult(p1.viewModel.fullText),
		richText = UseViewModelModuleResultResult.richText,
		fontStyle = UseViewModelModuleResultResult.fontStyle,
		textStyle = TextStyle,
		textWrapped = UseViewModelModuleResultResult.textWrapped,
		textTruncate = UseViewModelModuleResultResult.textTruncate,
		textXAlignment = UseViewModelModuleResultResult.textXAlignment,
		textYAlignment = UseViewModelModuleResultResult.textYAlignment,
		automaticSize = UseViewModelModuleResultResult.automaticSize,
		tag = withoutClasses(UseViewModelModuleResultResult.tag, list),
		componentConfig = UseViewModelModuleResultResult.componentConfig,
		sduiContext = UseViewModelModuleResultResult.sduiContext,
		debugName = UseViewModelModuleResultResult.debugName,
		analyticsContext = UseViewModelModuleResultResult.analyticsContext
	}, {
		Revealed = TypedReactModule.createElement(SduiTextModule, {
			testId = "--reveal-text-revealed",
			text = UseViewModelModuleResult(p1.viewModel.text),
			size = _UDim2,
			automaticSize = Enum.AutomaticSize.None,
			richText = UseViewModelModuleResultResult.richText,
			fontStyle = UseViewModelModuleResultResult.fontStyle,
			textStyle = UseViewModelModuleResultResult.textStyle,
			textWrapped = UseViewModelModuleResultResult.textWrapped,
			textTruncate = UseViewModelModuleResultResult.textTruncate,
			textXAlignment = UseViewModelModuleResultResult.textXAlignment,
			textYAlignment = UseViewModelModuleResultResult.textYAlignment,
			tag = withoutClasses(UseViewModelModuleResultResult.tag, list1),
			componentConfig = UseViewModelModuleResultResult.componentConfig,
			sduiContext = UseViewModelModuleResultResult.sduiContext,
			debugName = UseViewModelModuleResultResult.debugName,
			analyticsContext = UseViewModelModuleResultResult.analyticsContext
		}),
		Content = UseViewModelModuleResultResult.children
	})
end