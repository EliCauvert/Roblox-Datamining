-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local ContactImporter = script:FindFirstAncestor("ContactImporter")
local DependenciesModule = require(ContactImporter.dependencies)
local ConstantsModule = require(ContactImporter.Common.Constants)
local GetFIntContactImporterUploadContactsMaxModule = require(ContactImporter.Flags.getFIntContactImporterUploadContactsMax)
local GetFIntContactImporterUploadContactsMinModule = require(ContactImporter.Flags.getFIntContactImporterUploadContactsMin)
local DeviceContact = DependenciesModule.RoduxContacts.Models.DeviceContact

return function(p1)
	-- upvalues: GetFIntContactImporterUploadContactsMaxModule (copy), GetFIntContactImporterUploadContactsMinModule (copy), DeviceContact (copy), ConstantsModule (copy)
	local Contacts = {}
	local FIntContactImporterUploadContactsMaxModule = GetFIntContactImporterUploadContactsMaxModule()
	local FIntContactImporterUploadContactsMinModule = GetFIntContactImporterUploadContactsMinModule()
	
	for _, Contact in pairs(p1.contacts) do
		for _, Value in pairs(Contact.phonenumber) do
			if FIntContactImporterUploadContactsMaxModule <= #Contacts then break end
			table.insert(Contacts, {
				idAssignedByFE = DeviceContact.generateId(Contact),
				fields = {
					{
						name = ConstantsModule.LAST_NAME,
						value = if Contact.lastname == nil then "" else tostring(Contact.lastname)
					},
					{
						name = ConstantsModule.FIRST_NAME,
						value = if Contact.firstname == nil then "" else tostring(Contact.firstname)
					},
					{
						name = ConstantsModule.PHONE_NUMBER,
						value = tostring(Value):gsub("%s+", "")
					}
				}
			})
		end
	end
	local CountContacts = #Contacts
	
	return if FIntContactImporterUploadContactsMinModule <= CountContacts then {
		countryCode = p1.countryCode,
		contacts = Contacts,
		contactsCount = CountContacts,
		source = p1.source
	} elseif CountContacts < FIntContactImporterUploadContactsMinModule then {
		countryCode = p1.countryCode,
		contacts = {},
		contactsCount = CountContacts,
		source = p1.source
	} else {
		countryCode = p1.countryCode,
		contacts = Contacts,
		contactsCount = CountContacts,
		source = p1.source
	}
end