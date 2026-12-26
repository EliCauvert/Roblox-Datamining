-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local Http = script:FindFirstAncestor("Http")
local Parent = Http.Parent
local Thumbnail = require(Http.Models).Thumbnail
local PerformFetchModule = require(Http.PerformFetch)
local ArgCheckModule = require(Parent.ArgCheck)
local PromiseModule = require(Parent.Promise)
local ResultModule = require(Parent.Result)
local TutilsModule = require(Parent.tutils)
local Largest = math.max(0, tonumber(settings():GetFVariable("LuaAppNonFinalThumbnailMaxRetries")) or 0)
local Largest1 = math.max(0, tonumber(settings():GetFVariable("LuaAppThumbnailsApiRetryTimeMultiplier")) or 0)
local Module = {
	_fetchIcons = function(p1, p2, p3, IconSize, Callback1, RequestName, Callback, Callback2)
		-- upvalues: ResultModule (copy), Thumbnail (copy), PromiseModule (copy)
		local function keyMapperForCurrentRequestNameAndSize(TargetId)
			-- upvalues: Callback1 (copy), RequestName (copy), IconSize (copy)
			return Callback1({
				targetId = TargetId,
				requestName = RequestName,
				iconSize = IconSize
			})
		end
		
		local function getTableOfFailedResults(List)
			-- upvalues: Callback1 (copy), RequestName (copy), IconSize (copy), ResultModule (upval)
			local NewResults = {}
			
			for _, TargetId in pairs(List) do
				NewResults[Callback1({
					targetId = TargetId,
					requestName = RequestName,
					iconSize = IconSize
				})] = ResultModule.new(false, { targetId = TargetId })
			end
			return NewResults
		end
		
		return Callback(p2, p3, IconSize):andThen(function(Result)
			-- upvalues: getTableOfFailedResults (copy), p3 (copy), Thumbnail (upval), IconSize (copy), Callback1 (copy), RequestName (copy), ResultModule (upval), p1 (copy), Callback2 (copy), PromiseModule (upval)
			local TableOfFailedResults = getTableOfFailedResults(p3)
			local FromThumbnailDataResults = {}
			local Data = Result and (Result.responseBody and Result.responseBody.data)
			
			if typeof(Data) == "table" then
				for _, Entry in pairs(Data) do
					if Thumbnail.isCompleteThumbnailData(Entry) then
						local Text = tostring(Entry.targetId)
						local Flag = false
						
						if Thumbnail.checkStateIsFinal(Entry.state) then
							FromThumbnailDataResults[Text] = Thumbnail.fromThumbnailData(Entry, IconSize)
							Flag = true
						end
						TableOfFailedResults[Callback1({
							targetId = Text,
							requestName = RequestName,
							iconSize = IconSize
						})] = ResultModule.new(Flag, Entry)
					end
				end
			end
			p1:dispatch(Callback2(FromThumbnailDataResults))
			
			return PromiseModule.resolve(TableOfFailedResults)
		end, function(_)
			-- upvalues: getTableOfFailedResults (copy), p3 (copy), PromiseModule (upval)
			return PromiseModule.resolve((getTableOfFailedResults(p3)))
		end)
	end
}

function Module._fetch(p4, p5, TargetIds, IconSize, KeyMapper, RequestName, p6, p7)
	-- upvalues: Module (copy), Largest (ref), Largest1 (ref), Thumbnail (copy), TutilsModule (copy), PromiseModule (copy)
	return Module._fetchIcons(p4, p5, TargetIds, IconSize, KeyMapper, RequestName, p6, p7):andThen(function(Result)
		-- upvalues: Largest (upval), Largest1 (upval), Thumbnail (upval), TutilsModule (upval), PromiseModule (upval), Module (upval), p4 (copy), p5 (copy), TargetIds (copy), IconSize (copy), KeyMapper (copy), RequestName (copy), p6 (copy), p7 (copy)
		local T = {}
		local Result1 = Result
		
		if _G.__TESTEZ_RUNNING_TEST__ then
			Largest = 1
			Largest1 = 0.001
		end
		local function retry(Largest)
			-- upvalues: Result1 (ref), Thumbnail (upval), T (copy), TutilsModule (upval), PromiseModule (upval), Largest1 (upval), Module (upval), p4 (upval), p5 (upval), TargetIds (upval), IconSize (upval), KeyMapper (upval), RequestName (upval), p6 (upval), p7 (upval), retry (copy)
			local List = {}
			
			for i, Value in pairs(Result1) do
				local UnwrapResult, UnwrapResult2 = Value:unwrap()
				
				if UnwrapResult and Thumbnail.checkStateIsFinal(UnwrapResult2.state) then
					T[i] = Value
				else
					table.insert(List, UnwrapResult2)
				end
			end
			if TutilsModule.fieldCount(List) == 0 then
				return PromiseModule.resolve(T)
			else
				return PromiseModule.new(function(Callback, _)
					-- upvalues: Largest1 (upval), Largest (copy)
					coroutine.wrap(function()
						-- upvalues: Largest1 (upval), Largest (upval), Callback (copy)
						wait(Largest1 * math.pow(2, Largest - 1))
						Callback()
					end)()
				end):andThen(function()
					-- upvalues: Module (upval), p4 (upval), p5 (upval), TargetIds (upval), IconSize (upval), KeyMapper (upval), RequestName (upval), p6 (upval), p7 (upval)
					return Module._fetchIcons(p4, p5, TargetIds, IconSize, KeyMapper, RequestName, p6, p7)
				end):andThen(function(Result)
					-- upvalues: Result1 (upval), Largest (copy), retry (upval), PromiseModule (upval), T (upval)
					Result1 = Result
					
					if Largest > 1 then
						return retry(Largest - 1)
					else
						return PromiseModule.resolve(T)
					end
				end)
			end
		end
		
		return retry(Largest)
	end)
end

function Module.Fetch(p8, p9, KeyMapper, RequestName, p10, p11)
	-- upvalues: ArgCheckModule (copy), Module (copy), PerformFetchModule (copy)
	ArgCheckModule.isType(p9, "table", "requests")
	ArgCheckModule.isType(RequestName, "string", "requestName")
	ArgCheckModule.isNonNegativeNumber(#p9, "requests count")
	Module.KeyMapper = KeyMapper
	
	return PerformFetchModule.Batch(p9, KeyMapper, function(p12, List)
		-- upvalues: Module (upval), p8 (copy), KeyMapper (copy), RequestName (copy), p10 (copy), p11 (copy)
		local TargetIds = {}
		local IconSize = nil
		
		for _, Value in ipairs(List) do
			IconSize = Value.iconSize
			table.insert(TargetIds, Value.targetId)
		end
		return Module._fetch(p12, p8, TargetIds, IconSize, KeyMapper, RequestName, p10, p11)
	end)
end

return Module