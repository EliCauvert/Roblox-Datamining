local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local CryoModule = require(Parent.Cryo)
local Text = require(Parent.AppCommonLib).Text
local EnumMessageTypesModule = require(AppChat.Components.ChatConversation.EnumMessageTypes)
local GetRobloxUrlMatchesModule = require(script.Parent.RobloxUrlUtils.getRobloxUrlMatches)

return function(List, Text1: string)
	-- upvalues: EnumMessageTypesModule (copy), GetRobloxUrlMatchesModule (copy), Text (copy), CryoModule (copy)
	local v1 = nil
	local Count = 0
	
	for _, value in List do
		if value.messageType == EnumMessageTypesModule.Link then
			v1 = v1 or value
			Count += 1
		end
	end
	if v1 == nil then
		return List
	end
	local RobloxUrlMatchesModule = GetRobloxUrlMatchesModule(Text1)
	
	if #RobloxUrlMatchesModule ~= Count then
		return List
	end
	local Cards = {}
	local List1 = {}
	local HasTextBesideLinks = false
	
	local function _(Text1)
		-- upvalues: List1 (copy), HasTextBesideLinks (ref), Text (upval)
		if Text1 ~= "" then
			table.insert(List1, { text = Text1 })
			HasTextBesideLinks = HasTextBesideLinks or Text.Trim(Text1) ~= ""
		end
	end
	
	local NewEndIndex = 1
	
	for CardIndex, value1 in RobloxUrlMatchesModule do
		Cards[CardIndex] = value1.result
		local Segment = Text1:sub(NewEndIndex, value1.startIndex - 1)
		
		if Segment ~= "" then
			table.insert(List1, { text = Segment })
			HasTextBesideLinks = HasTextBesideLinks or Text.Trim(Segment) ~= ""
		end
		table.insert(List1, {
			text = Text1:sub(value1.startIndex, value1.endIndex),
			cardIndex = CardIndex
		})
		NewEndIndex = value1.endIndex + 1
	end
	local Segment: string = Text1:sub(NewEndIndex)
	
	if Segment ~= "" then
		table.insert(List1, { text = Segment })
		HasTextBesideLinks = HasTextBesideLinks or Text.Trim(Segment) ~= ""
	end
	return {
		CryoModule.Dictionary.join(v1, {
			attachedLinkCards = {
				cards = Cards,
				text = List1,
				hasTextBesideLinks = HasTextBesideLinks
			}
		})
	}
end