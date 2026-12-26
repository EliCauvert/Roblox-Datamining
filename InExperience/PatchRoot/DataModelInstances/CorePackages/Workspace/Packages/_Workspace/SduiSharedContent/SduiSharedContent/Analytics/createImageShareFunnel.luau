-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local HttpService = game:GetService("HttpService")
local SduiPageAnalytics = require(script:FindFirstAncestor("SduiSharedContent").Parent.SduiSharedUtilities).SduiPageAnalytics
local SduiImageShareFunnelHundredthsPercent = game:DefineFastInt("SduiImageShareFunnelHundredthsPercent", 10000)
local _Random = Random.new()

local function toElapsedMs(p1, p2): number --[[ Line: 48 | Recovered 2 calls inlined by the compiler ]]
	return (math.max(math.floor((p2 - p1) * 1000 + 0.5), 0))
end

return function(p1)
	-- upvalues: _Random (copy), SduiImageShareFunnelHundredthsPercent (copy), HttpService (copy), SduiPageAnalytics (copy), toElapsedMs (copy)
	local IsSduiImageShareFunnelHundredthsPercentAbove = (if p1.rollSample then p1.rollSample() else _Random:NextInteger(1, 10000)) <= SduiImageShareFunnelHundredthsPercent
	local Clock = p1.clock or os.clock
	local ClockResult = Clock()
	local Guid = HttpService:GenerateGUID(false)
	local LinkStatus = "Pending"
	local LinkElapsedMs = nil
	local Flag = false
	
	local function send(Step, p2)
		-- upvalues: Flag (ref), IsSduiImageShareFunnelHundredthsPercentAbove (copy), SduiPageAnalytics (upval), Guid (copy), ClockResult (copy), Clock (copy), p1 (copy), toElapsedMs (upval)
		if not Flag and IsSduiImageShareFunnelHundredthsPercentAbove then
			local p3 = p2 or {}
			pcall(SduiPageAnalytics.sendImageShareFunnelEvent, {
				shareFlowId = Guid,
				step = Step,
				elapsedMs = toElapsedMs(ClockResult, Clock()),
				configKey = p1.configKey,
				template = p1.template,
				linkType = p1.linkType,
				imagesLoaded = p3.imagesLoaded,
				shareType = p3.shareType,
				hasLink = p3.hasLink,
				linkStatus = p3.linkStatus,
				linkElapsedMs = p3.linkElapsedMs,
				failureReason = p3.failureReason
			})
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
			-- upvalues: LinkStatus (ref), LinkElapsedMs (ref), ClockResult (copy), Clock (copy), toElapsedMs (upval)
			if LinkStatus == "Pending" then
				LinkStatus = p2
				LinkElapsedMs = toElapsedMs(ClockResult, Clock())
			end
		end,
		shareSheetRequested = function(ShareType, HasLink, FailureReason)
			-- upvalues: send (copy), LinkStatus (ref), LinkElapsedMs (ref), Flag (ref)
			send("ShareSheetRequested", {
				shareType = ShareType,
				hasLink = HasLink,
				linkStatus = LinkStatus,
				linkElapsedMs = LinkElapsedMs,
				failureReason = FailureReason
			})
			Flag = true
		end,
		aborted = function(FailureReason)
			-- upvalues: send (copy), LinkStatus (ref), LinkElapsedMs (ref), Flag (ref)
			send("Aborted", {
				linkStatus = LinkStatus,
				linkElapsedMs = LinkElapsedMs,
				failureReason = FailureReason
			})
			Flag = true
		end
	}
end