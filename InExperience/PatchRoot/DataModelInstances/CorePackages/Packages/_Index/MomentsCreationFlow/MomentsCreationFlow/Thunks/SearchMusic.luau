-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local Parent = MomentsCreationFlow.Parent
local AssetService = game:GetService("AssetService")
local DashModule = require(Parent.Dash)
local _ = require(Parent.MomentsCommon)
local CreationFlowMusicInfoRetrievedModule = require(MomentsCreationFlow.Actions.CreationFlowMusicInfoRetrieved)
local MusicSearchRetrievedModule = require(MomentsCreationFlow.Actions.MusicSearchRetrieved)
local ConstantsModule = require(MomentsCreationFlow.Constants)

local function filterCreator(p1): boolean
	-- upvalues: DashModule (copy), ConstantsModule (copy)
	return not DashModule.includes(ConstantsModule.SearchMusicCreatorFilter, p1.Creator.Id)
end

local function filterRecordingCode(p1): boolean
	return p1.RecordingCode ~= nil
end

local function formatMusic(FilterResult)
	local T = {}
	
	for _, Value in ipairs(FilterResult) do
		if Value.Id ~= nil then
			T[Value.Id] = {
				Artist = Value.Artist,
				AssetId = Value.Id,
				AudioType = Value.AudioType,
				Duration = Value.Duration,
				RecordingCode = Value.RecordingCode,
				Title = Value.Title
			}
		end
	end
	return T
end

return function(SearchKeyword, p1)
	-- upvalues: AssetService (copy), DashModule (copy), filterCreator (copy), filterRecordingCode (copy), CreationFlowMusicInfoRetrievedModule (copy), formatMusic (copy), MusicSearchRetrievedModule (copy)
	return function(p2)
		-- upvalues: SearchKeyword (copy), p1 (copy), AssetService (upval), DashModule (upval), filterCreator (upval), filterRecordingCode (upval), CreationFlowMusicInfoRetrievedModule (upval), formatMusic (upval), MusicSearchRetrievedModule (upval)
		local AudioSearchParams = Instance.new("AudioSearchParams")
		AudioSearchParams.SearchKeyword = SearchKeyword
		AudioSearchParams.AudioSubType = Enum.AudioSubType.Music
		AudioSearchParams.MinDuration = p1 or 30
		task.spawn(function()
			-- upvalues: AssetService (upval), AudioSearchParams (copy), DashModule (upval), filterCreator (upval), filterRecordingCode (upval), p2 (copy), CreationFlowMusicInfoRetrievedModule (upval), formatMusic (upval), MusicSearchRetrievedModule (upval)
			local Success, Result = pcall(function()
				-- upvalues: AssetService (upval), AudioSearchParams (upval)
				return AssetService:SearchAudio(AudioSearchParams)
			end)
			
			if Success then
				local CurrentPage = Result:GetCurrentPage()
				local FilterResult = DashModule.filter(AssetService:GetAudioMetadataAsync((DashModule.map(DashModule.filter(CurrentPage, filterCreator), function(p3)
					return p3.Id
				end))), filterRecordingCode)
				p2:dispatch(CreationFlowMusicInfoRetrievedModule((formatMusic(FilterResult))))
				p2:dispatch(MusicSearchRetrievedModule(DashModule.map(FilterResult, function(p3): number
					return (tonumber(p3.AssetId))
				end)))
			else
				warn("Failed to retrieve musics: " .. Result)
			end
		end)
	end
end