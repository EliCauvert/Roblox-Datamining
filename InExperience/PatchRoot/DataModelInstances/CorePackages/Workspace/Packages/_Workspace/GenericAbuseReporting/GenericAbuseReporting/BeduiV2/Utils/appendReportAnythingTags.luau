-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local HttpService = game:GetService("HttpService")
local GetFFlagReportAnythingEnableAdReportFunction = require(Parent.SharedFlags).GetFFlagReportAnythingEnableAdReport

local function transformVectorArray(ConvexHull)
	local T = {}
	
	for _, Value in ipairs(ConvexHull) do
		T[#T + 1] = { Value.X, Value.Y }
	end
	return T
end

local function transformIdentifiedAds(IdentifiedAds)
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

local function transformIdentifiedAvatars(IdentifiedAvatars)
	-- upvalues: transformVectorArray (copy)
	local T = {}
	
	for i, IdentifiedAvatar in pairs(IdentifiedAvatars) do
		local Data = {
			userId = tostring(i),
			distance = IdentifiedAvatar.distance,
			boundingBox = {
				minX = IdentifiedAvatar.boundingBox.min.X,
				minY = IdentifiedAvatar.boundingBox.min.Y,
				maxX = IdentifiedAvatar.boundingBox.max.X,
				maxY = IdentifiedAvatar.boundingBox.max.Y
			},
			hitRate = IdentifiedAvatar.hitRate,
			convexHull = transformVectorArray(IdentifiedAvatar.convexHull)
		}
		
		if IdentifiedAvatar.pointProcessingStats ~= nil then
			Data.pointProcessingStats = {
				if IdentifiedAvatar.pointProcessingStats.wasSkipped then 1 else 0,
				IdentifiedAvatar.pointProcessingStats.total,
				IdentifiedAvatar.pointProcessingStats.offScreenDiscardCount,
				IdentifiedAvatar.pointProcessingStats.tooCloseDiscardCount
			}
		end
		T[#T + 1] = Data
	end
	return T
end

local function hasIdentifiedAvatars(p1): boolean
	for _ in pairs(p1.identifiedAvatars) do
		return true
	end
	return false
end

local function hasIdentifiedAds(p2): boolean
	for _ in pairs(p2.identifiedAds) do
		return true
	end
	return false
end

return {
	appendReportAnythingTags = function(p3, p4)
		-- upvalues: HttpService (copy), transformIdentifiedAvatars (copy), GetFFlagReportAnythingEnableAdReportFunction (copy), transformIdentifiedAds (copy)
		if not p4 then
			return p3
		end
		local IdentificationResults = p4.identificationResults
		local Flag = false
		
		for _ in pairs(IdentificationResults.identifiedAvatars) do
			Flag = true
			break
		end
		if Flag then
			p3.IDENTIFIED_AVATARS = {
				valueList = {
					{
						data = HttpService:JSONEncode((transformIdentifiedAvatars(IdentificationResults.identifiedAvatars)))
					}
				}
			}
		end
		if IdentificationResults.avatarIDStats then
			p3.AVATAR_ID_STATS = {
				valueList = {
					{
						data = HttpService:JSONEncode(IdentificationResults.avatarIDStats)
					}
				}
			}
		end
		if GetFFlagReportAnythingEnableAdReportFunction() then
			local Flag1 = false
			
			for _ in pairs(IdentificationResults.identifiedAds) do
				Flag1 = true
				break
			end
			if Flag1 then
				p3.IDENTIFIED_ADS = {
					valueList = {
						{
							data = HttpService:JSONEncode((transformIdentifiedAds(IdentificationResults.identifiedAds)))
						}
					}
				}
			end
			if IdentificationResults.adIDStats then
				p3.AD_ID_STATS = {
					valueList = {
						{
							data = HttpService:JSONEncode(IdentificationResults.adIDStats)
						}
					}
				}
			end
		end
		if #p4.screenshotId > 0 then
			p3.SCREENSHOT_ID = { valueList = { { data = p4.screenshotId } } }
		end
		return p3
	end
}