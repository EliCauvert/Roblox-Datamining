local Markdown = script:FindFirstAncestor("Markdown")
local _ = require(Markdown.Types)
local ProcessSoftBreaksModule = require(Markdown.Utils.processSoftBreaks)
local InlineEngineTag = require(Markdown.Parent.MarkdownCore).Enums.InlineEngineTag
local _Font = Font.fromEnum(Enum.Font.BuilderSans)
local Frozen = table.freeze({ name = InlineEngineTag.STRIKE })
local Frozen1 = table.freeze({ name = InlineEngineTag.UNDERLINE })
local Frozen2 = table.freeze({ Frozen })
local Frozen3 = table.freeze({ Frozen1 })
local Frozen4 = table.freeze({ Frozen, Frozen1 })

local function _(p1)
	-- upvalues: Frozen4 (copy), Frozen2 (copy), Frozen3 (copy)
	return if p1.strike and p1.underline then Frozen4 elseif p1.strike then Frozen2 elseif p1.underline then Frozen3 else nil
end

local _ = function(p1, p2)
	-- upvalues: _Font (copy)
	local P1 = p1 or _Font
	
	return Font.new(P1.Family, if p2.bold then Enum.FontWeight.Bold else P1.Weight, if p2.italic then Enum.FontStyle.Italic else P1.Style)
end

local Flag = false

return {
	text = function(p1, p2, p3, p4, p5)
		-- upvalues: ProcessSoftBreaksModule (copy), _Font (copy), Frozen4 (copy), Frozen2 (copy), Frozen3 (copy)
		local P6 = p4 or _Font
		local config = {
			Text = ProcessSoftBreaksModule(p2.text),
			fontStyle = {
				Font = Font.new(P6.Family, if p3.bold then Enum.FontWeight.Bold else P6.Weight, if p3.italic then Enum.FontStyle.Italic else P6.Style),
				FontSize = p3.textSize
			},
			textStyle = { Color3 = p5, Transparency = p3.transparency }
		}
		
		if p3.selectable then
			return p1.SelectableText(config)
		else
			config.EngineTags = if p3.strike and p3.underline then Frozen4 elseif p3.strike then Frozen2 elseif p3.underline then Frozen3 else nil
			
			return p1.Text(config)
		end
	end,
	link = function(p1, HardBreaks, OnActivated)
		local HardBreaks1 = {}
		
		for _, hardBreak in HardBreaks do
			if p1.isElement(hardBreak) and hardBreak ~= p1.HardBreak then
				table.insert(HardBreaks1, hardBreak)
			end
		end
		return p1.Link({ onActivated = OnActivated }, HardBreaks1)
	end,
	image = function(p2, Image, Width, Height, p3)
		-- upvalues: Flag (ref)
		if p3.tags ~= nil and not Flag then
			Flag = true
			warn("MarkdownViewer: imageStyles.tags isn't supported with RecycledInlineLayout and is ignored")
		end
		return p2.Image({
			Image = Image,
			Width = Width,
			Height = Height,
			ImageTransparency = p3.transparency,
			BackgroundColor3 = p3.backgroundColor3,
			BackgroundTransparency = p3.backgroundTransparency,
			ScaleType = p3.scaleType,
			ResampleMode = p3.resampleMode
		})
	end
}