-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 9.5ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local Parent2 = Parent1.Parent
local Parent3 = Parent2.Parent
local ReactModule = require(Parent3.React)
local NormalizeFontFaceFunction = require(Parent3.Foundation).Utility.normalizeFontFace
local InputLabelModule = require(Parent.InputLabel)
local HelperTextModule = require(Parent.HelperText)
local ImageSetComponentModule = require(Parent2.Core.ImageSet.ImageSetComponent)
local _ = require(Parent1.ImageSet.ImagesTypes)
local UseStyleModule = require(Parent2.Core.Style.useStyle)
local UseCursorModule = require(Parent2.App.SelectionCursor.useCursor)
local UIBloxConfigModule = require(Parent2.UIBloxConfig)
local Config = { width = UDim.new(0, 400) }

return function(Frame)
	-- upvalues: UseStyleModule (copy), ReactModule (copy), UseCursorModule (copy), Config (copy), InputLabelModule (copy), ImageSetComponentModule (copy), NormalizeFontFaceFunction (copy), UIBloxConfigModule (copy), HelperTextModule (copy)
	local Tokens = UseStyleModule().Tokens
	local UseRefResult = ReactModule.useRef(nil)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local Thick = Tokens.Stroke.Thick
	local Size400: number = Tokens.Size.Size_400
	local Standard: number = Tokens.Stroke.Standard
	local ScaledCeiledStandard = math.ceil(Standard) * 2
	local Thick1: number = Tokens.Stroke.Thick
	local ScaledCeiledThick = math.ceil(Thick1) * 2
	local UseCursorModuleResult = UseCursorModule(UDim.new(0, Tokens.Radius.Medium), Thick, Thick)
	local UseCursorModuleResult1 = UseCursorModule(UDim.new(0.5), Size400 / 2, Thick)
	
	local function canUseTextInputType(): boolean
		local Success, Result = pcall(function()
			local CoreGui = game:GetService("CoreGui")
			local _ = CoreGui.Name
			
			return CoreGui
		end)
		
		return Success and Result ~= nil
	end
	
	local function getTextBoxWidthOffset(): number --[[ Line: 88 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Frame (copy), Size400 (copy), Tokens (copy)
		local A = 0
		
		if Frame.iconLeading then
			A = A - Size400 - Tokens.Gap.Small * 2
		end
		if Frame.iconButton then
			A = A - Size400 - Tokens.Gap.Small * 2
		end
		return A
	end
	
	local function onTextChange(p1)
		-- upvalues: Frame (copy)
		if p1 == nil then
			Frame.onChange("")
		else
			Frame.onChange(p1.Text)
		end
	end
	
	local function onFocusGained()
		-- upvalues: Frame (copy), UseRefResult (copy), UseStateResult2_1 (copy)
		if Frame.disabled and UseRefResult.current then
			UseRefResult.current:ReleaseFocus()
			
			return
		end
		UseStateResult2_1(true)
		
		if Frame.onFocusGained then
			Frame.onFocusGained()
		end
	end
	
	local function onFocusLost()
		-- upvalues: UseStateResult2_1 (copy)
		UseStateResult2_1(false)
	end
	
	local CreateElementFunction3 = ReactModule.createElement
	local Str = "Frame"
	local Data = {
		BackgroundTransparency = 1,
		Size = UDim2.new(if Frame.width == nil then Config.width else Frame.width, UDim.new(0, 0)),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = Frame.LayoutOrder
	}
	local Data1 = {
		Layout = ReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, Tokens.Size.Size_100)
		}),
		InputLabel = if Frame.label then ReactModule.createElement(InputLabelModule, {
			LayoutOrder = 1,
			text = Frame.label,
			required = Frame.required
		}) else nil
	}
	local CreateElementFunction = ReactModule.createElement
	local Str1 = "CanvasGroup"
	local Properties = {
		BackgroundTransparency = 1,
		LayoutOrder = 2,
		Size = UDim2.new(1, 0, 0, Tokens.Size.Size_1200),
		GroupTransparency = if Frame.disabled then 0.68 else 0
	}
	local T = {}
	local CreateElementFunction4 = ReactModule.createElement
	local Str2 = "ImageButton"
	local Map = {
		Size = UDim2.new(1, -ScaledCeiledStandard, 1, -ScaledCeiledStandard),
		Position = UDim2.new(0, ScaledCeiledStandard / 2, 0, ScaledCeiledStandard / 2),
		BackgroundTransparency = 1,
		Selectable = not Frame.disabled,
		Image = "",
		SelectionImageObject = UseCursorModuleResult,
		[ReactModule.Event.Activated] = function()
			-- upvalues: UseRefResult (copy)
			if UseRefResult.current then
				UseRefResult.current:CaptureFocus()
			end
		end,
		[ReactModule.Event.MouseEnter] = function()
			-- upvalues: UseStateResult2 (copy)
			UseStateResult2(true)
		end,
		[ReactModule.Event.MouseLeave] = function()
			-- upvalues: UseStateResult2 (copy)
			UseStateResult2(false)
		end
	}
	local Data2 = {
		Corner = ReactModule.createElement("UICorner", { CornerRadius = UDim.new(0, Tokens.Radius.Medium) }),
		Border = ReactModule.createElement("UIStroke", {
			Color = if Frame.error then Tokens.Color.ActionAlert.Border.Color3 else Tokens.Color.Stroke.Emphasis.Color3,
			Transparency = if Frame.error then Tokens.Color.ActionAlert.Border.Transparency elseif UseStateResult1 then 0 else Tokens.Color.Stroke.Emphasis.Transparency,
			Thickness = Standard
		})
	}
	local CreateElementFunction2 = ReactModule.createElement
	local Str3 = "Frame"
	local Properties1 = {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, -ScaledCeiledThick, 1, -ScaledCeiledThick),
		Position = UDim2.new(0, ScaledCeiledThick / 2, 0, ScaledCeiledThick / 2)
	}
	local Data3 = {
		Corner = ReactModule.createElement("UICorner", {
			CornerRadius = UDim.new(0, Tokens.Radius.Medium - ScaledCeiledThick / 2)
		}),
		Focus = if Frame.disabled or not UseStateResult and not UseStateResult1 then nil else ReactModule.createElement("UIStroke", {
			Transparency = 0.88,
			Color = Tokens.Color.Stroke.Emphasis.Color3,
			Thickness = Thick1
		}),
		Padding = ReactModule.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, Tokens.Size.Size_300),
			PaddingRight = UDim.new(0, Tokens.Size.Size_300)
		}),
		Layout = ReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, Tokens.Gap.Small * 2)
		}),
		IconLeading = if Frame.iconLeading then ReactModule.createElement(ImageSetComponentModule.Label, {
			BackgroundTransparency = 1,
			LayoutOrder = 1,
			Image = Frame.iconLeading,
			Size = UDim2.new(0, Size400, 0, Size400),
			ImageColor3 = Tokens.Color.Content.Muted.Color3,
			ImageTransparency = Tokens.Color.Content.Muted.Transparency
		}) else nil
	}
	local CreateElementFunction1 = ReactModule.createElement
	local Str4 = "TextBox"
	local Label = { ref = UseRefResult, Text = Frame.text }
	local Success, Result = pcall(function()
		local CoreGui = game:GetService("CoreGui")
		local _ = CoreGui.Name
		
		return CoreGui
	end)
	
	if Success then
		Success = Result ~= nil
	end
	Label.TextInputType = Success and Frame.textInputType or nil
	Label.ClearTextOnFocus = false
	local NewFunction = UDim2.new
	local A = 1
	Label.Size = NewFunction(A, getTextBoxWidthOffset(), 1, 0)
	Label.TextEditable = not Frame.disabled
	Label.BackgroundTransparency = 1
	Label.TextXAlignment = Enum.TextXAlignment.Left
	Label.TextYAlignment = Enum.TextYAlignment.Center
	Label.FontFace = NormalizeFontFaceFunction(Tokens.Typography.BodyLarge.Font)
	Label.OpenTypeFeatures = if UIBloxConfigModule.enableOpenTypeSupport and Frame.openTypeFeatures then Frame.openTypeFeatures else nil
	Label.TextSize = Tokens.Typography.BodyLarge.FontSize
	Label.LineHeight = 1
	Label.TextColor3 = Tokens.Color.Content.Emphasis.Color3
	Label.TextTransparency = Tokens.Color.Content.Emphasis.Transparency
	Label.PlaceholderText = Frame.placeholder
	Label.PlaceholderColor3 = Tokens.Color.Content.Default.Color3
	Label.ClipsDescendants = true
	Label.Selectable = false
	Label.LayoutOrder = 2
	Label[ReactModule.Event.Focused] = onFocusGained
	Label[ReactModule.Event.FocusLost] = onFocusLost
	Label[ReactModule.Change.Text] = onTextChange
	Data3.TextBox = CreateElementFunction1(Str4, Label)
	Data3.IconButton = if Frame.iconButton then ReactModule.createElement(ImageSetComponentModule.Button, {
		BackgroundTransparency = 1,
		Image = Frame.iconButton,
		Size = UDim2.new(0, Size400, 0, Size400),
		ImageColor3 = Tokens.Color.Content.Muted.Color3,
		Selectable = not Frame.disabled,
		SelectionImageObject = UseCursorModuleResult1,
		LayoutOrder = 3,
		[ReactModule.Event.Activated] = if Frame.disabled then nil else Frame.onButtonPress
	}) else nil
	Data2.BorderFrame = CreateElementFunction2(Str3, Properties1, Data3)
	T.Input = CreateElementFunction4(Str2, Map, Data2)
	Data1.InputCanvas = CreateElementFunction(Str1, Properties, T)
	Data1.HelperText = if Frame.hint then ReactModule.createElement(HelperTextModule, { LayoutOrder = 3, text = Frame.hint, error = Frame.error }) else nil
	
	return CreateElementFunction3(Str, Data, Data1)
end