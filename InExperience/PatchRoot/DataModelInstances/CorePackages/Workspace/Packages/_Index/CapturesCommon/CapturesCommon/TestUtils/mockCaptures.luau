-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script.Parent.Parent
local DashModule = require(Parent.Parent.Dash)
local CaptureTypeModule = require(Parent.Enums.CaptureType)
local _ = require(Parent.Types)
local List = {
	{
		contentId = "rbxasset://textures/AvatarEditorImages/AvatarEditor.png",
		filePath = "c://some/path/to/2231221_1818_1234598400000.png",
		type = CaptureTypeModule.Screenshot
	},
	{
		contentId = "rbxasset://textures/AvatarEditorImages/AvatarEditor_LightTheme.png",
		filePath = "c://some/path/to/2231221_14375697_1653030000000.png",
		type = CaptureTypeModule.Screenshot
	}
}
local List1 = {
	{
		SourceUniverseId = 1,
		SourcePlaceId = 1,
		LocalId = "123",
		CaptureType = Enum.CaptureType.Screenshot,
		CaptureTime = DateTime.fromUnixTimestampMillis(1653030000000)
	},
	{
		SourceUniverseId = 2,
		SourcePlaceId = 2,
		LocalId = "321",
		TimeLength = 10,
		CaptureType = Enum.CaptureType.Video,
		CaptureTime = DateTime.fromUnixTimestampMillis(1653030000000)
	}
}

return function(p1, p2)
	-- upvalues: DashModule (copy), List1 (copy), List (copy)
	local JoinDeepResults = {}
	
	if p2 then
		for i = 1, p1 do
			table.insert(JoinDeepResults, (DashModule.joinDeep(List1[i % #List1 + 1], {})))
		end
		return JoinDeepResults
	else
		for i1 = 1, p1 do
			local JoinDeepResult = DashModule.joinDeep(List[i1 % #List + 1], {})
			JoinDeepResult.contentId = "rbxasset://textures/" .. ("/./"):rep((math.floor(i1 / #List))) .. string.sub(JoinDeepResult.contentId, 21)
			table.insert(JoinDeepResults, JoinDeepResult)
		end
		return JoinDeepResults
	end
end