local HttpService = game:GetService("HttpService")
local _ = require(script.Parent.Parent.types)
local _ = require(script.Parent.mockQueueServerTypes)

local function clone(Ops)
	-- upvalues: HttpService (copy)
	return HttpService:JSONDecode(HttpService:JSONEncode(Ops))
end

local function _(Text: string): boolean
	return typeof(Text) == "string" and (string.match(Text, "^[%w_%-]+$") ~= nil and (#Text >= 1 and #Text <= 64))
end

return function(p1)
	-- upvalues: clone (copy), HttpService (copy)
	local Total = 0
	local Now = if p1 == nil or p1.now == nil then nil else p1.now
	
	local function _()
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
	local Count = 0
	local Flag = false
	local Session = "ok"
	local config = { get = {}, apply = {} }
	local Count1 = 0
	local config1 = { get = 0, apply = 0 }
	local List = {}
	local ServerDispatch = nil
	local ClaimIds = {}
	
	local function addSent(ItemIds)
		-- upvalues: Doc (copy)
		for _, itemId in ItemIds do
			table.insert(Doc.sent, itemId)
		end
		while #Doc.sent > 100 do
			table.remove(Doc.sent, 1)
		end
	end
	
	local _ = function(Value): boolean
		-- upvalues: Doc (copy)
		return table.find(Doc.sent, Value) ~= nil
	end
	
	local _ = function(Value): boolean
		-- upvalues: Doc (copy)
		return Doc.inflight ~= nil and table.find(Doc.inflight.itemIds, Value) ~= nil
	end
	
	local _ = function(Id)
		-- upvalues: Doc (copy)
		for i, item in Doc.items do
			if item.id == Id then
				return i, item
			end
		end
		return nil, nil
	end
	
	local function expire()
		-- upvalues: Doc (copy), Now (copy), Total (ref)
		local Index = 1
		while Index <= #Doc.items do
			local Item = Doc.items[Index]
			
			if (if Now == nil then 1800000000000 else Now()) + Total - (Item.addedAt or 0) > 86400000 then
				local Id = Item.id
				
				if Doc.inflight == nil or table.find(Doc.inflight.itemIds, Id) == nil then
					table.remove(Doc.items, Index)
					continue
				end
			end
			Index += 1
		end
	end
	
	local _ = function(): boolean
		-- upvalues: Doc (copy), Now (copy), Total (ref)
		local Inflight = Doc.inflight
		
		if Inflight == nil or Inflight.state ~= "claimed" or (if Now == nil then 1800000000000 else Now()) + Total - Inflight.claimedAt <= 30000 then
			return false
		else
			Doc.inflight = nil
			
			return true
		end
	end
	
	local function accept(ClaimId)
		-- upvalues: Doc (copy), addSent (copy), Now (copy), Total (ref)
		local Inflight = Doc.inflight
		
		if Inflight == nil or Inflight.claimId ~= ClaimId then return end
		local Items = {}
		
		for _, item in Doc.items do
			if table.find(Inflight.itemIds, item.id) == nil then
				table.insert(Items, item)
			end
		end
		Doc.items = Items
		addSent(Inflight.itemIds)
		Doc.accepted = {
			claimId = ClaimId,
			at = (if Now == nil then 1800000000000 else Now()) + Total
		}
		Doc.inflight = nil
	end
	
	local function snapshot()
		-- upvalues: Doc (copy), Now (copy), Total (ref), clone (upval), Count (ref), HttpService (upval)
		local Items = {}
		
		for _, item in Doc.items do
			local Id = item.id
			
			if (Doc.inflight == nil or table.find(Doc.inflight.itemIds, Id) == nil) and (if Now == nil then 1800000000000 else Now()) + Total - (item.addedAt or 0) <= 86400000 then
				table.insert(Items, clone(item))
			end
		end
		local Inflight = Doc.inflight
		
		return {
			version = Count,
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
			serverTime = (if Now == nil then 1800000000000 else Now()) + Total
		}
	end
	
	local function dispatchNext(SessionId): boolean
		-- upvalues: ServerDispatch (ref), Session (ref), Doc (copy), Now (copy), Total (ref), expire (copy), ClaimIds (ref), accept (copy), Count (ref), Flag (ref), HttpService (upval)
		local ServerDispatch1 = ServerDispatch
		
		if ServerDispatch1 == nil or Session ~= "ok" or not ServerDispatch1.isIdle(SessionId) then
			return false
		end
		local Inflight = Doc.inflight
		
		if Inflight ~= nil and Inflight.state == "claimed" and (if Now == nil then 1800000000000 else Now()) + Total - Inflight.claimedAt > 30000 then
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
				claimedAt = (if Now == nil then 1800000000000 else Now()) + Total
			}
			accept(Text)
			Count += 1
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
	
	local _ = function(p2)
		-- upvalues: config (copy)
		local Entry = config[p2]
		local Entry1 = Entry[1]
		
		if Entry1 == nil then
			return false, nil
		end
		Entry1.times -= 1
		
		if Entry1.times <= 0 then
			table.remove(Entry, 1)
		end
		return true, Entry1.error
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
			for _, image in Images do
				if typeof(image) ~= "table" or typeof(image.uri) ~= "string" or string.match(image.uri, "^rbxassetid://%d+$") == nil then
					return "invalid_item"
				end
			end
		end
		return if #HttpService:JSONEncode(Item) > 40000 then "item_too_large" else nil
	end
	
	local function opAdd(p2)
		-- upvalues: Doc (copy), validateItem (copy), HttpService (upval), Now (copy), Total (ref)
		local Item = p2.item
		local Id = Item.id
		
		if Doc.inflight ~= nil and table.find(Doc.inflight.itemIds, Id) ~= nil or table.find(Doc.sent, Id) ~= nil then
			return "already_sent"
		end
		local v1 = nil
		
		for i, item in Doc.items do
			if item.id == Id then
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
				addedAt = (if Now == nil then 1800000000000 else Now()) + Total
			})
			
			return "ok"
		end
	end
	
	local function opRemove(p3): string
		-- upvalues: Doc (copy), addSent (copy)
		local Id = p3.id
		
		if Doc.inflight ~= nil and table.find(Doc.inflight.itemIds, Id) ~= nil then
			return "already_sent"
		end
		local Id1 = p3.id
		local Index = nil
		
		for i, item in Doc.items do
			if item.id == Id1 then
				Index = i
				break
			end
		end
		if Index == nil then
			return if table.find(Doc.sent, p3.id) ~= nil then "noop" else "not_found"
		else
			table.remove(Doc.items, Index)
			addSent({ p3.id })
			
			return "ok"
		end
	end
	
	local function opMove(p4): string
		-- upvalues: Doc (copy)
		local Id = p4.id
		
		if Doc.inflight ~= nil and table.find(Doc.inflight.itemIds, Id) ~= nil then
			return "already_sent"
		end
		local Id1 = p4.id
		local v2 = nil
		
		for i, item in Doc.items do
			if item.id == Id1 then
				v2 = i
				break
			end
		end
		if v2 == nil then
			return "not_found"
		end
		local List = {}
		local List1 = {}
		
		for i1, item1 in Doc.items do
			local Id2 = item1.id
			
			if Doc.inflight == nil or table.find(Doc.inflight.itemIds, Id2) == nil then
				table.insert(List, i1)
				table.insert(List1, item1)
			end
		end
		local Index = 0
		
		for i2, value in List1 do
			if value.id == p4.id then
				Index = i2
			end
		end
		local ClampedValue = math.clamp(p4.toIndex, 1, #List1)
		
		if Index == ClampedValue then
			return "noop"
		end
		table.insert(List1, ClampedValue, (table.remove(List1, Index)))
		
		for i3, value1 in List do
			Doc.items[value1] = List1[i3]
		end
		return "ok"
	end
	
	local function opClaim(Inflight)
		-- upvalues: Doc (copy), Now (copy), Total (ref)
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
		for _, id in Ids do
			v3 = nil
			
			for i, item in Doc.items do
				if item.id == id then
					v3 = i
					break
				end
			end
			if v3 == nil and table.find(Doc.sent, id) ~= nil then
				return "already_sent", nil
			end
		end
		local v4 = nil
		for _, id1 in Ids do
			v4 = nil
			
			for i1, item1 in Doc.items do
				if item1.id == id1 then
					v4 = i1
					break
				end
			end
			if v4 == nil then
				return "not_found", nil
			end
		end
		local ItemIds = {}
		
		for _, item2 in Doc.items do
			if table.find(Ids, item2.id) ~= nil then
				table.insert(ItemIds, item2.id)
			end
		end
		local Inflight2 = {
			state = "claimed",
			claimId = Inflight.claimId,
			itemIds = ItemIds,
			claimedAt = (if Now == nil then 1800000000000 else Now()) + Total,
			sendNow = IsSendNow
		}
		Doc.inflight = Inflight2
		
		return "ok", Inflight2
	end
	
	local _ = function(p5): string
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
		if typeof(Ops) ~= "table" or #Ops < 1 or #Ops > 20 then
			return { code = -32602, message = "ops must hold 1 to 20 ops" }
		end
		for i, op in Ops do
			local Op = if typeof(op) == "table" then op.op else nil
			
			if Op == "add" then
				if typeof(op.item) == "table" then
					local Id: string = op.item.id
					
					if typeof(Id) == "string" and (string.match(Id, "^[%w_%-]+$") ~= nil and (#Id >= 1 and #Id <= 64)) then
						continue
					end
				end
				return {
					code = -32602,
					message = `ops[{i - 1}]: add needs item.id`
				}
			elseif Op == "remove" then
				local Id: string = op.id
				
				if typeof(Id) ~= "string" or (string.match(Id, "^[%w_%-]+$") == nil or (#Id < 1 or #Id > 64)) then
					return { code = -32602, message = `ops[{i - 1}]: remove needs id` }
				end
			elseif Op == "move" then
				local Id: string = op.id
				
				if typeof(Id) ~= "string" or (string.match(Id, "^[%w_%-]+$") == nil or (#Id < 1 or #Id > 64)) or typeof(op.toIndex) ~= "number" then
					return {
						code = -32602,
						message = `ops[{i - 1}]: move needs id and toIndex`
					}
				end
			elseif Op == "pause" then
				if op.reason ~= "failed" and op.reason ~= "stopped" then
					return {
						code = -32602,
						message = `ops[{i - 1}]: pause needs a reason`
					}
				end
			elseif Op ~= "resume" then
				if Op == "claim" then
					local ClaimId: string = op.claimId
					
					if typeof(ClaimId) ~= "string" or (string.match(ClaimId, "^[%w_%-]+$") == nil or (#ClaimId < 1 or #ClaimId > 64)) or typeof(op.ids) ~= "table" or #op.ids < 1 then
						return {
							code = -32602,
							message = `ops[{i - 1}]: claim needs claimId and ids`
						}
					end
				elseif Op ~= "release" then
					return { code = -32602, message = `ops[{i - 1}]: unknown op` }
				else
					local ClaimId: string = op.claimId
					
					if typeof(ClaimId) ~= "string" or (string.match(ClaimId, "^[%w_%-]+$") == nil or (#ClaimId < 1 or #ClaimId > 64)) then
						return {
							code = -32602,
							message = `ops[{i - 1}]: release needs claimId`
						}
					end
					continue
				end
			end
		end
		return nil
	end
	
	return {
		doc = Doc,
		getVersion = function()
			-- upvalues: Count (ref)
			return Count
		end,
		get = function(p5)
			-- upvalues: config1 (copy), config (copy), sessionError (copy), Count (ref), Flag (ref), Doc (copy), Now (copy), Total (ref), dispatchNext (copy), snapshot (copy)
			config1.get += 1
			local Get = config.get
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
			local Count1: number = Count
			
			if Flag then
				local Inflight = Doc.inflight
				local Flag2 = nil
				
				if Inflight == nil or Inflight.state ~= "claimed" or (if Now == nil then 1800000000000 else Now()) + Total - Inflight.claimedAt <= 30000 then
					Flag2 = false
				else
					Doc.inflight = nil
					Flag2 = true
				end
				if Flag2 then
					Count += 1
				end
			end
			if p5.sinceVersion == nil and typeof(p5.sessionId) == "string" then
				dispatchNext(p5.sessionId)
			end
			if p5.sinceVersion == nil or p5.sinceVersion ~= Count or Count ~= Count1 then
				local SnapshotResult = snapshot()
				SnapshotResult.unchanged = false
				
				return SnapshotResult, nil
			else
				return { unchanged = true, version = Count }, nil
			end
		end,
		apply = function(p5)
			-- upvalues: config1 (copy), List (copy), clone (upval), config (copy), sessionError (copy), validateOps (copy), Count1 (ref), Count (ref), snapshot (copy), Doc (copy), Now (copy), Total (ref), expire (copy), opAdd (copy), opRemove (copy), opMove (copy), opClaim (copy), HttpService (upval), Flag (ref), dispatchNext (copy)
			config1.apply += 1
			table.insert(List, clone(p5.ops or {}))
			local Apply = config.apply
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
			if Count1 > 0 then
				Count1 -= 1
				
				return {
					status = "contended",
					version = Count,
					results = {},
					snapshot = snapshot()
				}, nil
			end
			local Inflight = Doc.inflight
			local Flag2 = nil
			
			if Inflight == nil or Inflight.state ~= "claimed" or (if Now == nil then 1800000000000 else Now()) + Total - Inflight.claimedAt <= 30000 then
				Flag2 = false
			else
				Doc.inflight = nil
				Flag2 = true
			end
			expire()
			local Results = {}
			local Inflight1 = nil
			
			for i, op1 in p5.ops do
				local Inflight11 = nil
				local OpAddResult = nil
				
				if op1.op == "add" then
					OpAddResult = opAdd(op1)
				elseif op1.op == "remove" then
					OpAddResult = opRemove(op1)
				elseif op1.op == "move" then
					OpAddResult = opMove(op1)
				elseif op1.op == "pause" then
					if Doc.paused then
						OpAddResult = "noop"
					else
						Doc.paused = true
						Doc.pauseReason = op1.reason
						OpAddResult = "ok"
					end
				elseif op1.op == "resume" then
					if Doc.paused then
						Doc.paused = false
						Doc.pauseReason = nil
						OpAddResult = "ok"
					else
						OpAddResult = "noop"
					end
				elseif op1.op == "claim" then
					local OpClaimResult2
					OpAddResult, OpClaimResult2 = opClaim(op1)
					
					if OpAddResult == "busy" then
						Inflight11 = OpClaimResult2
					elseif OpAddResult == "ok" then
						Inflight1 = OpClaimResult2
					end
				else
					local Inflight2 = Doc.inflight
					
					if Inflight2 == nil or Inflight2.claimId ~= op1.claimId then
						OpAddResult = "claim_not_found"
					elseif Inflight2.state == "submitting" then
						OpAddResult = "claim_submitting"
					else
						Doc.inflight = nil
						OpAddResult = "ok"
					end
				end
				if OpAddResult == "ok" then
					Flag2 = true
				end
				local config2 = { op = i - 1, outcome = OpAddResult }
				
				if Inflight11 ~= nil then
					config2.inflight = {
						claimId = Inflight11.claimId,
						itemIds = HttpService:JSONDecode(HttpService:JSONEncode(Inflight11.itemIds)),
						state = Inflight11.state,
						claimedAt = Inflight11.claimedAt
					}
				end
				table.insert(Results, config2)
			end
			if Flag2 then
				Count += 1
				Flag = true
			end
			local Flag3 = false
			
			for _, op in p5.ops do
				if op.op == "add" or op.op == "resume" then
					Flag3 = true
				end
			end
			if Flag3 and typeof(p5.sessionId) == "string" then
				dispatchNext(p5.sessionId)
			end
			local Claim = nil
			
			if Inflight1 ~= nil then
				local Items = {}
				
				for _, item in Doc.items do
					if table.find(Inflight1.itemIds, item.id) ~= nil then
						table.insert(Items, clone(item))
					end
				end
				Claim = {
					claimId = Inflight1.claimId,
					itemIds = HttpService:JSONDecode(HttpService:JSONEncode(Inflight1.itemIds)),
					items = Items
				}
			end
			return {
				status = "ok",
				version = Count,
				results = Results,
				claim = Claim,
				snapshot = snapshot()
			}, nil
		end,
		beginSubmitting = function(ClaimId)
			-- upvalues: Doc (copy), Now (copy), Total (ref), Count (ref)
			local Inflight = Doc.inflight
			
			if Inflight ~= nil and Inflight.claimId == ClaimId and Inflight.state == "claimed" then
				Inflight.state = "submitting"
				Inflight.submittingAt = (if Now == nil then 1800000000000 else Now()) + Total
				Count += 1
			end
		end,
		submitClaim = function(ClaimId, p6)
			-- upvalues: Doc (copy), Count (ref), accept (copy), Flag (ref)
			local Inflight = Doc.inflight
			
			if Inflight == nil then
				return if Doc.accepted == nil or Doc.accepted.claimId ~= ClaimId then "claim_not_found" else nil
			elseif Inflight.claimId ~= ClaimId then
				return "claim_not_found"
			elseif Inflight.state == "submitting" then
				return "claim_submitting"
			elseif p6 == nil or p6.idle ~= false or Inflight.sendNow then
				accept(ClaimId)
				Count += 1
				Flag = true
				
				return nil
			else
				Doc.inflight = nil
				Count += 1
				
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
			-- upvalues: Doc (copy), Count (ref), Flag (ref)
			if not Doc.paused then
				Doc.paused = true
				Doc.pauseReason = PauseReason
				Count += 1
				Flag = true
			end
		end,
		getServerClaims = function()
			-- upvalues: ClaimIds (ref)
			return ClaimIds
		end,
		mutate = function(Callback: (any) -> ())
			-- upvalues: Doc (copy), Count (ref), Flag (ref)
			Callback(Doc)
			Count += 1
			Flag = true
		end,
		failNext = function(p6, p7, p8)
			-- upvalues: config (copy)
			table.insert(config[p6], { error = p7, times = p8 or 1 })
		end,
		contendNext = function(p6)
			-- upvalues: Count1 (ref)
			Count1 += p6 or 1
		end,
		setSession = function(Value)
			-- upvalues: Session (ref)
			Session = Value
		end,
		reset = function()
			-- upvalues: Doc (copy), Count (ref), Flag (ref), ClaimIds (ref)
			Doc.items = {}
			Doc.paused = false
			Doc.pauseReason = nil
			Doc.inflight = nil
			Doc.accepted = nil
			Doc.sent = {}
			Count = 0
			Flag = false
			ClaimIds = {}
		end,
		advance = function(Amount)
			-- upvalues: Total (ref)
			Total += Amount
		end,
		requestCount = function(p6)
			-- upvalues: config1 (copy)
			return config1[p6]
		end,
		getApplied = function()
			-- upvalues: List (copy)
			return List
		end
	}
end