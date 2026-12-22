local Parent = script:FindFirstAncestor("SduiTemplatePreview").Parent
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local Text = FoundationModule.Text
local TextInput = FoundationModule.TextInput
local View = FoundationModule.View
local InputSize = FoundationModule.Enums.InputSize
local UseTokensFunction = TypedFoundationHooksReactModule.useTokens

return {
	Labeled = function(p1)
		-- upvalues: TypedReactModule (copy), View (copy), Text (copy)
		return TypedReactModule.createElement(View, {
			tag = "col gap-xsmall size-full-0 auto-y",
			LayoutOrder = p1.layoutOrder
		}, {
			Label = TypedReactModule.createElement(Text, {
				tag = "size-full-0 auto-y text-caption-small text-align-x-left text-truncate-end content-muted",
				LayoutOrder = 1,
				Text = p1.label
			}),
			Field = TypedReactModule.createElement(View, { tag = "size-full-0 auto-y", LayoutOrder = 2 }, p1.children)
		})
	end,
	CommittedTextInput = function(p1)
		-- upvalues: TypedReactModule (copy), TextInput (copy), InputSize (copy)
		local UseStateResult, UseStateResult2 = TypedReactModule.useState({ text = p1.value, basedOn = p1.value })
		local Text = if UseStateResult.basedOn == p1.value then UseStateResult.text else p1.value
		local Value = p1.value
		local OnCommitFunction = p1.onCommit
		local UseResult = TypedReactModule.useCallback(function()
			-- upvalues: Text (copy), Value (copy), OnCommitFunction (copy)
			if Text ~= Value then
				OnCommitFunction(Text)
			end
		end, { Text, Value, OnCommitFunction })
		
		return TypedReactModule.createElement(TextInput, {
			label = p1.label,
			text = Text,
			placeholder = p1.placeholder,
			onChanged = TypedReactModule.useCallback(function(Text)
				-- upvalues: UseStateResult2 (copy), Value (copy)
				UseStateResult2({ text = Text, basedOn = Value })
			end, { UseStateResult2, Value }),
			onFocusLost = UseResult,
			onReturnPressed = UseResult,
			size = InputSize.Small,
			width = p1.width,
			LayoutOrder = p1.layoutOrder
		})
	end,
	JsonField = function(p1)
		-- upvalues: UseTokensFunction (copy), TypedReactModule (copy), View (copy), Text (copy)
		local UseTokensResult = UseTokensFunction()
		local Text1 = p1.text
		local OnTextChangedFunction = p1.onTextChanged
		local OnTextCommittedFunction = p1.onTextCommitted
		
		return TypedReactModule.createElement(View, {
			tag = "col gap-xsmall size-full-0 auto-y",
			LayoutOrder = p1.layoutOrder
		}, {
			Scroll = TypedReactModule.createElement("ScrollingFrame", {
				ScrollBarThickness = 6,
				BackgroundTransparency = 0,
				BorderSizePixel = 0,
				LayoutOrder = 1,
				Size = UDim2.new(1, 0, 0, p1.height),
				AutomaticCanvasSize = Enum.AutomaticSize.XY,
				CanvasSize = UDim2.new(),
				BackgroundColor3 = UseTokensResult.Color.Surface.Surface_200.Color3
			}, {
				Box = TypedReactModule.createElement("TextBox", {
					Text = Text1,
					ClearTextOnFocus = false,
					PlaceholderText = p1.placeholder or "",
					PlaceholderColor3 = UseTokensResult.Color.Content.Muted.Color3,
					MultiLine = true,
					TextWrapped = false,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextYAlignment = Enum.TextYAlignment.Top,
					Font = Enum.Font.Code,
					TextSize = 12,
					TextColor3 = UseTokensResult.Color.Content.Default.Color3,
					BackgroundTransparency = 1,
					AutomaticSize = Enum.AutomaticSize.XY,
					Size = UDim2.new(1, -8, 1, 0),
					[TypedReactModule.Change.Text] = TypedReactModule.useCallback(function(p2)
						-- upvalues: Text1 (copy), OnTextChangedFunction (copy)
						if p2.Text ~= Text1 then
							OnTextChangedFunction(p2.Text)
						end
					end, { Text1, OnTextChangedFunction }),
					[TypedReactModule.Event.FocusLost] = TypedReactModule.useCallback(function(p2)
						-- upvalues: OnTextCommittedFunction (copy)
						OnTextCommittedFunction(p2.Text)
					end, { OnTextCommittedFunction })
				})
			}),
			Error = if p1.parseError == nil then nil else TypedReactModule.createElement(Text, {
				tag = "size-full-0 auto-y text-caption-small text-wrap text-align-x-left content-system-alert",
				LayoutOrder = 2,
				Text = p1.parseError
			})
		})
	end
}