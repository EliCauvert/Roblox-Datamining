local Parent = script:FindFirstAncestor("TextFeedbackFormDev").Parent.Parent
local _ = Parent.TextFeedbackForm
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

local function noop() end

return function()
	-- upvalues: ConstantGetterModule (copy), noop (copy)
	return {
		dialogTitle = ConstantGetterModule("Tell us more"),
		dialogText = ConstantGetterModule("What did you think of this answer?"),
		placeholderText = ConstantGetterModule("Tell us more"),
		textResponse = ConstantGetterModule(""),
		canSubmit = ConstantGetterModule(false),
		actions = ConstantGetterModule({
			{
				text = "Submit",
				isDisabled = true,
				variant = "Emphasis",
				onActivated = noop
			}
		}),
		onTextResponseChanged = function(_) end,
		onSubmit = noop
	}
end