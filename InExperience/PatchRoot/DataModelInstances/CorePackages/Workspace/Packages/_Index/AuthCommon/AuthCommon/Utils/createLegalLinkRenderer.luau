-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local CryoModule = require(Parent.Cryo)
local InlineLayoutModule = require(Parent.InlineLayout)
local _ = require(Parent.InlineRichText)
local TextElement = InlineLayoutModule.Components.InlineLayoutElements.TextElement
local LinkElement = InlineLayoutModule.Components.InlineLayoutElements.LinkElement
local Config = { name = "u", attributes = {} }

return function(Callback)
	-- upvalues: CryoModule (copy), TextElement (copy), Config (copy), LinkElement (copy)
	return function(p1, p2)
		-- upvalues: CryoModule (upval), TextElement (upval), Config (upval), LinkElement (upval), Callback (copy)
		local Href = p1.attributes.href or ""
		local MapResult = CryoModule.List.map(p2.processChildren(p1, p2), function(p3, LayoutOrder)
			-- upvalues: TextElement (upval), CryoModule (upval), Config (upval), p2 (copy)
			return TextElement.new({
				LayoutOrder = LayoutOrder,
				EngineTags = CryoModule.List.join({ Config }, p3.engineTags),
				Text = p3.text,
				fontStyle = p2.styles.fontStyle,
				textStyle = p2.styles.textStyle
			})
		end)
		
		return if #MapResult == 0 then {} else {
			LinkElement.new(MapResult, {
				onActivated = function()
					-- upvalues: Callback (upval), Href (copy)
					Callback(Href)
				end
			})
		}
	end
end