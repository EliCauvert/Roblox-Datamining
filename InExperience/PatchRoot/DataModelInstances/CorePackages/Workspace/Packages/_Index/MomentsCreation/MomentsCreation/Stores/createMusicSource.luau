-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local DashModule = require(Parent.Dash)
local MomentsCommonModule = require(Parent.MomentsCommon)
local ConstantsModule = require(MomentsCreation.Constants)
local _ = require(MomentsCreation.Types.Music)
local FFlagMomentsCreationSkipRecordingCodeFilterModule = require(MomentsCreation.Flags.FFlagMomentsCreationSkipRecordingCodeFilter)
local FFlagMomentsCreationMusicSkipMetadataFetchModule = require(MomentsCreation.Flags.FFlagMomentsCreationMusicSkipMetadataFetch)
local FFlagMomentsCreationAudioSearchV2SortTypeModule = require(MomentsCreation.Flags.FFlagMomentsCreationAudioSearchV2SortType)
local ReportMusicSearchCountsFunction = MomentsCommonModule.Analytics.reportMusicSearchCounts

local function formatMusic(AudioMetadataAsync)
	-- upvalues: FFlagMomentsCreationSkipRecordingCodeFilterModule (copy)
	local List = {}
	
	for _, Value in AudioMetadataAsync do
		local Number: number? = tonumber(Value.AssetId)
		
		if Number ~= nil and (FFlagMomentsCreationSkipRecordingCodeFilterModule or Value.RecordingCode ~= nil) then
			table.insert(List, {
				Artist = Value.Artist,
				AssetId = Number,
				AudioType = Value.AudioType,
				Duration = Value.Duration,
				RecordingCode = Value.RecordingCode,
				Title = Value.Title
			})
		end
	end
	return List
end

local function formatSearchResults(List)
	-- upvalues: DashModule (copy), ConstantsModule (copy)
	local List1 = {}
	local Count = 0
	
	for _, Value in List do
		local Id = Value.Id
		
		if Id ~= nil and not DashModule.includes(ConstantsModule.SearchMusicCreatorDenylist, Value.Creator.Id) then
			Count += 1
			
			if Value.Purchasable ~= false then
				table.insert(List1, {
					Artist = Value.Artist,
					AssetId = Id,
					AudioType = Value.AudioType,
					Duration = Value.Duration,
					Title = Value.Title
				})
			end
		end
	end
	return List1, Count
end

return function(p1)
	-- upvalues: FFlagMomentsCreationMusicSkipMetadataFetchModule (copy), FFlagMomentsCreationSkipRecordingCodeFilterModule (copy), formatSearchResults (copy), DashModule (copy), ConstantsModule (copy), formatMusic (copy), FFlagMomentsCreationAudioSearchV2SortTypeModule (copy), ReportMusicSearchCountsFunction (copy)
	local function getAssetService() --[[ Line: 150 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: p1 (copy)
		return p1 or game:GetService("AssetService")
	end
	
	local function formatPage(AssetService, CurrentPage)
		-- upvalues: FFlagMomentsCreationMusicSkipMetadataFetchModule (upval), FFlagMomentsCreationSkipRecordingCodeFilterModule (upval), formatSearchResults (upval), DashModule (upval), ConstantsModule (upval), formatMusic (upval)
		if FFlagMomentsCreationMusicSkipMetadataFetchModule and FFlagMomentsCreationSkipRecordingCodeFilterModule then
			return formatSearchResults(CurrentPage)
		end
		local Ids = {}
		
		for _, Value in CurrentPage do
			if not DashModule.includes(ConstantsModule.SearchMusicCreatorDenylist, Value.Creator.Id) then
				table.insert(Ids, Value.Id)
			end
		end
		local T = if #Ids == 0 then {} else AssetService:GetAudioMetadataAsync(Ids)
		
		return formatMusic(T), #T
	end
	
	return {
		searchMusic = function(SearchKeyword, MinDuration)
			-- upvalues: p1 (copy), FFlagMomentsCreationAudioSearchV2SortTypeModule (upval), formatPage (copy), ReportMusicSearchCountsFunction (upval), getAssetService (copy)
			local AssetService = getAssetService()
			local AudioSearchParams = Instance.new("AudioSearchParams")
			AudioSearchParams.SearchKeyword = SearchKeyword
			AudioSearchParams.AudioSubType = Enum.AudioSubType.Music
			AudioSearchParams.MinDuration = MinDuration
			
			if FFlagMomentsCreationAudioSearchV2SortTypeModule then
				pcall(function()
					-- upvalues: AudioSearchParams (copy), SearchKeyword (copy)
					local AudioSortType = Enum.AudioSortType
					AudioSearchParams.SortType = if SearchKeyword == "" then AudioSortType.MostUsed else AudioSortType.Relevance
				end)
			end
			local SearchAudioResult = AssetService:SearchAudio(AudioSearchParams)
			local FormatPageResult, FormatPageResult2 = formatPage(AssetService, SearchAudioResult:GetCurrentPage())
			ReportMusicSearchCountsFunction(FormatPageResult2, #FormatPageResult, { queryPresent = SearchKeyword ~= "" })
			
			return FormatPageResult, {
				isFinished = function(): boolean
					-- upvalues: SearchAudioResult (copy)
					return SearchAudioResult.IsFinished == true
				end,
				nextPage = function()
					-- upvalues: SearchAudioResult (copy), formatPage (upval), AssetService (copy)
					SearchAudioResult:AdvanceToNextPageAsync()
					
					return (formatPage(AssetService, SearchAudioResult:GetCurrentPage()))
				end
			}
		end,
		getMetadata = function(IdList)
			-- upvalues: formatMusic (upval), p1 (copy), getAssetService (copy)
			return (formatMusic(getAssetService():GetAudioMetadataAsync(IdList)))
		end
	}
end