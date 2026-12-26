-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local SizingModule = require(script.Parent.Parent.Parent.Sizing)

return function(p1)
	-- upvalues: SizingModule (copy), FoundationModule (copy), ReactModule (copy)
	return ReactModule.createElement(FoundationModule.View, {
		tag = FoundationModule.Hooks.useDefaultTags(SizingModule.useSizing().row.tag, "col size-full-0 auto-y")
	}, p1.children)
end