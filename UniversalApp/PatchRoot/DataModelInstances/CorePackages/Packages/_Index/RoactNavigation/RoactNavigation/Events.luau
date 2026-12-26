-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local NavigationSymbolModule = require(script.Parent.NavigationSymbol)

return {
	WillFocus = NavigationSymbolModule("WILL_FOCUS"),
	DidFocus = NavigationSymbolModule("DID_FOCUS"),
	WillBlur = NavigationSymbolModule("WILL_BLUR"),
	DidBlur = NavigationSymbolModule("DID_BLUR"),
	Action = NavigationSymbolModule("ACTION"),
	Refocus = NavigationSymbolModule("REFOCUS")
}