-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("InlineRichText").Parent
local CryoModule = require(Parent.Cryo)
local InlineLayoutModule = require(Parent.InlineLayout)
local FoundationModule = require(Parent.Foundation)
local RenderableInlineElement = InlineLayoutModule.Components.InlineLayoutElements.RenderableInlineElement
local Icon = FoundationModule.Icon

local function mapProps(p1)
	-- upvalues: CryoModule (copy)
	return CryoModule.Dictionary.omit(p1, "id", "Size")
end

return {
	new = function(Icon1)
		-- upvalues: RenderableInlineElement (copy), Icon (copy), CryoModule (copy), mapProps (copy)
		return RenderableInlineElement.new(Icon, CryoModule.Dictionary.join(Icon1, { Size = UDim2.fromOffset(Icon1.size, Icon1.size) }), mapProps)
	end
}