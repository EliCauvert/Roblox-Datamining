-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local InlineRichText = script:FindFirstAncestor("InlineRichText")
local ReactModule = require(InlineRichText.Parent.React)
local UseNavigateToWebviewModule = require(InlineRichText.Linker.Behaviors.useNavigateToWebview)
local UseInvokeLinkingProtocolModule = require(InlineRichText.Linker.Behaviors.useInvokeLinkingProtocol)
local UseShowErrorToastModule = require(InlineRichText.Linker.Behaviors.useShowErrorToast)
local LinkBehaviorModule = require(InlineRichText.Enums.LinkBehavior)
local NewResult = require(InlineRichText.Logger):new(script.Name)
local _ = require(InlineRichText.Types)

return function(p1)
	-- upvalues: UseNavigateToWebviewModule (copy), UseInvokeLinkingProtocolModule (copy), UseShowErrorToastModule (copy), LinkBehaviorModule (copy), ReactModule (copy), NewResult (copy)
	local UseNavigateToWebviewModuleResult = UseNavigateToWebviewModule()
	local UseInvokeLinkingProtocolModuleResult = UseInvokeLinkingProtocolModule()
	local UseShowErrorToastModuleResult = UseShowErrorToastModule({ errorToastTextOverride = p1.errorToastTextOverride })
	local Map = {
		[LinkBehaviorModule.Webview] = UseNavigateToWebviewModuleResult,
		[LinkBehaviorModule.LinkingProtocol] = UseInvokeLinkingProtocolModuleResult,
		[LinkBehaviorModule.ErrorToast] = UseShowErrorToastModuleResult
	}
	
	return (ReactModule.useCallback(function(p2)
		-- upvalues: Map (copy), NewResult (upval)
		local Entry: (any) -> () = Map[p2.linkBehavior]
		
		if Entry then
			Entry(p2.url)
		else
			NewResult:error(`Link activation failed with invalid link behavior: {p2.linkBehavior}. This behavior is either invalid or doesn't support activation.`)
		end
	end, { Map }))
end