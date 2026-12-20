return {
	getClientHints = require(script.Parent.AppSduiInstaller).readAfterInstall((require(script:FindFirstAncestor("SduiBuilder").Parent.Data.hostScopedRegistry)("SduiBuilder.clientHintRegistry", function(p1, _)
		return p1
	end)))
}