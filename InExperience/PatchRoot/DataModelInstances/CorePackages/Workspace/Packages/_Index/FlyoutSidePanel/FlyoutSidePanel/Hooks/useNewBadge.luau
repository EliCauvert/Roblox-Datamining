local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local FlyoutSidePanel = script:FindFirstAncestor("FlyoutSidePanel")
local Parent = FlyoutSidePanel.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local GetDrawerVisibleStoreFunction = require(Parent.Drawer).Stores.GetDrawerVisibleStore
local _ = require(FlyoutSidePanel.Config.FlyoutContentSettings)

local function readBadges(p1)
	-- upvalues: HttpService (copy)
	local Success, Result = pcall(function()
		-- upvalues: p1 (copy)
		return p1:GetItem("FlyoutNewBadges")
	end)
	
	if Success then
		local Success1, Result1 = pcall(function()
			-- upvalues: HttpService (upval), Result (copy)
			return HttpService:JSONDecode(Result)
		end)
		
		return if Success1 and typeof(Result1) == "table" then Result1 else {}
	else
		return nil
	end
end

local function writeBadges(p1, Input)
	-- upvalues: HttpService (copy)
	return pcall(function()
		-- upvalues: p1 (copy), HttpService (upval), Input (copy)
		p1:SetItem("FlyoutNewBadges", HttpService:JSONEncode(Input))
		p1:Flush()
	end)
end

local function updateBadge(p1, ItemType, Callback)
	-- upvalues: readBadges (copy), writeBadges (copy)
	local Badges = readBadges(p1)
	
	if Badges == nil then
		return false
	end
	local Badge = Badges[ItemType]
	local CallbackResult = Callback(if typeof(Badge) == "table" and typeof(Badge.opens) == "number" then Badge else { opens = 0 })
	
	if CallbackResult == nil then
		return false
	else
		Badges[ItemType] = CallbackResult
		
		return writeBadges(p1, Badges)
	end
end

local function _(p1, p2, p3)
	-- upvalues: updateBadge (copy)
	return updateBadge(p1, p2, function(p4)
		-- upvalues: p3 (copy)
		return if p4.dismissed or p3 <= p4.opens then nil else { opens = p4.opens + 1 }
	end)
end

local _ = function(p1, p2)
	-- upvalues: updateBadge (copy)
	updateBadge(p1, p2, function(p3)
		return { dismissed = true, opens = p3.opens }
	end)
end

return function(p1, p2)
	-- upvalues: AppStorageService (copy), ReactModule (copy), UseLocalizationFunction (copy), GetDrawerVisibleStoreFunction (copy), SignalsModule (copy), updateBadge (copy)
	local P13 = p2 or AppStorageService
	local ItemType = p1.itemType
	local MaxOpens = if p1.newBadge then p1.newBadge.maxOpens else nil
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseLocalizationResult = UseLocalizationFunction({
		new = if MaxOpens then "Feature.Catalog.Label.New" else nil
	})
	ReactModule.useLayoutEffect(function()
		-- upvalues: MaxOpens (copy), GetDrawerVisibleStoreFunction (upval), SignalsModule (upval), P13 (copy), ItemType (copy), updateBadge (upval), UseStateResult2 (copy)
		if MaxOpens == nil then return end
		local GetDrawerVisibleFunction = GetDrawerVisibleStoreFunction(false).getDrawerVisible
		
		return SignalsModule.createEffect(function(p3)
			-- upvalues: GetDrawerVisibleFunction (copy), P13 (upval), ItemType (upval), MaxOpens (upval), updateBadge (upval), UseStateResult2 (upval)
			if GetDrawerVisibleFunction(p3) then
				UseStateResult2((updateBadge(P13, ItemType, function(p4)
					-- upvalues: MaxOpens (copy)
					return if p4.dismissed or MaxOpens <= p4.opens then nil else { opens = p4.opens + 1 }
				end)))
			end
		end)
	end, { MaxOpens, ItemType, P13 })
	
	return {
		text = if UseStateResult then UseLocalizationResult.new else nil,
		dismiss = ReactModule.useCallback(function()
			-- upvalues: UseStateResult (copy), UseStateResult2 (copy), P13 (copy), ItemType (copy), updateBadge (upval)
			if UseStateResult then
				UseStateResult2(false)
				updateBadge(P13, ItemType, function(p3)
					return { dismissed = true, opens = p3.opens }
				end)
			end
		end, { UseStateResult, ItemType, P13 })
	}
end