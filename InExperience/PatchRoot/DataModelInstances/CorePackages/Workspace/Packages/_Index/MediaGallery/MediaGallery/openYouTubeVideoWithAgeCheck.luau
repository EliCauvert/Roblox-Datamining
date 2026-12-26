-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local GuiService = game:GetService("GuiService")
local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("MediaGallery").Parent
local CentralOverlayModule = require(Parent.CentralOverlay)
local RobloxAppEnumsModule = require(Parent.RobloxAppEnums)
local UniversalAppPolicyModule = require(Parent.UniversalAppPolicy)
local SetCentralOverlayFunction = CentralOverlayModule.Actions.SetCentralOverlay
local CentralOverlayType = RobloxAppEnumsModule.CentralOverlayType
local GetAppFeaturePoliciesFunction = UniversalAppPolicyModule.getAppFeaturePolicies

return function(p1, p2, Callback: (any) -> (), Callback1)
	-- upvalues: HttpService (copy), GuiService (copy), GetAppFeaturePoliciesFunction (copy), SetCentralOverlayFunction (copy), CentralOverlayType (copy)
	if not p1 or #p1 == 0 then return end
	local function doOpen()
		-- upvalues: p1 (copy), HttpService (upval), p2 (copy), GuiService (upval), Callback1 (copy)
		GuiService:BroadcastNotification(HttpService:JSONEncode({
			animated = true,
			url = `https://www.youtube-nocookie.com/embed/{p1}?autoplay=1&controls=0&modestbranding=1&rel=0&loop=0&cc_load_policy=0&playsinline=0`,
			title = p2 or ""
		}), 23)
		
		if Callback1 then
			Callback1()
		end
	end
	
	if GetAppFeaturePoliciesFunction().getShowYouTubeAgeAlert() then
		Callback(SetCentralOverlayFunction(CentralOverlayType.LeaveRobloxAlert, { continueFunc = doOpen }))
	else
		doOpen()
	end
end