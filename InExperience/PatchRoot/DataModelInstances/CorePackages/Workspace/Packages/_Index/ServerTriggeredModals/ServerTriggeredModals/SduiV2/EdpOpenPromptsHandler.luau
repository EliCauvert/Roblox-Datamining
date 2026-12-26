-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("ServerTriggeredModals").Parent
local ReactModule = require(Parent.React)
local SharedFlagsModule = require(Parent.SharedFlags)
local PromptsHandler = require(script.Parent.PromptsHandler).PromptsHandler
local PromptsEntryPointModule = require(script.Parent.PromptsEntryPoint)
local FFlagPromptsEdpOpenReplaceOnFetch = SharedFlagsModule.FFlagPromptsEdpOpenReplaceOnFetch

return function(p1)
	-- upvalues: ReactModule (copy), PromptsHandler (copy), PromptsEntryPointModule (copy), FFlagPromptsEdpOpenReplaceOnFetch (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy)
		return if p1.universeId == nil then nil else { universeId = p1.universeId }
	end, { p1.universeId })
	
	if UseMemoResult == nil then
		return nil
	else
		return ReactModule.createElement(PromptsHandler, {
			entryPoint = PromptsEntryPointModule.ExperienceDetailsPageOpen,
			clientAttributes = UseMemoResult,
			replaceOnFetch = if FFlagPromptsEdpOpenReplaceOnFetch then true else nil
		})
	end
end