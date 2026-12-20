local WebViewsSupportedModule = require(script:FindFirstAncestor("AppSdui").Parent.Host.webViewsSupported)

return function(_, p1)
	-- upvalues: WebViewsSupportedModule (copy)
	return WebViewsSupportedModule(p1)
end