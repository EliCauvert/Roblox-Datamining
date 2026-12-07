local Players = game:GetService("Players")
local Parent = script.Parent
local Parent1 = Parent.Parent
local CryoModule = require(Parent1.Cryo)
local SignalsModule = require(Parent1.Signals)
local PeopleUtilityModule = require(Parent.PeopleUtility)

return ((function()
	-- upvalues: Players (copy), PeopleUtilityModule (copy), SignalsModule (copy), CryoModule (copy)
	local SortPeopleResult = PeopleUtilityModule.sortPeople((Players:GetPlayers()))
	local Signal, Signal2 = SignalsModule.createSignal(SortPeopleResult)
	local Signal1, Signal2_1 = SignalsModule.createSignal({})
	local JoinResult = {}
	local JoinResult1 = {}
	local MapResult = CryoModule.List.map(SortPeopleResult, function(Player)
		return Player.UserId
	end)
	
	local function fetchProfiles(MapResult)
		-- upvalues: JoinResult (ref), PeopleUtilityModule (upval), CryoModule (upval), Signal2_1 (copy)
		local List = {}
		
		for _, value in MapResult do
			local Text = tostring(value)
			
			if not JoinResult[Text] then
				table.insert(List, Text)
			end
		end
		if #List > 0 then
			JoinResult = CryoModule.Dictionary.join(JoinResult, (PeopleUtilityModule.getInExperienceCombinedName(List)))
			Signal2_1(JoinResult)
		end
	end
	
	local function fetchPlatformData(MapResult)
		-- upvalues: JoinResult1 (ref), PeopleUtilityModule (upval), CryoModule (upval)
		local List = {}
		
		for _, value in MapResult do
			local Text = tostring(value)
			
			if not JoinResult1[Text] then
				table.insert(List, Text)
			end
		end
		if #List > 0 then
			JoinResult1 = CryoModule.Dictionary.join(JoinResult1, (PeopleUtilityModule.getPlatformData(List)))
		end
	end
	
	local function addPerson(Player: Player)
		-- upvalues: SortPeopleResult (ref), PeopleUtilityModule (upval), CryoModule (upval), Signal2 (copy), MapResult (ref), fetchProfiles (copy), fetchPlatformData (copy)
		local v1 = 1
		
		for i, value in SortPeopleResult do
			if PeopleUtilityModule.comparePeople(Player, value) then
				v1 = i
				break
			else
				v1 = i + 1
				continue
			end
		end
		SortPeopleResult = if #SortPeopleResult < v1 then CryoModule.List.join(SortPeopleResult, { Player }) else CryoModule.List.join(CryoModule.List.getRange(SortPeopleResult, 1, v1 - 1), { Player }, CryoModule.List.getRange(SortPeopleResult, v1, #SortPeopleResult))
		Signal2(SortPeopleResult)
		MapResult = CryoModule.List.join(MapResult, { Player.UserId })
		fetchProfiles({ Player.UserId })
		fetchPlatformData({ Player.UserId })
	end
	
	local function removePerson(Player: Player)
		-- upvalues: CryoModule (upval), SortPeopleResult (ref), Signal2 (copy), MapResult (ref), JoinResult (ref), JoinResult1 (ref), Signal2_1 (copy)
		local FilterResult = CryoModule.List.filter(SortPeopleResult, function(Player1): boolean
			-- upvalues: Player (copy)
			return Player1 ~= Player
		end)
		
		if #FilterResult ~= #SortPeopleResult then
			SortPeopleResult = FilterResult
			Signal2(SortPeopleResult)
			local UserId = Player.UserId
			MapResult = CryoModule.List.filter(MapResult, function(UserId1): boolean
				-- upvalues: UserId (copy)
				return UserId1 ~= UserId
			end)
			local Text = tostring(UserId)
			JoinResult[Text] = nil
			JoinResult1[Text] = nil
			Signal2_1(JoinResult)
			
			return
		end
	end
	
	local function getProfile(p1)
		-- upvalues: JoinResult (ref), fetchProfiles (copy)
		local Text = tostring(p1)
		
		if not JoinResult[Text] then
			fetchProfiles({ p1 })
		end
		return JoinResult[Text]
	end
	
	local function getPlatformName(p1)
		-- upvalues: JoinResult1 (ref), fetchPlatformData (copy)
		local Text = tostring(p1)
		
		if not JoinResult1[Text] then
			fetchPlatformData({ p1 })
		end
		return JoinResult1[Text].platformName
	end
	
	local function getPlatformProfileId(p1)
		-- upvalues: JoinResult1 (ref), fetchPlatformData (copy)
		local Text = tostring(p1)
		
		if not JoinResult1[Text] then
			fetchPlatformData({ p1 })
		end
		return JoinResult1[Text].platformProfileId
	end
	
	fetchProfiles(MapResult)
	fetchPlatformData(MapResult)
	Players.PlayerAdded:Connect(addPerson)
	Players.PlayerRemoving:Connect(removePerson)
	
	return {
		people = Signal,
		peopleProfiles = Signal1,
		getProfile = getProfile,
		getPlatformName = getPlatformName,
		getPlatformProfileId = getPlatformProfileId
	}
end)())