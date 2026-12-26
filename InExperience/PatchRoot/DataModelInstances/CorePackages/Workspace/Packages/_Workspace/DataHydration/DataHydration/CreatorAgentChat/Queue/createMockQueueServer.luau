-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 22.6ms ]]

local HttpService = game:GetService("HttpService")
local _ = require(script.Parent.Parent.types)
local _ = require(script.Parent.mockQueueServerTypes)

local function clone(Ops)
	-- upvalues: HttpService (copy)
	return HttpService:JSONDecode(HttpService:JSONEncode(Ops))
end

local function isValidId(Text: string): boolean --[[ Line: 55 | Recovered 1 call inlined by the compiler ]]
	return typeof(Text) == "string" and (string.match(Text, "^[%w_%-]+$") ~= nil and (#Text >= 1 and #Text <= 64))
end

return function(p1)
	-- upvalues: clone (copy), HttpService (copy), isValidId (copy)
	local Total = 0
	local Now = if p1 == nil or p1.now == nil then nil else p1.now
	
	local function now() --[[ Line: 62 | Recovered 12 calls inlined by the compiler ]]
		-- upvalues: Now (copy), Total (ref)
		return (if Now == nil then 1800000000000 else Now()) + Total
	end
	
	local Doc = {
		paused = false,
		pauseReason = nil,
		inflight = nil,
		accepted = nil,
		items = {},
		sent = {}
	}
	local Version = 0
	local Flag = false
	local Session = "ok"
	local Config = { get = {}, apply = {} }
	local Total1 = 0
	local Config1 = { get = 0, apply = 0 }
	local List = {}
	local ServerDispatch = nil
	local ClaimIds = {}
	
	local function addSent(ItemIds)
		-- upvalues: Doc (copy)
		for _, ItemId in ItemIds do
			table.insert(Doc.sent, ItemId)
		end
		while #Doc.sent > 100 do
			table.remove(Doc.sent, 1)
		end
	end
	
	local function isSent(Value): boolean --[[ Line: 90 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: Doc (copy)
		return table.find(Doc.sent, Value) ~= nil
	end
	
	local function isClaimed(Value): boolean --[[ Line: 94 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: Doc (copy)
		return Doc.inflight ~= nil and table.find(Doc.inflight.itemIds, Value) ~= nil
	end
	
	local function findItem(Id)
		-- upvalues: Doc (copy)
		for i, Item in Doc.items do
			if Item.id == Id then
				return i, Item
			end
		end
		return nil, nil
	end
	
	local function expire()
		-- upvalues: Doc (copy), Now (copy), Total (ref), now (copy)
		local Index = 1
		while Index <= #Doc.items do
			local Item = Doc.items[Index]
			
			if now() - (Item.addedAt or 0) > 86400000 then
				local Id = Item.id
				
				if Doc.inflight == nil or table.find(Doc.inflight.itemIds, Id) == nil then
					table.remove(Doc.items, Index)
					continue
				end
			end
			Index += 1
		end
	end
	
	local function resolve(): boolean --[[ Line: 120 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Doc (copy), Now (copy), Total (ref), now (copy)
		local Inflight = Doc.inflight
		
		if Inflight ~= nil and Inflight.state == "claimed" and now() - Inflight.claimedAt > 30000 then
			Doc.inflight = nil
			
			return true
		else
			return false
		end
	end
	
	local function accept(ClaimId)
		-- upvalues: Doc (copy), addSent (copy), Now (copy), Total (ref), now (copy)
		local Inflight = Doc.inflight
		
		if Inflight == nil or Inflight.claimId ~= ClaimId then return end
		local Items = {}
		
		for _, Item in Doc.items do
			if table.find(Inflight.itemIds, Item.id) == nil then
				table.insert(Items, Item)
			end
		end
		Doc.items = Items
		addSent(Inflight.itemIds)
		Doc.accepted = { claimId = ClaimId, at = now() }
		Doc.inflight = nil
	end
	
	local function snapshot()
		-- upvalues: Doc (copy), Now (copy), Total (ref), clone (upval), Version (ref), HttpService (upval), now (copy)
		local Items = {}
		
		for _, Item in Doc.items do
			local Id = Item.id
			
			if (Doc.inflight == nil or table.find(Doc.inflight.itemIds, Id) == nil) and now() - (Item.addedAt or 0) <= 86400000 then
				table.insert(Items, clone(Item))
			end
		end
		local Inflight = Doc.inflight
		
		return {
			version = Version,
			items = Items,
			inflight = if Inflight == nil then nil else {
				claimId = Inflight.claimId,
				itemIds = HttpService:JSONDecode(HttpService:JSONEncode(Inflight.itemIds)),
				state = Inflight.state,
				claimedAt = Inflight.claimedAt
			},
			paused = Doc.paused,
			pauseReason = if Doc.paused then Doc.pauseReason else nil,
			limits = {
				maxItems = 20,
				maxItemBytes = 40000,
				maxBatch = 1,
				itemTtlSeconds = 86400
			},
			serverTime = now()
		}
	end
	
	local function dispatchNext(SessionId): boolean
		-- upvalues: ServerDispatch (ref), Session (ref), Doc (copy), Now (copy), Total (ref), expire (copy), ClaimIds (ref), accept (copy), Version (ref), Flag (ref), HttpService (upval), now (copy)
		local ServerDispatch1 = ServerDispatch
		
		if ServerDispatch1 == nil or Session ~= "ok" or not ServerDispatch1.isIdle(SessionId) then
			return false
		end
		local Inflight = Doc.inflight
		
		if Inflight ~= nil and Inflight.state == "claimed" and now() - Inflight.claimedAt > 30000 then
			Doc.inflight = nil
		end
		expire()
		
		if Doc.paused or Doc.inflight ~= nil then
			return false
		end
		local Item = Doc.items[1]
		
		if Item == nil then
			return false
		else
			local Text: string = `srv-{#ClaimIds + 1}`
			table.insert(ClaimIds, Text)
			Doc.inflight = {
				state = "claimed",
				sendNow = false,
				claimId = Text,
				itemIds = { Item.id },
				claimedAt = now()
			}
			accept(Text)
			Version += 1
			Flag = true
			ServerDispatch1.start(SessionId, HttpService:JSONDecode(HttpService:JSONEncode(Item)), Text)
			
			return true
		end
	end
	
	local function sessionError()
		-- upvalues: Session (ref)
		return if Session == "notfound" then { code = -32002, message = "session not found" } elseif Session == "gone" then { code = -32005, message = "session is closed" } elseif Session == "disabled" then {
			code = -32001,
			message = "server prompt queue is not available: disabled",
			data = { reason = "disabled" }
		} elseif Session == "cohort_unavailable" then {
			code = -32001,
			message = "server prompt queue is not available: cohort_unavailable",
			data = { reason = "cohort_unavailable" }
		} elseif Session == "product" then {
			code = -32001,
			message = "server prompt queue is not available: product",
			data = { reason = "product" }
		} elseif Session == "unrouted" then { code = -32601, message = "Method not found" } else nil
	end
	
	local function takeFailure(p2)
		-- upvalues: Config (copy)
		local Setting = Config[p2]
		local SettingEntry = Setting[1]
		
		if SettingEntry == nil then
			return false, nil
		end
		SettingEntry.times -= 1
		
		if SettingEntry.times <= 0 then
			table.remove(Setting, 1)
		end
		return true, SettingEntry.error
	end
	
	local function validateItem(Item)
		-- upvalues: HttpService (upval)
		local Text = Item.text
		local Resources = Item.resources
		local Images = Item.images
		
		if Text ~= nil and typeof(Text) ~= "string" then
			return "invalid_item"
		end
		local CountResources: number = if typeof(Resources) == "table" then #Resources else 0
		local CountImages: number = if typeof(Images) == "table" then #Images else 0
		
		if (Text == nil or Text == "") and (CountResources == 0 and CountImages == 0) then
			return "invalid_item"
		end
		if Text ~= nil and #Text > 65536 then
			return "item_too_large"
		end
		if CountResources > 8 or CountImages > 2 then
			return "invalid_item"
		end
		if CountImages > 0 then
			for _, Image in Images do
				if typeof(Image) ~= "table" or typeof(Image.uri) ~= "string" or string.match(Image.uri, "^rbxassetid://%d+$") == nil then
					return "invalid_item"
				end
			end
		end
		return if #HttpService:JSONEncode(Item) > 40000 then "item_too_large" else nil
	end
	
	local function opAdd(p2)
		-- upvalues: Doc (copy), validateItem (copy), HttpService (upval), Now (copy), Total (ref), isClaimed (copy), isSent (copy), now (copy)
		local Item = p2.item
		local Id = Item.id
		
		if isClaimed(Id) or isSent(Id) then
			return "already_sent"
		end
		local v1 = nil
		
		for i, Item1 in Doc.items do
			if Item1.id == Id then
				v1 = i
				break
			end
		end
		if v1 ~= nil then
			return "noop"
		end
		local ValidateItemResult = validateItem(Item)
		
		if ValidateItemResult ~= nil then
			return ValidateItemResult
		elseif #Doc.items >= 20 then
			return "queue_full"
		else
			table.insert(Doc.items, {
				id = Id,
				text = if Item.text == nil or Item.text == "" then nil else Item.text,
				resources = if typeof(Item.resources) == "table" and #Item.resources > 0 then HttpService:JSONDecode(HttpService:JSONEncode(Item.resources)) else nil,
				images = if typeof(Item.images) == "table" and #Item.images > 0 then HttpService:JSONDecode(HttpService:JSONEncode(Item.images)) else nil,
				addedAt = now()
			})
			
			return "ok"
		end
	end
	
	local function opRemove(p3): string
		-- upvalues: Doc (copy), addSent (copy), isClaimed (copy), isSent (copy)
		local Id = p3.id
		
		if isClaimed(Id) then
			return "already_sent"
		end
		local Id1 = p3.id
		local Index = nil
		
		for i, Item in Doc.items do
			if Item.id == Id1 then
				Index = i
				break
			end
		end
		if Index == nil then
			return if isSent(p3.id) then "noop" else "not_found"
		else
			table.remove(Doc.items, Index)
			addSent({ p3.id })
			
			return "ok"
		end
	end
	
	local function opMove(p4): string
		-- upvalues: Doc (copy), isClaimed (copy)
		local Id = p4.id
		
		if isClaimed(Id) then
			return "already_sent"
		end
		local Id1 = p4.id
		local v2 = nil
		
		for i, Item in Doc.items do
			if Item.id == Id1 then
				v2 = i
				break
			end
		end
		if v2 == nil then
			return "not_found"
		end
		local List = {}
		local List1 = {}
		
		for i, Item1 in Doc.items do
			local Id2 = Item1.id
			
			if Doc.inflight == nil or table.find(Doc.inflight.itemIds, Id2) == nil then
				table.insert(List, i)
				table.insert(List1, Item1)
			end
		end
		local Index = 0
		
		for i, Value in List1 do
			if Value.id == p4.id then
				Index = i
			end
		end
		local ClampedToIndex = math.clamp(p4.toIndex, 1, #List1)
		
		if Index == ClampedToIndex then
			return "noop"
		end
		table.insert(List1, ClampedToIndex, (table.remove(List1, Index)))
		
		for i, Value1 in List do
			Doc.items[Value1] = List1[i]
		end
		return "ok"
	end
	
	local function opClaim(Inflight)
		-- upvalues: Doc (copy), Now (copy), Total (ref), isSent (copy), now (copy)
		local Inflight1 = Doc.inflight
		
		if Inflight1 ~= nil and Inflight1.claimId == Inflight.claimId then
			return "ok", Inflight1
		end
		if Inflight1 ~= nil then
			return "busy", Inflight1
		end
		if Doc.accepted ~= nil and Doc.accepted.claimId == Inflight.claimId then
			return "already_sent", nil
		end
		local Ids = Inflight.ids
		
		if #Ids > 1 then
			return "batch_too_large", nil
		end
		local IsSendNow = Inflight.sendNow == true
		
		if Doc.paused and not IsSendNow then
			return "paused", nil
		end
		local v3 = nil
		for _, Id in Ids do
			v3 = nil
			
			for i, Item in Doc.items do
				if Item.id == Id then
					v3 = i
					break
				end
			end
			if v3 == nil and isSent(Id) then
				return "already_sent", nil
			end
		end
		local v4 = nil
		for _, Id in Ids do
			v4 = nil
			
			for i, Item1 in Doc.items do
				if Item1.id == Id then
					v4 = i
					break
				end
			end
			if v4 == nil then
				return "not_found", nil
			end
		end
		local ItemIds = {}
		
		for _, Item2 in Doc.items do
			if table.find(Ids, Item2.id) ~= nil then
				table.insert(ItemIds, Item2.id)
			end
		end
		local Inflight2 = {
			state = "claimed",
			claimId = Inflight.claimId,
			itemIds = ItemIds,
			claimedAt = now(),
			sendNow = IsSendNow
		}
		Doc.inflight = Inflight2
		
		return "ok", Inflight2
	end
	
	local function opRelease(p5): string --[[ Line: 405 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Doc (copy)
		local Inflight = Doc.inflight
		
		if Inflight == nil or Inflight.claimId ~= p5.claimId then
			return "claim_not_found"
		elseif Inflight.state == "submitting" then
			return "claim_submitting"
		else
			Doc.inflight = nil
			
			return "ok"
		end
	end
	
	local function validateOps(Ops)
		-- upvalues: isValidId (upval)
		if typeof(Ops) ~= "table" or #Ops < 1 or #Ops > 20 then
			return { code = -32602, message = "ops must hold 1 to 20 ops" }
		end
		for i, Op1 in Ops do
			local Op = if typeof(Op1) == "table" then Op1.op else nil
			
			if Op ~= "add" then
				if Op == "remove" then
					local Id: string = Op1.id
					
					if typeof(Id) ~= "string" or (string.match(Id, "^[%w_%-]+$") == nil or (#Id < 1 or #Id > 64)) then
						return { code = -32602, message = `ops[{i - 1}]: remove needs id` }
					end
				elseif Op == "move" then
					local Id: string = Op1.id
					
					if typeof(Id) ~= "string" or (string.match(Id, "^[%w_%-]+$") == nil or (#Id < 1 or #Id > 64)) or typeof(Op1.toIndex) ~= "number" then
						return {
							code = -32602,
							message = `ops[{i - 1}]: move needs id and toIndex`
						}
					end
				elseif Op == "pause" then
					if Op1.reason ~= "failed" and Op1.reason ~= "stopped" then
						return {
							code = -32602,
							message = `ops[{i - 1}]: pause needs a reason`
						}
					end
				elseif Op ~= "resume" then
					if Op == "claim" then
						local ClaimId: string = Op1.claimId
						
						if typeof(ClaimId) ~= "string" or (string.match(ClaimId, "^[%w_%-]+$") == nil or (#ClaimId < 1 or #ClaimId > 64)) or typeof(Op1.ids) ~= "table" or #Op1.ids < 1 then
							return {
								code = -32602,
								message = `ops[{i - 1}]: claim needs claimId and ids`
							}
						end
					elseif Op ~= "release" then
						return { code = -32602, message = `ops[{i - 1}]: unknown op` }
					else
						local ClaimId: string = Op1.claimId
						
						if typeof(ClaimId) ~= "string" or (string.match(ClaimId, "^[%w_%-]+$") == nil or (#ClaimId < 1 or #ClaimId > 64)) then
							return {
								code = -32602,
								message = `ops[{i - 1}]: release needs claimId`
							}
						end
						continue
					end
				end
			elseif typeof(Op1.item) == "table" then
				local Id: string = Op1.item.id
				
				if isValidId(Id) then
					continue
				end
				return {
					code = -32602,
					message = `ops[{i - 1}]: add needs item.id`
				}
			end
		end
		return nil
	end
	
	return {
		doc = Doc,
		getVersion = function()
			-- upvalues: Version (ref)
			return Version
		end,
		get = function(p5)
			-- upvalues: Config1 (copy), Config (copy), sessionError (copy), Version (ref), Flag (ref), Doc (copy), Now (copy), Total (ref), dispatchNext (copy), snapshot (copy), now (copy), resolve (copy)
			Config1.get += 1
			local Get = Config.get
			local GetEntry = Get[1]
			local Error = nil
			local Flag1 = nil
			
			if GetEntry == nil then
				Flag1 = false
				Error = nil
			else
				GetEntry.times -= 1
				
				if GetEntry.times <= 0 then
					table.remove(Get, 1)
				end
				Flag1 = true
				Error = GetEntry.error
			end
			if Flag1 then
				return nil, Error or { code = -32603, message = "internal error" }
			end
			local SessionErrorResult = sessionError()
			
			if SessionErrorResult ~= nil then
				return nil, SessionErrorResult
			end
			local Version1: number = Version
			
			if Flag then
				local ResolveResult: boolean = resolve()
				if ResolveResult then
					Version += 1
				end
			end
			if p5.sinceVersion == nil and typeof(p5.sessionId) == "string" then
				dispatchNext(p5.sessionId)
			end
			if p5.sinceVersion == nil or p5.sinceVersion ~= Version or Version ~= Version1 then
				local SnapshotResult = snapshot()
				SnapshotResult.unchanged = false
				
				return SnapshotResult, nil
			else
				return { unchanged = true, version = Version }, nil
			end
		end,
		apply = function(p5)
			-- upvalues: Config1 (copy), List (copy), clone (upval), Config (copy), sessionError (copy), validateOps (copy), Total1 (ref), Version (ref), snapshot (copy), Doc (copy), Now (copy), Total (ref), expire (copy), opAdd (copy), opRemove (copy), opMove (copy), opClaim (copy), HttpService (upval), Flag (ref), dispatchNext (copy), opRelease (copy), now (copy), resolve (copy)
			Config1.apply += 1
			table.insert(List, clone(p5.ops or {}))
			local Apply = Config.apply
			local ApplyEntry = Apply[1]
			local Error = nil
			local Flag1 = nil
			
			if ApplyEntry == nil then
				Flag1 = false
				Error = nil
			else
				ApplyEntry.times -= 1
				
				if ApplyEntry.times <= 0 then
					table.remove(Apply, 1)
				end
				Flag1 = true
				Error = ApplyEntry.error
			end
			if Flag1 then
				return nil, Error or { code = -32603, message = "internal error" }
			end
			local SessionErrorResult = sessionError()
			
			if SessionErrorResult ~= nil then
				return nil, SessionErrorResult
			end
			local ValidateOpsResult = validateOps(p5.ops)
			
			if ValidateOpsResult ~= nil then
				return nil, ValidateOpsResult
			end
			if Total1 > 0 then
				Total1 -= 1
				
				return {
					status = "contended",
					version = Version,
					results = {},
					snapshot = snapshot()
				}, nil
			end
			local ResolveResult: boolean = resolve()
			expire()
			local Results = {}
			local Inflight = nil
			
			for i, Op1 in p5.ops do
				local Inflight1 = nil
				local OpAddResult = nil
				
				if Op1.op == "add" then
					OpAddResult = opAdd(Op1)
				elseif Op1.op == "remove" then
					OpAddResult = opRemove(Op1)
				elseif Op1.op == "move" then
					OpAddResult = opMove(Op1)
				elseif Op1.op == "pause" then
					if Doc.paused then
						OpAddResult = "noop"
					else
						Doc.paused = true
						Doc.pauseReason = Op1.reason
						OpAddResult = "ok"
					end
				elseif Op1.op == "resume" then
					if Doc.paused then
						Doc.paused = false
						Doc.pauseReason = nil
						OpAddResult = "ok"
					else
						OpAddResult = "noop"
					end
				elseif Op1.op == "claim" then
					local OpClaimResult2
					OpAddResult, OpClaimResult2 = opClaim(Op1)
					
					if OpAddResult == "busy" then
						Inflight1 = OpClaimResult2
					elseif OpAddResult == "ok" then
						Inflight = OpClaimResult2
					end
				else
					OpAddResult = opRelease(Op1)
				end
				if OpAddResult == "ok" then
					ResolveResult = true
				end
				local Data = { op = i - 1, outcome = OpAddResult }
				
				if Inflight1 ~= nil then
					Data.inflight = {
						claimId = Inflight1.claimId,
						itemIds = HttpService:JSONDecode(HttpService:JSONEncode(Inflight1.itemIds)),
						state = Inflight1.state,
						claimedAt = Inflight1.claimedAt
					}
				end
				table.insert(Results, Data)
			end
			if ResolveResult then
				Version += 1
				Flag = true
			end
			local Flag2 = false
			
			for _, Op in p5.ops do
				if Op.op == "add" or Op.op == "resume" then
					Flag2 = true
				end
			end
			if Flag2 and typeof(p5.sessionId) == "string" then
				dispatchNext(p5.sessionId)
			end
			local Claim = nil
			
			if Inflight ~= nil then
				local Items = {}
				
				for _, Item in Doc.items do
					if table.find(Inflight.itemIds, Item.id) ~= nil then
						table.insert(Items, clone(Item))
					end
				end
				Claim = {
					claimId = Inflight.claimId,
					itemIds = HttpService:JSONDecode(HttpService:JSONEncode(Inflight.itemIds)),
					items = Items
				}
			end
			return {
				status = "ok",
				version = Version,
				results = Results,
				claim = Claim,
				snapshot = snapshot()
			}, nil
		end,
		beginSubmitting = function(ClaimId)
			-- upvalues: Doc (copy), Now (copy), Total (ref), Version (ref), now (copy)
			local Inflight = Doc.inflight
			
			if Inflight ~= nil and Inflight.claimId == ClaimId and Inflight.state == "claimed" then
				Inflight.state = "submitting"
				Inflight.submittingAt = now()
				Version += 1
			end
		end,
		submitClaim = function(ClaimId, p6)
			-- upvalues: Doc (copy), Version (ref), accept (copy), Flag (ref)
			local Inflight = Doc.inflight
			
			if Inflight == nil then
				return if Doc.accepted == nil or Doc.accepted.claimId ~= ClaimId then "claim_not_found" else nil
			elseif Inflight.claimId ~= ClaimId then
				return "claim_not_found"
			elseif Inflight.state == "submitting" then
				return "claim_submitting"
			elseif p6 == nil or p6.idle ~= false or Inflight.sendNow then
				accept(ClaimId)
				Version += 1
				Flag = true
				
				return nil
			else
				Doc.inflight = nil
				Version += 1
				
				return "not_idle"
			end
		end,
		hasPending = function(): boolean
			-- upvalues: Doc (copy)
			return #Doc.items > 0 or Doc.inflight ~= nil
		end,
		setServerDispatch = function(Value)
			-- upvalues: ServerDispatch (ref)
			ServerDispatch = Value
		end,
		dispatchNext = dispatchNext,
		serverPause = function(PauseReason)
			-- upvalues: Doc (copy), Version (ref), Flag (ref)
			if not Doc.paused then
				Doc.paused = true
				Doc.pauseReason = PauseReason
				Version += 1
				Flag = true
			end
		end,
		getServerClaims = function()
			-- upvalues: ClaimIds (ref)
			return ClaimIds
		end,
		mutate = function(Callback: (any) -> ())
			-- upvalues: Doc (copy), Version (ref), Flag (ref)
			Callback(Doc)
			Version += 1
			Flag = true
		end,
		failNext = function(p6, p7, p8)
			-- upvalues: Config (copy)
			table.insert(Config[p6], { error = p7, times = p8 or 1 })
		end,
		contendNext = function(p6)
			-- upvalues: Total1 (ref)
			Total1 += p6 or 1
		end,
		setSession = function(Value)
			-- upvalues: Session (ref)
			Session = Value
		end,
		reset = function()
			-- upvalues: Doc (copy), Version (ref), Flag (ref), ClaimIds (ref)
			Doc.items = {}
			Doc.paused = false
			Doc.pauseReason = nil
			Doc.inflight = nil
			Doc.accepted = nil
			Doc.sent = {}
			Version = 0
			Flag = false
			ClaimIds = {}
		end,
		advance = function(p6)
			-- upvalues: Total (ref)
			Total += p6
		end,
		requestCount = function(p6)
			-- upvalues: Config1 (copy)
			return Config1[p6]
		end,
		getApplied = function()
			-- upvalues: List (copy)
			return List
		end
	}
end