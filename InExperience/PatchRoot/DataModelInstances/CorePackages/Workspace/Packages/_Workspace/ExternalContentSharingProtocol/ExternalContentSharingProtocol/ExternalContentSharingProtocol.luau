-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Parent = script.Parent.Parent
local MessageBus = require(Parent.MessageBus).MessageBus
local TModule = require(Parent.t)
local _ = require(script.Parent.ExternalContentSharingProtocolTypes)
local _ = require(Parent.MessageBus)
local Module = {
	EXTERNAL_CONTENT_SHARING_SHARE_TEXT_DESCRIPTOR = {
		mid = MessageBus.getMessageId("ExternalContentSharing", "shareText"),
		validateParams = TModule.strictInterface({
			text = TModule.string,
			context = TModule.optional(TModule.string)
		})
	},
	EXTERNAL_CONTENT_SHARING_SHARE_URL_DESCRIPTOR = {
		mid = MessageBus.getMessageId("ExternalContentSharing", "shareUrl"),
		validateParams = TModule.strictInterface({
			url = TModule.string,
			context = TModule.optional(TModule.string)
		})
	},
	EXTERNAL_CONTENT_SHARING_SHARE_IMAGE_DESCRIPTOR = {
		mid = MessageBus.getMessageId("ExternalContentSharing", "shareImage"),
		validateParams = TModule.strictInterface({
			context = TModule.optional(TModule.string),
			image = TModule.string,
			shareSheetTitle = TModule.optional(TModule.string),
			url = TModule.optional(TModule.string)
		})
	},
	EXTERNAL_CONTENT_SHARING_SHARE_VIDEO_DESCRIPTOR = {
		mid = MessageBus.getMessageId("ExternalContentSharing", "shareVideo"),
		validateParams = TModule.strictInterface({
			context = TModule.optional(TModule.string),
			shareSheetTitle = TModule.optional(TModule.string),
			url = TModule.optional(TModule.string),
			video = TModule.string
		})
	},
	EXTERNAL_CONTENT_SHARING_SET_CLIPBOARD_TEXT_DESCRIPTOR = {
		mid = MessageBus.getMessageId("ExternalContentSharing", "setClipboardText"),
		validateParams = TModule.strictInterface({
			text = TModule.string,
			context = TModule.optional(TModule.string)
		})
	}
}
Module.__index = Module

function Module.new(p1)
	-- upvalues: MessageBus (copy), Module (copy)
	return (setmetatable({ messageBus = p1 or MessageBus }, Module))
end

function Module:shareText(p1)
	self.messageBus.publish(self.EXTERNAL_CONTENT_SHARING_SHARE_TEXT_DESCRIPTOR, p1)
end

function Module:shareUrl(p1)
	self.messageBus.publish(self.EXTERNAL_CONTENT_SHARING_SHARE_URL_DESCRIPTOR, p1)
end

function Module:shareImage(p1)
	self.messageBus.publish(self.EXTERNAL_CONTENT_SHARING_SHARE_IMAGE_DESCRIPTOR, p1)
end

function Module:shareVideo(p1)
	self.messageBus.publish(self.EXTERNAL_CONTENT_SHARING_SHARE_VIDEO_DESCRIPTOR, p1)
end

function Module:setClipboardText(p1)
	self.messageBus.publish(self.EXTERNAL_CONTENT_SHARING_SET_CLIPBOARD_TEXT_DESCRIPTOR, p1)
end

Module.default = Module.new()

return Module