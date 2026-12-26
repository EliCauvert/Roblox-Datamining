-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("VirtualEvents").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiLoadTimer = require(Parent.SduiSharedUtilities).SduiLoadTimer
local FetchEventDetailsPageModule = require(script.Parent.fetchEventDetailsPage)

return function(p1, EventId, UniverseId, ReferralSource)
	-- upvalues: SduiLoadTimer (copy), AppPage (copy), FetchEventDetailsPageModule (copy)
	local LoadTimer = SduiLoadTimer.createLoadTimer(AppPage.EventDetails)
	LoadTimer.start("navigate")
	FetchEventDetailsPageModule(EventId, LoadTimer)
	p1.navigate(AppPage.EventDetails, {
		extraProps = {
			eventId = EventId,
			pageTimer = LoadTimer,
			universeId = UniverseId,
			referralSource = ReferralSource
		}
	})
end