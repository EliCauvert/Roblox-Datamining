local BuildExperience = script:FindFirstAncestor("BuildExperience")
local _ = require(BuildExperience.Chat.chatTypes)
local AttachmentTelemetryModule = require(BuildExperience.Telemetry.attachmentTelemetry)
local GetAttachmentEventParametersModule = require(BuildExperience.Telemetry.getAttachmentEventParameters)
local GetImageAttachmentStatusModule = require(BuildExperience.Chat.getImageAttachmentStatus)
local GetResourceAttachmentStatusModule = require(BuildExperience.Chat.getResourceAttachmentStatus)
local SendBuildExperienceEventModule = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local _ = require(script.Parent.createComposerDictationTelemetry)
local _ = require(script.Parent.usePickFiles)
local config = {
	permission_denied = "NeedPermission",
	read_error = "ReadFailed"
}

return function(p1)
	-- upvalues: SendBuildExperienceEventModule (copy), config (copy), AttachmentTelemetryModule (copy), GetAttachmentEventParametersModule (copy), GetImageAttachmentStatusModule (copy), GetResourceAttachmentStatusModule (copy)
	local function _()
		-- upvalues: p1 (copy)
		return if p1.getGranularity == nil then {} else p1.getGranularity()
	end
	
	local _ = function(p2, p3)
		-- upvalues: p1 (copy), SendBuildExperienceEventModule (upval)
		p3.surface = p1.surface
		SendBuildExperienceEventModule(p2, if p1.getGranularity == nil then {} else p1.getGranularity(), p3)
	end
	
	local _ = function(Status, p2, p3)
		-- upvalues: p1 (copy), SendBuildExperienceEventModule (upval)
		SendBuildExperienceEventModule("CHAT_ATTACHMENT_PICK_FINISHED", if p1.getGranularity == nil then {} else p1.getGranularity(), {
			source = "captures",
			status = Status,
			addedCount = tostring(p2),
			availableCount = tostring(p3),
			surface = p1.surface
		})
	end
	
	return {
		logMenuOpen = function()
			-- upvalues: p1 (copy), SendBuildExperienceEventModule (upval)
			SendBuildExperienceEventModule("CHAT_ATTACHMENT_MENU_OPEN", if p1.getGranularity == nil then {} else p1.getGranularity(), { surface = p1.surface })
		end,
		logMenuDismissed = function()
			-- upvalues: p1 (copy), SendBuildExperienceEventModule (upval)
			SendBuildExperienceEventModule("CHAT_ATTACHMENT_MENU_DISMISSED", if p1.getGranularity == nil then {} else p1.getGranularity(), { surface = p1.surface })
		end,
		logMenuItemClick = function(Item)
			-- upvalues: p1 (copy), SendBuildExperienceEventModule (upval)
			SendBuildExperienceEventModule("CHAT_ATTACHMENT_MENU_ITEM_CLICK", if p1.getGranularity == nil then {} else p1.getGranularity(), { item = Item, surface = p1.surface })
		end,
		logFilePickFinished = function(Source, p2)
			-- upvalues: p1 (copy), SendBuildExperienceEventModule (upval)
			SendBuildExperienceEventModule("CHAT_ATTACHMENT_PICK_FINISHED", if p1.getGranularity == nil then {} else p1.getGranularity(), {
				source = Source,
				status = p2.status,
				addedCount = tostring(p2.addedCount),
				truncated = tostring(p2.truncated),
				surface = p1.surface
			})
		end,
		logCapturePickAtLimit = function()
			-- upvalues: p1 (copy), SendBuildExperienceEventModule (upval)
			SendBuildExperienceEventModule("CHAT_ATTACHMENT_PICK_FINISHED", if p1.getGranularity == nil then {} else p1.getGranularity(), {
				source = "captures",
				status = "AtLimit",
				addedCount = tostring(0),
				availableCount = tostring(0),
				surface = p1.surface
			})
		end,
		startCaptureGalleryPickTelemetry = function()
			-- upvalues: config (upval), p1 (copy), SendBuildExperienceEventModule (upval)
			local ReadFailed = nil
			local v1 = nil
			local Flag = false
			
			return {
				onInitialLoad = function(_, p2, p3)
					-- upvalues: ReadFailed (ref), config (upval)
					if not p2 then
						ReadFailed = if p3 == nil then "ReadFailed" else config[p3] or "ReadFailed"
					end
				end,
				confirm = function(p2)
					-- upvalues: v1 (ref)
					v1 = p2
				end,
				finish = function(p2)
					-- upvalues: Flag (ref), ReadFailed (ref), v1 (ref), p1 (upval), SendBuildExperienceEventModule (upval)
					if not Flag then
						Flag = true
						SendBuildExperienceEventModule("CHAT_ATTACHMENT_PICK_FINISHED", if p1.getGranularity == nil then {} else p1.getGranularity(), {
							source = "captures",
							status = ReadFailed or (if v1 == nil then "Cancelled" else "Success"),
							addedCount = tostring(v1 or 0),
							availableCount = tostring(if ReadFailed == nil then p2 else 0),
							surface = p1.surface
						})
						
						return
					end
				end
			}
		end,
		logImageRemoved = function(p2)
			-- upvalues: AttachmentTelemetryModule (upval), p1 (copy), GetAttachmentEventParametersModule (upval), GetImageAttachmentStatusModule (upval)
			AttachmentTelemetryModule.get().logRemoved(if p1.getGranularity == nil then {} else p1.getGranularity(), GetAttachmentEventParametersModule.forImage(p2), GetImageAttachmentStatusModule(p2))
		end,
		logResourceRemoved = function(p2)
			-- upvalues: AttachmentTelemetryModule (upval), p1 (copy), GetAttachmentEventParametersModule (upval), GetResourceAttachmentStatusModule (upval)
			AttachmentTelemetryModule.get().logRemoved(if p1.getGranularity == nil then {} else p1.getGranularity(), GetAttachmentEventParametersModule.forResource(p2), GetResourceAttachmentStatusModule(p2))
		end
	}
end