-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.2ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(BuildExperience.Stores.BuildLibrary.createBuildLibraryStore)
local LibraryCategoriesModule = require(script.Parent.Parent.LibraryCategories)
local _ = require(script.Parent.LibraryBrowserView)
local _ = require(script.Parent.Parent.LibraryTypes)
local UseLibraryStringsModule = require(script.Parent.Parent.useLibraryStrings)
local UseLibraryItemsModule = require(script.Parent.Parent.useLibraryItems)
local GetFolderPreviewModule = require(script.Parent.Parent.getFolderPreview)
local _ = require(script.Parent.Parent.LibraryWorldCutout.LibraryWorldCutoutView)
local UseLibraryTilePlaybackModule = require(script.Parent.Parent.useLibraryTilePlayback)
local GetLibraryTileSoundIdModule = require(script.Parent.Parent.getLibraryTileSoundId)
local FFlagBuildExperienceLibraryTilePlaybackModule = require(BuildExperience.Flags.FFlagBuildExperienceLibraryTilePlayback)

local function useCarousel(Library, UseSignalStateResult, Str, Query)
	-- upvalues: UseLibraryItemsModule (copy), ReactModule (copy)
	local UseLibraryItemsModuleResult, UseLibraryItemsModuleResult2, UseLibraryItemsModuleResult3 = UseLibraryItemsModule(Library, UseSignalStateResult, Str, Query, 6)
	
	return {
		items = UseLibraryItemsModuleResult,
		hasMore = UseLibraryItemsModuleResult2,
		onScrollChanged = ReactModule.useCallback(function(ScrollFrame)
			-- upvalues: UseLibraryItemsModuleResult3 (copy)
			if ScrollFrame.AbsoluteWindowSize.X > 0 and ScrollFrame.AbsoluteCanvasSize.X > 0 and ScrollFrame.AbsoluteCanvasSize.X - 192 <= ScrollFrame.CanvasPosition.X + ScrollFrame.AbsoluteWindowSize.X then
				UseLibraryItemsModuleResult3()
			end
		end, { UseLibraryItemsModuleResult3 })
	}
end

return function(p1)
	-- upvalues: UseLibraryStringsModule (copy), SignalsReactModule (copy), useCarousel (copy), FFlagBuildExperienceLibraryTilePlaybackModule (copy), GetLibraryTileSoundIdModule (copy), UseLibraryTilePlaybackModule (copy), LibraryCategoriesModule (copy), GetFolderPreviewModule (copy)
	local UseLibraryStringsModuleResult = UseLibraryStringsModule()
	local UseSignalStateResult = SignalsReactModule.useSignalState(p1.library.getItems)
	local Query = p1.query
	local Model = useCarousel(p1.library, UseSignalStateResult, "Model", Query)
	local Image = useCarousel(p1.library, UseSignalStateResult, "Image", Query)
	local Sound = useCarousel(p1.library, UseSignalStateResult, "Sound", Query)
	local Data = { Model = Model, Image = Image, Sound = Sound }
	local List = {}
	
	for _, Entry in Data do
		for _, Item in Entry.items do
			table.insert(List, Item)
		end
	end
	local Ready: string = if p1.isReady then "Ready" else "Loading"
	local v1 = nil
	
	if FFlagBuildExperienceLibraryTilePlaybackModule then
		local VisibleSoundIds = {}
		
		for _, Item1 in Sound.items do
			local LibraryTileSoundIdModule = GetLibraryTileSoundIdModule(Item1)
			
			if LibraryTileSoundIdModule ~= nil then
				table.insert(VisibleSoundIds, LibraryTileSoundIdModule)
			end
		end
		v1 = UseLibraryTilePlaybackModule({
			surface = "Browser",
			isOpen = p1.isOpen ~= false,
			visibleSoundIds = VisibleSoundIds
		})
	end
	local Categories = {}
	
	for _, Value in LibraryCategoriesModule.fromItems(List, UseLibraryStringsModuleResult) do
		local Entry1 = Data[Value.itemKind]
		local Items = {}
		
		for _, Item2 in Entry1.items do
			local LibraryTileSoundIdModule = if v1 == nil then nil else GetLibraryTileSoundIdModule(Item2)
			table.insert(Items, {
				tileKey = `library-item-{Item2.id}`,
				itemId = Item2.id,
				itemKind = Item2.kind,
				isFolder = Item2.className == "Folder",
				folderPreview = GetFolderPreviewModule(Item2, UseSignalStateResult),
				displayName = Item2.displayName,
				unavailableText = UseLibraryStringsModuleResult.modelUnavailable,
				thumbnail = Item2.image,
				model = Item2.model,
				onActivated = if p1.onOpenItem == nil and p1.onOpenCategory == nil then nil else function()
					-- upvalues: Item2 (copy), p1 (copy)
					if Item2.className == "Folder" then
						if p1.onOpenCategory ~= nil then
							p1.onOpenCategory(Item2.kind, Item2.id, Item2.displayName, Item2.id)
						end
					elseif p1.onOpenItem ~= nil then
						p1.onOpenItem(Item2.id, Item2.kind)
					end
				end,
				isSoundPlaying = if v1 == nil or LibraryTileSoundIdModule == nil then nil else v1.playingSoundId == LibraryTileSoundIdModule,
				onTogglePlayback = if v1 == nil or LibraryTileSoundIdModule == nil then nil else function()
					-- upvalues: v1 (ref), LibraryTileSoundIdModule (copy)
					v1.onTogglePlayback(LibraryTileSoundIdModule)
				end
			})
		end
		table.insert(Categories, {
			categoryKey = Value.key,
			itemKind = Value.itemKind,
			title = Value.title,
			items = Items,
			status = Ready,
			hasMore = Entry1.hasMore,
			onScrollChanged = Entry1.onScrollChanged,
			onOpenCategory = if p1.onOpenCategory == nil then nil else function()
				-- upvalues: p1 (copy), Value (copy)
				p1.onOpenCategory(Value.itemKind, Value.key, Value.title)
			end
		})
	end
	return {
		categories = Categories,
		status = Ready,
		strings = UseLibraryStringsModuleResult,
		worldCutout = p1.worldCutout
	}
end