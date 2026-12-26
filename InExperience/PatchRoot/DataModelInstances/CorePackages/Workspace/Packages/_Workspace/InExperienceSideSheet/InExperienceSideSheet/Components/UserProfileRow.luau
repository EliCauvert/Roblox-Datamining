-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.7ms ]]

local Players = game:GetService("Players")
local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local FoundationModule = require(Parent.Foundation)
local ProfileCardModule = require(Parent.ProfileCard)
local ReactModule = require(Parent.React)
local SharedFlagsModule = require(Parent.SharedFlags)
local View = FoundationModule.View
local FFlagEnableBlackbirdCheck = SharedFlagsModule.FFlagEnableBlackbirdCheck
local FFlagFlyoutSidePanelUseProfileFrameThumbnail = SharedFlagsModule.FFlagFlyoutSidePanelUseProfileFrameThumbnail
local UnibarListModule = require(InExperienceSideSheet.Components.UnibarList)
local ReadHasRobloxSubscriptionLuaEngineFeature = FFlagEnableBlackbirdCheck and game:GetEngineFeature("ReadHasRobloxSubscriptionLua")
local List = if ReadHasRobloxSubscriptionLuaEngineFeature then {
	"Name",
	"DisplayName",
	"MembershipType",
	"HasRobloxSubscription"
} else { "Name", "DisplayName", "MembershipType" }

local function createLocalUserModel(Player: Player) --[[ Line: 31 | Recovered 3 calls inlined by the compiler ]]
	return if Player then {
		id = tostring(Player.UserId),
		name = Player.Name,
		displayName = Player.DisplayName,
		membership = Player.MembershipType
	} else nil
end

local function isRobloxSubscriber(Player): boolean --[[ Line: 42 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: ReadHasRobloxSubscriptionLuaEngineFeature (copy)
	return ReadHasRobloxSubscriptionLuaEngineFeature and (Player ~= nil and Player.HasRobloxSubscription == true)
end

local function isSameLocalUserModel(p1, p2): boolean --[[ Line: 48 | Recovered 1 call inlined by the compiler ]]
	return if p1 == nil or p2 == nil then p1 == p2 else p1.id == p2.id and (p1.name == p2.name and p1.displayName == p2.displayName) and p1.membership == p2.membership
end

local function useLocalUser()
	-- upvalues: ReactModule (copy), Players (copy), ReadHasRobloxSubscriptionLuaEngineFeature (copy), List (copy), createLocalUserModel (copy), isRobloxSubscriber (copy), isSameLocalUserModel (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		-- upvalues: Players (upval), createLocalUserModel (upval)
		local LocalPlayer = Players.LocalPlayer
		
		return createLocalUserModel(LocalPlayer)
	end)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(function(): boolean
		-- upvalues: Players (upval), ReadHasRobloxSubscriptionLuaEngineFeature (upval), isRobloxSubscriber (upval)
		local LocalPlayer = Players.LocalPlayer
		
		return isRobloxSubscriber(LocalPlayer)
	end)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy), UseStateResult2_1 (copy), ReadHasRobloxSubscriptionLuaEngineFeature (upval), List (upval), Players (upval), createLocalUserModel (upval), isRobloxSubscriber (upval), isSameLocalUserModel (upval)
		local Connections = {}
		
		local function listenToPlayer(LocalPlayer: Player)
			-- upvalues: Connections (copy), UseStateResult2 (upval), UseStateResult2_1 (upval), ReadHasRobloxSubscriptionLuaEngineFeature (upval), List (upval), createLocalUserModel (upval), isRobloxSubscriber (upval), isSameLocalUserModel (upval)
			for _, Connection in Connections do
				Connection:Disconnect()
			end
			table.clear(Connections)
			UseStateResult2(createLocalUserModel(LocalPlayer))
			UseStateResult2_1(isRobloxSubscriber(LocalPlayer))
			
			if LocalPlayer then
				for _, PropertyName in List do
					table.insert(Connections, LocalPlayer:GetPropertyChangedSignal(PropertyName):Connect(function()
						-- upvalues: UseStateResult2 (upval), LocalPlayer (copy), UseStateResult2_1 (upval), ReadHasRobloxSubscriptionLuaEngineFeature (upval), isRobloxSubscriber (upval), createLocalUserModel (upval), isSameLocalUserModel (upval)
						UseStateResult2(function(p1)
							-- upvalues: LocalPlayer (upval), createLocalUserModel (upval), isSameLocalUserModel (upval)
							local LocalUserModel = createLocalUserModel(LocalPlayer)
							local IsSameLocalUserModel: boolean = isSameLocalUserModel(p1, LocalUserModel)
							
							return if IsSameLocalUserModel then p1 else LocalUserModel
						end)
						UseStateResult2_1(isRobloxSubscriber(LocalPlayer))
					end))
				end
			end
		end
		
		local Connection = Players:GetPropertyChangedSignal("LocalPlayer"):Connect(function()
			-- upvalues: listenToPlayer (copy), Players (upval)
			listenToPlayer(Players.LocalPlayer)
		end)
		listenToPlayer(Players.LocalPlayer)
		
		return function()
			-- upvalues: Connection (copy), Connections (copy)
			Connection:Disconnect()
			
			for _, Connection1 in Connections do
				Connection1:Disconnect()
			end
		end
	end, {})
	
	return UseStateResult, UseStateResult1
end

return ReactModule.memo(function(p1)
	-- upvalues: useLocalUser (copy), ReactModule (copy), View (copy), ProfileCardModule (copy), FFlagEnableBlackbirdCheck (copy), FFlagFlyoutSidePanelUseProfileFrameThumbnail (copy), UnibarListModule (copy)
	local UseLocalUserResult, UseLocalUserResult2 = useLocalUser()
	
	return ReactModule.createElement(View, {
		tag = "row align-y-center gap-small size-full-0 auto-y padding-top-small",
		testId = "user-profile-row",
		LayoutOrder = p1.layoutOrder
	}, {
		ProfileCardContainer = ReactModule.createElement(View, { tag = "fill auto-y", LayoutOrder = 0 }, {
			ProfileCard = ReactModule.createElement(ProfileCardModule.ProfileCard, {
				layoutOrder = 0,
				isCompact = true,
				localUserModel = UseLocalUserResult,
				isRobloxSubscriber = if FFlagEnableBlackbirdCheck then UseLocalUserResult2 else nil,
				useProfileFrameThumbnail = FFlagFlyoutSidePanelUseProfileFrameThumbnail
			})
		}),
		UnibarList = ReactModule.createElement(UnibarListModule, { layoutOrder = 1 })
	})
end)