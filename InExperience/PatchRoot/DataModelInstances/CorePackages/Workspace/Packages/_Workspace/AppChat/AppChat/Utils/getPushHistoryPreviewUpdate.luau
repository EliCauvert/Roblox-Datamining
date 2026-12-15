local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local _ = require(Parent.AppChatNetworking)
local _DateTime = require(Parent.Time).DateTime
local MessageModelModule = require(AppChat.Models.MessageModel)
local GetUnixTimestampMillisModule = require(script.Parent.getUnixTimestampMillis)

return function(List, p1, p2)
	-- upvalues: GetUnixTimestampMillisModule (copy), MessageModelModule (copy), _DateTime (copy)
	local UnixTimestampMillisModule = GetUnixTimestampMillisModule(p2)
	local UnixTimestampMillisModule1 = GetUnixTimestampMillisModule(p1) or UnixTimestampMillisModule
	local Id = nil
	
	for _, value in List do
		if value.is_previewable and MessageModelModule.DoRequiredFieldsPresentFromChannelsApi(value) then
			local UnixTimestampMillisModule2 = GetUnixTimestampMillisModule(value.created_at)
			
			if UnixTimestampMillisModule2 and (not UnixTimestampMillisModule1 or UnixTimestampMillisModule1 < UnixTimestampMillisModule2) then
				Id = value.id
				UnixTimestampMillisModule1 = UnixTimestampMillisModule2
			end
		end
	end
	return if Id and UnixTimestampMillisModule1 then {
		previewMessageId = Id,
		lastUpdated = if UnixTimestampMillisModule and UnixTimestampMillisModule >= UnixTimestampMillisModule1 then nil else _DateTime.fromUnixTimestampMillis(UnixTimestampMillisModule1)
	} else nil
end