-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Parent = script:FindFirstAncestor("SocialServerDrivenUi").Parent
local ReactModule = require(Parent.React)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local FriendsOwnedChip = require(Parent.SocialProof).Chips.FriendsOwnedChip
local SduiErrorType = SduiCoreSystemModule.SduiErrors.SduiErrorType
local Config = { Asset = "Asset", Bundle = "Bundle" }

local function readItemId(ItemId) --[[ Line: 34 | Recovered 1 call inlined by the compiler ]]
	return if typeof(ItemId) == "number" then tostring(ItemId) elseif typeof(ItemId) == "string" and ItemId ~= "" then ItemId else nil
end

return ReactModule.memo(function(p1)
	-- upvalues: Config (copy), ReactModule (copy), SduiErrorType (copy), FriendsOwnedChip (copy), readItemId (copy)
	local ItemId = p1.itemId
	local ItemId1 = readItemId(ItemId)
	local ItemType = p1.itemType
	local Setting = if ItemType then Config[ItemType] else nil
	local HasSetting: boolean = ItemId1 ~= nil and Setting ~= nil
	local SduiContext = p1.sduiContext
	ReactModule.useEffect(function()
		-- upvalues: HasSetting (copy), SduiContext (copy), SduiErrorType (upval), ItemType (copy), ItemId1 (copy)
		if not HasSetting then
			SduiContext.dependencies.logger.reportError(SduiErrorType.InvalidProps, {
				name = "FriendsOwnedChip",
				message = `Unsupported item: {ItemType} {ItemId1}`
			}, SduiContext.appPage)
		end
	end, { HasSetting, SduiContext, ItemType, ItemId1 })
	
	if ItemId1 == nil or Setting == nil then
		return nil
	else
		return ReactModule.createElement(FriendsOwnedChip, {
			fromProfile = false,
			itemId = ItemId1,
			itemType = Setting,
			layoutOrder = p1.layoutOrder
		})
	end
end)