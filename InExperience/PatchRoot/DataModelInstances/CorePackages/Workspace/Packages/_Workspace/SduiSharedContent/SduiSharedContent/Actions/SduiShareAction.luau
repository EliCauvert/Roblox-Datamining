local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local DiscoveryAnalyticsModule = require(Parent.DiscoveryAnalytics)
local Default = require(Parent.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default
local FoundationModule = require(Parent.Foundation)
local HttpRequestModule = require(Parent.HttpRequest)
local PromiseModule = require(Parent.Promise)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local UrlBuilderModule = require(Parent.UrlBuilder)
local SduiActionType = SduiCoreSystemModule.SduiActionType
local SduiErrorType = SduiCoreSystemModule.SduiErrors.SduiErrorType
local GetActionTelemetryFieldValueFunction = SduiCoreSystemModule.getActionTelemetryFieldValue
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local GetSduiPageEntrySnackbarStoreFunction = SduiSharedUtilitiesModule.getSduiPageEntrySnackbarStore
local RequestTemplateImageFunction = SduiSharedUtilitiesModule.requestTemplateImage
local IsImageShareInProgressFunction = SduiSharedUtilitiesModule.isImageShareInProgress
local UrlBase = UrlBuilderModule.UrlBase
local UrlBuilder = UrlBuilderModule.UrlBuilder
local GameCopyExperienceLinkFunction = DiscoveryAnalyticsModule.Events.gameCopyExperienceLink
local GameShareExperienceLinkFunction = DiscoveryAnalyticsModule.Events.gameShareExperienceLink
local FFlagLuaAppAddUniverseIdToEngagementEvents = require(Parent.SharedFlags).FFlagLuaAppAddUniverseIdToEngagementEvents
local FFlagSduiImageShare = require(Parent.SharedFlags).FFlagSduiImageShare

local function _(): boolean
	-- upvalues: UserInputService (copy)
	local Platform = UserInputService:GetPlatform()
	
	return Platform == Enum.Platform.Windows or (Platform == Enum.Platform.OSX or Platform == Enum.Platform.UWP)
end

local function logExperienceDetailsShareAnalytics(PlaceId, Ctx, LinkId, Stamp, p1)
	-- upvalues: Players (copy), UserInputService (copy), GameCopyExperienceLinkFunction (copy), FFlagLuaAppAddUniverseIdToEngagementEvents (copy), GameShareExperienceLinkFunction (copy)
	local LocalPlayer = Players.LocalPlayer
	
	if not LocalPlayer then return end
	local Text = tostring(LocalPlayer.UserId)
	local Platform = UserInputService:GetPlatform()
	
	if Platform == Enum.Platform.Windows or (Platform == Enum.Platform.OSX or Platform == Enum.Platform.UWP) then
		GameCopyExperienceLinkFunction({
			ctx = Ctx,
			uid = Text,
			placeId = PlaceId,
			stamp = Stamp,
			targetId = if FFlagLuaAppAddUniverseIdToEngagementEvents then p1 else nil
		}, Ctx)
		
		return
	else
		GameShareExperienceLinkFunction({
			shareToAppsflyer = true,
			ctx = Ctx,
			uid = Text,
			placeId = PlaceId,
			shortShareLinkFailed = LinkId == nil,
			stamp = Stamp,
			linkId = LinkId,
			targetId = if FFlagLuaAppAddUniverseIdToEngagementEvents then p1 else nil
		}, Ctx)
	end
end

local function fetchLandingPageShareUrl(LinkType, LinkData)
	-- upvalues: UrlBuilder (copy), UrlBase (copy), PromiseModule (copy), HttpService (copy), HttpRequestModule (copy)
	local v1 = UrlBuilder.new({
		path = "deeplinks/v2/get-or-create-static",
		base = UrlBase.APIS
	})()
	local Page = LinkData.page
	
	return if type(Page) == "string" and Page ~= "" then HttpRequestModule.config({
		requestFunction = function(p1, p2, p3)
			-- upvalues: HttpRequestModule (upval)
			return HttpRequestModule.requestFunctions.RequestInternal(p1, p2, p3)
		end
	})(v1, "POST", {
		postBody = HttpService:JSONEncode({
			linkType = 9,
			targetId = Page,
			customData = HttpService:JSONEncode(LinkData)
		})
	}):andThen(function(Result)
		local ResponseBody = Result.responseBody or Result.result
		
		if ResponseBody and typeof(ResponseBody.link) == "string" then
			return ResponseBody.link
		else
			error("Share link response missing link")
		end
	end) else PromiseModule.reject(`Missing page in linkData (linkType={LinkType})`)
end

local function fetchShareLinkId(LinkType, LinkData)
	-- upvalues: UrlBuilder (copy), UrlBase (copy), HttpService (copy), HttpRequestModule (copy)
	return HttpRequestModule.config({
		requestFunction = function(p1, p2, p3)
			-- upvalues: HttpRequestModule (upval)
			return HttpRequestModule.requestFunctions.RequestInternal(p1, p2, p3)
		end
	})(UrlBuilder.new({
		path = "sharelinks/v1/get-or-create-link",
		base = UrlBase.APIS
	})(), "POST", {
		postBody = HttpService:JSONEncode({
			linkType = LinkType,
			data = HttpService:JSONEncode(LinkData)
		})
	}):andThen(function(Result)
		local ResponseBody = Result.responseBody or Result.result
		
		if ResponseBody and ResponseBody.linkId then
			return ResponseBody.linkId
		else
			error("Share link response missing linkId")
		end
	end)
end

local function fetchShortShareUrl(LinkType, LinkData, p1)
	-- upvalues: fetchShareLinkId (copy), UrlBuilder (copy)
	return fetchShareLinkId(LinkType, LinkData):andThen(function(Result)
		-- upvalues: p1 (copy), UrlBuilder (upval), LinkType (copy)
		local Text = tostring(DateTime.now().UnixTimestampMillis)
		
		if p1 then
			p1(Result, Text)
		end
		return UrlBuilder.sharelinks.shortUrl({ linkId = Result, type = LinkType, stamp = Text })
	end)
end

local function resolveShareUrl(p1)
	-- upvalues: PromiseModule (copy), fetchLandingPageShareUrl (copy), fetchShortShareUrl (copy)
	local LinkType = p1.linkType
	
	if LinkType == nil then
		return PromiseModule.resolve(p1.url)
	else
		local LinkData = p1.linkData
		
		return if LinkData == nil then PromiseModule.reject(`Missing linkData in ShareLinkFetchData (linkType={LinkType})`) elseif LinkType == "LandingPage" then fetchLandingPageShareUrl(LinkType, LinkData) else fetchShortShareUrl(LinkType, LinkData)
	end
end

local function reportShareFailure(p1, EntryPointKey, p2)
	-- upvalues: SduiErrorType (copy), SduiActionType (copy), GetSduiPageEntrySnackbarStoreFunction (copy), FoundationModule (copy)
	p2.dependencies.logger.reportError(SduiErrorType.FailedToExecuteAction, { name = SduiActionType.Share, message = tostring(p1) }, p2.appPage)
	
	if EntryPointKey then
		GetSduiPageEntrySnackbarStoreFunction().show(EntryPointKey, {
			title = p2.dependencies.localization:Format("Feature.Toast.NetworkingError.SomethingIsWrong"),
			icon = FoundationModule.Enums.IconName.TriangleExclamation
		})
	end
end

local function shareEntryImage(ConfigKey, ImageShareTemplate, ShareLinkData, EntryPointKey, p1, p2)
	-- upvalues: IsImageShareInProgressFunction (copy), RequestTemplateImageFunction (copy), resolveShareUrl (copy), SduiErrorType (copy), SduiActionType (copy), PromiseModule (copy), Default (copy), reportShareFailure (copy)
	if not IsImageShareInProgressFunction() then
		local Flag = false
		PromiseModule.all({
			RequestTemplateImageFunction(ConfigKey, ImageShareTemplate, {
				captureBackgroundColor = p2.captureBackgroundColor,
				captureBackgroundImage = p2.captureBackgroundImage,
				showCloseButton = p2.showCloseButton,
				closeButtonCorner = p2.closeButtonCorner,
				onDismissed = function()
					-- upvalues: Flag (ref)
					Flag = true
				end
			}),
			(resolveShareUrl(ShareLinkData):catch(function(Err)
				-- upvalues: p1 (copy), SduiErrorType (upval), SduiActionType (upval)
				p1.dependencies.logger.reportError(SduiErrorType.FailedToExecuteAction, {
					name = SduiActionType.Share,
					message = `Share link failed open: {tostring(Err)}`
				}, p1.appPage)
				
				return nil
			end))
		}):andThen(function(Entry)
			-- upvalues: Flag (ref), Default (upval), ShareLinkData (copy)
			if not Flag then
				Default:shareImage({
					context = ShareLinkData.shareUrlContext or "",
					image = Entry[1],
					url = Entry[2]
				})
				
				return
			end
		end):catch(function(Err)
			-- upvalues: reportShareFailure (upval), EntryPointKey (copy), p1 (copy)
			local Text = tostring(Err)
			
			if string.find(Text, "PageEntryImageShare was cancelled", 1, true) == nil and string.find(Text, "PageEntryImageShare was unmounted", 1, true) == nil and string.find(Text, "The screenshot was cancelled", 1, true) == nil then
				reportShareFailure(Err, EntryPointKey, p1)
				
				return
			end
		end)
		
		return
	end
end

return function(p1, p2, p3)
	-- upvalues: SduiErrorType (copy), SduiActionType (copy), FFlagSduiImageShare (copy), shareEntryImage (copy), PromiseModule (copy), fetchLandingPageShareUrl (copy), fetchShareLinkId (copy), UrlBuilder (copy), Default (copy), UserInputService (copy), GetSduiPageEntrySnackbarStoreFunction (copy), FoundationModule (copy), GetActionTelemetryFieldValueFunction (copy), FFlagLuaAppAddUniverseIdToEngagementEvents (copy), logExperienceDetailsShareAnalytics (copy), reportShareFailure (copy)
	local ActionParams = p1 and p1.actionParams or nil
	
	if ActionParams == nil then
		p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
			message = "Missing actionParams",
			name = SduiActionType.Share
		}, p3.appPage)
		
		return
	end
	local ShareLinkData = ActionParams.shareLinkData or {}
	local EntryPointKey = ActionParams.entryPointKey or nil
	local ShareUrlContext = ShareLinkData.shareUrlContext or ""
	local ImageShareTemplate = ActionParams.imageShareTemplate
	local ConfigKey = p3.configKey
	
	if FFlagSduiImageShare and ConfigKey ~= nil and typeof(ImageShareTemplate) == "string" and ImageShareTemplate ~= "" then
		local PreviewCloseButtonCorner = ActionParams.previewCloseButtonCorner
		local CaptureBackgroundColor = ActionParams.captureBackgroundColor
		local CaptureBackgroundColor1 = if typeof(CaptureBackgroundColor) == "Color3" then CaptureBackgroundColor elseif typeof(CaptureBackgroundColor) == "table" then CaptureBackgroundColor.Color3 else nil
		local CaptureBackgroundImage = ActionParams.captureBackgroundImage
		shareEntryImage(ConfigKey, ImageShareTemplate, ShareLinkData, EntryPointKey, p3, {
			captureBackgroundColor = CaptureBackgroundColor1,
			captureBackgroundImage = if type(CaptureBackgroundImage) == "string" and CaptureBackgroundImage ~= "" then CaptureBackgroundImage else nil,
			showCloseButton = ActionParams.showPreviewCloseButton == true,
			closeButtonCorner = if type(PreviewCloseButtonCorner) == "string" then PreviewCloseButtonCorner else nil
		})
		
		return
	end
	local LinkId = nil
	local Text = nil
	local MissingUrlInShareLinkData = nil
	
	if ShareLinkData.linkType ~= nil then
		local LinkType = ShareLinkData.linkType
		local LinkData = ShareLinkData.linkData
		
		if LinkData == nil then
			MissingUrlInShareLinkData = PromiseModule.reject(`Missing linkData in ShareLinkFetchData (linkType={LinkType})`)
		elseif FFlagSduiImageShare and LinkType == "LandingPage" then
			MissingUrlInShareLinkData = fetchLandingPageShareUrl(LinkType, LinkData)
		elseif FFlagSduiImageShare then
			local function v55(LinkId1, Stamp)
				-- upvalues: LinkId (ref), Text (ref)
				LinkId = LinkId1
				Text = Stamp
			end
			
			MissingUrlInShareLinkData = fetchShareLinkId(LinkType, LinkData):andThen(function(Result)
				-- upvalues: v55 (copy), UrlBuilder (upval), LinkType (copy)
				local Text = tostring(DateTime.now().UnixTimestampMillis)
				
				if v55 then
					v55(Result, Text)
				end
				return UrlBuilder.sharelinks.shortUrl({ linkId = Result, type = LinkType, stamp = Text })
			end)
		else
			MissingUrlInShareLinkData = fetchShareLinkId(LinkType, LinkData):andThen(function(Result)
				-- upvalues: LinkId (ref), Text (ref), UrlBuilder (upval), LinkType (copy)
				LinkId = Result
				Text = tostring(DateTime.now().UnixTimestampMillis)
				
				return UrlBuilder.sharelinks.shortUrl({ linkId = Result, type = LinkType, stamp = Text })
			end)
		end
	else
		local Url = ShareLinkData.url
		MissingUrlInShareLinkData = if Url == nil then PromiseModule.reject("Missing url in shareLinkData") else PromiseModule.resolve(Url)
	end
	MissingUrlInShareLinkData:andThen(function(Result)
		-- upvalues: Default (upval), ShareUrlContext (copy), UserInputService (upval), EntryPointKey (copy), p3 (copy), GetSduiPageEntrySnackbarStoreFunction (upval), FoundationModule (upval), ShareLinkData (copy), GetActionTelemetryFieldValueFunction (upval), p1 (copy), p2 (copy), FFlagLuaAppAddUniverseIdToEngagementEvents (upval), logExperienceDetailsShareAnalytics (upval), LinkId (ref), Text (ref)
		Default:shareUrl({ context = ShareUrlContext, url = Result })
		local Platform = UserInputService:GetPlatform()
		
		if (Platform == Enum.Platform.Windows or (Platform == Enum.Platform.OSX or Platform == Enum.Platform.UWP)) and EntryPointKey then
			GetSduiPageEntrySnackbarStoreFunction().show(EntryPointKey, {
				title = p3.dependencies.localization:Format("Feature.GameDetails.Toast.LinkCopied"),
				icon = FoundationModule.Enums.IconName.CircleCheck
			})
		end
		if ShareLinkData.linkType == "ExperienceDetails" then
			local RootPlaceId = GetActionTelemetryFieldValueFunction(p1, p2, "rootPlaceId") or GetActionTelemetryFieldValueFunction(p1, p2, "placeId")
			
			if RootPlaceId ~= nil then
				local Ctx = GetActionTelemetryFieldValueFunction(p1, p2, "ctx") or "ExperienceDetailsShare"
				
				if FFlagLuaAppAddUniverseIdToEngagementEvents then
					local UniverseId = GetActionTelemetryFieldValueFunction(p1, p2, "universeId")
					
					if UniverseId == nil and type(ShareLinkData.linkData) == "table" then
						UniverseId = ShareLinkData.linkData.universeId
					end
					logExperienceDetailsShareAnalytics(tostring(RootPlaceId), Ctx, LinkId, Text, if UniverseId == nil then nil else tostring(UniverseId))
					
					return
				else
					logExperienceDetailsShareAnalytics(tostring(RootPlaceId), Ctx, LinkId, Text)
				end
			end
		end
	end):catch(function(Err)
		-- upvalues: FFlagSduiImageShare (upval), reportShareFailure (upval), EntryPointKey (copy), p3 (copy), SduiErrorType (upval), SduiActionType (upval), GetSduiPageEntrySnackbarStoreFunction (upval), FoundationModule (upval)
		if FFlagSduiImageShare then
			reportShareFailure(Err, EntryPointKey, p3)
			
			return
		end
		p3.dependencies.logger.reportError(SduiErrorType.FailedToExecuteAction, { name = SduiActionType.Share, message = tostring(Err) }, p3.appPage)
		
		if EntryPointKey then
			GetSduiPageEntrySnackbarStoreFunction().show(EntryPointKey, {
				title = p3.dependencies.localization:Format("Feature.Toast.NetworkingError.SomethingIsWrong"),
				icon = FoundationModule.Enums.IconName.TriangleExclamation
			})
		end
	end)
end