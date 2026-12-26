-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("Squads").Parent
local HttpService = game:GetService("HttpService")
local SquadPromptType = require(Parent.SquadsCore.Enums).SquadPromptType

return function(p1)
	-- upvalues: HttpService (copy), SquadPromptType (copy)
	return function(p2)
		-- upvalues: p1 (copy), HttpService (upval), SquadPromptType (upval)
		return p1.squadExternalContext.inviteToParentChannel(p1.dispatch, p1.parentChannel, p1.userIds):andThen(function(Result)
			-- upvalues: p1 (upval)
			if p1.onSuccessCallback then
				p1.onSuccessCallback(Result)
			end
		end):catch(function(Err)
			-- upvalues: HttpService (upval), p1 (upval), p2 (copy), SquadPromptType (upval)
			local Success, Result = pcall(function()
				-- upvalues: HttpService (upval), Err (copy)
				return HttpService:JSONDecode(Err.Body)
			end)
			p1.squadExternalContext.setSquadPrompt(p2, {
				hideCancelButton = true,
				promptType = if Success and Result and Result.reason_code == "participant_chat_disabled" then SquadPromptType.ParticipantChatDisabled else SquadPromptType.Error
			})
			
			if p1.onErrorCallback then
				p1.onErrorCallback()
			end
		end)
	end
end