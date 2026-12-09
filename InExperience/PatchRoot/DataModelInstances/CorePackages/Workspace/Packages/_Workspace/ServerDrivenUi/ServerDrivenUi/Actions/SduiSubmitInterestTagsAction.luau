local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local FoundationModule = require(Parent.Foundation)
local HttpCanceller = require(Parent.Http).NetworkLayers.HttpCanceller
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local GetSduiPageEntrySnackbarStoreFunction = require(Parent.SduiSharedUtilities).getSduiPageEntrySnackbarStore
local UserSignalsModule = require(Parent.UserSignals)
local SduiActionType = SduiCoreSystemModule.SduiActionType
local SduiErrorType = SduiCoreSystemModule.SduiErrors.SduiErrorType
local GetSduiClientPageScopeFunction = SduiCoreSystemModule.getSduiClientPageScope
local GetStringParamFunction = SduiCoreSystemModule.SduiActionParams.getStringParam
local PostSendUserSignalsFunction = UserSignalsModule.PostSendUserSignals
local UserSignalTypes = UserSignalsModule.UserSignalTypes
local t = {}
local CurrentSessionResult = HttpCanceller.currentSession()

local function showErrorSnackbar(p1, ConfigKey)
	-- upvalues: GetSduiPageEntrySnackbarStoreFunction (copy), FoundationModule (copy)
	GetSduiPageEntrySnackbarStoreFunction().show(ConfigKey, {
		title = p1.dependencies.localization:Format("Feature.Toast.NetworkingError.SomethingIsWrong"),
		icon = FoundationModule.Enums.IconName.TriangleExclamation
	})
end

local function _(p1, p2, Message, PropName)
	-- upvalues: SduiActionType (copy)
	p1.dependencies.logger.reportError(p2, {
		name = SduiActionType.SubmitInterestTags,
		message = Message,
		propName = PropName
	}, p1.appPage)
end

local function getTagIds(DislikedTagIds)
	local List = {}
	
	if typeof(DislikedTagIds) ~= "table" then
		return List
	end
	for _, dislikedTagId in ipairs(DislikedTagIds) do
		if typeof(dislikedTagId) == "string" and dislikedTagId ~= "" then
			table.insert(List, dislikedTagId)
		end
	end
	return List
end

local function withoutTagIds(List, p1)
	local List1 = {}
	
	for _, value in List do
		if not p1[value] then
			table.insert(List1, value)
		end
	end
	return List1
end

local function isAllSuccess(p2, Count): boolean
	local ResponseBody = if typeof(p2) == "table" then p2.responseBody else nil
	local UserSignalEventsResponse = if typeof(ResponseBody) == "table" then ResponseBody.userSignalEventsResponse else nil
	
	if typeof(UserSignalEventsResponse) ~= "table" then
		return false
	end
	if #UserSignalEventsResponse ~= Count then
		return false
	end
	for i = 1, Count do
		local UserSignalEventsResponseEntry = UserSignalEventsResponse[i]
		
		if typeof(UserSignalEventsResponseEntry) ~= "table" or UserSignalEventsResponseEntry.statusCode ~= "Success" then
			return false
		end
	end
	return true
end

return function(p3, _, p4)
	-- upvalues: SduiErrorType (copy), SduiActionType (copy), GetStringParamFunction (copy), HttpCanceller (copy), CurrentSessionResult (ref), t (ref), getTagIds (copy), showErrorSnackbar (copy), withoutTagIds (copy), UserSignalTypes (copy), GetSduiClientPageScopeFunction (copy), PostSendUserSignalsFunction (copy), isAllSuccess (copy)
	local ActionParams = if p3 then p3.actionParams else nil
	
	if ActionParams == nil then
		p4.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
			message = "Missing actionParams",
			propName = nil,
			name = SduiActionType.SubmitInterestTags
		}, p4.appPage)
		
		return
	end
	local FormId = GetStringParamFunction(ActionParams, "formId")
	
	if FormId == nil or FormId == "" then
		p4.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
			message = "Missing actionParam: formId",
			propName = "formId",
			name = SduiActionType.SubmitInterestTags
		}, p4.appPage)
		
		return
	end
	local ConfigKey = p4.configKey
	
	if ConfigKey == nil then
		p4.dependencies.logger.reportError(SduiErrorType.FailedToExecuteAction, {
			message = "Missing sduiContext.configKey",
			propName = nil,
			name = SduiActionType.SubmitInterestTags
		}, p4.appPage)
		
		return
	end
	local CurrentSessionResult1 = HttpCanceller.currentSession()
	
	if CurrentSessionResult ~= CurrentSessionResult1 then
		t = {}
		CurrentSessionResult = CurrentSessionResult1
	end
	local Entry = t[ConfigKey]
	
	if Entry and Entry[FormId] then return end
	local TagIds = getTagIds(ActionParams.likedTagIds)
	local TagIds1 = getTagIds(ActionParams.dislikedTagIds)
	
	if #TagIds == 0 and #TagIds1 == 0 then return end
	local AppPage = p4.appPage
	
	if AppPage == nil or AppPage == "" then
		p4.dependencies.logger.reportError(SduiErrorType.FailedToExecuteAction, {
			message = "Missing sduiContext.appPage",
			propName = nil,
			name = SduiActionType.SubmitInterestTags
		}, p4.appPage)
		showErrorSnackbar(p4, ConfigKey)
		
		return
	end
	local t1 = {}
	
	for _, value in TagIds1 do
		t1[value] = true
	end
	local t2 = {}
	
	for _, tagId in TagIds do
		if t1[tagId] then
			t2[tagId] = true
		end
	end
	if next(t2) ~= nil then
		p4.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
			message = "Interest tags are both liked and disliked",
			propName = nil,
			name = SduiActionType.SubmitInterestTags
		}, p4.appPage)
		TagIds = withoutTagIds(TagIds, t2)
		TagIds1 = withoutTagIds(TagIds1, t2)
	end
	local SignalEntity = {
		id = FormId,
		assetType = UserSignalTypes.AssetType.InterestTag,
		signalOrigin = { productSurface = AppPage }
	}
	local List = {}
	
	local function addEvent(ListStringValue, SignalType)
		-- upvalues: List (copy), SignalEntity (copy), UserSignalTypes (upval)
		if #ListStringValue > 0 then
			table.insert(List, {
				signalValue = { listStringValue = ListStringValue },
				signalEntity = SignalEntity,
				signalValueType = UserSignalTypes.SignalValueType.ListString,
				signalType = SignalType
			})
		end
	end
	
	addEvent(TagIds, UserSignalTypes.SignalType.InterestTagLike)
	addEvent(TagIds1, UserSignalTypes.SignalType.InterestTagDislike)
	
	if #List == 0 then return end
	local SduiClientPageScope = GetSduiClientPageScopeFunction(ConfigKey)
	local SuccessFieldName = GetStringParamFunction(ActionParams, "successFieldName")
	
	local function _(p5)
		-- upvalues: SuccessFieldName (copy), SduiClientPageScope (copy)
		if SuccessFieldName ~= nil and SuccessFieldName ~= "" then
			SduiClientPageScope.set(SuccessFieldName, p5)
		end
	end
	
	local Entry1 = Entry or {}
	t[ConfigKey] = Entry1
	Entry1[FormId] = true
	
	local _ = function()
		-- upvalues: Entry1 (copy), FormId (copy), t (upval), ConfigKey (copy)
		Entry1[FormId] = nil
		
		if next(Entry1) == nil then
			t[ConfigKey] = nil
		end
	end
	
	local function onFailure(Err)
		-- upvalues: CurrentSessionResult1 (copy), HttpCanceller (upval), Entry1 (copy), FormId (copy), t (upval), ConfigKey (copy), showErrorSnackbar (upval), p4 (copy), SduiErrorType (upval), SduiActionType (upval)
		if CurrentSessionResult1 ~= HttpCanceller.currentSession() then return end
		Entry1[FormId] = nil
		
		if next(Entry1) == nil then
			t[ConfigKey] = nil
		end
		showErrorSnackbar(p4, ConfigKey)
		p4.dependencies.logger.reportError(SduiErrorType.ActionNetworkRequestFailed, {
			propName = nil,
			name = SduiActionType.SubmitInterestTags,
			message = tostring(Err)
		}, p4.appPage)
	end
	
	if SuccessFieldName ~= nil and SuccessFieldName ~= "" then
		SduiClientPageScope.set(SuccessFieldName, nil)
	end
	local Success, Result = pcall(function()
		-- upvalues: PostSendUserSignalsFunction (upval), p4 (copy), List (copy), CurrentSessionResult1 (copy), HttpCanceller (upval), isAllSuccess (upval), Entry1 (copy), FormId (copy), t (upval), ConfigKey (copy), showErrorSnackbar (upval), SduiErrorType (upval), SduiActionType (upval), SuccessFieldName (copy), SduiClientPageScope (copy), onFailure (copy)
		PostSendUserSignalsFunction(p4.dependencies.networking, List):andThen(function(Result)
			-- upvalues: CurrentSessionResult1 (upval), HttpCanceller (upval), isAllSuccess (upval), List (upval), Entry1 (upval), FormId (upval), t (upval), ConfigKey (upval), showErrorSnackbar (upval), p4 (upval), SduiErrorType (upval), SduiActionType (upval), SuccessFieldName (upval), SduiClientPageScope (upval)
			if CurrentSessionResult1 ~= HttpCanceller.currentSession() then return end
			if isAllSuccess(Result, #List) then
				if SuccessFieldName ~= nil and SuccessFieldName ~= "" then
					SduiClientPageScope.set(SuccessFieldName, "true")
				end
				Entry1[FormId] = nil
				
				if next(Entry1) == nil then
					t[ConfigKey] = nil
				end
				return
			else
				if CurrentSessionResult1 ~= HttpCanceller.currentSession() then return end
				Entry1[FormId] = nil
				
				if next(Entry1) == nil then
					t[ConfigKey] = nil
				end
				showErrorSnackbar(p4, ConfigKey)
				p4.dependencies.logger.reportError(SduiErrorType.ActionNetworkRequestFailed, {
					propName = nil,
					name = SduiActionType.SubmitInterestTags,
					message = tostring("User signal response was incomplete or an event was rejected")
				}, p4.appPage)
			end
		end):catch(onFailure)
	end)
	
	if not Success then
		if CurrentSessionResult1 ~= HttpCanceller.currentSession() then return end
		Entry1[FormId] = nil
		
		if next(Entry1) == nil then
			t[ConfigKey] = nil
		end
		showErrorSnackbar(p4, ConfigKey)
		p4.dependencies.logger.reportError(SduiErrorType.ActionNetworkRequestFailed, {
			propName = nil,
			name = SduiActionType.SubmitInterestTags,
			message = tostring(Result)
		}, p4.appPage)
	end
end