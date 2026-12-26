-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("ServerTriggeredModals").Parent
local ReactModule = require(Parent.React)
local SharedFlagsModule = require(Parent.SharedFlags)
local PromptsHandler = require(script.Parent.PromptsHandler).PromptsHandler
local PromptsEntryPointModule = require(script.Parent.PromptsEntryPoint)
local PromptStyleModule = require(script.Parent.PromptStyle)
local FFlagPromptsEdpOpenReplaceOnFetch = SharedFlagsModule.FFlagPromptsEdpOpenReplaceOnFetch

return function(p1)
	-- upvalues: ReactModule (copy), PromptsHandler (copy), PromptsEntryPointModule (copy), PromptStyleModule (copy), FFlagPromptsEdpOpenReplaceOnFetch (copy)
	if p1.clientAttributes == nil then
		return nil
	else
		return ReactModule.createElement(PromptsHandler, {
			entryPoint = PromptsEntryPointModule.NotificationStreamOpen,
			promptStyle = PromptStyleModule.InlineBanner,
			clientAttributes = p1.clientAttributes,
			bottomPadding = p1.bottomPadding,
			replaceOnFetch = if FFlagPromptsEdpOpenReplaceOnFetch then true else nil
		})
	end
end