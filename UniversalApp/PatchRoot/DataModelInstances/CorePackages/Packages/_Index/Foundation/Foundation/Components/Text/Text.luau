local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local ReactIsModule = require(Parent.ReactIs)
local InteractableModule = require(Foundation.Components.Interactable)
local GuiObjectChildrenModule = require(Foundation.Utility.GuiObjectChildren)
local _ = require(Foundation.Components.Types)
local IndexBindableModule = require(Foundation.Utility.indexBindable)
local NormalizeFontFaceModule = require(Foundation.Utility.normalizeFontFace)
local UseDefaultTagsModule = require(Foundation.Utility.useDefaultTags)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local WithGuiObjectPropsModule = require(Foundation.Utility.withGuiObjectProps)
local UseStyleTagsModule = require(Foundation.Providers.Style.useStyleTags)
local FontScalesModule = require(script.Parent.FontScales)
local config = {
	AutoLocalize = false,
	AutoButtonColor = false,
	BorderSizePixel = 0,
	isDisabled = false
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), UseStyleTagsModule (copy), UseDefaultTagsModule (copy), ReactModule (copy), NormalizeFontFaceModule (copy), ReactIsModule (copy), FontScalesModule (copy), IndexBindableModule (copy), WithGuiObjectPropsModule (copy), InteractableModule (copy), GuiObjectChildrenModule (copy)
	local Label = nil
	local FontFace = nil
	local CResult = ReactCompilerRuntimeModule.c(17)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	Label = WithDefaultsModuleResult
	local HasOnStateChanged: boolean = Label.onStateChanged ~= nil or Label.onActivated ~= nil or Label.onSecondaryActivated ~= nil
	local GuiObjectDefaultsTextDefaultsTextSizeDefaultsTextColorDefaults: string = if Label.backgroundStyle == nil then "gui-object-defaults text-defaults text-size-defaults text-color-defaults" else "gui-object-defaults text-defaults text-size-defaults text-color-defaults x-default-transparency"
	local FontSize = Label.fontStyle and Label.fontStyle.FontSize
	local UseStyleTagsModuleResult = UseStyleTagsModule((UseDefaultTagsModule(Label.tag, if FontSize then GuiObjectDefaultsTextDefaultsTextSizeDefaultsTextColorDefaults .. " x-default-text-size" else GuiObjectDefaultsTextDefaultsTextSizeDefaultsTextColorDefaults)))
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Label (ref), NormalizeFontFaceModule (upval)
		return NormalizeFontFaceModule(if Label.fontStyle == nil then nil else Label.fontStyle.Font)
	end, { Label.fontStyle })
	FontFace = UseMemoResult
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: Label (ref), FontFace (ref), ReactIsModule (upval), FontScalesModule (upval)
		if Label.fontStyle == nil or Label.fontStyle.LineHeight == nil or Label.fontStyle.FontSize == nil or FontFace == nil then
			return 0
		else
			local FontScalesModuleEntry = FontScalesModule[if ReactIsModule.isBinding(FontFace) then FontFace:getValue().Family else FontFace.Family]
			
			return if FontScalesModuleEntry == nil then 0 else (Label.fontStyle.FontSize / FontScalesModuleEntry * (Label.fontStyle.LineHeight * FontScalesModuleEntry) - Label.fontStyle.FontSize) / 2
		end
	end, { FontFace, Label.fontStyle })
	
	if Label.padding == nil and UseMemoResult1 ~= 0 then
		Label.padding = Vector2.new(0, UseMemoResult1)
	end
	local TextButton: string = if HasOnStateChanged then "TextButton" else "TextLabel"
	local CResultEntry = CResult[7]
	local CResultEntry1 = CResult[8]
	local CResultEntry2 = CResult[9]
	
	if CResult[1] ~= Ref or CResult[2] ~= WithDefaultsModuleResult or CResult[3] ~= HasOnStateChanged or CResult[4] ~= UseStyleTagsModuleResult or CResult[5] ~= UseMemoResult or CResult[6] ~= TextButton then
		local Label1 = {
			AutoButtonColor = if TextButton == "TextButton" then Label.AutoButtonColor else nil,
			FontFace = FontFace,
			LineHeight = if Label.fontStyle == nil then nil else Label.fontStyle.LineHeight,
			OpenTypeFeatures = Label.OpenTypeFeatures,
			RichText = Label.RichText,
			Text = Label.Text
		}
		local TextColor3 = nil
		
		if Label.textStyle then
			local TextStyle = WithDefaultsModuleResult.textStyle
			local CResultEntry4 = CResult[11]
			
			if CResult[10] ~= TextStyle then
				CResultEntry4 = IndexBindableModule(Label.textStyle, "Color3")
				CResult[10] = TextStyle
				CResult[11] = CResultEntry4
			end
			TextColor3 = CResultEntry4
		else
			TextColor3 = nil
		end
		Label1.TextColor3 = TextColor3
		local TextTransparency = nil
		
		if Label.textStyle then
			local TextStyle = WithDefaultsModuleResult.textStyle
			local CResultEntry5 = CResult[13]
			
			if CResult[12] ~= TextStyle then
				CResultEntry5 = IndexBindableModule(Label.textStyle, "Transparency")
				CResult[12] = TextStyle
				CResult[13] = CResultEntry5
			end
			TextTransparency = CResultEntry5
		else
			TextTransparency = nil
		end
		Label1.TextTransparency = TextTransparency
		Label1.TextDirection = Label.TextDirection
		Label1.TextScaled = Label.TextScaled
		Label1.TextSize = if Label.fontStyle == nil then nil else Label.fontStyle.FontSize
		Label1.TextTruncate = Label.TextTruncate
		Label1.TextWrapped = Label.TextWrapped
		Label1.TextXAlignment = Label.TextXAlignment
		Label1.TextYAlignment = Label.TextYAlignment
		Label1.ref = Ref
		Label1[ReactModule.Tag] = UseStyleTagsModuleResult
		CResultEntry = WithGuiObjectPropsModule(Label, Label1)
		
		if HasOnStateChanged then
			CResultEntry1 = InteractableModule
			CResultEntry.component = TextButton
			CResultEntry.onActivated = Label.onActivated
			CResultEntry.onSecondaryActivated = Label.onSecondaryActivated
			CResultEntry.onStateChanged = Label.onStateChanged
			CResultEntry.stateLayer = Label.stateLayer
			CResultEntry.isDisabled = Label.isDisabled
			CResultEntry.cursor = Label.cursor
			CResultEntry2 = CResultEntry1
		else
			CResultEntry2 = TextButton
		end
		CResult[1] = Ref
		CResult[2] = WithDefaultsModuleResult
		CResult[3] = HasOnStateChanged
		CResult[4] = UseStyleTagsModuleResult
		CResult[5] = UseMemoResult
		CResult[6] = TextButton
		CResult[7] = CResultEntry
		CResult[8] = CResultEntry1
		CResult[9] = CResultEntry2
	end
	local Packed = table.pack(GuiObjectChildrenModule(Label))
	local CResultEntry3 = CResult[17]
	
	if CResult[14] ~= WithDefaultsModuleResult or CResult[15] ~= CResultEntry or CResult[16] ~= CResultEntry2 then
		CResultEntry3 = ReactModule.createElement(CResultEntry2, CResultEntry, table.unpack(Packed, 1, Packed.n))
		CResult[14] = WithDefaultsModuleResult
		CResult[15] = CResultEntry
		CResult[16] = CResultEntry2
		CResult[17] = CResultEntry3
	end
	return CResultEntry3
end))