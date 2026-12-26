-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local TextService = game:GetService("TextService")
local Module = { PADDING = Vector2.new(2, 2) }

function Module.GetTextBounds(String1, p1, FontSize, Vector)
	-- upvalues: TextService (copy), Module (copy)
	return TextService:GetTextSize(String1, FontSize, p1, Vector) + Module.PADDING
end

function Module.GetTextWidth(p1, p2, p3)
	-- upvalues: Module (copy)
	return Module.GetTextBounds(p1, p2, p3, Vector2.new(10000, 10000)).X
end

function Module.GetTextHeight(p1, p2, p3, X)
	-- upvalues: Module (copy)
	return Module.GetTextBounds(p1, p2, p3, Vector2.new(X, 10000)).Y
end

function Module.Truncate(Text: string, p1, TextSize, X, p2): string
	-- upvalues: Module (copy)
	local p3 = p2 or ""
	
	if X < Module.GetTextWidth(Text, p1, TextSize) then
		local Str = ""
		
		for _, Value in utf8.graphemes(Text) do
			local Text1 = string.sub(Text, 1, Value) .. p3
			
			if X < Module.GetTextWidth(Text1, p1, TextSize) then
				return Str
			end
			Str = Text1
		end
		return ""
	else
		return Text
	end
end

function Module.TruncateTextLabel(Frame, p4)
	-- upvalues: Module (copy)
	Frame.Text = Module.Truncate(Frame.Text, Frame.Font, Frame.TextSize, Frame.AbsoluteSize.X, p4)
end

function Module.Trim(Text: string): string
	if type(Text) ~= "string" then
		error(string.format("Text.Trim called on non-string type %s.", (type(Text))), 2)
	end
	return (Text:gsub("^%s*(.-)%s*$", "%1"))
end

function Module.RightTrim(Text: string): string
	if type(Text) ~= "string" then
		error(string.format("Text.RightTrim called on non-string type %s.", (type(Text))), 2)
	end
	return (Text:gsub("%s+$", ""))
end

function Module.LeftTrim(Text: string): string
	if type(Text) ~= "string" then
		error(string.format("Text.LeftTrim called on non-string type %s.", (type(Text))), 2)
	end
	return (Text:gsub("^%s+", ""))
end

function Module.SpaceNormalize(Text: string)
	if type(Text) ~= "string" then
		error(string.format("Text.SpaceNormalize called on non-string type %s.", (type(Text))), 2)
	end
	return (Text:gsub("%s+", " "):gsub("^%s+", ""):gsub("%s+$", ""))
end

function Module.Split(Text: string, Pattern: string)
	if type(Text) == "string" then
		if type(Pattern) == "string" then
			if Pattern == "" then
				error("Text.Split called with an empty pattern.", 2)
			end
		else
			error(string.format("Text.Split called with a pattern that is non-string type %s.", (type(Pattern))), 2)
		end
	else
		error(string.format("Text.Split called on non-string type %s.", (type(Text))), 2)
	end
	local Segments = {}
	local StartIndex = 1
	while true do
		local StartIndex1, EndIndex = string.find(Text, Pattern, StartIndex, true)
		if not StartIndex1 or not EndIndex then break end
		table.insert(Segments, (string.sub(Text, StartIndex, StartIndex1 - 1)))
		StartIndex = EndIndex + 1
	end
	table.insert(Segments, (string.sub(Text, StartIndex, (string.len(Text)))))
	
	return Segments
end

return Module