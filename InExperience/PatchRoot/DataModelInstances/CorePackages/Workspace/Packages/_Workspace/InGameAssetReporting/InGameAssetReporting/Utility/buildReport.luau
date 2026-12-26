-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.7ms ]]

local InGameAssetReporting = script:FindFirstAncestor("InGameAssetReporting")
local Parent = InGameAssetReporting.Parent
local _ = require(InGameAssetReporting.Analysis.SceneAnalysis)
local GetHumanoidDescriptionFunction = require(Parent.GetHumanoidDescription).getHumanoidDescription
local FFlagDropUnroutableMultiReportOptions = require(Parent.SharedFlags).FFlagDropUnroutableMultiReportOptions
local HttpService = game:GetService("HttpService")
local Config = { Variant = { IGARv1 = "IGARv1", IGARv3 = "IGARv3" } }

function transformTargetPlayers(List, A: number)
	-- upvalues: GetHumanoidDescriptionFunction (copy)
	local List1 = {}
	
	if A == 0 then
		A = 1
	end
	for _, Value in ipairs(List) do
		local Player = Value.player
		local Count = Value.count
		local HumanoidDescription, HumanoidDescription2 = GetHumanoidDescriptionFunction(Player.UserId)
		table.insert(List1, {
			userId = Player.UserId,
			hitCount = Count,
			hitPercentage = Count / A,
			humanoidDescription = HumanoidDescription,
			humanoidDescriptionStatus = HumanoidDescription2
		})
	end
	return List1
end

function serializeTargetPlayersIntoTagValues(Inputs)
	-- upvalues: HttpService (copy)
	local List = {}
	
	for _, Input in ipairs(Inputs) do
		table.insert(List, { data = HttpService:JSONEncode(Input) })
	end
	return List
end

local function v6(List)
	local T = {}
	
	for _, Value in ipairs(List) do
		T[#T + 1] = { Value.X, Value.Y }
	end
	return T
end

local function v7(p1): boolean --[[ Line: 78 | Recovered 1 call inlined by the compiler ]]
	local ExtractedAssets = p1.extractedAssets
	
	return #ExtractedAssets.Image > 0 or (#ExtractedAssets.Mesh > 0 or (#ExtractedAssets.Model > 0 or (#ExtractedAssets.Package > 0 or #ExtractedAssets.Text > 0)))
end

function buildReport(p1, Data, p2, Data1, Data2, Data3, p3, p4, Text)
	-- upvalues: FFlagDropUnroutableMultiReportOptions (copy), Config (copy), HttpService (copy), v6 (copy), v7 (copy)
	local Data4 = {
		tags = {
			ENTRY_POINT = { valueList = { { data = "in-experience" } } },
			SUBMITTER_USER_ID = { valueList = { { data = tostring(p1) } } },
			REPORTED_ABUSE_CATEGORY = { valueList = { { data = Data1 } } },
			REPORTED_ABUSE_SURFACE = { valueList = { { data = Data2 } } },
			PLACE_ID = { valueList = { { data = tostring(game.PlaceId) } } },
			REPORTER_COMMENT = { valueList = { { data = Data3 } } },
			REPORTED_ABUSE_VECTOR = {
				valueList = {
					{
						data = if FFlagDropUnroutableMultiReportOptions or Data2 ~= "username" then if Data2 == "text" and game:GetEngineFeature("ExperienceStateCaptureExperienceChatSupport") then "in-experience-text" else "multi" else "user_profile"
					}
				}
			},
			VARIANT = { valueList = { { data = Config.Variant.IGARv1 } } },
			IGAR_REPORT_TARGET_ASSETS = {
				valueList = { { data = HttpService:JSONEncode(p2.extractedAssets) } }
			},
			IGAR_EXTRACTION_STATS = {
				valueList = { { data = HttpService:JSONEncode(p2.stats) } }
			},
			IGAR_ANNOTATION_COORDINATES = {
				valueList = { { data = HttpService:JSONEncode((v6(p3))) } }
			}
		}
	}
	
	if game:GetEngineFeature("ExperienceStateCaptureExperienceChatSupport") and #p2.extractedAssets.Text > 0 then
		Data4.tags.IGAR_REPORT_TARGET_IN_EXPERIENCE_TEXT = {
			valueList = {
				{ data = HttpService:JSONEncode(p2.extractedAssets.Text) }
			}
		}
	end
	if game:GetEngineFeature("DeltaFactoryCloneJobId") then
		Data4.tags.IGAR_REPORT_JOBID = {
			valueList = { { data = HttpService:JSONEncode(game.JobId) } }
		}
	end
	if p4 then
		if v7(p4) then
			Data4.tags.IGAR_REPORT_TARGET_GUI_ASSETS = {
				valueList = { { data = HttpService:JSONEncode(p4.extractedAssets) } }
			}
			
			if game:GetEngineFeature("ExperienceStateCaptureExperienceChatSupport") then
				Data4.tags.IGAR_REPORT_TARGET_GUI_IN_EXPERIENCE_TEXT = {
					valueList = {
						{ data = HttpService:JSONEncode(p4.extractedAssets.Text) }
					}
				}
			end
			Data4.tags.IGAR_GUI_EXTRACTION_STATS = {
				valueList = { { data = HttpService:JSONEncode(p4.stats) } }
			}
		end
	end
	if #p2.extractedPlayers > 0 then
		local TransformTargetPlayersResult = transformTargetPlayers(p2.extractedPlayers, p2.stats.raycastCompletedCount)
		Data4.tags.IGAR_REPORT_TARGET_PLAYERS = {
			valueList = serializeTargetPlayersIntoTagValues(TransformTargetPlayersResult)
		}
		
		if not FFlagDropUnroutableMultiReportOptions and Data2 == "username" then
			Data4.tags.REPORT_TARGET_USER_ID = {
				valueList = {
					{ data = tostring(TransformTargetPlayersResult[1].userId) }
				}
			}
		end
	end
	if Data then
		Data4.tags.SCREENSHOT_ID = { valueList = { { data = Data } } }
	end
	if Text then
		Data4.tags.VARIANT.valueList[1].data = Config.Variant.IGARv3 .. "-" .. Text
	end
	if FFlagDropUnroutableMultiReportOptions or Data2 ~= "username" or #p2.extractedPlayers ~= 0 then
		return HttpService:JSONEncode(Data4)
	else
		return nil
	end
end

return buildReport