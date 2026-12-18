local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local FoundationModule = require(Parent.Foundation)
local MobileGameJoinCardView = require(Parent.GameJoinCard).MobileGameJoinCardView
local ConstantsModule = require(Squads.Common.Constants)
local UseSquadLobbyGameJoinCardViewModelModule = require(script.Parent.useSquadLobbyGameJoinCardViewModel)

local function OverlayPortal(p1)
	-- upvalues: FoundationModule (copy), ReactRobloxModule (copy)
	local UseOverlayResult = FoundationModule.Hooks.useOverlay()
	
	return if UseOverlayResult then ReactRobloxModule.createPortal(p1.children, UseOverlayResult) else nil
end

return function(p1)
	-- upvalues: UseSquadLobbyGameJoinCardViewModelModule (copy), ReactModule (copy), FoundationModule (copy), ConstantsModule (copy), OverlayPortal (copy), MobileGameJoinCardView (copy)
	return ReactModule.createElement(FoundationModule.OverlayProvider, {
		DisplayOrder = ConstantsModule.SQUAD_LOBBY_MODAL_DISPLAY_ORDER
	}, {
		Portal = ReactModule.createElement(OverlayPortal, nil, {
			Card = ReactModule.createElement(MobileGameJoinCardView, (UseSquadLobbyGameJoinCardViewModelModule(p1)))
		})
	})
end