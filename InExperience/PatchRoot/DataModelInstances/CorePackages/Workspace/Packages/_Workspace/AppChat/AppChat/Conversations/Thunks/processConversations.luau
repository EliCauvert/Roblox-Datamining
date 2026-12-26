-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local UserModel = require(Parent.UserLib).Models.UserModel
local AddUsersFunction = require(Parent.UserLib).Actions.AddUsers

local function extractConversationsAndUsers(List, Users)
	-- upvalues: UserModel (copy)
	local Ids = {}
	local FromDataTableResults = {}
	
	for _, Value in List do
		table.insert(Ids, Value.id)
		
		if Value.participant_user_ids then
			for _, ParticipantUserId in Value.participant_user_ids do
				local Text = tostring(ParticipantUserId)
				
				if not FromDataTableResults[Text] then
					local UserData = Value.user_data
					
					if UserData then
						local User = UserData[Text]
						
						if User then
							local User1 = Users[Text]
							local FromDataTableResult = UserModel.fromDataTable({
								id = User.id,
								name = User.name,
								displayName = if User1 then User1.displayName else User.display_name,
								isFriend = if User1 then User1.isFriend else false
							})
							FromDataTableResults[FromDataTableResult.id] = FromDataTableResult
						end
					end
				end
			end
		else
			for _, Participant in ipairs(Value.participants) do
				if not FromDataTableResults[tostring(Participant.targetId)] then
					local User = Users[tostring(Participant.targetId)] or UserModel.fromDataTable({
						isFriend = false,
						id = Participant.targetId,
						name = Participant.name,
						displayName = Participant.displayName
					})
					FromDataTableResults[User.id] = User
				end
			end
		end
	end
	return Ids, FromDataTableResults
end

return function(p1)
	-- upvalues: extractConversationsAndUsers (copy), AddUsersFunction (copy)
	return function(p2)
		-- upvalues: p1 (copy), extractConversationsAndUsers (upval), AddUsersFunction (upval)
		if p1 then
			local _, ExtractConversationsAndUsersResult2 = extractConversationsAndUsers(p1, p2:getState().Users or {})
			p2:dispatch(AddUsersFunction(ExtractConversationsAndUsersResult2))
		end
	end
end