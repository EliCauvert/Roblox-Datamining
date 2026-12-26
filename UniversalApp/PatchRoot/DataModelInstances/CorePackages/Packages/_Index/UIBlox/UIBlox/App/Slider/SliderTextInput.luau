-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.7ms ]]

local UserInputService = game:GetService("UserInputService")
local Parent = script.Parent.Parent.Parent.Parent
local RoactModule = require(Parent.Roact)
local TModule = require(Parent.t)
local NormalizeFontFaceFunction = require(Parent.Foundation).Utility.normalizeFontFace
local EventConnection = require(Parent.ReactUtils).EventConnection
local ImageSetComponentModule = require(Parent.UIBlox.Core.ImageSet.ImageSetComponent)
local ImagesModule = require(Parent.UIBlox.App.ImageSet.Images)
local WithStyleModule = require(Parent.UIBlox.Core.Style.withStyle)
local DivideTransparencyModule = require(Parent.UIBlox.Utility.divideTransparency)
local SliderTextInput = RoactModule.PureComponent:extend("SliderTextInput")
SliderTextInput.validateProps = TModule.strictInterface({
	position = TModule.optional(TModule.union(TModule.UDim2, TModule.table)),
	anchorPoint = TModule.optional(TModule.Vector2),
	value = TModule.number,
	min = TModule.number,
	max = TModule.number,
	disabled = TModule.optional(TModule.boolean),
	stepInterval = TModule.numberPositive,
	onValueChanged = TModule.callback,
	layoutOrder = TModule.optional(TModule.integer)
})
SliderTextInput.defaultProps = { disabled = false }

function SliderTextInput.init(p1)
	-- upvalues: RoactModule (copy)
	p1.textBoxRef = RoactModule.createRef()
end

function SliderTextInput.render(p1)
	-- upvalues: WithStyleModule (copy), DivideTransparencyModule (copy), RoactModule (copy), ImageSetComponentModule (copy), ImagesModule (copy), NormalizeFontFaceFunction (copy), EventConnection (copy), UserInputService (copy)
	return WithStyleModule(function(p2)
		-- upvalues: p1 (copy), DivideTransparencyModule (upval), RoactModule (upval), ImageSetComponentModule (upval), ImagesModule (upval), NormalizeFontFaceFunction (upval), EventConnection (upval), UserInputService (upval)
		local A: number = if p1.props.disabled then 2 else 1
		local DivideTransparencyModuleResult = DivideTransparencyModule(p2.Theme.TextDefault.Transparency, A)
		local DivideTransparencyModuleResult1 = DivideTransparencyModule(p2.Theme.Divider.Transparency, A)
		
		return RoactModule.createElement(ImageSetComponentModule.Label, {
			BackgroundTransparency = 1,
			Image = ImagesModule["component_assets/circle_16"],
			ImageColor3 = p2.Theme.BackgroundUIContrast.Color,
			ImageTransparency = DivideTransparencyModule(p2.Theme.BackgroundUIContrast.Transparency, A),
			Position = p1.props.position,
			AnchorPoint = p1.props.anchorPoint,
			ScaleType = Enum.ScaleType.Slice,
			Size = UDim2.fromOffset(56, 36),
			SliceCenter = Rect.new(8, 8, 8, 8),
			LayoutOrder = p1.props.layoutOrder
		}, {
			Border = RoactModule.createElement(ImageSetComponentModule.Label, {
				BackgroundTransparency = 1,
				Image = ImagesModule["component_assets/circle_17_stroke_1"],
				ImageColor3 = p2.Theme.Divider.Color,
				ImageTransparency = DivideTransparencyModuleResult1,
				ScaleType = Enum.ScaleType.Slice,
				Size = UDim2.fromScale(1, 1),
				SliceCenter = Rect.new(8, 8, 8, 8)
			}),
			TextBox = RoactModule.createElement("TextBox", {
				[RoactModule.Ref] = p1.textBoxRef,
				BackgroundTransparency = 1,
				ClearTextOnFocus = false,
				FontFace = NormalizeFontFaceFunction(p2.Font.Body.Font),
				TextSize = p2.Font.Body.RelativeSize * p2.Font.BaseSize,
				TextColor3 = p2.Theme.TextDefault.Color,
				TextTransparency = DivideTransparencyModuleResult,
				Size = UDim2.fromScale(1, 1),
				Text = tostring(p1.props.value),
				TextScaled = true,
				TextEditable = not p1.props.disabled,
				ZIndex = 2,
				[RoactModule.Event.Focused] = p1.props.disabled and function(TextBox)
					TextBox:ReleaseFocus()
				end or nil,
				[RoactModule.Event.FocusLost] = function(p3, _)
					-- upvalues: p1 (upval)
					local Number: number? = tonumber(p3.Text)
					
					if Number == nil then
						p3.Text = tostring(p1.props.value)
					else
						p1.props.onValueChanged((math.clamp(math.floor(Number / p1.props.stepInterval + 0.5) * p1.props.stepInterval, p1.props.min, p1.props.max)))
					end
				end
			}, {
				TextSizeConstraint = RoactModule.createElement("UITextSizeConstraint", {
					MinTextSize = p2.Font.Body.RelativeMinSize * p2.Font.BaseSize,
					MaxTextSize = p2.Font.Body.RelativeSize * p2.Font.BaseSize
				})
			}),
			UserInputConnection = not p1.props.disabled and RoactModule.createElement(EventConnection, {
				event = UserInputService.InputBegan,
				callback = function(Input, _)
					-- upvalues: UserInputService (upval), p1 (upval)
					if Input.UserInputType ~= Enum.UserInputType.Keyboard then return end
					if UserInputService:GetFocusedTextBox() ~= p1.textBoxRef.current then return end
					local A = 0
					
					if Input.KeyCode == Enum.KeyCode.Up then
						A = 1
					elseif Input.KeyCode == Enum.KeyCode.Down then
						A = -1
					end
					if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift) then
						A *= 10
					end
					if A ~= 0 then
						local ClampedStepInterval = math.clamp(math.floor((p1.props.value + p1.props.stepInterval * A) / p1.props.stepInterval + 0.5) * p1.props.stepInterval, p1.props.min, p1.props.max)
						
						if ClampedStepInterval ~= p1.props.value then
							p1.props.onValueChanged(ClampedStepInterval)
						end
					end
				end
			})
		})
	end)
end

function SliderTextInput.didMount(p1)
	pcall(function()
		-- upvalues: p1 (copy)
		p1.textBoxRef.current.TextInputType = Enum.TextInputType.Number
	end)
end

return SliderTextInput