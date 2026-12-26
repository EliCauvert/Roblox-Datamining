-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local OnPlatformSurveys = script:FindFirstAncestor("OnPlatformSurveys")
local Parent = OnPlatformSurveys.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local Icon = FoundationModule.Icon
local IconVariant = FoundationModule.Enums.IconVariant
local Text = FoundationModule.Text
local UseTokensFunction = FoundationModule.Hooks.useTokens
local View = FoundationModule.View
local _ = require(OnPlatformSurveys.Types.InlineSurveyTypes)
local T = {}
local List = {
	{ id = "1", icon = "thumb-down" },
	{ id = "2", icon = "thumb-up" }
}

local function findChoice(p1, Id)
	-- upvalues: T (copy)
	for _, Value in p1.choices or T do
		if Value.id == Id then
			return Value
		end
	end
	return nil
end

return ReactModule.memo(function(p2)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), List (copy), T (copy), View (copy), Icon (copy), IconVariant (copy), Text (copy)
	local UseTokensResult = UseTokensFunction()
	local Question = p2.question
	local Answer = p2.answer
	local IsIsDisabled = p2.isDisabled == true
	local ChoiceId = if Answer.choiceIds == nil then nil else Answer.choiceIds[1]
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local DefaultColor3 = UseTokensResult.Color.Content.Default.Color3
	local Elements = {}
	local v1 = nil
	
	for LayoutOrder, Value in List do
		local Id = Value.id
		v1 = nil
		
		for _, Value1 in Question.choices or T do
			if Value1.id == Id then
				v1 = Value1
				break
			end
		end
		if v1 ~= nil then
			local IsChoiceIdMatch = ChoiceId == Value.id
			local IsUseStateResultMatch = UseStateResult == Value.id
			Elements["Cell_" .. Value.id] = ReactModule.createElement(View, {
				tag = "col align-x-center gap-small auto-xy",
				LayoutOrder = LayoutOrder
			}, {
				Button = ReactModule.createElement("TextButton", {
					Size = UDim2.fromOffset(76, 76),
					BackgroundTransparency = 1,
					Text = "",
					AutoButtonColor = false,
					Active = not IsIsDisabled,
					Selectable = not IsIsDisabled,
					LayoutOrder = 1,
					[ReactModule.Tag] = "data-testid=thumb-" .. Value.id,
					[ReactModule.Event.Activated] = function()
						-- upvalues: IsIsDisabled (copy), p2 (copy), IsChoiceIdMatch (copy), Value (copy)
						if not IsIsDisabled then
							p2.onAnswerChanged({ choiceIds = if IsChoiceIdMatch then {} else { Value.id } })
						end
					end,
					[ReactModule.Event.MouseEnter] = function()
						-- upvalues: UseStateResult2 (copy), Value (copy)
						UseStateResult2(Value.id)
					end,
					[ReactModule.Event.MouseLeave] = function()
						-- upvalues: UseStateResult2 (copy), Value (copy)
						UseStateResult2(function(Id)
							-- upvalues: Value (upval)
							return if Id == Value.id then nil else Id
						end)
					end
				}, {
					Backplate = ReactModule.createElement(View, {
						tag = "size-full radius-circle",
						ZIndex = 1,
						backgroundStyle = {
							Color3 = DefaultColor3,
							Transparency = if IsChoiceIdMatch then 0.75 elseif IsUseStateResultMatch then 0.85 else 0.92
						}
					}),
					Icon = ReactModule.createElement(Icon, {
						size = 40,
						ZIndex = 2,
						name = Value.icon,
						variant = if IsChoiceIdMatch then IconVariant.Filled else IconVariant.Regular,
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.fromScale(0.5, 0.5)
					})
				}),
				Label = ReactModule.createElement(Text, {
					tag = "auto-xy text-body-medium text-align-x-center content-default",
					LayoutOrder = 2,
					Text = v1.label
				})
			})
		end
	end
	return ReactModule.createElement(View, {
		tag = "row flex-around align-y-top size-full-0 auto-y",
		LayoutOrder = p2.layoutOrder
	}, Elements)
end)