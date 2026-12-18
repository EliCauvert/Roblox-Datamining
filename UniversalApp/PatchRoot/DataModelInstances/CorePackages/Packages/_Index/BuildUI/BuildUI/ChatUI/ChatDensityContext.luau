local Parent = script:FindFirstAncestor("BuildUI").Parent
local ReactModule = require(Parent.React)
local ComposerDensity = require(Parent.Foundation).Enums.ComposerDensity
local config = {
	body = "text-body-medium",
	title = "text-title-medium",
	heading = "text-heading-small"
}
local config1 = {
	body = "text-body-small",
	title = "text-title-small",
	heading = "text-title-medium"
}
local Context = ReactModule.createContext(ComposerDensity.Default)

return {
	ChatDensityContext = Context,
	useChatDensity = function()
		-- upvalues: ReactModule (copy), Context (copy), ComposerDensity (copy)
		return if ReactModule.useContext(Context) == ComposerDensity.Compact then ComposerDensity.Compact else ComposerDensity.Default
	end,
	useChatTypographyTags = function()
		-- upvalues: ReactModule (copy), Context (copy), ComposerDensity (copy), config1 (copy), config (copy)
		return if (if ReactModule.useContext(Context) == ComposerDensity.Compact then ComposerDensity.Compact else ComposerDensity.Default) == "Compact" then config1 else config
	end
}