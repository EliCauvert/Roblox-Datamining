local UserList = script:FindFirstAncestor("UserList")
local _ = require(UserList.Parent.Foundation)
local ConstantsModule = require(UserList.Common.Constants)
local EnumsModule = require(UserList.Common.Enums)

local function small(p1, p2)
	return {
		useSmallSubtitle = true,
		hideAvatar = false,
		iconOnlyPrimaryCta = false,
		tileHeight = if p2 then p1.Size.Size_1400 else p1.Size.Size_1000,
		avatarSize = UDim2.fromOffset(p1.Size.Size_1000, p1.Size.Size_1000),
		rowPadding = if p2 then "TrimmedBottom" else "Standard"
	}
end

local config = {
	[EnumsModule.RowSize.Medium] = function()
		-- upvalues: ConstantsModule (copy)
		return {
			avatarSize = nil,
			useSmallSubtitle = false,
			rowPadding = "Standard",
			hideAvatar = false,
			iconOnlyPrimaryCta = false,
			tileHeight = ConstantsModule.USER_ROW_HEIGHT
		}
	end,
	[EnumsModule.RowSize.Small] = small,
	[EnumsModule.RowSize.XSmall] = function(p1, p2)
		-- upvalues: small (copy)
		local SmallResult = small(p1, p2)
		SmallResult.hideAvatar = true
		SmallResult.iconOnlyPrimaryCta = true
		
		return SmallResult
	end
}

local function _(p1)
	return {
		tileHeight = nil,
		useSmallSubtitle = false,
		rowPadding = nil,
		hideAvatar = false,
		iconOnlyPrimaryCta = false,
		avatarSize = UDim2.fromOffset(p1.Size.Size_1400, p1.Size.Size_1400)
	}
end

local Frozen = table.freeze({
	tileHeight = nil,
	avatarSize = nil,
	useSmallSubtitle = false,
	rowPadding = nil,
	hideAvatar = false,
	iconOnlyPrimaryCta = false
})

return function(p1, Compact, p2, p3)
	-- upvalues: EnumsModule (copy), config (copy), Frozen (copy)
	return if Compact == EnumsModule.RowLayoutMode.Wide then config[p2 or EnumsModule.RowSize.Medium](p1, p3) elseif Compact == EnumsModule.RowLayoutMode.Compact then {
		tileHeight = nil,
		useSmallSubtitle = false,
		rowPadding = nil,
		hideAvatar = false,
		iconOnlyPrimaryCta = false,
		avatarSize = UDim2.fromOffset(p1.Size.Size_1400, p1.Size.Size_1400)
	} else Frozen
end