local Parent = script:FindFirstAncestor("NotInterestedFeedbackDev").Parent.Parent
local _ = Parent.NotInterestedFeedback
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

local function noop() end

return function()
	-- upvalues: ConstantGetterModule (copy), noop (copy)
	return {
		dialogText = ConstantGetterModule("Tell us why you are not interested"),
		checkboxListTitle = ConstantGetterModule("Select all that apply"),
		items = ConstantGetterModule({
			{
				id = "notInteresting",
				text = "Not interesting",
				isChecked = true
			},
			{
				id = "tooViolent",
				text = "Too violent",
				isChecked = false
			},
			{
				id = "somethingElse",
				text = "Something else",
				isChecked = false
			}
		}),
		isOtherSelected = ConstantGetterModule(false),
		textResponse = ConstantGetterModule(""),
		placeholderText = ConstantGetterModule("Tell us more"),
		canSubmit = ConstantGetterModule(true),
		actions = ConstantGetterModule({
			{
				text = "Submit",
				isDisabled = false,
				variant = "Emphasis",
				onActivated = noop
			}
		}),
		onItemToggled = function(_) end,
		onTextResponseChanged = function(_) end,
		onSubmit = noop
	}
end