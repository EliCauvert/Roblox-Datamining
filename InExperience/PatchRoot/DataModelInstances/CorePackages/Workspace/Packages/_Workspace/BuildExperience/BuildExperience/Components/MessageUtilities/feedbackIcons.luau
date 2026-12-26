-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

local HttpService = game:GetService("HttpService")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local PromiseModule = require(Parent.Promise)
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local PlaceVersionHistoryModule = require(Parent.DataHydration.PlaceVersionHistory)
local _ = require(BuildExperience.Chat.chatTypes)
local FeedbackActionModule = require(script.Parent.FeedbackAction)
local _ = require(script.Parent.UserFeedback)
local GetAgentRollbackRequestStoreModule = require(BuildExperience.Stores.GetAgentRollbackRequestStore)
local IconName = FoundationModule.Enums.IconName
local Debug = CreatorAgentChatModule.debug
local BuildAgentRollbackNoteTimeoutSeconds = game:DefineFastInt("BuildAgentRollbackNoteTimeoutSeconds", 5)

local function formatDebugValue(RawError)
	-- upvalues: HttpService (copy)
	if typeof(RawError) == "table" then
		local Success, Result = pcall(function()
			-- upvalues: HttpService (upval), RawError (copy)
			return HttpService:JSONEncode(RawError)
		end)
		
		if Success then
			return Result
		end
	end
	return (tostring(RawError))
end

local function getVersionNumber(p1): number --[[ Line: 95 | Recovered 1 call inlined by the compiler ]]
	return (tonumber(p1.version))
end

local function findVersionNote(p1, RollbackTargetVersionNumber)
	-- upvalues: getVersionNumber (copy)
	if p1 == nil or typeof(p1.placeVersions) ~= "table" then
		return nil
	end
	for _, PlaceVersion in p1.placeVersions do
		if getVersionNumber(PlaceVersion) == RollbackTargetVersionNumber then
			return {
				title = PlaceVersion.title,
				description = PlaceVersion.description
			}
		end
	end
	return nil
end

local function fetchVersionNote(PlaceVersionHistoryStore, PlaceId, RestoredVersion, Cursor, A: number)
	-- upvalues: PromiseModule (copy), findVersionNote (copy), fetchVersionNote (copy)
	if A <= 0 then
		return PromiseModule.resolve(nil)
	else
		return PlaceVersionHistoryStore.fetchPageHistory(PlaceId, { cursor = Cursor }):andThen(function(Result)
			-- upvalues: findVersionNote (upval), RestoredVersion (copy), fetchVersionNote (upval), PlaceVersionHistoryStore (copy), PlaceId (copy), A (copy)
			local v1 = findVersionNote(Result, RestoredVersion)
			
			if v1 ~= nil then
				return v1
			elseif Result.nextCursor == nil or Result.nextCursor == "" then
				return nil
			else
				return fetchVersionNote(PlaceVersionHistoryStore, PlaceId, RestoredVersion, Result.nextCursor, A - 1)
			end
		end)
	end
end

return {
	canRevert = function(p2): boolean
		local Enabled = false
		
		if p2.placeId ~= nil then
			local RollbackTargetVersionNumber = nil
			if p2.rollbackTargetVersionNumber == nil then
				local PublishedVersionNumber: number = p2.publishedVersionNumber
				RollbackTargetVersionNumber = if PublishedVersionNumber == nil or not (PublishedVersionNumber > 1) then nil else PublishedVersionNumber - 1
			else
				RollbackTargetVersionNumber = p2.rollbackTargetVersionNumber
			end
			Enabled = RollbackTargetVersionNumber ~= nil
		end
		return Enabled
	end,
	getRollbackTargetVersionNumber = function(p2)
		if p2.rollbackTargetVersionNumber == nil then
			local PublishedVersionNumber: number = p2.publishedVersionNumber
			
			return if PublishedVersionNumber == nil or not (PublishedVersionNumber > 1) then nil else PublishedVersionNumber - 1
		else
			return p2.rollbackTargetVersionNumber
		end
	end,
	getFeedbackIcons = function(p2)
		-- upvalues: IconName (copy), FeedbackActionModule (copy)
		local List = {}
		
		if p2 ~= nil and p2.includeCopy then
			table.insert(List, {
				iconName = p2.copyIconName or IconName.TwoStackedSquares,
				action = FeedbackActionModule.COPY,
				testId = p2.copyTestId
			})
		end
		local IsRatingDisabled = if p2 == nil then nil else p2.isRatingDisabled
		table.insert(List, {
			iconName = IconName.ThumbUp,
			action = FeedbackActionModule.THUMBS_UP,
			isDisabled = IsRatingDisabled
		})
		table.insert(List, {
			iconName = IconName.ThumbDown,
			action = FeedbackActionModule.THUMBS_DOWN,
			isDisabled = IsRatingDisabled
		})
		
		if p2 ~= nil and p2.includeRevert then
			table.insert(List, {
				allowRepeatedActivation = true,
				iconName = IconName.ArrowCurlToLeft,
				action = FeedbackActionModule.REVERT,
				isDisabled = p2.isRevertDisabled
			})
		end
		return List
	end,
	requestAgentRollback = function(FeedbackIds)
		-- upvalues: Debug (copy), PromiseModule (copy), GetAgentRollbackRequestStoreModule (copy), PlaceVersionHistoryModule (copy), findVersionNote (copy), fetchVersionNote (copy), BuildAgentRollbackNoteTimeoutSeconds (copy), HttpService (copy)
		local PlaceId = FeedbackIds.placeId
		local RollbackTargetVersionNumber = nil
		
		if FeedbackIds.rollbackTargetVersionNumber == nil then
			local PublishedVersionNumber: number = FeedbackIds.publishedVersionNumber
			RollbackTargetVersionNumber = if PublishedVersionNumber == nil or not (PublishedVersionNumber > 1) then nil else PublishedVersionNumber - 1
		else
			RollbackTargetVersionNumber = FeedbackIds.rollbackTargetVersionNumber
		end
		if PlaceId == nil or RollbackTargetVersionNumber == nil then
			Debug.log("warn", "agent feedback revert missing rollback ids", { feedbackIds = FeedbackIds })
			
			return PromiseModule.reject("agent_rollback_missing_ids")
		end
		local AgentRollbackRequestStoreModule = GetAgentRollbackRequestStoreModule(false)
		local BeginRequestResult, BeginRequestResult2 = AgentRollbackRequestStoreModule.beginRequest({ universeId = FeedbackIds.universeId, placeId = PlaceId })
		
		if BeginRequestResult ~= nil then
			local PlaceVersionHistoryStore = PlaceVersionHistoryModule.getPlaceVersionHistoryStore()
			local A = 3
			PlaceVersionHistoryStore.fetchPageHistory(PlaceId, { cursor = nil }):andThen(function(Result)
				-- upvalues: findVersionNote (upval), RollbackTargetVersionNumber (copy), fetchVersionNote (upval), PlaceVersionHistoryStore (copy), PlaceId (copy), A (copy)
				local v1 = findVersionNote(Result, RollbackTargetVersionNumber)
				
				if v1 ~= nil then
					return v1
				elseif Result.nextCursor == nil or Result.nextCursor == "" then
					return nil
				else
					return fetchVersionNote(PlaceVersionHistoryStore, PlaceId, RollbackTargetVersionNumber, Result.nextCursor, A - 1)
				end
			end):timeout(BuildAgentRollbackNoteTimeoutSeconds):catch(function(Err)
				-- upvalues: Debug (upval), PlaceId (copy), RollbackTargetVersionNumber (copy), HttpService (upval)
				local LogFunction: (any, any, any) -> () = Debug.log
				local Str = "warn"
				local Str1 = "agent feedback revert source note load failed"
				local Data = {
					placeId = PlaceId,
					restoredVersion = RollbackTargetVersionNumber
				}
				local Flag = false
				local Text = nil
				
				if typeof(Err) == "table" then
					local Success, Result = pcall(function()
						-- upvalues: HttpService (upval), Err (copy)
						return HttpService:JSONEncode(Err)
					end)
					
					if Success then
						Text = Result
					else
						Flag = true
					end
				else
					Flag = true
				end
				if Flag then
					Text = tostring(Err)
				end
				Data.error = Text
				Data.rawError = Err
				LogFunction(Str, Str1, Data)
				
				return nil
			end):andThen(function(Result)
				-- upvalues: AgentRollbackRequestStoreModule (copy), BeginRequestResult (copy), RollbackTargetVersionNumber (copy)
				AgentRollbackRequestStoreModule.setRequestData(BeginRequestResult, {
					versionNumber = RollbackTargetVersionNumber,
					noteTitle = if Result == nil then nil else Result.title,
					noteDescription = if Result == nil then nil else Result.description
				})
			end):catch(function(Err)
				-- upvalues: Debug (upval), PlaceId (copy), RollbackTargetVersionNumber (copy), HttpService (upval), AgentRollbackRequestStoreModule (copy), BeginRequestResult (copy)
				local LogFunction: (any, any, any) -> () = Debug.log
				local Str = "warn"
				local Str1 = "agent feedback revert request preparation failed"
				local Data = {
					placeId = PlaceId,
					restoredVersion = RollbackTargetVersionNumber
				}
				local Flag = false
				local Text = nil
				
				if typeof(Err) == "table" then
					local Success, Result = pcall(function()
						-- upvalues: HttpService (upval), Err (copy)
						return HttpService:JSONEncode(Err)
					end)
					
					if Success then
						Text = Result
					else
						Flag = true
					end
				else
					Flag = true
				end
				if Flag then
					Text = tostring(Err)
				end
				Data.error = Text
				Data.rawError = Err
				LogFunction(Str, Str1, Data)
				AgentRollbackRequestStoreModule.failRequest(BeginRequestResult)
			end)
		end
		return BeginRequestResult2:catch(function(Err)
			-- upvalues: Debug (upval), PlaceId (copy), RollbackTargetVersionNumber (copy), HttpService (upval)
			local LogFunction: (any, any, any) -> () = Debug.log
			local Str = "warn"
			local Str1 = "agent feedback revert request failed"
			local Data = {
				placeId = PlaceId,
				versionToRollback = RollbackTargetVersionNumber
			}
			local Flag = false
			local Text = nil
			
			if typeof(Err) == "table" then
				local Success, Result = pcall(function()
					-- upvalues: HttpService (upval), Err (copy)
					return HttpService:JSONEncode(Err)
				end)
				
				if Success then
					Text = Result
				else
					Flag = true
				end
			else
				Flag = true
			end
			if Flag then
				Text = tostring(Err)
			end
			Data.error = Text
			Data.rawError = Err
			LogFunction(Str, Str1, Data)
			error(Err)
		end)
	end
}