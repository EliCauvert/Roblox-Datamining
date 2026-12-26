-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local _ = require(Parent.Signals)
local SizingModule = require(script.Parent.Parent.Sizing)
local _ = require(script.Parent.groupMessages)
local Context = ReactModule.createContext(nil)

return {
	Context = Context,
	Component = function(_)
		-- upvalues: ReactModule (copy), Context (copy), SizingModule (copy), FoundationModule (copy)
		local UseContextResult = ReactModule.useContext(Context)
		
		return ReactModule.createElement(FoundationModule.View, {
			testId = "message-list-header",
			tag = FoundationModule.Hooks.useDefaultTags(SizingModule.useSizing().row.tag, "size-full-0 auto-y")
		}, { Header = UseContextResult })
	end
}