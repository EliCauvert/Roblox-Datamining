-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local _ = require(script.Parent.FeedbackAction)
local IconButton = FoundationModule.IconButton
local View = FoundationModule.View
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local IconVariant = FoundationModule.Enums.IconVariant
local InputSize = FoundationModule.Enums.InputSize

return function(p1)
	-- upvalues: IconVariant (copy), ReactModule (copy), IconButton (copy), InputSize (copy), ButtonVariant (copy), View (copy)
	local TestId = p1.testId or "user-feedback"
	local OnActivatedFunction = p1.onActivated
	local SelectedAction = p1.selectedAction
	local Elements = {}
	
	for LayoutOrder, Icon in p1.icons do
		local IsSelectedActionMatch = SelectedAction == Icon.action
		local Data = if IsSelectedActionMatch then { name = Icon.iconName, variant = IconVariant.Filled } else Icon.iconName
		local TestId1 = Icon.testId or `{TestId}-{Icon.iconName}`
		Elements[Icon.testId or `{Icon.iconName}-{LayoutOrder}`] = ReactModule.createElement(IconButton, {
			LayoutOrder = LayoutOrder,
			icon = Data,
			isDisabled = Icon.isDisabled,
			onActivated = function()
				-- upvalues: SelectedAction (copy), Icon (copy), OnActivatedFunction (copy)
				if SelectedAction ~= Icon.action or Icon.allowRepeatedActivation == true then
					OnActivatedFunction(Icon)
				end
			end,
			size = InputSize.Small,
			variant = ButtonVariant.Utility,
			testId = TestId1
		})
	end
	return ReactModule.createElement(View, {
		tag = "row align-y-center size-full-0 auto-y padding-top-small",
		LayoutOrder = p1.layoutOrder,
		testId = TestId
	}, {
		Actions = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = "row wrap align-x-right align-y-center gap-small auto-xy"
		}, Elements)
	})
end