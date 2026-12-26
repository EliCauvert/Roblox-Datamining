-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local PromiseModule = require(Parent.Promise)
local ChatConstantsModule = require(script.Parent.chatConstants)
local DownloadGeneratedImageAsyncModule = require(BuildExperience.utils.downloadGeneratedImageAsync)
local MonetizationFailureCausesModule = require(BuildExperience.utils.monetizationFailureCauses)

return {
	awaitRequestState = function(Callback, p1)
		while Callback(false).status == "pending" do
			if p1 <= os.clock() then
				return Callback(false)
			end
			task.wait()
		end
		return Callback(false)
	end,
	isConversationGone = function(Gone): boolean
		-- upvalues: CreatorAgentChatModule (copy)
		return Gone == CreatorAgentChatModule.ErrorCodes.NotFound or Gone == CreatorAgentChatModule.ErrorCodes.Gone
	end,
	getToolCallOrder = function(p2, ToolCallId)
		for i, ActivityItem in p2.activityItems do
			if ActivityItem.kind == "tool_call" and ActivityItem.toolCallId == ToolCallId then
				return i
			end
		end
		local List = {}
		
		for ToolCall in p2.toolCalls do
			table.insert(List, ToolCall)
		end
		table.sort(List)
		
		for i, Value in List do
			if Value == ToolCallId then
				return i
			end
		end
		return 0
	end,
	withGeneratedImage = function(p3, p4, Callback)
		-- upvalues: DownloadGeneratedImageAsyncModule (copy), ChatConstantsModule (copy), MonetizationFailureCausesModule (copy), PromiseModule (copy)
		if p3 == nil then
			return Callback(nil)
		else
			return DownloadGeneratedImageAsyncModule(p3):timeout(ChatConstantsModule.CAS_RPC_TIMEOUT_SECONDS, MonetizationFailureCausesModule.MESSAGES.imagePreparing):andThen(Callback, function(p5)
				-- upvalues: MonetizationFailureCausesModule (upval), PromiseModule (upval), p4 (copy)
				local ImageFailed = if typeof(p5) == "string" and MonetizationFailureCausesModule.classify(p5) ~= nil then p5 else MonetizationFailureCausesModule.MESSAGES.imageFailed
				
				return PromiseModule.reject({ retryable = true, errorMessage = `{p4} {ImageFailed}` })
			end)
		end
	end
}