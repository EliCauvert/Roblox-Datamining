-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local Markdown = script:FindFirstAncestor("Markdown")
local MarkdownCoreModule = require(Markdown.Parent.MarkdownCore)
local _ = require(Markdown.Types)
local ProcessSoftBreaksModule = require(Markdown.Utils.processSoftBreaks)
local InlineEngineTag = MarkdownCoreModule.Enums.InlineEngineTag
local _Font = Font.fromEnum(Enum.Font.BuilderSans)
local Frozen = table.freeze({ name = InlineEngineTag.STRIKE })
local Frozen1 = table.freeze({ name = InlineEngineTag.UNDERLINE })
local Frozen2 = table.freeze({ Frozen })
local Frozen3 = table.freeze({ Frozen1 })
local Frozen4 = table.freeze({ Frozen, Frozen1 })

local function engineTags(p1) --[[ Line: 22 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Frozen4 (copy), Frozen2 (copy), Frozen3 (copy)
	return if p1.strike and p1.underline then Frozen4 elseif p1.strike then Frozen2 elseif p1.underline then Frozen3 else nil
end

local function styledFont(p1, p2)
	-- upvalues: _Font (copy)
	local p3 = p1 or _Font
	
	return Font.new(p3.Family, if p2.bold then Enum.FontWeight.Bold else p3.Weight, if p2.italic then Enum.FontStyle.Italic else p3.Style)
end

local Flag = false

return {
	text = function(p1, p2, p3, p4, p5)
		-- upvalues: ProcessSoftBreaksModule (copy), _Font (copy), Frozen4 (copy), Frozen2 (copy), Frozen3 (copy), engineTags (copy)
		local p6 = p4 or _Font
		local Data = {
			Text = ProcessSoftBreaksModule(p2.text),
			fontStyle = {
				Font = Font.new(p6.Family, if p3.bold then Enum.FontWeight.Bold else p6.Weight, if p3.italic then Enum.FontStyle.Italic else p6.Style),
				FontSize = p3.textSize
			},
			textStyle = { Color3 = p5, Transparency = p3.transparency }
		}
		
		if p3.selectable then
			return p1.SelectableText(Data)
		else
			Data.EngineTags = engineTags(p3)
			
			return p1.Text(Data)
		end
	end,
	link = function(p1, HardBreaks, OnActivated)
		local HardBreaks1 = {}
		
		for _, HardBreak in HardBreaks do
			if p1.isElement(HardBreak) and HardBreak ~= p1.HardBreak then
				table.insert(HardBreaks1, HardBreak)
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