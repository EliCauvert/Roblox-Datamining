-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("SearchResults").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiLoadTimer = require(Parent.SduiSharedUtilities).SduiLoadTimer
local FetchSearchResultsPageIfNeededModule = require(script.Parent.fetchSearchResultsPageIfNeeded)

return function(p1, p2, p3, Callback: () -> ())
	-- upvalues: SduiLoadTimer (copy), AppPage (copy), FetchSearchResultsPageIfNeededModule (copy)
	if p1 ~= nil and p1 ~= "" then
		local LoadTimer = SduiLoadTimer.createLoadTimer(AppPage.SearchPage)
		LoadTimer.start("navigate")
		FetchSearchResultsPageIfNeededModule(p1, p2, p3, LoadTimer)
	end
	Callback()
end