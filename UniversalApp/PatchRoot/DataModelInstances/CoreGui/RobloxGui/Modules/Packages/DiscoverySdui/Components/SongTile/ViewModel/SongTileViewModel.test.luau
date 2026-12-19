local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CountOwnNodesModule = require(Parent.Dev.PageRuntimeDev.countOwnNodes)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local SignalsModule = require(Parent.Signals)
local SongTileModule = require(Components.SongTile)
local SongAlbumArtModule = require(script.Parent.songAlbumArt)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = FakeRuntimeHostsWithDisplayModule(JestGlobalsModule.afterEach)
local GetServiceFunction = game.GetService
local v1 = nil
Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
	-- upvalues: v1 (ref), GetServiceFunction (copy)
	return if p1 == "ContentProvider" and v1 ~= nil then v1 else GetServiceFunction(game, p1)
end)

local function create(p1)
	-- upvalues: Callback (copy), CreateViewModelParentModule (copy), SongTileModule (copy), SignalsModule (copy)
	Callback()
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
	
	return ViewModelParentModule.createChild(SongTileModule.definition, (SignalsModule.createSignal(p1)))(false), ViewModelParentModule2
end

local function _(p1)
	return p1.tile(false).content
end

DescribeFunction("SongTile ViewModel", function()
	-- upvalues: ItFunction (copy), create (copy), ExpectFunction (copy), SongAlbumArtModule (copy), Callback (copy), v1 (ref), CreateViewModelParentModule (copy), SongTileModule (copy), SignalsModule (copy), Jest (copy), CountOwnNodesModule (copy)
	ItFunction("SHOULD draw the server's image when it has one", function()
		-- upvalues: create (upval), ExpectFunction (upval)
		local CreateResult, CreateResult2 = create({ image = "rbxassetid://5", tile = {} })
		ExpectFunction(CreateResult.tile(false).content.image).toBe("rbxassetid://5")
		ExpectFunction(CreateResult.tile(false).content.testId).toBe("--sdui-song-tile")
		CreateResult2()
	end)
	ItFunction("SHOULD draw the fallback art by the song id's digits until the thumbnail loads", function()
		-- upvalues: create (upval), ExpectFunction (upval), SongAlbumArtModule (upval)
		local CreateResult, CreateResult2 = create({ songId = "song-3", tile = {} })
		ExpectFunction(CreateResult.tile(false).content.image).toBe(SongAlbumArtModule.getFallbackMusicThumbnail("song-3"))
		ExpectFunction(SongAlbumArtModule.getFallbackMusicThumbnail("song-3")).never.toBe(SongAlbumArtModule.getFallbackMusicThumbnail("song-4"))
		ExpectFunction(SongAlbumArtModule.getFallbackMusicThumbnail(nil)).toContain("album_art_fallback_gray")
		CreateResult2()
	end)
	ItFunction("SHOULD keep the fallback art when the thumbnail is still loading after 5 s", function()
		-- upvalues: Callback (upval), v1 (upval), CreateViewModelParentModule (upval), SongTileModule (upval), SignalsModule (upval), SongAlbumArtModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local List = {}
		v1 = {
			GetAssetFetchStatus = function()
				return Enum.AssetFetchStatus.None
			end,
			PreloadAsync = function(_, _, Callback: (any, any) -> ())
				Callback("", Enum.AssetFetchStatus.Loading)
			end,
			GetAssetFetchStatusChangedSignal = function()
				-- upvalues: List (copy)
				return {
					Connect = function(_, Value)
						-- upvalues: List (upval)
						table.insert(List, Value)
						
						return {
							Disconnect = function()
								-- upvalues: List (upval), Value (copy)
								table.remove(List, table.find(List, Value))
							end
						}
					end
				}
			end
		}
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
		local v2 = ViewModelParentModule.createChild(SongTileModule.definition, (SignalsModule.createSignal({ songId = "song-3", tile = {} })))(false)
		local Song3FallbackMusicThumbnail = SongAlbumArtModule.getFallbackMusicThumbnail("song-3")
		CallbackResult.advance(5)
		
		for _, value in table.clone(List) do
			value(Enum.AssetFetchStatus.Success)
		end
		v1 = nil
		ExpectFunction(v2.tile(false).content.image).toBe(Song3FallbackMusicThumbnail)
		ViewModelParentModule2()
	end)
	ItFunction("SHOULD draw the art for an empty server image (the nonEmpty rule)", function()
		-- upvalues: create (upval), ExpectFunction (upval), SongAlbumArtModule (upval)
		local CreateResult, CreateResult2 = create({ songId = "song-3", image = "", tile = {} })
		ExpectFunction(CreateResult.tile(false).content.image).toBe(SongAlbumArtModule.getFallbackMusicThumbnail("song-3"))
		CreateResult2()
	end)
	ItFunction("SHOULD call the caller's onActivated on a press", function()
		-- upvalues: Jest (upval), create (upval), ExpectFunction (upval)
		local FnResult = Jest.fn()
		local CreateResult, CreateResult2 = create({ tile = {}, onActivated = FnResult })
		CreateResult.tile(false).content.onActivated()
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		CreateResult2()
	end)
	ItFunction("SHOULD create no computed of its own, a plain art getter and one effectOnChange on the song id", function()
		-- upvalues: CountOwnNodesModule (upval), Callback (upval), CreateViewModelParentModule (upval), SongTileModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local CountOwnNodesModuleResult = CountOwnNodesModule(function(p1)
			-- upvalues: Callback (upval), CreateViewModelParentModule (upval), SongTileModule (upval), SignalsModule (upval)
			Callback()
			local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
			local Copy = table.clone(SongTileModule.definition)
			
			if p1 then
				function Copy.viewModel()
					return {}
				end
			end
			return function()
				-- upvalues: ViewModelParentModule (copy), Copy (copy), SignalsModule (upval), p1 (copy), ViewModelParentModule2 (copy)
				local v3 = ViewModelParentModule.createChild(Copy, (SignalsModule.createSignal({ songId = "song-3", tile = {} })))(false)
				
				if not p1 then
					v3.shouldShowDefaultFooter(false)
					v3.tileNodes(false)
					v3.tile(false)
				end
				ViewModelParentModule2()
			end
		end)
		ExpectFunction(CountOwnNodesModuleResult.computeds).toBe(0)
		ExpectFunction(CountOwnNodesModuleResult.signals).toBeLessThanOrEqual(2)
		ExpectFunction(CountOwnNodesModuleResult.effects).toBeLessThanOrEqual(3)
	end)
end)