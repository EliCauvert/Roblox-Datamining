local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local GetStoreModule = require(Parent.DesignTokens.getStore)
local SignalsModule = require(Parent.Signals)
local BadgeNameModule = require(Components.Parent.badgeName)
local BadgeWidthModule = require(Components.Parent.badgeWidth)
local WholePixelsModule = require(Parent.LayoutCore.wholePixels)
local ShouldOpenProfileOnPressModule = require(Components.Parent.shouldOpenProfileOnPress)
local UserInfoHeaderWidgetSheetRoutesModule = require(Components.Parent.Generated.UserInfoHeaderWidgetSheetRoutes)

local function _(p1): string
	return `rbxthumb://type=AvatarHeadShot&id={p1}&w=150&h=150&includeBackground=true&includeprofileframe=true`
end

return function(p1)
	-- upvalues: GetRuntimeHostFunction (copy), SignalsModule (copy), GetStoreModule (copy), BadgeWidthModule (copy), WholePixelsModule (copy), BadgeNameModule (copy), ShouldOpenProfileOnPressModule (copy), UserInfoHeaderWidgetSheetRoutesModule (copy)
	local RuntimeHost = GetRuntimeHostFunction()
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: RuntimeHost (copy)
		local UserIdResult = RuntimeHost.identity.userId(p2)
		
		return if UserIdResult == nil then nil else tostring(UserIdResult)
	end)
	local DisplayStore = RuntimeHost.getDisplayStore()
	local StoreModule = GetStoreModule()
	local Computed1 = SignalsModule.createComputed(function(p2): boolean
		-- upvalues: p1 (copy)
		return p1.inputs(p2).form(p2) == "full"
	end)
	
	return {
		width = function(p2)
			-- upvalues: DisplayStore (copy), RuntimeHost (copy), Computed1 (copy), BadgeWidthModule (upval), StoreModule (copy)
			DisplayStore.getTextSizeOffset(p2)
			local LocalUserResult = RuntimeHost.identity.localUser(p2)
			
			if LocalUserResult ~= nil and not Computed1(p2) then
				LocalUserResult = {
					isVerified = false,
					hasRobloxSubscription = false,
					displayName = LocalUserResult.displayName,
					username = LocalUserResult.username
				}
			end
			return BadgeWidthModule(LocalUserResult, StoreModule.getTokens(p2)) or 0
		end,
		showMarks = Computed1,
		focusCursor = SignalsModule.createComputed(function(p2)
			-- upvalues: StoreModule (copy), WholePixelsModule (upval)
			local Tokens = StoreModule.getTokens(p2)
			
			return {
				radius = UDim.new(0, WholePixelsModule(Tokens.Size.Size_900) / 2),
				offset = WholePixelsModule(Tokens.Size.Size_150)
			}
		end),
		isAvatarOnly = SignalsModule.createComputed(function(p2): boolean
			-- upvalues: p1 (copy)
			return p1.inputs(p2).form(p2) == "avatar"
		end),
		displayName = SignalsModule.createComputed(function(p2)
			-- upvalues: BadgeNameModule (upval), RuntimeHost (copy)
			return BadgeNameModule(RuntimeHost.identity.localUser(p2))
		end),
		thumbnail = SignalsModule.createComputed(function(p2)
			-- upvalues: Computed (copy)
			local ComputedResult = Computed(p2)
			
			return if ComputedResult == nil then nil else `rbxthumb://type=AvatarHeadShot&id={ComputedResult}&w=150&h=150&includeBackground=true&includeprofileframe=true`
		end),
		isVerified = SignalsModule.createComputed(function(p2)
			-- upvalues: RuntimeHost (copy)
			local LocalUserResult = RuntimeHost.identity.localUser(p2)
			
			return LocalUserResult ~= nil and LocalUserResult.isVerified
		end),
		isRobloxSubscriber = SignalsModule.createComputed(function(p2)
			-- upvalues: RuntimeHost (copy)
			local LocalUserResult = RuntimeHost.identity.localUser(p2)
			
			return LocalUserResult ~= nil and LocalUserResult.hasRobloxSubscription
		end),
		shouldOpenProfile = SignalsModule.createComputed(function(p2)
			-- upvalues: ShouldOpenProfileOnPressModule (upval), DisplayStore (copy)
			return ShouldOpenProfileOnPressModule(DisplayStore, p2)
		end),
		onActivated = function()
			-- upvalues: Computed (copy), ShouldOpenProfileOnPressModule (upval), DisplayStore (copy), RuntimeHost (copy), UserInfoHeaderWidgetSheetRoutesModule (upval)
			local ComputedResult = Computed(false)
			
			if ComputedResult ~= nil and ShouldOpenProfileOnPressModule(DisplayStore, false) then
				RuntimeHost.showSheet(UserInfoHeaderWidgetSheetRoutesModule.Routes.ProfilePeek, {
					userId = ComputedResult,
					source = if RuntimeHost.navigation.currentRoute(false) == "Games" then "chartsPageSelfWidget" else "homePageSelfWidget"
				})
				
				return
			end
		end
	}
end