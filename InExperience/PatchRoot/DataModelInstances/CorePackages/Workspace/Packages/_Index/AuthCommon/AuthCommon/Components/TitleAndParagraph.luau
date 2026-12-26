-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local RoactModule = require(Parent.Roact)
local _ = require(Parent.React)
local RoactRoduxModule = require(Parent.RoactRodux)
local WithLocalizationFunction = require(Parent.Localization).withLocalization
local WithStyleFunction = require(Parent.UIBlox).Style.withStyle
local ArgCheckModule = require(Parent.ArgCheck)
local FitChildrenModule = require(AuthCommon.Components.FitChildren)
local FitTextLabelModule = require(AuthCommon.Components.FitTextLabel)
local FormFactor = require(Parent.FormFactor).Enums.FormFactor
local TitleAndParagraph = RoactModule.PureComponent:extend("TitleAndParagraph")
local RegisterAuditContentModule = require(AuthCommon.Components.RegisterAuditContent)
local SharedFlagsModule = require(Parent.SharedFlags)
local GetFFlagEnableAuditForSinglePageSignUpFunction = SharedFlagsModule.GetFFlagEnableAuditForSinglePageSignUp
local GetFFlagEnableAuditForSsoFunction = SharedFlagsModule.GetFFlagEnableAuditForSso
TitleAndParagraph.defaultProps = {
	layoutOrder = 0,
	textXAlignment = Enum.TextXAlignment.Left,
	paragraphTextKeys = {},
	paragraphTextArgs = {}
}

function TitleAndParagraph.init(p1)
	p1.parametersCache = {}
end

function TitleAndParagraph.getCachedParameters(p1, p2, List)
	if type(List) ~= "table" then
		return nil
	end
	local Parameters = p1.parametersCache[p2]
	
	if Parameters then
		return Parameters
	end
	local T = {}
	
	for i, Value in pairs(List) do
		if type(i) == "string" then
			T[i] = tostring(Value)
		end
	end
	p1.parametersCache[p2] = T
	
	return T
end

local function v12(p3): string --[[ Line: 79 | Recovered 2 calls inlined by the compiler ]]
	return "paragraphText" .. tostring(p3)
end

local function v13(p3): string --[[ Line: 86 | Recovered 2 calls inlined by the compiler ]]
	return "paragraphTextTemplate" .. tostring(p3)
end

function TitleAndParagraph.render(p3)
	-- upvalues: ArgCheckModule (copy), GetFFlagEnableAuditForSsoFunction (copy), GetFFlagEnableAuditForSinglePageSignUpFunction (copy), WithLocalizationFunction (copy), WithStyleFunction (copy), FormFactor (copy), RoactModule (copy), FitTextLabelModule (copy), FitChildrenModule (copy), RegisterAuditContentModule (copy), v12 (copy), v13 (copy)
	local Props = p3.props
	local FormFactor1 = Props.formFactor
	local LayoutOrder = Props.layoutOrder
	local TitleTextKey = Props.titleTextKey
	local ParagraphTextKeys = Props.paragraphTextKeys
	local Width = Props.width
	local TextXAlignment = Props.textXAlignment
	ArgCheckModule.isType(ParagraphTextKeys, "table", "TitleAndParagraph expects paragraphTextKeys to be a table.")
	local _UDim2 = UDim2.new(1, 0, 0, 0)
	
	if Width then
		_UDim2 = UDim2.new(0, Width, 0, 0)
	end
	local Data = { titleText = TitleTextKey }
	
	for i, ParagraphTextKey in ipairs(ParagraphTextKeys) do
		Data[v12(i)] = ParagraphTextKey
		
		if GetFFlagEnableAuditForSsoFunction() and GetFFlagEnableAuditForSinglePageSignUpFunction() and Props.enableAuditContentCapture and type(ParagraphTextKey) == "table" then
			Data[v13(i)] = ParagraphTextKey[1]
		end
	end
	if not GetFFlagEnableAuditForSsoFunction() and GetFFlagEnableAuditForSinglePageSignUpFunction() and Props.enableAuditContentCapture then
		Data.verificationLinkingTextTemplate = "Authentication.SignUp.Description.VerificationLinkingText.VariableButtonName"
	end
	return WithLocalizationFunction(Data)(function(p4)
		-- upvalues: WithStyleFunction (upval), FormFactor1 (copy), FormFactor (upval), RoactModule (upval), FitTextLabelModule (upval), TextXAlignment (copy), FitChildrenModule (upval), ParagraphTextKeys (copy), GetFFlagEnableAuditForSinglePageSignUpFunction (upval), Props (copy), RegisterAuditContentModule (upval), GetFFlagEnableAuditForSsoFunction (upval), p3 (copy), LayoutOrder (copy), _UDim2 (ref), v12 (upval), v13 (upval)
		return WithStyleFunction(function(p5)
			-- upvalues: FormFactor1 (upval), FormFactor (upval), RoactModule (upval), p4 (copy), FitTextLabelModule (upval), TextXAlignment (upval), FitChildrenModule (upval), ParagraphTextKeys (upval), GetFFlagEnableAuditForSinglePageSignUpFunction (upval), Props (upval), RegisterAuditContentModule (upval), GetFFlagEnableAuditForSsoFunction (upval), p3 (upval), LayoutOrder (upval), _UDim2 (upval), v12 (upval), v13 (upval)
			local ScaledBaseSize = p5.Font.BaseSize * p5.Font.Title.RelativeSize
			local TitleFont = p5.Font.Title.Font
			local Offset = 12
			local ScaledBaseSize1 = p5.Font.BaseSize * p5.Font.Body.RelativeSize
			local BodyFont = p5.Font.Body.Font
			
			if FormFactor1 == FormFactor.COMPACT then
				ScaledBaseSize = p5.Font.BaseSize * p5.Font.Title.RelativeMinSize
				Offset = 5
				ScaledBaseSize1 = p5.Font.BaseSize * p5.Font.Body.RelativeMinSize
			end
			local LayoutOrder1 = 0
			local Elements = {
				Layout = RoactModule.createElement("UIListLayout", {
					FillDirection = Enum.FillDirection.Vertical,
					SortOrder = Enum.SortOrder.LayoutOrder,
					Padding = UDim.new(0, Offset)
				}),
				Title = p4.titleText and RoactModule.createElement(FitTextLabelModule, {
					BorderSizePixel = 0,
					BackgroundTransparency = 1,
					TextWrapped = true,
					LayoutOrder = LayoutOrder1,
					TextXAlignment = TextXAlignment,
					TextYAlignment = Enum.TextYAlignment.Top,
					Text = p4.titleText,
					TextSize = ScaledBaseSize,
					Font = TitleFont,
					TextColor3 = p5.Theme.SystemPrimaryDefault.Color,
					TextTransparency = p5.Theme.SystemPrimaryDefault.Transparency,
					Size = UDim2.new(1, 0, 0, 0),
					fitAxis = FitChildrenModule.FitAxis.Height
				})
			}
			
			for i, ParagraphTextKey in ipairs(ParagraphTextKeys) do
				LayoutOrder1 += 1
				local Str: string = v12(i)
				local Text = p4[Str]
				Elements[Str] = RoactModule.createElement(FitTextLabelModule, {
					BorderSizePixel = 0,
					BackgroundTransparency = 1,
					TextWrapped = true,
					LayoutOrder = LayoutOrder1,
					TextXAlignment = TextXAlignment,
					TextYAlignment = Enum.TextYAlignment.Top,
					Text = Text,
					TextSize = ScaledBaseSize1,
					Font = BodyFont,
					TextColor3 = p5.Theme.TextDefault.Color,
					TextTransparency = p5.Theme.TextDefault.Transparency,
					Size = UDim2.new(1, 0, 0, 0),
					fitAxis = FitChildrenModule.FitAxis.Height
				})
				
				if GetFFlagEnableAuditForSinglePageSignUpFunction() and Props.enableAuditContentCapture and RegisterAuditContentModule and Text then
					local Text1 = "AuditContent_" .. Str
					local ParagraphTextKeyEntry = if type(ParagraphTextKey) == "table" then ParagraphTextKey[1] else ParagraphTextKey
					local VerificationLinkingTextTemplate = if type(ParagraphTextKey) == "table" then if GetFFlagEnableAuditForSsoFunction() then p4[v13(i)] else p4.verificationLinkingTextTemplate else Text
					Elements[Text1] = RoactModule.createElement(RegisterAuditContentModule, {
						translationKey = ParagraphTextKeyEntry,
						translatedSourceString = VerificationLinkingTextTemplate,
						parameters = p3:getCachedParameters(Text1, ParagraphTextKey)
					})
				end
			end
			return RoactModule.createElement(FitChildrenModule.FitFrame, {
				BorderSizePixel = 0,
				BackgroundTransparency = 1,
				LayoutOrder = LayoutOrder,
				Size = _UDim2,
				fitAxis = FitChildrenModule.FitAxis.Height
			}, Elements)
		end)
	end)
end

return (RoactRoduxModule.connect(function(p4, _)
	return { formFactor = p4.FormFactor }
end)(TitleAndParagraph))