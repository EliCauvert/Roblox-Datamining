-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local _ = require(script.Parent.Parent.BugReporterTypes)
local FFlagBugReportOmitMetadataFieldsModule = require(script.Parent.Parent.Flags.FFlagBugReportOmitMetadataFields)
local FFlagBugReportOmitUserIdModule = require(script.Parent.Parent.Flags.FFlagBugReportOmitUserId)
local FFlagBugReportOmitUserNameModule = require(script.Parent.Parent.Flags.FFlagBugReportOmitUserName)
local FFlagBugReportOmitLocaleModule = require(script.Parent.Parent.Flags.FFlagBugReportOmitLocale)

return function(p1, EndIndex: number)
	-- upvalues: FFlagBugReportOmitMetadataFieldsModule (copy), FFlagBugReportOmitUserIdModule (copy), FFlagBugReportOmitUserNameModule (copy), FFlagBugReportOmitLocaleModule (copy)
	local Description = p1.description or ""
	local Text = string.sub(Description, 1, EndIndex) .. (if EndIndex < #Description then "..." else "")
	
	if not FFlagBugReportOmitMetadataFieldsModule then
		return {
			title = Text,
			description = table.concat({
				Description, "\n", "*Metadata:*", `- User ID: {p1.userId}`,
				`- User Name: {p1.userDisplayName}`, `- Screen: {p1.additionalInfo.screen}`,
				`- Locale: {p1.additionalInfo.locale}`,
				`- Client Channel: {p1.additionalInfo.clientChannel}`,
				`- CoreScript Version: {p1.additionalInfo.coreScriptVersion}`,
				`- Manufacturer: {p1.systemInfo.manufacturer}`,
				`- Device Name: {p1.systemInfo.deviceName}`, `- OS: {p1.systemInfo.baseOs}`,
				`- System Version: {p1.systemInfo.systemVersion}`,
				`- App Version: {p1.systemInfo.appVersion}`,
				`- Network Type: {p1.systemInfo.networkType}`, "\n\n",
				p1.logUrl and `[Backtrace Device Log|{p1.logUrl}]` or ""
			}, "\n")
		}
	end
	local List = { Description, "\n", "*Metadata:*" }
	
	if not FFlagBugReportOmitUserIdModule then
		table.insert(List, `- User ID: {p1.userId}`)
	end
	if not FFlagBugReportOmitUserNameModule then
		table.insert(List, `- User Name: {p1.userDisplayName}`)
	end
	table.insert(List, `- Screen: {p1.additionalInfo.screen}`)
	
	if not FFlagBugReportOmitLocaleModule then
		table.insert(List, `- Locale: {p1.additionalInfo.locale}`)
	end
	for _, Value in {
		`- Client Channel: {p1.additionalInfo.clientChannel}`,
		`- CoreScript Version: {p1.additionalInfo.coreScriptVersion}`,
		`- Manufacturer: {p1.systemInfo.manufacturer}`,
		`- Device Name: {p1.systemInfo.deviceName}`, `- OS: {p1.systemInfo.baseOs}`,
		`- System Version: {p1.systemInfo.systemVersion}`,
		`- App Version: {p1.systemInfo.appVersion}`,
		`- Network Type: {p1.systemInfo.networkType}`, "\n\n",
		p1.logUrl and `[Backtrace Device Log|{p1.logUrl}]` or ""
	} do
		table.insert(List, Value)
	end
	return { title = Text, description = table.concat(List, "\n") }
end