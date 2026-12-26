-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local MusicPicker = script:FindFirstAncestor("MusicPicker")
local Parent = MusicPicker.Parent
local ReactModule = require(Parent.React)
local SongbirdModule = require(Parent.Songbird)
local SendAudioPlayerAnalyticsFunction = SongbirdModule.Analytics.sendAudioPlayerAnalytics
local AnalyticActions = SongbirdModule.Analytics.AnalyticActions
local _ = require(MusicPicker.Types.MusicPickerTypes)

local function thumbnailIdFor(ItemsById, PreviewingId): string --[[ Line: 51 | Recovered 4 calls inlined by the compiler ]]
	local ItemsByIdEntry = ItemsById[PreviewingId]
	
	return if ItemsByIdEntry == nil then "-1" else tostring(ItemsByIdEntry.thumbnailAssetId)
end

return function(p1)
	-- upvalues: ReactModule (copy), SendAudioPlayerAnalyticsFunction (copy), AnalyticActions (copy), thumbnailIdFor (copy)
	local Source = p1.source
	local PreviewingId = p1.previewingId
	local SavedIds = p1.savedIds
	local ItemsById = p1.itemsById
	local UseRefResult = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), PreviewingId (copy), SendAudioPlayerAnalyticsFunction (upval), AnalyticActions (upval), Source (copy), ItemsById (copy), thumbnailIdFor (upval)
		local Current = UseRefResult.current
		local SongId = if Current == nil then nil else Current.songId
		local Text = if PreviewingId == nil then nil else tostring(PreviewingId)
		
		if SongId == Text then return end
		if Current ~= nil then
			SendAudioPlayerAnalyticsFunction({
				action = AnalyticActions.AudioStopped,
				songId = Current.songId,
				thumbnailId = Current.thumbnailId,
				source = Source
			})
		end
		if PreviewingId == nil then
			UseRefResult.current = nil
		else
			local ThumbnailIdForResult: string = thumbnailIdFor(ItemsById, PreviewingId)
			SendAudioPlayerAnalyticsFunction({
				action = AnalyticActions.AudioPlay,
				songId = Text,
				thumbnailId = ThumbnailIdForResult,
				source = Source
			})
			UseRefResult.current = { songId = Text, thumbnailId = ThumbnailIdForResult }
		end
	end, { PreviewingId, Source, ItemsById })
	local UseRefResult1 = ReactModule.useRef(Source)
	UseRefResult1.current = Source
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), SendAudioPlayerAnalyticsFunction (upval), AnalyticActions (upval), UseRefResult1 (copy)
		return function()
			-- upvalues: UseRefResult (upval), SendAudioPlayerAnalyticsFunction (upval), AnalyticActions (upval), UseRefResult1 (upval)
			local Current = UseRefResult.current
			
			if Current ~= nil then
				SendAudioPlayerAnalyticsFunction({
					action = AnalyticActions.AudioStopped,
					songId = Current.songId,
					thumbnailId = Current.thumbnailId,
					source = UseRefResult1.current
				})
				UseRefResult.current = nil
			end
		end
	end, {})
	local UseRefResult2 = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult2 (copy), SavedIds (copy), SendAudioPlayerAnalyticsFunction (upval), AnalyticActions (upval), ItemsById (copy), Source (copy), thumbnailIdFor (upval)
		local Current = UseRefResult2.current
		UseRefResult2.current = SavedIds
		
		if Current == nil then return end
		for i, SavedId in SavedIds do
			if SavedId and not Current[i] then
				SendAudioPlayerAnalyticsFunction({
					action = AnalyticActions.Like,
					songId = tostring(i),
					thumbnailId = thumbnailIdFor(ItemsById, i),
					source = Source
				})
			end
		end
		for i, Value in Current do
			if Value and not SavedIds[i] then
				SendAudioPlayerAnalyticsFunction({
					action = AnalyticActions.Unlike,
					songId = tostring(i),
					thumbnailId = thumbnailIdFor(ItemsById, i),
					source = Source
				})
			end
		end
	end, { SavedIds, Source, ItemsById })
	
	return ReactModule.useCallback(function(p2)
		-- upvalues: SendAudioPlayerAnalyticsFunction (upval), AnalyticActions (upval), ItemsById (copy), Source (copy), thumbnailIdFor (upval)
		SendAudioPlayerAnalyticsFunction({
			action = AnalyticActions.AudioPause,
			songId = tostring(p2),
			thumbnailId = thumbnailIdFor(ItemsById, p2),
			source = Source
		})
	end, { Source, ItemsById })
end