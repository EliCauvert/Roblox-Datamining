-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local DependenciesModule = require(SocialLibraries.dependencies)
local Roact = DependenciesModule.Roact
local Llama = DependenciesModule.llama
local UIBlox = DependenciesModule.UIBlox
local PlayerTile = UIBlox.App.Tile.PlayerTile
local Interactable = UIBlox.Core.Control.Interactable
local GetUserAvatarImageModule = require(SocialLibraries.User.getUserAvatarImage)
local PlayerNameModule = require(script.Parent.PlayerName)
local _ = require(script.Parent.StyleTypes)
local ConstantsModule = require(script.Parent.Constants)

local function OnStateChanged() end

local Data = {
	tileSize = ConstantsModule.TILE_SIZE,
	nameTopPadding = ConstantsModule.NAME_TOP_PADDING,
	contextualTopPadding = ConstantsModule.CONTEXTUAL_TOP_PADDING
}

return function(p1)
	-- upvalues: Llama (copy), Data (copy), Roact (copy), PlayerTile (copy), GetUserAvatarImageModule (copy), PlayerNameModule (copy), Interactable (copy), OnStateChanged (copy)
	local JoinResult = Llama.Dictionary.join(Data, p1)
	local TileSize = JoinResult.tileSize
	
	local function v15() --[[ Line: 53 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: JoinResult (copy)
		return if JoinResult.renderButtons then JoinResult.renderButtons() else nil
	end
	
	local function v16() --[[ Line: 70 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: JoinResult (copy)
		return if JoinResult.renderContextualInfo then JoinResult.renderContextualInfo() else nil
	end
	
	return Roact.createElement("Frame", {
		BackgroundTransparency = 1,
		LayoutOrder = JoinResult.layoutOrder,
		Size = UDim2.fromOffset(TileSize, 0)
	}, {
		UIListLayout = Roact.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder
		}),
		PlayerTileFrame = Roact.createElement("Frame", {
			LayoutOrder = 1,
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(TileSize, TileSize)
		}, {
			PlayerTile = (function()
				-- upvalues: JoinResult (copy), Roact (upval), PlayerTile (upval), GetUserAvatarImageModule (upval), v15 (copy)
				return if JoinResult.renderPlayerTile then JoinResult.renderPlayerTile() else Roact.createElement(PlayerTile, {
					tileSize = UDim2.fromOffset(JoinResult.tileSize, JoinResult.tileSize),
					thumbnail = GetUserAvatarImageModule(JoinResult.userId),
					onActivated = JoinResult.onActivatedTile,
					buttons = v15()
				})
			end)()
		}),
		NameTopPadding = if JoinResult.nameTopPadding then Roact.createElement("Frame", {
			LayoutOrder = 2,
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(0, JoinResult.nameTopPadding)
		}) else nil,
		UserInfo = Roact.createElement(Interactable, {
			LayoutOrder = 3,
			[Roact.Event.Activated] = JoinResult.onActivatedContextual,
			AutomaticSize = Enum.AutomaticSize.XY,
			onStateChanged = OnStateChanged,
			BackgroundTransparency = 1
		}, {
			UIListLayout = Roact.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Vertical,
				SortOrder = Enum.SortOrder.LayoutOrder
			}),
			PlayerNameFrame = Roact.createElement("Frame", {
				LayoutOrder = 1,
				BackgroundTransparency = 1,
				AutomaticSize = Enum.AutomaticSize.XY
			}, {
				PlayerName = (function()
					-- upvalues: JoinResult (copy), Roact (upval), PlayerNameModule (upval)
					return if JoinResult.renderPlayerName then JoinResult.renderPlayerName() else JoinResult.userName and Roact.createElement(PlayerNameModule, { name = JoinResult.userName, width = JoinResult.tileSize }) or nil
				end)()
			}),
			ContextualTopPadding = if JoinResult.contextualTopPadding then Roact.createElement("Frame", {
				LayoutOrder = 2,
				BackgroundTransparency = 1,
				Size = UDim2.fromOffset(0, JoinResult.contextualTopPadding)
			}) else nil,
			ContextualInfoFrame = Roact.createElement("Frame", {
				LayoutOrder = 3,
				BackgroundTransparency = 1,
				AutomaticSize = Enum.AutomaticSize.XY
			}, { ContextualInfo = v16() })
		})
	})
end