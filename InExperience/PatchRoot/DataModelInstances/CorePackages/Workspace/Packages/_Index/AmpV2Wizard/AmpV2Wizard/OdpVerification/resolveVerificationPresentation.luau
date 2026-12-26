-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local VerificationPresentation = {
	Native = "Native",
	InAppWebView = "InAppWebView",
	ExternalLink = "ExternalLink"
}

return {
	VerificationPresentation = VerificationPresentation,
	resolveVerificationPresentation = function(p1, p2)
		-- upvalues: VerificationPresentation (copy)
		return if p1 then VerificationPresentation.Native elseif p2 then VerificationPresentation.InAppWebView else VerificationPresentation.ExternalLink
	end
}