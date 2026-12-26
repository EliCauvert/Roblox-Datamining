-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.7ms ]]

local Parent = script:FindFirstAncestor("NotificationsCommon").Parent
local Parent1 = script.Parent.Parent
local DependenciesModule = require(Parent1.dependencies)
local UseStyleFunction = DependenciesModule.UIBlox.Core.Style.useStyle
local _ = require(Parent1.type)
local Text = require(Parent.AppCommonLib).Text
local React = DependenciesModule.React
local _ = require(Parent.Foundation)
local EnableNotificationStyledTextUtf16Offsets = game:DefineFastFlag("EnableNotificationStyledTextUtf16Offsets", false)
local Methods = {
	highlight = function(Text): string
		return "<b>" .. Text .. "</b>"
	end,
	warning = function(Text): string
		return "<b>" .. Text .. "</b>"
	end
}

function utf8Sub(Text: string, StartIndex: number, EndIndex: number): string
	local OffsetResult = utf8.offset(Text, StartIndex)
	local OffsetResult1 = utf8.offset(Text, EndIndex + 1)
	
	return if OffsetResult == nil or OffsetResult1 == nil then string.sub(Text, StartIndex, EndIndex) else string.sub(Text, OffsetResult, OffsetResult1 - 1)
end

local function utf16IndexToCodepointIndex(p1, Offset): number
	local Total = 0
	local Count = 0
	
	for _, Value in utf8.codes(p1) do
		if Offset <= Total then break end
		Total += if Value > 65535 then 2 else 1
		Count += 1
	end
	return Count
end

local function formatString(p2)
	-- upvalues: EnableNotificationStyledTextUtf16Offsets (copy), Methods (copy), Text (copy), utf16IndexToCodepointIndex (copy)
	if EnableNotificationStyledTextUtf16Offsets then
		local Text2 = p2.text
		local Length = utf8.len(Text2)
		
		if Length == nil then
			return Text2
		end
		local StyledElements = p2.styledElements
		local List = {
			{ Position = 0, ReferenceCount = 0, Format = "highlight" },
			{
				ReferenceCount = 0,
				Format = "highlight",
				Position = Length
			}
		}
		
		if StyledElements then
			for _, StyledElement1 in pairs(StyledElements) do
				table.insert(List, {
					ReferenceCount = 1,
					Position = utf16IndexToCodepointIndex(Text2, StyledElement1.offset),
					Format = StyledElement1.styledElementType
				})
				table.insert(List, {
					ReferenceCount = -1,
					Position = utf16IndexToCodepointIndex(Text2, StyledElement1.offset + StyledElement1.length),
					Format = StyledElement1.styledElementType
				})
			end
		end
		table.sort(List, function(A, B): boolean
			return A.Position < B.Position
		end)
		local NewReferenceCounts = {}
		
		for Method3 in pairs(Methods) do
			NewReferenceCounts[Method3] = 0
		end
		local Text4 = ""
		
		for i2 = 1, #List - 1 do
			local Item = List[i2]
			local Item2 = List[i2 + 1]
			
			if Item.Format then
				local Format = Item.Format
				NewReferenceCounts[Format] += Item.ReferenceCount
			end
			if Item.Position ~= Item2.Position then
				local Utf8SubResult = utf8Sub(Text2, Item.Position + 1, Item2.Position)
				
				for i1, Method2 in pairs(Methods) do
					if NewReferenceCounts[i1] > 0 then
						Utf8SubResult = Method2(Utf8SubResult)
					end
				end
				Text4 ..= Utf8SubResult
			end
		end
		return Text.Trim(Text4)
	else
		local Text1 = p2.text .. " "
		local StyledElements = p2.styledElements
		local List = {
			{ Position = 0, ReferenceCount = 0, Format = "highlight" },
			{
				ReferenceCount = 0,
				Format = "highlight",
				Position = utf8.len(p2.text)
			}
		}
		
		if StyledElements then
			for _, StyledElement in pairs(StyledElements) do
				table.insert(List, {
					ReferenceCount = 1,
					Position = StyledElement.offset,
					Format = StyledElement.styledElementType
				})
				table.insert(List, {
					ReferenceCount = -1,
					Position = StyledElement.offset + StyledElement.length,
					Format = StyledElement.styledElementType
				})
			end
		end
		table.sort(List, function(A, B): boolean
			return A.Position < B.Position
		end)
		local NewReferenceCounts = {}
		
		for Method in pairs(Methods) do
			NewReferenceCounts[Method] = 0
		end
		local Text3 = ""
		
		for i = 1, #List - 1 do
			local Item = List[i]
			local Item1 = List[i + 1]
			
			if Item.Format then
				local Format = Item.Format
				NewReferenceCounts[Format] += Item.ReferenceCount
			end
			if Item.Position ~= Item1.Position then
				local Utf8SubResult = utf8Sub(Text1, Item.Position + 1, Item1.Position)
				
				for i3, Method1 in pairs(Methods) do
					if NewReferenceCounts[i3] > 0 then
						Utf8SubResult = Method1(Utf8SubResult)
					end
				end
				Text3 ..= Utf8SubResult
			end
		end
		return Text.Trim(Text3)
	end
end

return function(Label)
	-- upvalues: UseStyleFunction (copy), formatString (copy), React (copy)
	local UseStyleResult = UseStyleFunction()
	
	return React.createElement("TextLabel", {
		RichText = true,
		BackgroundTransparency = 1,
		TextWrapped = true,
		Text = if Label.Text then formatString(Label.Text) else "",
		TextColor3 = Label.TextColor3 or UseStyleResult.Theme.TextDefault.Color,
		TextTransparency = Label.TextTransparency or UseStyleResult.Theme.TextDefault.Transparency,
		Font = if Label.FontFace then nil else Label.Font or UseStyleResult.Font.Body.Font,
		FontFace = Label.FontFace,
		AutomaticSize = Label.AutomaticSize,
		Size = Label.Size,
		TextSize = Label.TextSize,
		Position = Label.Position,
		AnchorPoint = Label.AnchorPoint,
		TextXAlignment = Label.TextXAlignment,
		LayoutOrder = Label.LayoutOrder
	})
end