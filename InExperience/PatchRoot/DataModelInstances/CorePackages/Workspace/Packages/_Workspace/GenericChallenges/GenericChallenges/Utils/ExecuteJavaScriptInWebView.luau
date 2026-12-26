-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local BrowserService = game:GetService("BrowserService")

return {
	Execute = function(Text, Text1)
		-- upvalues: BrowserService (copy)
		BrowserService:ExecuteJavaScript("(function() { CoreRobloxUtilities.hybridResponseService.injectNativeResponse(" .. Text .. ", " .. Text1 .. "); })();")
	end
}