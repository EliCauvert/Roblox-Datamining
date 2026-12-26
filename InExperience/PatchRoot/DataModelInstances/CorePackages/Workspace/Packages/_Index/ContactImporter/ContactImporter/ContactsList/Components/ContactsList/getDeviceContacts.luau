-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local ContactImporter = script:FindFirstAncestor("ContactImporter")
local Dash = require(ContactImporter.dependencies).Dash
local _ = require(ContactImporter.Common.LocalTypes)
local T = {}

local function v4(p1)
	-- upvalues: T (copy)
	return p1.byDeviceContactId or T
end

local function _(p1)
	-- upvalues: T (copy), Dash (copy)
	return function(p2)
		-- upvalues: p1 (copy), T (upval), Dash (upval)
		local HasSentRequest = p1.hasSentRequest or T
		
		return Dash.map(p2, function(p3)
			-- upvalues: Dash (upval), HasSentRequest (copy)
			return Dash.join(p3, { hasSentRequest = HasSentRequest[p3.id] })
		end)
	end
end

local function v6(p1)
	-- upvalues: Dash (copy)
	return Dash.map(p1, function(p2)
		-- upvalues: Dash (upval)
		return Dash.join(p2, {
			phoneNumber = tostring(p2.phoneNumbers[1]),
			phoneNumbers = Dash.None
		})
	end)
end

local _ = function(p1)
	-- upvalues: Dash (copy)
	return function(p2)
		-- upvalues: Dash (upval), p1 (copy)
		local JoinResults = {}
		Dash.forEach(p2, function(p3)
			-- upvalues: p1 (upval), JoinResults (copy), Dash (upval)
			if not p1.deviceContactToRobloxContact or not p1.deviceContactToRobloxContact[p3.id] then
				JoinResults[p3.id] = Dash.join(p3, {
					isMatchedContact = false,
					deviceContactId = p3.id,
					id = Dash.None
				})
			end
		end)
		
		return JoinResults
	end
end

local function v8(p1)
	-- upvalues: Dash (copy)
	return Dash.values(p1)
end

local function stripLeadingWhitespace(Text: string): string
	return string.gsub(Text, "^%s*(.*)$", "%1")
end

local function v10(List)
	table.sort(List, function(A, B): boolean
		if A.contactName and B.contactName then
			local Replaced = string.gsub(string.upper(A.contactName), "^%s*(.*)$", "%1")
			local Replaced1 = string.gsub(string.upper(B.contactName), "^%s*(.*)$", "%1")
			
			if Replaced and Replaced1 and Replaced ~= Replaced1 then
				return Replaced < Replaced1
			end
		end
		return A.deviceContactId < B.deviceContactId
	end)
	
	return List
end

return function(p1)
	-- upvalues: T (copy), Dash (copy), v4 (copy), v6 (copy), v8 (copy), v10 (copy)
	local p2 = p1 or T
	
	return Dash.pipe(v4, function(p3)
		-- upvalues: p2 (copy), T (upval), Dash (upval)
		local HasSentRequest = p2.hasSentRequest or T
		
		return Dash.map(p3, function(p4)
			-- upvalues: Dash (upval), HasSentRequest (copy)
			return Dash.join(p4, { hasSentRequest = HasSentRequest[p4.id] })
		end)
	end, v6, function(p3)
		-- upvalues: Dash (upval), p2 (copy)
		local JoinResults = {}
		Dash.forEach(p3, function(p4)
			-- upvalues: p2 (upval), JoinResults (copy), Dash (upval)
			if not p2.deviceContactToRobloxContact or not p2.deviceContactToRobloxContact[p4.id] then
				JoinResults[p4.id] = Dash.join(p4, {
					isMatchedContact = false,
					deviceContactId = p4.id,
					id = Dash.None
				})
			end
		end)
		
		return JoinResults
	end, v8, v10)(p2 or {})
end