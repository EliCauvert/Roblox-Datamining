-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.4ms ]]

local Parent = script:FindFirstAncestor("Components").Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local DashModule = require(Parent1.Dash)
local IsCliFunction = require(Parent1.MarkdownCore).Utils.isCli
local TextSplitByModule = require(Parent.Enums.TextSplitBy)
local SplitTextModule = require(Parent.Utils.SplitText)
local _ = require(Parent.Types)
local Escape = require(Parent1.MarkdownCore).Utils.Escape
local InlineElementTypeModule = require(Parent.Utils.InlineElementType)
local GetFontFaceModule = require(Parent.Utils.getFontFace)
local JoinFunction = DashModule.join
local T = {}

local function formatTextWithEngineTag(p1, p2): string
	-- upvalues: DashModule (copy)
	return `<{p2.name}{DashModule.reduce(p2.attributes, function(p3, Text: string, p4): string
		local Str: string = if string.find(Text, "\"") then "'" else "\""
		
		return `{p3} {p4}={Str}{Text}{Str}`
	end, "")}>{p1}</{p2.name}>`
end

local function getRichText(p1, p2)
	-- upvalues: Escape (copy), DashModule (copy)
	return (DashModule.reduce(p2, function(p3, p4): string
		-- upvalues: DashModule (upval)
		return `<{p4.name}{DashModule.reduce(p4.attributes, function(p5, Text: string, p6): string
			local Str: string = if string.find(Text, "\"") then "'" else "\""
			
			return `{p5} {p6}={Str}{Text}{Str}`
		end, "")}>{p3}</{p4.name}>`
	end, (Escape.escapeRichFormatting(p1))))
end

local Module = {}
Module.__index = Module
Module.__type = InlineElementTypeModule

function Module.new(Element, Props, MapProps)
	-- upvalues: Module (copy), DashModule (copy), TextSplitByModule (copy), Escape (copy)
	local Meta = setmetatable({}, Module)
	Meta.props = Props
	Meta.mapProps = MapProps or DashModule.identity
	Meta.Element = Element
	Meta.canForceSplit = Meta.splitBy ~= TextSplitByModule.Symbol
	Meta.splitBy = if Meta.props.SplitBy then Meta.props.SplitBy else TextSplitByModule.Word
	Meta.hasRichText = Meta.props.EngineTags ~= nil and next(Meta.props.EngineTags) ~= nil
	
	if Meta.hasRichText and Meta.props.Text then
		Meta.props = DashModule.assign(Meta.props, { Text = Escape.unescapeRichFormatting(Meta.props.Text) })
	end
	return Meta
end

function Module:_clone(p1)
	-- upvalues: Module (copy)
	return Module.new(self.Element, p1 or self.props, self.mapProps)
end

local TextService = game:GetService("TextService")

if IsCliFunction() then
	local Module1 = {}
	Module1.__index = Module1
	TextService = setmetatable({}, Module1)
	
	function Module1:GetTextBoundsAsync()
		return { X = 100 }
	end
end
function Module:getWidth()
	return self:_getWidth(self.props.Text)
end

function Module:_getWidth(Text)
	-- upvalues: GetFontFaceModule (copy), Escape (copy), DashModule (copy), TextService (ref), T (copy)
	local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
	GetTextBoundsParams.Font = GetFontFaceModule(self.props.fontStyle)
	GetTextBoundsParams.Size = self.props.fontStyle.FontSize
	GetTextBoundsParams.Text = Text
	
	if self.hasRichText then
		GetTextBoundsParams.Text = DashModule.reduce(self.props.EngineTags, function(p1, p2): string
			-- upvalues: DashModule (upval)
			return `<{p2.name}{DashModule.reduce(p2.attributes, function(p3, Text: string, p4): string
				local Str: string = if string.find(Text, "\"") then "'" else "\""
				
				return `{p3} {p4}={Str}{Text}{Str}`
			end, "")}>{p1}</{p2.name}>`
		end, (Escape.escapeRichFormatting(Text)))
		GetTextBoundsParams.RichText = true
	end
	local Success, Result = pcall(function()
		-- upvalues: TextService (upval), GetTextBoundsParams (copy)
		return TextService:GetTextBoundsAsync(GetTextBoundsParams).X
	end)
	
	if Success then
		return Result
	end
	if not T[GetTextBoundsParams.Text] then
		T[GetTextBoundsParams.Text] = true
		warn(`Failed to get width for the {GetTextBoundsParams.Text} in BaseTextElement`)
	end
	GetTextBoundsParams.RichText = false
	
	return TextService:GetTextBoundsAsync(GetTextBoundsParams).X
end

function Module:split(p1, p2)
	-- upvalues: SplitTextModule (copy), TextSplitByModule (copy), JoinFunction (copy)
	local SplitTextModuleResult, SplitTextModuleResult2 = SplitTextModule(if self.canForceSplit and p2 then TextSplitByModule.Symbol else self.splitBy, function(p3)
		-- upvalues: self (copy)
		return self:_getWidth(p3)
	end, self.props.Text, p1)
	local CloneResult = self:_clone(JoinFunction(self.props, { Text = SplitTextModuleResult }))
	
	if SplitTextModuleResult2 then
		return CloneResult, (self:_clone(JoinFunction(self.props, { Text = SplitTextModuleResult2:gsub("^%s*", "") })))
	else
		return CloneResult, nil
	end
end

function Module:trimStart()
	-- upvalues: JoinFunction (copy)
	local Text: string = self.props.Text
	
	if Text == nil then
		return self
	end
	local S = Text:gsub("^%s+", "")
	
	if S == "" then
		return nil
	elseif S == Text then
		return self
	else
		return self:_clone(JoinFunction(self.props, { Text = S }))
	end
end

function Module:render(Id, LayoutOrder)
	-- upvalues: Escape (copy), DashModule (copy), ReactModule (copy), JoinFunction (copy)
	local ReduceResult = if self.hasRichText and self.props.Text and self.props.EngineTags then DashModule.reduce(self.props.EngineTags, function(p1, p2): string
		-- upvalues: DashModule (upval)
		return `<{p2.name}{DashModule.reduce(p2.attributes, function(p3, Text: string, p4): string
			local Str: string = if string.find(Text, "\"") then "'" else "\""
			
			return `{p3} {p4}={Str}{Text}{Str}`
		end, "")}>{p1}</{p2.name}>`
	end, (Escape.escapeRichFormatting(self.props.Text))) else self.props.Text
	
	return ReactModule.createElement(self.Element, self.mapProps(JoinFunction(self.props, {
		id = Id,
		Text = ReduceResult,
		RichText = self.hasRichText,
		AutomaticSize = Enum.AutomaticSize.XY,
		LayoutOrder = LayoutOrder,
		key = tostring(LayoutOrder),
		EngineTags = DashModule.None
	})))
end

return Module