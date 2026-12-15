local SafeFlagsModule = require(script:FindFirstAncestor("MarkdownCore").Parent.SafeFlags)

return {
	FFlagMarkdownAssistantParity = SafeFlagsModule.createGetFFlag("MarkdownAssistantParity")(),
	FFlagMarkdownTables = SafeFlagsModule.createGetFFlag("MarkdownTables2")(),
	FFlagMarkdownTagFallbacks = SafeFlagsModule.createGetFFlag("MarkdownTagFallbacks2")()
}