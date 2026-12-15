local HttpService = game:GetService("HttpService")
local SduiPageAnalytics = require(script:FindFirstAncestor("SduiSharedContent").Parent.SduiSharedUtilities).SduiPageAnalytics
local SduiImageShareFunnelHundredthsPercent = game:DefineFastInt("SduiImageShareFunnelHundredthsPercent", 10000)
local _Random = Random.new()

local function _(p1, p2): number
	return (math.max(math.floor((p2 - p1) * 1000 + 0.5), 0))
end

return function(p1)
	-- upvalues: _Random (copy), SduiImageShareFunnelHundredthsPercent (copy), HttpService (copy), SduiPageAnalytics (copy)
	local IsSduiImageShareFunnelHundredthsPercentAbove = (if p1.rollSample then p1.rollSample() else _Random:NextInteger(1, 10000)) <= SduiImageShareFunnelHundredthsPercent
	local Clock = p1.clock or os.clock
	local ClockResult = Clock()
	local Guid = HttpService:GenerateGUID(false)
	local LinkStatus = "Pending"
	local Largest = nil
	local Flag = false
	
	local function send(Step, p2)
		-- upvalues: Flag (ref), IsSduiImageShareFunnelHundredthsPercentAbove (copy), SduiPageAnalytics (upval), Guid (copy), ClockResult (copy), Clock (copy), p1 (copy)
		if not Flag and IsSduiImageShareFunnelHundredthsPercentAbove then
			local P4 = p2 or {}
			pcall(SduiPageAnalytics.sendImageShareFunnelEvent, {
				shareFlowId = Guid,
				step = Step,
				elapsedMs = math.max(math.floor((Clock() - ClockResult) * 1000 + 0.5), 0),
				configKey = p1.configKey,
				template = p1.template,
				linkType = p1.linkType,
				imagesLoaded = P4.imagesLoaded,
				shareType = P4.shareType,
				hasLink = P4.hasLink,
				linkStatus = P4.linkStatus,
				linkElapsedMs = P4.linkElapsedMs,
				failureReason = P4.failureReason
			})
			
			return
		end
	end
	
	send("ButtonClicked")
	
	return {
		shareFlowId = Guid,
		cardLoaded = function(ImagesLoaded)
			-- upvalues: send (copy)
			send("CardLoaded", { imagesLoaded = ImagesLoaded })
		end,
		screenshotCaptured = function()
			-- upvalues: send (copy)
			send("ScreenshotCaptured")
		end,
		linkSettled = function(p2)
			-- upvalues: LinkStatus (ref), Largest (ref), ClockResult (copy), Clock (copy)
			if LinkStatus == "Pending" then
				LinkStatus = p2
				Largest = math.max(math.floor((Clock() - ClockResult) * 1000 + 0.5), 0)
				
				return
			end
		end,
		shareSheetRequested = function(ShareType, HasLink, FailureReason)
			-- upvalues: send (copy), LinkStatus (ref), Largest (ref), Flag (ref)
			send("ShareSheetRequested", {
				shareType = ShareType,
				hasLink = HasLink,
				linkStatus = LinkStatus,
				linkElapsedMs = Largest,
				failureReason = FailureReason
			})
			Flag = true
		end,
		aborted = function(FailureReason)
			-- upvalues: send (copy), LinkStatus (ref), Largest (ref), Flag (ref)
			send("Aborted", {
				linkStatus = LinkStatus,
				linkElapsedMs = Largest,
				failureReason = FailureReason
			})
			Flag = true
		end
	}
end