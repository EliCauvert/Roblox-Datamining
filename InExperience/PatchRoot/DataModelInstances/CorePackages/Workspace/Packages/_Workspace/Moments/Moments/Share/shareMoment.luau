-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsCommonModule = require(Parent.MomentsCommon)
local Default = require(Parent.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default
local Analytics = MomentsCommonModule.Analytics
local EventNames = Analytics.EventNames
local MakeFeedActionFieldsModule = require(Moments.Analytics.makeFeedActionFields)
local FetchShareLinkModule = require(script.Parent.fetchShareLink)
local GetShareCountsStoreModule = require(Moments.Stores.GetShareCountsStore)
local GetToastStoreModule = require(Moments.Stores.GetToastStore)
local ReadAppPolicyModule = require(script.Parent.readAppPolicy)
local FFlagMomentsLinkCopiedOnceModule = require(Moments.Flags.FFlagMomentsLinkCopiedOnce)
local FFlagMomentsLinkCopiedOnlyWhenCopiedModule = require(Moments.Flags.FFlagMomentsLinkCopiedOnlyWhenCopied)

return function(p1)
	-- upvalues: GetToastStoreModule (copy), FetchShareLinkModule (copy), FFlagMomentsLinkCopiedOnlyWhenCopiedModule (copy), ReadAppPolicyModule (copy), Default (copy), GetShareCountsStoreModule (copy), MakeFeedActionFieldsModule (copy), Analytics (copy), EventNames (copy), FFlagMomentsLinkCopiedOnceModule (copy)
	local MomentId = p1.momentId
	local Strings = p1.strings
	task.spawn(function()
		-- upvalues: GetToastStoreModule (upval), Strings (copy), p1 (copy), FetchShareLinkModule (upval), MomentId (copy), FFlagMomentsLinkCopiedOnlyWhenCopiedModule (upval), ReadAppPolicyModule (upval), Default (upval), GetShareCountsStoreModule (upval), MakeFeedActionFieldsModule (upval), Analytics (upval), EventNames (upval), FFlagMomentsLinkCopiedOnceModule (upval)
		local function notifyFailure() --[[ Line: 46 | Recovered 3 calls inlined by the compiler ]]
			-- upvalues: GetToastStoreModule (upval), Strings (upval)
			GetToastStoreModule(false).triggerToast({ text = "", title = Strings.linkCopyFailed })
		end
		
		if p1.feedItemId == nil or p1.feedItemId == "" then
			notifyFailure()
			
			return
		end
		local Success, Result = pcall(FetchShareLinkModule, {
			momentId = MomentId,
			feedItemId = p1.feedItemId,
			description = p1.description,
			title = Strings.linkPreviewTitle
		})
		
		if not Success or not Result then
			notifyFailure()
			
			return
		end
		local Flag = not FFlagMomentsLinkCopiedOnlyWhenCopiedModule and nil
		
		if not pcall(function()
			-- upvalues: ReadAppPolicyModule (upval), Default (upval), Result (copy), FFlagMomentsLinkCopiedOnlyWhenCopiedModule (upval), Flag (ref)
			local AppPolicyModule = ReadAppPolicyModule()
			
			if AppPolicyModule and AppPolicyModule.EnableShareCaptureCTA and AppPolicyModule.EligibleForCapturesFeature or false then
				Default:shareUrl({ context = "MomentsFeed", url = Result })
				
				return
			end
			Default:setClipboardText({ context = "MomentsFeed", text = Result })
			
			if FFlagMomentsLinkCopiedOnlyWhenCopiedModule then
				Flag = true
			end
		end) then
			notifyFailure()
			
			return
		end
		GetShareCountsStoreModule(false).markShared(MomentId)
		
		if p1.logAction then
			p1.logAction({})
		end
		local Share = MakeFeedActionFieldsModule(MomentId, p1.feedItemId, p1.feedSessionId, "share")
		
		if Share then
			Analytics.fireAnalyticsEvent(EventNames.FeedShareButtonPressed, Share)
		end
		if not FFlagMomentsLinkCopiedOnlyWhenCopiedModule or Flag then
			GetToastStoreModule(false).triggerToast({
				text = "",
				title = Strings.linkCopied,
				replaceKey = if FFlagMomentsLinkCopiedOnceModule then "MomentsLinkCopied" else nil
			})
		end
	end)
end