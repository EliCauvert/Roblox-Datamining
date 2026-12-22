local Users = script:FindFirstAncestor("Users")
local Parent = Users.Parent
local UsersRequestsModule = require(Users.Generated.UsersRequests)
local UserProfilesModule = require(Users.StoreExtensions.UserProfiles)

local function _(p1, p2)
	return if type(p1) == "table" then p1[p2] else nil
end

local _ = function(p1)
	return if type(p1) == "string" and p1 ~= "" then p1 else nil
end

local Frozen = table.freeze({
	"names.combinedName", "names.displayName", "names.username",
	"names.inExperienceCombinedName", "names.contactName", "names.alias",
	"isVerified", "hasRobloxSubscription"
})

local _ = function(p1)
	return if type(p1) == "boolean" then p1 else nil
end

local function toRecord(Record)
	local Names = if type(Record) == "table" then Record.names else nil
	local CombinedName = if type(Names) == "table" then Names.combinedName else nil
	local CombinedName1 = if type(CombinedName) == "string" and CombinedName ~= "" then CombinedName else nil
	local HasRobloxSubscription = if type(Record) == "table" then Record.hasRobloxSubscription else nil
	local IsVerified = if type(Record) == "table" then Record.isVerified else nil
	local Names1 = if type(Record) == "table" then Record.names else nil
	local Username = if type(Names1) == "table" then Names1.username else nil
	
	return {
		combinedName = CombinedName1,
		hasRobloxSubscription = if type(HasRobloxSubscription) == "boolean" then HasRobloxSubscription else nil,
		isVerified = if type(IsVerified) == "boolean" then IsVerified else nil,
		username = if type(Username) == "string" and Username ~= "" then Username else nil
	}
end

local function fetchData(List, Callback)
	-- upvalues: UsersRequestsModule (copy), Frozen (copy), toRecord (copy)
	local List1 = {}
	
	for i in List do
		table.insert(List1, i)
	end
	local CallbackResult = Callback(List1)
	table.sort(CallbackResult)
	
	local function fill(p1)
		-- upvalues: List (copy)
		for i in List do
			if p1[i] == nil then
				p1[i] = {}
			end
		end
		return p1
	end
	
	return (UsersRequestsModule.GetProfiles({ fields = Frozen, userIds = CallbackResult }):andThen(function(Result)
		-- upvalues: fill (copy), toRecord (upval)
		local t = {}
		local ProfileDetails = if type(Result) == "table" then Result.profileDetails else nil
		
		if type(ProfileDetails) ~= "table" then
			return (fill(t))
		end
		for _, profileDetail in ProfileDetails do
			if type(profileDetail) == "table" then
				local UserId = if type(profileDetail) == "table" then profileDetail.userId else nil
				
				if UserId ~= nil then
					t[tostring(UserId)] = toRecord(profileDetail)
				end
			end
		end
		return (fill(t))
	end))
end

local CreateEntityStoreModule = require(Parent.Data.createEntityStore)

return require(Parent.Host.hostScoped)("Users.UserProfiles", function(p2)
	-- upvalues: UserProfilesModule (copy), fetchData (copy), CreateEntityStoreModule (copy)
	local NewUserProfiles = UserProfilesModule.create(p2)
	local EntityStoreModule = CreateEntityStoreModule(p2, {
		name = "Users.UserProfiles",
		cache = {
			fetchedFields = table.freeze({
				"combinedName",
				"hasRobloxSubscription",
				"isVerified",
				"username"
			})
		},
		resolver = { queueProcessDelaySec = 0, requestBatchSize = 25 },
		fetchData = function(p3)
			-- upvalues: fetchData (upval), NewUserProfiles (copy)
			return (fetchData(p3, NewUserProfiles.filterKeys))
		end
	})
	local Copy = table.clone(EntityStoreModule)
	Copy.getNamesByUserIds = NewUserProfiles.api(EntityStoreModule).getNamesByUserIds
	
	return Copy
end)