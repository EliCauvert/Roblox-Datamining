-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.6ms ]]

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")
local TnSAvatarIdentificationModule = require(CorePackages.Workspace.Packages.TnSAvatarIdentification)
local TnSAdIdentificationModule = require(CorePackages.Workspace.Packages.TnSAdIdentification)
local HttpService = game:GetService("HttpService")
local GetAvatarsForPointFunction = TnSAvatarIdentificationModule.AvatarIdentification.getAvatarsForPoint
local GetAvatarsForRegionFunction = TnSAvatarIdentificationModule.AvatarIdentification.getAvatarsForRegion
local GetAdsForPointFunction = TnSAdIdentificationModule.AdIdentification.getAdsForPoint
local GetFFlagReportAnythingEnableAdReportFunction = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagReportAnythingEnableAdReport
local GetFFlagGetHumanoidDescriptionFunction = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagGetHumanoidDescription
local GetFFlagRAEnableCircleRegionFunction = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagRAEnableCircleRegion
local GetFFlagGetHumanoidDescriptionUpdatesV2EFunction = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagGetHumanoidDescriptionUpdatesV2E
local GetHumanoidDescriptionFunction = require(AbuseReportMenu.ReportAnything.Utility.GetHumanoidDescription).getHumanoidDescription
local _ = require(AbuseReportMenu.Components.Types)
local _ = require(AbuseReportMenu.ReportAnything.Utility.ReportAnythingAnalytics)
local Constants = {
	Variant = {
		CS = "ra/cs",
		Sampling = "ra/sampling",
		E1 = "ra/e1",
		E2 = "ra/e2",
		E3 = "ra/e3",
		NM = "ra/nm",
		Unknown = "ra/unknown"
	}
}

local function v8(AnnotationPoints)
	local T = {}
	
	for _, AnnotationPoint in ipairs(AnnotationPoints) do
		T[#T + 1] = { AnnotationPoint.X, AnnotationPoint.Y }
	end
	return T
end

local function v9(IdentifiedAds)
	local T = {}
	
	for _, IdentifiedAd in pairs(IdentifiedAds) do
		T[#T + 1] = {
			assetId = IdentifiedAd.assetId,
			distance = IdentifiedAd.distance,
			boundingBox = {
				minX = IdentifiedAd.boundingBox.min.X,
				minY = IdentifiedAd.boundingBox.min.Y,
				maxX = IdentifiedAd.boundingBox.max.X,
				maxY = IdentifiedAd.boundingBox.max.Y
			},
			adUnitName = IdentifiedAd.adUnitName,
			encryptedAdTrackingData = IdentifiedAd.encryptedAdTrackingData,
			encryptionMetadata = IdentifiedAd.encryptionMetadata
		}
	end
	return T
end

local function v10(IdentifiedAvatars)
	-- upvalues: v8 (copy)
	local T = {}
	
	for i, IdentifiedAvatar in pairs(IdentifiedAvatars) do
		T[#T + 1] = {
			userId = tostring(i),
			distance = IdentifiedAvatar.distance,
			boundingBox = {
				minX = IdentifiedAvatar.boundingBox.min.X,
				minY = IdentifiedAvatar.boundingBox.min.Y,
				maxX = IdentifiedAvatar.boundingBox.max.X,
				maxY = IdentifiedAvatar.boundingBox.max.Y
			},
			hitRate = IdentifiedAvatar.hitRate,
			convexHull = v8(IdentifiedAvatar.convexHull)
		}
		
		if IdentifiedAvatar.pointProcessingStats ~= nil then
			T[#T].pointProcessingStats = {
				if IdentifiedAvatar.pointProcessingStats.wasSkipped then 1 else 0,
				IdentifiedAvatar.pointProcessingStats.total,
				IdentifiedAvatar.pointProcessingStats.offScreenDiscardCount,
				IdentifiedAvatar.pointProcessingStats.tooCloseDiscardCount
			}
		end
	end
	return T
end

local function _(p1, p2)
	-- upvalues: GetFFlagGetHumanoidDescriptionUpdatesV2EFunction (copy), GetHumanoidDescriptionFunction (copy)
	if not GetFFlagGetHumanoidDescriptionUpdatesV2EFunction() then
		local HumanoidDescription, HumanoidDescription2 = GetHumanoidDescriptionFunction(p1)
		
		return HumanoidDescription, HumanoidDescription2
	end
	local IdentifiedAvatar = p2.identificationResults.identifiedAvatars[p1]
	
	if IdentifiedAvatar and IdentifiedAvatar.humanoidDescription and IdentifiedAvatar.humanoidDescriptionStatus == "OK" then
		return IdentifiedAvatar.humanoidDescription, IdentifiedAvatar.humanoidDescriptionStatus
	else
		local HumanoidDescription1, HumanoidDescription2_1 = GetHumanoidDescriptionFunction(p1)
		
		return HumanoidDescription1, HumanoidDescription2_1
	end
end

local function InterpretAnnotations(p1)
	-- upvalues: GetFFlagRAEnableCircleRegionFunction (copy), GetAvatarsForRegionFunction (copy), GetAvatarsForPointFunction (copy), GetFFlagReportAnythingEnableAdReportFunction (copy), GetAdsForPointFunction (copy)
	local T = {}
	local T1 = {}
	local Players = {}
	local IdentifiedAds = {}
	
	for _, AnnotationPoint in ipairs(p1.annotationPoints) do
		local BestDistance = math.huge
		local BestKey = nil
		
		for i, Value in pairs(if GetFFlagRAEnableCircleRegionFunction() then GetAvatarsForRegionFunction(p1.identificationResults.identifiedAvatars, AnnotationPoint, p1.annotationCircleRadius, p1.annotationAreaWidth, p1.annotationAreaHeight) else GetAvatarsForPointFunction(p1.identificationResults.identifiedAvatars, AnnotationPoint)) do
			local Distance = p1.identificationResults.identifiedAvatars[i].distance
			
			if Distance < BestDistance then
				BestDistance = Distance
				BestKey = i
			end
		end
		local BestValue = nil
		
		if GetFFlagReportAnythingEnableAdReportFunction() then
			local BestDistance1 = math.huge
			
			for Value, _ in pairs((GetAdsForPointFunction(p1.identificationResults.identifiedAds, AnnotationPoint))) do
				local Distance = p1.identificationResults.identifiedAds[Value].distance
				
				if Distance < BestDistance1 then
					BestDistance1 = Distance
					BestValue = Value
				end
			end
		end
		if BestKey ~= nil and not T[BestKey] then
			T[BestKey] = true
			Players[#Players + 1] = p1.identificationResults.identifiedAvatars[BestKey].player
		elseif GetFFlagReportAnythingEnableAdReportFunction() and BestValue ~= nil and not T1[BestValue] then
			T1[BestValue] = true
			IdentifiedAds[#IdentifiedAds + 1] = p1.identificationResults.identifiedAds[BestValue]
		end
	end
	return Players, IdentifiedAds
end

local function v13(p2, _, Input)
	-- upvalues: GetFFlagReportAnythingEnableAdReportFunction (copy), HttpService (copy), v10 (copy), v9 (copy), v8 (copy)
	local Flag = false
	
	for _, _ in pairs(p2.identificationResults.identifiedAvatars) do
		Flag = true
		break
	end
	local Flag1 = false
	
	if GetFFlagReportAnythingEnableAdReportFunction() then
		for _, _ in pairs(p2.identificationResults.identifiedAds) do
			Flag1 = true
			break
		end
	end
	if Flag then
		Input.tags.IDENTIFIED_AVATARS = {
			valueList = {
				{
					data = HttpService:JSONEncode((v10(p2.identificationResults.identifiedAvatars)))
				}
			}
		}
	end
	if p2.identificationResults.avatarIDStats then
		Input.tags.AVATAR_ID_STATS = {
			valueList = {
				{
					data = HttpService:JSONEncode(p2.identificationResults.avatarIDStats)
				}
			}
		}
	end
	if Flag1 and GetFFlagReportAnythingEnableAdReportFunction() then
		Input.tags.IDENTIFIED_ADS = {
			valueList = {
				{
					data = HttpService:JSONEncode((v9(p2.identificationResults.identifiedAds)))
				}
			}
		}
	end
	if p2.identificationResults.adIDStats and GetFFlagReportAnythingEnableAdReportFunction() then
		Input.tags.AD_ID_STATS = {
			valueList = {
				{
					data = HttpService:JSONEncode(p2.identificationResults.adIDStats)
				}
			}
		}
	end
	if #p2.screenshotId > 0 then
		Input.tags.SCREENSHOT_ID = { valueList = { { data = p2.screenshotId } } }
	end
	if #p2.annotationPoints > 0 then
		Input.tags.RA_ANNOTATION_POINTS = {
			valueList = {
				{ data = HttpService:JSONEncode((v8(p2.annotationPoints))) }
			}
		}
	end
	Input.tags.RA_ANNOTATION_OPTION_SEEN = {
		valueList = { { data = tostring(p2.annotationOptionSeen) } }
	}
	Input.tags.RA_ANNOTATION_PAGE_SEEN = {
		valueList = { { data = tostring(p2.annotationPageSeen) } }
	}
end

return {
	buildExperienceReportRequest = function(p3, p4, p5)
		-- upvalues: Constants (copy), InterpretAnnotations (copy), v13 (copy), GetFFlagReportAnythingEnableAdReportFunction (copy), HttpService (copy), v9 (copy)
		local Data = {
			tags = {
				ENTRY_POINT = { valueList = { { data = "in-experience" } } },
				SUBMITTER_USER_ID = { valueList = { { data = tostring(p3.localUserId) } } },
				REPORTED_ABUSE_CATEGORY = { valueList = { { data = p3.abuseReason } } },
				PLACE_ID = { valueList = { { data = tostring(p3.placeId) } } },
				REPORTER_COMMENT = { valueList = { { data = p3.abuseComment } } },
				REPORTED_ABUSE_VECTOR = { valueList = { { data = "place" } } },
				IN_EXP_MENU_ENTRY_POINT = { valueList = { { data = p3.menuEntryPoint } } },
				VARIANT = {
					valueList = { { data = p3.variant or Constants.Variant.CS } }
				}
			}
		}
		local _, InterpretAnnotationsResult2 = InterpretAnnotations(p4)
		v13(p4, p5, Data)
		
		if #InterpretAnnotationsResult2 > 0 and GetFFlagReportAnythingEnableAdReportFunction() then
			Data.tags.REPORT_TARGET_ADS = {
				valueList = {
					{
						data = HttpService:JSONEncode((v9(InterpretAnnotationsResult2)))
					}
				}
			}
		end
		return HttpService:JSONEncode(Data)
	end,
	buildOtherReportRequest = function(p3, p4, p5)
		-- upvalues: Constants (copy), InterpretAnnotations (copy), v13 (copy), GetFFlagGetHumanoidDescriptionFunction (copy), GetFFlagGetHumanoidDescriptionUpdatesV2EFunction (copy), GetHumanoidDescriptionFunction (copy), HttpService (copy)
		local Data = {
			tags = {
				ENTRY_POINT = { valueList = { { data = "in-experience" } } },
				SUBMITTER_USER_ID = { valueList = { { data = tostring(p3.localUserId) } } },
				REPORTED_ABUSE_CATEGORY = { valueList = { { data = p3.abuseReason } } },
				REPORTER_COMMENT = { valueList = { { data = p3.abuseComment } } },
				REPORTED_ABUSE_VECTOR = { valueList = { { data = "avatar" } } },
				IN_EXP_MENU_ENTRY_POINT = { valueList = { { data = p3.menuEntryPoint } } },
				VARIANT = {
					valueList = { { data = p3.variant or Constants.Variant.Unknown } }
				}
			}
		}
		local InterpretAnnotationsResult, _ = InterpretAnnotations(p4)
		v13(p4, p5, Data)
		
		if #InterpretAnnotationsResult > 0 then
			local Text = tostring(InterpretAnnotationsResult[1].UserId)
			local Input = {}
			
			for _, Player in ipairs(InterpretAnnotationsResult) do
				Input[#Input + 1] = tostring(Player.UserId)
			end
			if GetFFlagGetHumanoidDescriptionFunction() then
				local UserId = InterpretAnnotationsResult[1].UserId
				local HumanoidDescription1 = nil
				local HumanoidDescription2_1 = nil
				
				if GetFFlagGetHumanoidDescriptionUpdatesV2EFunction() then
					local IdentifiedAvatar = p4.identificationResults.identifiedAvatars[UserId]
					
					if IdentifiedAvatar and IdentifiedAvatar.humanoidDescription and IdentifiedAvatar.humanoidDescriptionStatus == "OK" then
						HumanoidDescription1 = IdentifiedAvatar.humanoidDescription
						HumanoidDescription2_1 = IdentifiedAvatar.humanoidDescriptionStatus
					else
						HumanoidDescription1, HumanoidDescription2_1 = GetHumanoidDescriptionFunction(UserId)
					end
				else
					HumanoidDescription1, HumanoidDescription2_1 = GetHumanoidDescriptionFunction(UserId)
				end
				Data.tags.REPORT_TARGET_HUMANOID_DESCRIPTION = {
					valueList = { { data = HttpService:JSONEncode(HumanoidDescription1) } }
				}
				Data.tags.REPORT_TARGET_HUMANOID_DESCRIPTION_STATUS = { valueList = { { data = HumanoidDescription2_1 } } }
				local Input1 = {}
				
				for _, Player1 in ipairs(InterpretAnnotationsResult) do
					local UserId1 = Player1.UserId
					local HumanoidDescription2 = nil
					local HumanoidDescription = nil
					
					if GetFFlagGetHumanoidDescriptionUpdatesV2EFunction() then
						local IdentifiedAvatar = p4.identificationResults.identifiedAvatars[UserId1]
						
						if IdentifiedAvatar and IdentifiedAvatar.humanoidDescription and IdentifiedAvatar.humanoidDescriptionStatus == "OK" then
							HumanoidDescription = IdentifiedAvatar.humanoidDescription
							HumanoidDescription2 = IdentifiedAvatar.humanoidDescriptionStatus
						else
							HumanoidDescription, HumanoidDescription2 = GetHumanoidDescriptionFunction(UserId1)
						end
					else
						HumanoidDescription, HumanoidDescription2 = GetHumanoidDescriptionFunction(UserId1)
					end
					Input1[#Input1 + 1] = {
						humanoidDescription = HumanoidDescription,
						outputMessage = HumanoidDescription2
					}
				end
				Data.tags.RA_ALL_ANNOTATED_HUMANOID_DESCRIPTIONS = {
					valueList = { { data = HttpService:JSONEncode(Input1) } }
				}
			end
			Data.tags.REPORT_TARGET_USER_ID = { valueList = { { data = tostring(Text) } } }
			Data.tags.RA_ALL_ANNOTATED_USER_IDS = { valueList = { { data = HttpService:JSONEncode(Input) } } }
		elseif p3.formSelectedAbuserUserId then
			if GetFFlagGetHumanoidDescriptionFunction() then
				local FormSelectedAbuserUserId = p3.formSelectedAbuserUserId
				local HumanoidDescription2_2 = nil
				local HumanoidDescription3 = nil
				
				if GetFFlagGetHumanoidDescriptionUpdatesV2EFunction() then
					local IdentifiedAvatar = p4.identificationResults.identifiedAvatars[FormSelectedAbuserUserId]
					
					if IdentifiedAvatar and IdentifiedAvatar.humanoidDescription and IdentifiedAvatar.humanoidDescriptionStatus == "OK" then
						HumanoidDescription3 = IdentifiedAvatar.humanoidDescription
						HumanoidDescription2_2 = IdentifiedAvatar.humanoidDescriptionStatus
					else
						HumanoidDescription3, HumanoidDescription2_2 = GetHumanoidDescriptionFunction(FormSelectedAbuserUserId)
					end
				else
					HumanoidDescription3, HumanoidDescription2_2 = GetHumanoidDescriptionFunction(FormSelectedAbuserUserId)
				end
				Data.tags.REPORT_TARGET_HUMANOID_DESCRIPTION = {
					valueList = { { data = HttpService:JSONEncode(HumanoidDescription3) } }
				}
				Data.tags.REPORT_TARGET_HUMANOID_DESCRIPTION_STATUS = { valueList = { { data = HumanoidDescription2_2 } } }
			end
			Data.tags.REPORT_TARGET_USER_ID = {
				valueList = { { data = tostring(p3.formSelectedAbuserUserId) } }
			}
		end
		if game:GetEngineFeature("WHAM2165") then
			return Data
		else
			return HttpService:JSONEncode(Data)
		end
	end,
	interpretAnnotations = InterpretAnnotations,
	Constants = Constants
}