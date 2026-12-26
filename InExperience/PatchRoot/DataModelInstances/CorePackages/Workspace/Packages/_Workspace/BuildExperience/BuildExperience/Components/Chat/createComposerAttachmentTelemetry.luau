-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local _ = require(BuildExperience.Chat.chatTypes)
local AttachmentTelemetryModule = require(BuildExperience.Telemetry.attachmentTelemetry)
local GetAttachmentEventParametersModule = require(BuildExperience.Telemetry.getAttachmentEventParameters)
local GetImageAttachmentStatusModule = require(BuildExperience.Chat.getImageAttachmentStatus)
local GetResourceAttachmentStatusModule = require(BuildExperience.Chat.getResourceAttachmentStatus)
local SendBuildExperienceEventModule = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local _ = require(script.Parent.createComposerDictationTelemetry)
local _ = require(script.Parent.usePickFiles)
local Config = {
	permission_denied = "NeedPermission",
	read_error = "ReadFailed"
}

return function(p1)
	-- upvalues: SendBuildExperienceEventModule (copy), Config (copy), AttachmentTelemetryModule (copy), GetAttachmentEventParametersModule (copy), GetImageAttachmentStatusModule (copy), GetResourceAttachmentStatusModule (copy)
	local function getGranularity() --[[ Line: 60 | Recovered 10 calls inlined by the compiler ]]
		-- upvalues: p1 (copy)
		return if p1.getGranularity == nil then {} else p1.getGranularity()
	end
	
	local function send(p2, p3)
		-- upvalues: p1 (copy), SendBuildExperienceEventModule (upval), getGranularity (copy)
		p3.surface = p1.surface
		SendBuildExperienceEventModule(p2, getGranularity(), p3)
	end
	
	local function logCapturePickFinished(Status, p2, p3) --[[ Line: 69 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: p1 (copy), SendBuildExperienceEventModule (upval), getGranularity (copy)
		SendBuildExperienceEventModule("CHAT_ATTACHMENT_PICK_FINISHED", getGranularity(), {
			source = "captures",
			status = Status,
			addedCount = tostring(p2),
			availableCount = tostring(p3),
			surface = p1.surface
		})
	end
	
	return {
		logMenuOpen = function()
			-- upvalues: p1 (copy), SendBuildExperienceEventModule (upval), getGranularity (copy)
			SendBuildExperienceEventModule("CHAT_ATTACHMENT_MENU_OPEN", getGranularity(), { surface = p1.surface })
		end,
		logMenuDismissed = function()
			-- upvalues: p1 (copy), SendBuildExperienceEventModule (upval), getGranularity (copy)
			SendBuildExperienceEventModule("CHAT_ATTACHMENT_MENU_DISMISSED", getGranularity(), { surface = p1.surface })
		end,
		logMenuItemClick = function(Item)
			-- upvalues: p1 (copy), SendBuildExperienceEventModule (upval), getGranularity (copy)
			SendBuildExperienceEventModule("CHAT_ATTACHMENT_MENU_ITEM_CLICK", getGranularity(), { item = Item, surface = p1.surface })
		end,
		logFilePickFinished = function(Source, p2)
			-- upvalues: p1 (copy), SendBuildExperienceEventModule (upval), getGranularity (copy)
			SendBuildExperienceEventModule("CHAT_ATTACHMENT_PICK_FINISHED", getGranularity(), {
				source = Source,
				status = p2.status,
				addedCount = tostring(p2.addedCount),
				truncated = tostring(p2.truncated),
				surface = p1.surface
			})
		end,
		logCapturePickAtLimit = function()
			-- upvalues: p1 (copy), SendBuildExperienceEventModule (upval), getGranularity (copy), logCapturePickFinished (copy)
			logCapturePickFinished("AtLimit", 0, 0)
		end,
		startCaptureGalleryPickTelemetry = function()
			-- upvalues: Config (upval), p1 (copy), SendBuildExperienceEventModule (upval), getGranularity (copy), logCapturePickFinished (copy)
			local ReadFailed = nil
			local v1 = nil
			local Flag = false
			
			return {
				onInitialLoad = function(_, p2, p3)
					-- upvalues: ReadFailed (ref), Config (upval)
					if not p2 then
						ReadFailed = if p3 == nil then "ReadFailed" else Config[p3] or "ReadFailed"
					end
				end,
				confirm = function(p2)
					-- upvalues: v1 (ref)
					v1 = p2
				end,
				finish = function(p2)
					-- upvalues: Flag (ref), ReadFailed (ref), v1 (ref), p1 (upval), SendBuildExperienceEventModule (upval), getGranularity (upval), logCapturePickFinished (upval)
					if not Flag then
						Flag = true
						logCapturePickFinished(ReadFailed or (if v1 == nil then "Cancelled" else "Success"), v1 or 0, if ReadFailed == nil then p2 else 0)
					end
				end
			}
		end,
		logImageRemoved = function(p2)
			-- upvalues: AttachmentTelemetryModule (upval), p1 (copy), GetAttachmentEventParametersModule (upval), GetImageAttachmentStatusModule (upval), getGranularity (copy)
			AttachmentTelemetryModule.get().logRemoved(getGranularity(), GetAttachmentEventParametersModule.forImage(p2), GetImageAttachmentStatusModule(p2))
		end,
		logResourceRemoved = function(p2)
			-- upvalues: AttachmentTelemetryModule (upval), p1 (copy), GetAttachmentEventParametersModule (upval), GetResourceAttachmentStatusModule (upval), getGranularity (copy)
			AttachmentTelemetryModule.get().logRemoved(getGranularity(), GetAttachmentEventParametersModule.forResource(p2), GetResourceAttachmentStatusModule(p2))
		end
	}
end