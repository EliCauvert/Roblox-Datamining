local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local ExecuteActionModule = require(Parent.SduiBuilder.executeAction)
local SignalsModule = require(Parent.Signals)
local CreateTileStateModule = require(Parent.Tile.Components.BoundTile.ViewModel.createTileState)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local SongAlbumArtModule = require(Components.SongTile.ViewModel.songAlbumArt)

return function(p1)
	-- upvalues: SignalsModule (copy), SongAlbumArtModule (copy), ExecuteActionModule (copy), SduiActionTypeModule (copy), CreateTileStateModule (copy), TypedTutilsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	p1.whileAttached(function(p2)
		-- upvalues: p1 (copy), Signal2 (copy), SongAlbumArtModule (upval)
		p2.effectOnChange(function(p3)
			-- upvalues: p1 (upval)
			return p1.inputs(p3).songId
		end, function(p3)
			-- upvalues: Signal2 (upval), SongAlbumArtModule (upval)
			Signal2(nil)
			
			return if p3 == nil then nil else SongAlbumArtModule.loadAlbumArt(p3, Signal2)
		end)
	end)
	
	local function _(p2)
		-- upvalues: Signal (copy), SongAlbumArtModule (upval), p1 (copy)
		return Signal(p2) or SongAlbumArtModule.getFallbackMusicThumbnail(p1.inputs(p2).songId)
	end
	
	local function onActivated()
		-- upvalues: p1 (copy), ExecuteActionModule (upval), SduiActionTypeModule (upval)
		local PeekInputsResult = p1.peekInputs()
		
		if PeekInputsResult.onActivated then
			PeekInputsResult.onActivated()
			
			return
		else
			ExecuteActionModule({
				actionType = SduiActionTypeModule.OpenSongDetail,
				actionParams = { songId = PeekInputsResult.songId }
			}, PeekInputsResult.analyticsContext, PeekInputsResult.sduiContext, nil)
		end
	end
	
	local function tileNodes(p2)
		-- upvalues: p1 (copy)
		local Tile = p1.inputs(p2).tile
		
		return {
			backgroundImageComponent = Tile.backgroundImageComponent,
			ctaButtonComponent = Tile.ctaButtonComponent,
			footerComponent = Tile.footerComponent,
			imageComponent = Tile.imageComponent,
			thumbnailOverlayComponent = Tile.thumbnailOverlayComponent,
			titleComponent = Tile.titleComponent,
			focusNavigationActionsComponent = Tile.focusNavigationActionsComponent,
			bottomButtonComponent = Tile.bottomButtonComponent
		}
	end
	
	local TileStateModule = CreateTileStateModule({
		inputs = TypedTutilsModule.shallowMemo(function(p2)
			-- upvalues: p1 (copy), Signal (copy), SongAlbumArtModule (upval), onActivated (copy)
			local Copy = table.clone(p1.inputs(p2).tile)
			local Image = p1.inputs(p2).image
			Copy.image = if Image == nil or Image == "" then Signal(p2) or SongAlbumArtModule.getFallbackMusicThumbnail(p1.inputs(p2).songId) else Image
			Copy.testId = "--sdui-song-tile"
			Copy.isHovered = false
			Copy.onActivated = onActivated
			
			return Copy
		end),
		whileAttached = p1.whileAttached,
		defaultFocusRef = p1.defaultFocusRef
	})
	p1.defaultFocus({ self = true })
	
	return {
		tile = TileStateModule,
		shouldShowDefaultFooter = function(p2): boolean
			-- upvalues: p1 (copy)
			return p1.inputs(p2).tile.footerComponent == nil
		end,
		tileNodes = TypedTutilsModule.shallowMemo(tileNodes),
		artistText = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).artistText
		end
	}
end