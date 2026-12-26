-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.7ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClientModule = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local WithCsrfRetryModule = require(DataHydration.withCsrfRetry)
local _ = require(script.Parent.PlaceVersionHistoryStoreTypes)
local FetchFunction = HttpClientModule.fetch
local AsPromiseFunction = HttpClientModule.asPromise

local function debugRestore(Message) --[[ Line: 21 | Recovered 2 calls inlined by the compiler ]]
	print(`[PlaceVersionHistoryRestoreDebug] {Message}`)
end

local function debugNote(Message) --[[ Line: 25 | Recovered 2 calls inlined by the compiler ]]
	print(`[PlaceVersionHistoryNoteDebug] {Message}`)
end

local function bodyPreview(Buf): string
	if Buf == nil then
		return "nil"
	else
		local Replaced = string.gsub(if typeof(Buf) == "buffer" then buffer.tostring(Buf) else tostring(Buf), "[\r\n]+", " ")
		
		return if #Replaced > 500 then string.sub(Replaced, 1, 500) .. "..." else Replaced
	end
end

local function appendQuery(Text: string, List): string
	local Flag = false
	local List1 = {}
	
	for i, Value in List do
		if Value ~= nil then
			Flag = true
			table.insert(List1, ("%s=%s"):format(i, (tostring(Value))))
		end
	end
	return if Flag then Text .. (if string.find(Text, "?", 1, true) == nil then "?" else "&") .. table.concat(List1, "&") else Text
end

local function historyUrl(BaseUrl, p1, p2)
	-- upvalues: appendQuery (copy)
	local VersionName: string = ("%s/place-version-history-api/v1/%d/history"):format(BaseUrl, p1)
	
	return if p2 == nil then appendQuery(VersionName, { pageSize = 100 }) else appendQuery(VersionName, {
		cursor = p2.cursor,
		pageSize = p2.pageSize or p2.limit,
		isPublished = p2.isPublished
	})
end

local function notesUrl(p1, p2, p3): string
	return ("%s/place-version-history-api/v1/%d/version/%s/notes"):format(p1, p2, p3)
end

local function revertUrl(p1, p2, p3): string
	return ("%s/v1/assets/%d/revert-version?assetVersionNumber=%d"):format(p1, p2, p3)
end

local function rollbackUrl(p1, p2): string
	return ("%s/universes/v1/places/%d/rollback"):format(p1, p2)
end

local function resolveBase(p1)
	-- upvalues: UrlBase (copy)
	local p2 = p1 or {}
	
	return p2.network, p2.baseUrl or UrlBase.APIS
end

local function resolveDevelopBase(p1) --[[ Line: 89 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: UrlBase (copy)
	return (p1 or {}).developBaseUrl or UrlBase.new("develop")
end

local function resolveMutatingNetwork(p1) --[[ Line: 94 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: WithCsrfRetryModule (copy), HttpClientModule (copy)
	return (p1 or {}).network or WithCsrfRetryModule(HttpClientModule.createRequestInternalNetwork())
end

local function toNumber(NewVersionNumber) --[[ Line: 99 | Recovered 1 call inlined by the compiler ]]
	return if type(NewVersionNumber) == "number" then NewVersionNumber elseif type(NewVersionNumber) == "string" then tonumber(NewVersionNumber) else nil
end

return {
	DEFAULT_HISTORY_PAGE_SIZE = 100,
	fetchHistory = function(p1, p2, p3)
		-- upvalues: UrlBase (copy), historyUrl (copy), FetchFunction (copy), AsPromiseFunction (copy)
		local p4 = p2 or {}
		
		return AsPromiseFunction((FetchFunction({
			method = "GET",
			analyticsKey = "place-version-history.get-history",
			network = p4.network,
			url = historyUrl(p4.baseUrl or UrlBase.APIS, p1, p3),
			decode = function(p5)
				return p5
			end
		})))
	end,
	revertVersion = function(AssetId, AssetVersionNumber, p1)
		-- upvalues: UrlBase (copy), FetchFunction (copy), WithCsrfRetryModule (copy), HttpClientModule (copy), AsPromiseFunction (copy), resolveMutatingNetwork (copy), resolveDevelopBase (copy)
		return AsPromiseFunction((FetchFunction({
			method = "POST",
			analyticsKey = "place-version-history.revert-version",
			legacy = true,
			network = resolveMutatingNetwork(p1),
			url = ("%s/v1/assets/%d/revert-version?assetVersionNumber=%d"):format(resolveDevelopBase(p1), AssetId, AssetVersionNumber),
			body = {},
			decode = function(_)
				-- upvalues: AssetId (copy), AssetVersionNumber (copy)
				return {
					assetId = AssetId,
					assetVersionNumber = AssetVersionNumber
				}
			end
		})))
	end,
	rollbackPlace = function(PlaceId, VersionToRollback, Message, Published, p1)
		-- upvalues: UrlBase (copy), FetchFunction (copy), WithCsrfRetryModule (copy), HttpClientModule (copy), bodyPreview (copy), AsPromiseFunction (copy), resolveMutatingNetwork (copy), debugRestore (copy), toNumber (copy)
		local p2 = p1 or {}
		local _ = p2.network
		
		return AsPromiseFunction((FetchFunction({
			method = "POST",
			analyticsKey = "place-version-history.rollback-place",
			network = resolveMutatingNetwork(p1),
			url = ("%s/universes/v1/places/%d/rollback"):format(p2.baseUrl or UrlBase.APIS, PlaceId),
			body = {
				versionToRollback = VersionToRollback,
				message = Message,
				published = Published
			},
			analytics = function(_, p3, p4, p5, Value: number, p6)
				-- upvalues: bodyPreview (upval), debugRestore (upval)
				if p5 == nil then
					if p6 ~= "succeeded" then
						debugRestore(`request failed method={p3} url={p4} status={p6} durationMs={math.floor(Value)} response=nil`)
					end
				elseif not (p6 == "succeeded" and p5.statusCode >= 200 and p5.statusCode < 300) then
					debugRestore(`request failed method={p3} url={p4} status={p6} httpStatus={p5.statusCode} httpError={tostring(p5.httpError)} durationMs={math.floor(Value)} body="{bodyPreview(p34.responseBody)}"`)
				end
			end,
			decode = function(p3)
				-- upvalues: PlaceId (copy), VersionToRollback (copy), Message (copy), toNumber (upval)
				local NewVersionNumber = p3.newVersionNumber
				
				return {
					placeId = PlaceId,
					versionToRollback = VersionToRollback,
					newVersionNumber = toNumber(NewVersionNumber),
					message = Message
				}
			end
		})))
	end,
	addVersionNote = function(PlaceId, Version, Body, p1)
		-- upvalues: UrlBase (copy), FetchFunction (copy), WithCsrfRetryModule (copy), HttpClientModule (copy), bodyPreview (copy), AsPromiseFunction (copy), resolveMutatingNetwork (copy), debugNote (copy)
		local p2 = p1 or {}
		local _ = p2.network
		local BaseUrl = p2.baseUrl or UrlBase.APIS
		local Nil: string = if Body.title == nil then "nil" else tostring(#Body.title)
		local Nil1: string = if Body.description == nil then "nil" else tostring(#Body.description)
		
		return AsPromiseFunction((FetchFunction({
			method = "POST",
			analyticsKey = "place-version-history.add-note",
			network = resolveMutatingNetwork(p1),
			url = ("%s/place-version-history-api/v1/%d/version/%s/notes"):format(BaseUrl, PlaceId, Version),
			body = Body,
			analytics = function(_, p3, p4, p5, Value: number, p6)
				-- upvalues: Nil (copy), Nil1 (copy), bodyPreview (upval), debugNote (upval)
				if p5 == nil then
					if p6 ~= "succeeded" then
						debugNote(`request failed method={p3} url={p4} status={p6} durationMs={math.floor(Value)} titleLength={Nil} descriptionLength={Nil1} response=nil`)
					end
				elseif not (p6 == "succeeded" and p5.statusCode >= 200 and p5.statusCode < 300) then
					debugNote(`request failed method={p3} url={p4} status={p6} httpStatus={p5.statusCode} httpError={tostring(p5.httpError)} durationMs={math.floor(Value)} titleLength={Nil} descriptionLength={Nil1} body="{bodyPreview(p44.responseBody)}"`)
				end
			end,
			decode = function(p3)
				-- upvalues: PlaceId (copy), Version (copy)
				return {
					placeId = PlaceId,
					version = Version,
					placeVersion = p3.placeVersion
				}
			end
		})))
	end
}