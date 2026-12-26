-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local UserList = script:FindFirstAncestor("UserList")
local ReactModule = require(UserList.Parent.React)
local VerticalUserListSection = require(UserList.Components.VerticalUserList).VerticalUserListSection
local HorizontalUserList = require(UserList.Components.HorizontalUserList).HorizontalUserList
local EnumsModule = require(UserList.Common.Enums)
local _ = require(UserList.Common.Types)

return ReactModule.memo(function(Tbl)
	-- upvalues: EnumsModule (copy), VerticalUserListSection (copy), HorizontalUserList (copy), ReactModule (copy)
	local VerticalUserListSection1 = if Tbl.layoutMode == EnumsModule.LayoutMode.Vertical then VerticalUserListSection else HorizontalUserList
	local Copy = table.clone(Tbl)
	Copy.layoutMode = nil
	
	return ReactModule.createElement(VerticalUserListSection1, Copy)
end)