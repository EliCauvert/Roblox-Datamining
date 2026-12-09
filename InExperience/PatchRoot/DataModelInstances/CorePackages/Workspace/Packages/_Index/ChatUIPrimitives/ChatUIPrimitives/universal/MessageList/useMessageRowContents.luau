local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local FFlagExpChatIdentityDisplayColorModule = require(ChatUIPrimitives.Flags.FFlagExpChatIdentityDisplayColor)
local FFlagExpChatMessageListTranslationAndRephraseModule = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListTranslationAndRephrase)
local FFlagExpChatTextChannelWindowPlayerRoles = require(Parent.SharedFlags).FFlagExpChatTextChannelWindowPlayerRoles
local _ = require(script.Parent.Parent.Types)
local GetReplyPreviewModule = require(script.Parent.Reply.getReplyPreview)
local _ = require(script.Parent.groupMessages)
local UnpackContentModule = require(script.Parent.Parent.ContentKinds.unpackContent)

local function contentKindsKey(p1): string
	-- upvalues: UnpackContentModule (copy)
	local List = {}
	
	for _, content in p1.message.contents do
		local UnpackContentModuleResult = UnpackContentModule(content)
		
		if UnpackContentModuleResult ~= nil then
			table.insert(List, UnpackContentModuleResult)
		end
	end
	return table.concat(List, ",")
end

return function(Callback)
	-- upvalues: FFlagExpChatMessageListTranslationAndRephraseModule (copy), ReactModule (copy), SignalsModule (copy), FFlagExpChatIdentityDisplayColorModule (copy), FFlagExpChatTextChannelWindowPlayerRoles (copy), contentKindsKey (copy), SignalsReactModule (copy), UnpackContentModule (copy), GetReplyPreviewModule (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), contentKindsKey (upval), Callback (copy)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: contentKindsKey (upval), Callback (upval)
			return contentKindsKey(Callback(p2))
		end)
	end, { Callback })))
	
	return {
		getMessageId = if FFlagExpChatMessageListTranslationAndRephraseModule then ReactModule.useMemo(function()
			-- upvalues: SignalsModule (upval), Callback (copy)
			return SignalsModule.createComputed(function(p2)
				-- upvalues: Callback (upval)
				return Callback(p2).message.id
			end)
		end, { Callback }) else nil,
		getIdentity = ReactModule.useMemo(function()
			-- upvalues: Callback (copy), FFlagExpChatIdentityDisplayColorModule (upval), FFlagExpChatTextChannelWindowPlayerRoles (upval)
			return function(p2)
				-- upvalues: Callback (upval), FFlagExpChatIdentityDisplayColorModule (upval), FFlagExpChatTextChannelWindowPlayerRoles (upval)
				local Author = Callback(p2).message.author
				
				return if Author == nil then nil else {
					isRobloxVerified = false,
					userId = Author.userId,
					displayName = Author.displayName,
					displayColor = if FFlagExpChatIdentityDisplayColorModule then Author.displayColor else nil,
					roles = if FFlagExpChatTextChannelWindowPlayerRoles then Author.roles else nil,
					avatarContent = `rbxthumb://type=AvatarHeadShot&id={Author.userId}&w=150&h=150`
				}
			end
		end, { Callback }),
		contents = ReactModule.useMemo(function()
			-- upvalues: Callback (copy), UnpackContentModule (upval)
			local List = {}
			
			for i, content in Callback(false).message.contents do
				local UnpackContentModuleResult = UnpackContentModule(content)
				
				if UnpackContentModuleResult ~= nil then
					table.insert(List, {
						kind = UnpackContentModuleResult,
						getContent = function(p2)
							-- upvalues: Callback (upval), i (copy), UnpackContentModule (upval), UnpackContentModuleResult (copy), content (copy)
							local Content = Callback(p2).message.contents[i]
							
							return if UnpackContentModule(Content) == UnpackContentModuleResult then Content else content
						end
					})
				end
			end
			return List
		end, { Callback, UseSignalStateResult }),
		kindsKey = UseSignalStateResult,
		replyText = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
			-- upvalues: SignalsModule (upval), GetReplyPreviewModule (upval), Callback (copy)
			return SignalsModule.createComputed(function(p2)
				-- upvalues: GetReplyPreviewModule (upval), Callback (upval)
				return GetReplyPreviewModule.getReplyText(Callback(p2).message)
			end)
		end, { Callback }))),
		replyLabel = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
			-- upvalues: SignalsModule (upval), GetReplyPreviewModule (upval), Callback (copy)
			return SignalsModule.createComputed(function(p2)
				-- upvalues: GetReplyPreviewModule (upval), Callback (upval)
				return GetReplyPreviewModule.getReplyLabel(Callback(p2).message)
			end)
		end, { Callback })))
	}
end