-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script.Parent.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local FoundationModule = require(Parent.Foundation)
local ChatUIPrimitivesModule = require(Parent.ChatUIPrimitives)
local MessageModule = require(script.Parent.Message)
local MessageWriterContextModule = require(script.Parent.MessageWriterContext)
local UseInExperienceLocalizationFunction = ChatUIPrimitivesModule.Hooks.useInExperienceLocalization
local Meta = setmetatable({}, { __mode = "k" })

return function(p1, Callback)
	-- upvalues: MessageWriterContextModule (copy), UseInExperienceLocalizationFunction (copy), ReactModule (copy), SignalsModule (copy), Meta (copy), MessageModule (copy), FoundationModule (copy)
	local UseMessageWriterResult = MessageWriterContextModule.useMessageWriter()
	local UseInExperienceLocalizationResult = UseInExperienceLocalizationFunction()
	ReactModule.useEffect(function()
		-- upvalues: UseMessageWriterResult (copy), p1 (copy), SignalsModule (upval), Callback (copy), Meta (upval), UseInExperienceLocalizationResult (copy), MessageModule (upval), FoundationModule (upval)
		if not UseMessageWriterResult or p1 == nil then return end
		if p1.Name ~= "RBXGeneral" then return end
		return (SignalsModule.createEffect(function(p2)
			-- upvalues: Callback (upval), Meta (upval), p1 (copy), UseInExperienceLocalizationResult (upval), UseMessageWriterResult (upval), MessageModule (upval), FoundationModule (upval)
			if not Callback(p2) or Meta[p1] then return end
			local CoreScriptsTextChatChatWindowSummarySystemMessage = UseInExperienceLocalizationResult("CoreScripts.TextChat.ChatWindow.SummarySystemMessage")
			
			if CoreScriptsTextChatChatWindowSummarySystemMessage == "" then
				CoreScriptsTextChatChatWindowSummarySystemMessage = "Roblox auto-generates summaries of players' messages."
			end
			Meta[p1] = true
			UseMessageWriterResult.write(MessageModule.createExperienceSystemMessage(CoreScriptsTextChatChatWindowSummarySystemMessage, "Roblox.Summary.Info:" .. p1.Name, FoundationModule.Enums.IconName.Nebula))
		end))
	end, {
		UseMessageWriterResult,
		UseInExperienceLocalizationResult,
		p1,
		Callback
	})
end