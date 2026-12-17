local _ = require(script:FindFirstAncestor("Markdown").Types)
local Flag = false

local function activationInfo(InputObject, p1)
	return {
		inputObject = if typeof(InputObject) == "Instance" and InputObject:IsA("InputObject") then InputObject else nil,
		clickCount = if type(p1) == "number" then p1 else nil
	}
end

local config = { Button = "LINK", a = "LINK" }

local function _(p1)
	-- upvalues: config (copy)
	return if p1.name == "TAG" then if p1.text then config[p1.text] else nil else p1.name
end

local function syncLink(Tbl)
	local Interactions = Tbl.interactions
	local LINK = if Interactions then Interactions.LINK else nil
	local OnActivated = if LINK then LINK.onActivated else nil
	
	if OnActivated ~= nil then
		local Copy = table.clone(Tbl)
		
		function Copy.linkCallback(Url)
			-- upvalues: OnActivated (copy)
			OnActivated({ url = Url }, {})
		end
		
		return Copy
	end
	local LinkCallbackFunction = Tbl.linkCallback
	
	if LinkCallbackFunction == nil then
		return Tbl
	else
		local Copy = table.clone(LINK or {})
		
		function Copy.onActivated(p1)
			-- upvalues: LinkCallbackFunction (copy)
			LinkCallbackFunction(p1.url)
		end
		
		local Copy1 = table.clone(Interactions or {})
		Copy1.LINK = Copy
		local Copy2 = table.clone(Tbl)
		Copy2.interactions = Copy1
		
		return Copy2
	end
end

return {
	handlersFor = function(p1, p2)
		-- upvalues: config (copy)
		local Interactions = p1.interactions
		local Entry = if p2.name == "TAG" then if p2.text then config[p2.text] else nil else p2.name
		
		return if Interactions and Entry then Interactions[Entry] else nil
	end,
	spanProps = function(p1, p2, p3)
		-- upvalues: config (copy), activationInfo (copy)
		local t = {}
		local Interactions = p1.interactions
		local Entry = if p2.name == "TAG" then if p2.text then config[p2.text] else nil else p2.name
		local Interaction = if Interactions and Entry then Interactions[Entry] else nil
		
		if Interaction == nil then
			return t
		end
		local Attributes = if p3 == nil then p2.attributes else p3
		local OnActivatedFunction = Interaction.onActivated
		
		if OnActivatedFunction ~= nil then
			function t:onActivated(InputObject, p4)
				-- upvalues: OnActivatedFunction (copy), Attributes (copy), activationInfo (upval)
				OnActivatedFunction(Attributes, (activationInfo(InputObject, p4)))
			end
		end
		return t
	end,
	resolve = function(Interactions, p1, p2)
		-- upvalues: Flag (ref), syncLink (copy)
		local LINK = if Interactions then Interactions.LINK else nil
		
		if LINK and LINK.onActivated and p1 ~= nil and not Flag then
			Flag = true
			warn("MarkdownViewer: Interactions.LINK.onActivated is used and LinkCallback is ignored; pass only one")
		end
		local SyncLinkResult = syncLink({ interactions = Interactions, linkCallback = p1 or p2 })
		
		return SyncLinkResult.interactions, SyncLinkResult.linkCallback
	end,
	syncLink = syncLink
}