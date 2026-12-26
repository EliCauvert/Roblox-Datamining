-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local CaptureService = game:GetService("CaptureService")
local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local ToastTriggeredModule = require(Parent.Actions.ToastTriggered)
local CapturesToastTypeModule = require(Parent.Enums.CapturesToastType)
local FFlagCapturesInExpUseMomentsCreationModule = require(Parent.Flags.FFlagCapturesInExpUseMomentsCreation)
local FFlagCapturesInExpMomentFailedToastModule = require(Parent.Flags.FFlagCapturesInExpMomentFailedToast)

if FFlagCapturesInExpUseMomentsCreationModule then
	local MomentsCreationModule = require(Parent1.MomentsCreation)
	local _ = require(Parent1.MomentsTypes)
	local PublishMomentWithTagsFunction = MomentsCreationModule.publishMomentWithTags
	
	return function(p1, p2, p3, p4, p5, p6)
		-- upvalues: FFlagCapturesInExpMomentFailedToastModule (copy), ToastTriggeredModule (copy), CapturesToastTypeModule (copy), PublishMomentWithTagsFunction (copy)
		return function(p7)
			-- upvalues: FFlagCapturesInExpMomentFailedToastModule (upval), ToastTriggeredModule (upval), CapturesToastTypeModule (upval), PublishMomentWithTagsFunction (upval), p1 (copy), p2 (copy), p3 (copy), p4 (copy), p5 (copy), p6 (copy)
			if PublishMomentWithTagsFunction(p1, p2, p3, p4, p5, p6, if FFlagCapturesInExpMomentFailedToastModule then function()
				-- upvalues: p7 (copy), ToastTriggeredModule (upval), CapturesToastTypeModule (upval)
				p7:dispatch(ToastTriggeredModule(CapturesToastTypeModule.MomentFailed))
			end else nil) then
				p7:dispatch(ToastTriggeredModule(CapturesToastTypeModule.MomentProcessing))
			end
		end
	end
else
	local _ = require(Parent1.MomentsCreationFlow)
	local MomentsCreationModule = require(Parent1.MomentsCreation)
	local MomentsCommonModule = require(Parent1.MomentsCommon)
	local _ = require(Parent1.MomentsTypes)
	local NormalizeMomentMetadataModule = require(Parent.Utils.normalizeMomentMetadata)
	local GetFFlagMomentsUseUploadPostAsyncFunction = MomentsCommonModule.Flags.GetFFlagMomentsUseUploadPostAsync
	local MakePostMetadataFunction = MomentsCreationModule.makePostMetadata
	
	return function(Capture, p1, FeedRegistrationInfo, p2)
		-- upvalues: NormalizeMomentMetadataModule (copy), GetFFlagMomentsUseUploadPostAsyncFunction (copy), MakePostMetadataFunction (copy), CaptureService (copy), ToastTriggeredModule (copy), CapturesToastTypeModule (copy)
		return function(p3)
			-- upvalues: NormalizeMomentMetadataModule (upval), p1 (copy), GetFFlagMomentsUseUploadPostAsyncFunction (upval), MakePostMetadataFunction (upval), Capture (copy), p2 (copy), CaptureService (upval), FeedRegistrationInfo (copy), ToastTriggeredModule (upval), CapturesToastTypeModule (upval)
			local NormalizeMomentMetadataModuleResult = NormalizeMomentMetadataModule(p1)
			
			if GetFFlagMomentsUseUploadPostAsyncFunction() then
				local PostMetadata = MakePostMetadataFunction(p1, Capture)
				pcall(function()
					-- upvalues: p2 (upval), PostMetadata (copy)
					(p2 or game:GetService("MomentsService")):CreatePostAsync(PostMetadata)
				end)
			else
				pcall(function()
					-- upvalues: CaptureService (upval), Capture (upval), NormalizeMomentMetadataModuleResult (copy), FeedRegistrationInfo (upval)
					CaptureService:UploadCaptureAndPostMoment(Capture, NormalizeMomentMetadataModuleResult, FeedRegistrationInfo)
				end)
			end
			p3:dispatch(ToastTriggeredModule(CapturesToastTypeModule.MomentProcessing))
		end
	end
end