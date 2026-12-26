-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local DependenciesModule = require(Parent.dependencies)
local UseStyleFunction = DependenciesModule.UIBlox.Core.Style.useStyle
local _ = require(Parent.type)
local React = DependenciesModule.React
local _ = require(Parent1.Foundation)
local Methods = {
	highlight = function(Text): string
		return "<b>" .. Text .. "</b>"
	end
}

local function formatString(p1): string
	-- upvalues: Methods (copy)
	local Text: string = p1.text
	local StyledElements = p1.styledElements
	local List = {
		{ Position = 0, ReferenceCount = 0, Format = "highlight" },
		{
			ReferenceCount = 0,
			Format = "highlight",
			Position = #p1.text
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
	local Text1 = ""
	
	for i = 1, #List - 1 do
		local Item = List[i]
		local Item1 = List[i + 1]
		
		if Item.Format then
			local Format = Item.Format
			NewReferenceCounts[Format] += Item.ReferenceCount
		end
		if Item.Position ~= Item1.Position then
			local Segment = Text:sub(Item.Position + 1, Item1.Position)
			
			for i1, Method1 in pairs(Methods) do
				if NewReferenceCounts[i1] > 0 then
					Segment = Method1(Segment)
				end
			end
			Text1 ..= Segment
		end
	end
	return Text1
end

return function(Label)
	-- upvalues: UseStyleFunction (copy), formatString (copy), React (copy)
	local UseStyleResult = UseStyleFunction()
	
	return React.createElement("TextLabel", {
		RichText = true,
		Text = if Label.Text then formatString(Label.Text) else "",
		BackgroundTransparency = 1,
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
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextWrapped = true,
		[React.Tag] = Label.testTag
	}, {
		UISizeConstraint = if Label.MaxSize then React.createElement("UISizeConstraint", { MaxSize = Label.MaxSize }) else nil
	})
end