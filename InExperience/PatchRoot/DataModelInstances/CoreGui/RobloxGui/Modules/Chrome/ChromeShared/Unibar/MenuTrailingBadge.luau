-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local ChromeShared = script:FindFirstAncestor("ChromeShared")
local CorePackages = game:GetService("CorePackages")
local ReactModule = require(CorePackages.Packages.React)
local FoundationModule = require(CorePackages.Packages.Foundation)
local Badge = FoundationModule.Badge
local View = FoundationModule.View
local BadgeVariant = FoundationModule.Enums.BadgeVariant
local BadgeShape = FoundationModule.Enums.BadgeShape
local SignalsModule = require(CorePackages.Packages.Signals)
local SignalsReactModule = require(CorePackages.Packages.SignalsReact)
local UseLocalizationFunction = require(CorePackages.Workspace.Packages.Localization).Hooks.useLocalization
local FFlagEnableCustomTextInMenuTrailingBadge = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableCustomTextInMenuTrailingBadge
local ServiceModule = require(ChromeShared.Service)
local LocalStoreModule = require(ChromeShared.Service.LocalStore)
local _ = require(CorePackages.Workspace.Packages.Chrome)
local Signal = SignalsModule.createSignal(nil)
local T = {}

local function hasBeenDismissed(IntegrationId, p1): boolean --[[ Line: 81 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: T (copy), LocalStoreModule (copy)
	if T[IntegrationId] then
		return true
	end
	local MaxViewCount: number = p1.maxViewCount
	
	if MaxViewCount <= 0 then
		return true
	else
		local Value = LocalStoreModule.getValue(p1.localStorageKey)
		
		return MaxViewCount <= (if type(Value) == "number" then Value else 0)
	end
end

local function recordView(p1)
	-- upvalues: LocalStoreModule (copy)
	if not (p1.maxViewCount <= 0) then
		local Value = LocalStoreModule.getValue(p1.localStorageKey)
		LocalStoreModule.storeForLocalPlayer(p1.localStorageKey, (if type(Value) == "number" then Value else 0) + 1)
	end
end

local function renderBadge(Text, LayoutOrder)
	-- upvalues: ReactModule (copy), View (copy), Badge (copy), BadgeVariant (copy), BadgeShape (copy)
	return ReactModule.createElement(View, { tag = "auto-xy", LayoutOrder = LayoutOrder }, {
		Badge = ReactModule.createElement(Badge, {
			text = Text,
			variant = BadgeVariant.Emphasis,
			shape = BadgeShape.Box
		})
	})
end

return function(p1)
	-- upvalues: FFlagEnableCustomTextInMenuTrailingBadge (copy), SignalsReactModule (copy), Signal (copy), ReactModule (copy), T (copy), LocalStoreModule (copy), UseLocalizationFunction (copy), ServiceModule (copy), renderBadge (copy), hasBeenDismissed (copy)
	local IntegrationId = p1.integrationId
	local Config = p1.config
	local UseSignalStateResult = if FFlagEnableCustomTextInMenuTrailingBadge then SignalsReactModule.useSignalState(Config.customText or Signal) else nil
	local UseStateResult, UseStateResult2 = ReactModule.useState(function(): boolean
		-- upvalues: IntegrationId (copy), Config (copy), T (upval), LocalStoreModule (upval), UseSignalStateResult (copy), hasBeenDismissed (upval)
		local HasBeenDismissed: boolean = hasBeenDismissed(IntegrationId, Config)
		local NoHasBeenDismissed = not HasBeenDismissed
		
		if NoHasBeenDismissed and UseSignalStateResult == nil then
			if Config.maxViewCount <= 0 then
				return NoHasBeenDismissed
			end
			local Value = LocalStoreModule.getValue(Config.localStorageKey)
			LocalStoreModule.storeForLocalPlayer(Config.localStorageKey, (if type(Value) == "number" then Value else 0) + 1)
		end
		return NoHasBeenDismissed
	end)
	local FeatureCatalogLabelNew = UseLocalizationFunction({ text = "Feature.Catalog.Label.New" })
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (copy), ServiceModule (upval), IntegrationId (copy), T (upval), LocalStoreModule (upval), Config (copy), UseStateResult2 (copy)
		if not UseStateResult then return end
		local Connection = ServiceModule:onIntegrationActivated():connect(function(IntegrationId1)
			-- upvalues: IntegrationId (upval), T (upval), LocalStoreModule (upval), Config (upval), UseStateResult2 (upval)
			if IntegrationId1 == IntegrationId then
				T[IntegrationId] = true
				LocalStoreModule.storeForLocalPlayer(Config.localStorageKey, Config.maxViewCount)
				UseStateResult2(false)
			end
		end)
		
		return function()
			-- upvalues: Connection (copy)
			Connection:disconnect()
		end
	end, {
		IntegrationId,
		Config.localStorageKey,
		Config.maxViewCount,
		UseStateResult
	})
	
	if UseSignalStateResult ~= nil then
		return renderBadge(UseSignalStateResult, p1.layoutOrder)
	elseif UseStateResult then
		return renderBadge(FeatureCatalogLabelNew.text, p1.layoutOrder)
	else
		return nil
	end
end