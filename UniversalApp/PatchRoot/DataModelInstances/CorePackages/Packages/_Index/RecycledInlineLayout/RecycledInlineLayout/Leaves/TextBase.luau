-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 9.8ms ]]

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local ReactModule = require(RecycledInlineLayout.Parent.React)
local RichTextModule = require(RecycledInlineLayout.Utils.RichText)
local SplitTextModule = require(RecycledInlineLayout.Utils.SplitText)
local _ = require(RecycledInlineLayout.Types)
local GetFontFaceModule = require(RecycledInlineLayout.Utils.getFontFace)

local function fontSizeOf(p1) --[[ Line: 15 | Recovered 4 calls inlined by the compiler ]]
	return if p1.fontStyle and p1.fontStyle.FontSize then p1.fontStyle.FontSize else 16
end

local function measureString(p1, p2, p3)
	-- upvalues: GetFontFaceModule (copy), RichTextModule (copy), fontSizeOf (copy)
	local FontFaceModule = GetFontFaceModule(p1.fontStyle)
	local FontSizeOfResult = fontSizeOf(p1)
	
	if RichTextModule.hasTags(p1.EngineTags) then
		return p3.measureText(RichTextModule.format(p2, p1.EngineTags), FontFaceModule, FontSizeOfResult, true)
	else
		return p3.measureText(p2, FontFaceModule, FontSizeOfResult)
	end
end

local function foundationTextPadding(FontStyle, Tokens) --[[ Line: 35 | Recovered 2 calls inlined by the compiler ]]
	local FontStyle1 = if FontStyle and FontStyle.FontSize and FontStyle.LineHeight then FontStyle else Tokens and (Tokens.Typography and Tokens.Typography.BodyLarge)
	
	return if FontStyle1 == nil or FontStyle1.FontSize == nil or FontStyle1.LineHeight == nil then 0 else FontStyle1.FontSize * (FontStyle1.LineHeight - 1) / 2
end

local function withText(Tbl, Replaced) --[[ Line: 57 | Recovered 4 calls inlined by the compiler ]]
	local Copy = table.clone(Tbl)
	Copy.Text = Replaced
	
	return Copy
end

local _Font = Font.fromEnum(Enum.Font.BuilderSans)

local function withDefaultColor(p1, p2)
	local Default = p2.Color.Content.Default
	
	return p1:map(function(p3)
		-- upvalues: Default (copy)
		return {
			Color3 = if p3 and p3.Color3 ~= nil then p3.Color3 else Default.Color3,
			Transparency = if p3 and p3.Transparency ~= nil then p3.Transparency else Default.Transparency
		}
	end)
end

local function fontFaceOf(p1)
	-- upvalues: GetFontFaceModule (copy), _Font (copy)
	return p1:map(function(p2)
		-- upvalues: GetFontFaceModule (upval), _Font (upval)
		return GetFontFaceModule(p2) or _Font
	end)
end

local function fontSizeBinding(p1)
	return p1:map(function(p2)
		return if p2 and p2.FontSize then p2.FontSize else 16
	end)
end

local function lineHeightOf(p1)
	return if p1.fontStyle and p1.fontStyle.LineHeight then p1.fontStyle.LineHeight else 1
end

local function colorHex(p1): string
	return string.format("#%02X%02X%02X", math.round(p1.R * 255), math.round(p1.G * 255), (math.round(p1.B * 255)))
end

local function strokeTag(StrokeStyle, StrokeThickness)
	if StrokeStyle == nil then
		return nil
	end
	local Attributes = {
		thickness = tostring(StrokeThickness or 1),
		transparency = tostring(StrokeStyle.Transparency or 0)
	}
	
	if StrokeStyle.Color3 ~= nil then
		local StrokeStyleColor3 = StrokeStyle.Color3
		Attributes.color = string.format("#%02X%02X%02X", math.round(StrokeStyleColor3.R * 255), math.round(StrokeStyleColor3.G * 255), (math.round(StrokeStyleColor3.B * 255)))
	end
	return { name = "stroke", attributes = Attributes }
end

local function content(p1, EngineTags, p2)
	-- upvalues: RichTextModule (copy)
	local FormatResult = if RichTextModule.hasTags(EngineTags) then RichTextModule.format(p1, EngineTags) else RichTextModule.escape(p1)
	
	if p2 ~= nil then
		FormatResult = `{RichTextModule.openTag(p2)}{FormatResult}</stroke>`
	end
	return FormatResult
end

local function markup(p1, p2)
	-- upvalues: strokeTag (copy), content (copy), GetFontFaceModule (copy), _Font (copy), RichTextModule (copy), fontSizeOf (copy)
	local StrokeTagResult = if p2.strokeStyle == nil then strokeTag(p1.strokeStyle, p1.strokeThickness) else nil
	local ContentResult = content(p1.Text or "", p1.EngineTags, StrokeTagResult)
	local FontFaceModule = GetFontFaceModule(p1.fontStyle) or _Font
	local FontFaceModule1 = GetFontFaceModule(p2.fontStyle) or _Font
	
	if FontFaceModule.Style == Enum.FontStyle.Italic and FontFaceModule1.Style ~= Enum.FontStyle.Italic then
		ContentResult = `<i>{ContentResult}</i>`
	end
	local Attributes = {}
	
	if FontFaceModule.Family ~= FontFaceModule1.Family then
		Attributes.family = FontFaceModule.Family
	end
	if FontFaceModule.Weight ~= FontFaceModule1.Weight then
		Attributes.weight = tostring(FontFaceModule.Weight.Value)
	end
	if fontSizeOf(p1) ~= fontSizeOf(p2) then
		Attributes.size = tostring(fontSizeOf(p1))
	end
	local TextStyle = p1.textStyle or {}
	local TextStyle1 = p2.textStyle or {}
	
	if TextStyle.Color3 ~= nil and TextStyle.Color3 ~= TextStyle1.Color3 then
		local TextStyleColor3 = TextStyle.Color3
		Attributes.color = string.format("#%02X%02X%02X", math.round(TextStyleColor3.R * 255), math.round(TextStyleColor3.G * 255), (math.round(TextStyleColor3.B * 255)))
	end
	local Transparency = TextStyle.Transparency or 0
	
	if Transparency ~= (TextStyle1.Transparency or 0) then
		Attributes.transparency = tostring(Transparency)
	end
	if next(Attributes) ~= nil then
		ContentResult = `{RichTextModule.openTag({ name = "font", attributes = Attributes })}{ContentResult}</font>`
	end
	return ContentResult
end

local function isItalic(p1): boolean --[[ Line: 247 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GetFontFaceModule (copy), _Font (copy)
	return (GetFontFaceModule(p1.fontStyle) or _Font).Style == Enum.FontStyle.Italic
end

local function hasColor(p1): boolean --[[ Line: 252 | Recovered 1 call inlined by the compiler ]]
	return p1.textStyle ~= nil and p1.textStyle.Color3 ~= nil
end

local function firstWhere(Entry, Callback)
	for _, Value in Entry do
		if Callback(Value) then
			return Value
		end
	end
	return Entry[1]
end

local function base(Entry)
	-- upvalues: GetFontFaceModule (copy), _Font (copy), isItalic (copy), hasColor (copy)
	local T = {}
	
	local function v60(p1): boolean --[[ Line: 270 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: GetFontFaceModule (upval), _Font (upval), isItalic (upval)
		return not isItalic(p1)
	end
	
	local Flag = false
	local Value1 = nil
	
	for _, Value in Entry do
		if v60(Value) then
			Value1 = Value
			Flag = true
			break
		end
	end
	if not Flag then
		Value1 = Entry[1]
	end
	T.fontStyle = Value1.fontStyle
	
	local function v63(p1): boolean --[[ Line: 273 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: hasColor (upval)
		return not hasColor(p1)
	end
	local Value2 = nil
	
	for _, Value in Entry do
		if v63(Value) then
			Value2 = Value
			T.textStyle = Value2.textStyle
			T.strokeStyle = Entry[1].strokeStyle
			T.strokeThickness = Entry[1].strokeThickness
			
			return T
		end
	end
	Value2 = Entry[1]
	T.textStyle = Value2.textStyle
	T.strokeStyle = Entry[1].strokeStyle
	T.strokeThickness = Entry[1].strokeThickness
	
	return T
end

return {
	createMerge = function(Label)
		-- upvalues: lineHeightOf (copy), markup (copy), base (copy)
		return {
			canMerge = function(): boolean
				return true
			end,
			labelKey = lineHeightOf,
			markup = markup,
			base = base,
			sharedOnly = { "strokeStyle", "strokeThickness" },
			label = Label
		}
	end,
	measure = function(p1, p2)
		-- upvalues: measureString (copy)
		return measureString(p1, p1.Text or "", p2)
	end,
	measureFoundationText = function(p1, p2): Vector2
		-- upvalues: measureString (copy), foundationTextPadding (copy)
		local FontStyle = p1.fontStyle
		local Tokens = p2.tokens
		
		return measureString(p1, p1.Text or "", p2) + Vector2.new(0, foundationTextPadding(FontStyle, Tokens) * 2)
	end,
	withFoundationPadding = function(p1, p2, p3): Vector2
		-- upvalues: foundationTextPadding (copy)
		local Tokens = p3.tokens
		
		return p1 + Vector2.new(0, foundationTextPadding(p2, Tokens) * 2)
	end,
	split = function(Symbol, p1, p2, p3)
		-- upvalues: SplitTextModule (copy), measureString (copy), withText (copy)
		local SplitResult, SplitResult2 = SplitTextModule.split(if p2 then SplitTextModule.SplitBy.Symbol else Symbol.SplitBy or SplitTextModule.SplitBy.Word, function(p4)
			-- upvalues: measureString (upval), Symbol (copy), p3 (copy)
			return measureString(Symbol, p4, p3).X
		end, Symbol.Text or "", p1)
		
		if SplitResult2 == nil then
			return Symbol, nil
		else
			local WithTextResult = withText(Symbol, SplitResult)
			
			return WithTextResult, withText(Symbol, SplitResult2)
		end
	end,
	trimStart = function(p1)
		-- upvalues: withText (copy)
		local Text = p1.Text or ""
		local Replaced = string.gsub(Text, "^%s+", "")
		
		if Replaced == "" then
			return nil
		elseif Replaced == Text then
			return p1
		else
			return withText(p1, Replaced)
		end
	end,
	trimEnd = function(p1)
		-- upvalues: withText (copy)
		local Text = p1.Text or ""
		local Replaced = string.gsub(Text, "%s+$", "")
		
		if Replaced == Text then
			return p1
		else
			return withText(p1, Replaced)
		end
	end,
	styleProps = function(p1, p2)
		-- upvalues: GetFontFaceModule (copy), _Font (copy)
		local FontStyle = p1.fontStyle
		local Default = p2.Color.Content.Default
		local MapResult = p1.textStyle:map(function(p3)
			-- upvalues: Default (copy)
			return {
				Color3 = if p3 and p3.Color3 ~= nil then p3.Color3 else Default.Color3,
				Transparency = if p3 and p3.Transparency ~= nil then p3.Transparency else Default.Transparency
			}
		end)
		
		return {
			TextColor3 = MapResult:map(function(p3)
				return p3.Color3
			end),
			TextTransparency = MapResult:map(function(p3)
				return p3.Transparency
			end),
			FontFace = FontStyle:map(function(p3)
				-- upvalues: GetFontFaceModule (upval), _Font (upval)
				return GetFontFaceModule(p3) or _Font
			end),
			TextSize = FontStyle:map(function(p3)
				return if p3 and p3.FontSize then p3.FontSize else 16
			end),
			LineHeight = FontStyle:map(function(p3)
				return if p3 and p3.LineHeight then p3.LineHeight else 1
			end),
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Center
		}
	end,
	foundationProps = function(p1, p2)
		-- upvalues: GetFontFaceModule (copy), _Font (copy)
		local FontStyle = p1.fontStyle
		local Default = p2.Color.Content.Default
		
		return {
			fontStyle = {
				Font = FontStyle:map(function(p3)
					-- upvalues: GetFontFaceModule (upval), _Font (upval)
					return GetFontFaceModule(p3) or _Font
				end),
				FontSize = FontStyle:map(function(p3)
					return if p3 and p3.FontSize then p3.FontSize else 16
				end)
			},
			textStyle = p1.textStyle:map(function(p3)
				-- upvalues: Default (copy)
				return {
					Color3 = if p3 and p3.Color3 ~= nil then p3.Color3 else Default.Color3,
					Transparency = if p3 and p3.Transparency ~= nil then p3.Transparency else Default.Transparency
				}
			end),
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Center
		}
	end,
	useLineHeight = function(p1)
		-- upvalues: ReactModule (copy)
		local UseRefResult = ReactModule.useRef(nil)
		ReactModule.useLayoutEffect(function()
			-- upvalues: UseRefResult (copy), p1 (copy), ReactModule (upval)
			local function apply(p2) --[[ Line: 160 | Recovered 1 call inlined by the compiler ]]
				-- upvalues: UseRefResult (upval)
				local Current = UseRefResult.current
				
				if Current ~= nil then
					Current.LineHeight = if p2 and p2.LineHeight then p2.LineHeight else 1
				end
			end
			
			local Value = p1:getValue()
			apply(Value)
			return ReactModule.__subscribeToBinding(p1, apply)
		end, { p1 })
		
		return UseRefResult
	end
}