local BuildUI = script:FindFirstAncestor("BuildUI")
local ReactModule = require(BuildUI.Parent.React)
local _ = require(BuildUI.ChatHost)
local ChatTypesModule = require(script.Parent.chatTypes)
local LimitComposerTextModule = require(script.Parent.limitComposerText)

local function _(p1, p2)
	local v1 = 8
	
	local function tryFocus()
		-- upvalues: p2 (copy), p1 (copy), v1 (ref), tryFocus (copy)
		if p2() then return end
		local Current = p1.current
		
		if Current ~= nil then
			Current.focus()
			
			return
		end
		v1 -= 1
		
		if v1 > 0 then
			task.delay(0, tryFocus)
		end
	end
	
	task.defer(tryFocus)
end

return function(p1)
	-- upvalues: ReactModule (copy), LimitComposerTextModule (copy), ChatTypesModule (copy)
	local DraftStorage = p1.draftStorage
	local DraftKey = p1.draftKey
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding("")
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseRefResult = ReactModule.useRef("")
	local UseRefResult1 = ReactModule.useRef("")
	local UseRefResult2 = ReactModule.useRef(nil)
	local UseRefResult3 = ReactModule.useRef(nil)
	local UseRefResult4 = ReactModule.useRef(nil)
	local UseRefResult5 = ReactModule.useRef(DraftStorage)
	UseRefResult5.current = DraftStorage
	local UseRefResult6 = ReactModule.useRef(DraftKey)
	local UseRefResult7 = ReactModule.useRef(nil)
	UseRefResult6.current = DraftKey
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState({})
	local UseRefResult8 = ReactModule.useRef({})
	local UseRefResult9 = ReactModule.useRef(p1.projectKey)
	local UseRefResult10 = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: UseStateResult2 (copy), UseStateResult2_1 (copy)
		UseStateResult2(p2)
		UseStateResult2_1(false)
	end, {})
	local UseResult1 = ReactModule.useCallback(function(p2)
		-- upvalues: UseStateResult2 (copy), UseStateResult2_1 (copy)
		UseStateResult2(p2)
		UseStateResult2_1(true)
	end, {})
	local UseResult2 = ReactModule.useCallback(function(p2)
		-- upvalues: LimitComposerTextModule (upval), UseRefResult (copy), UseBindingResult2 (copy), UseResult (copy)
		local LimitComposerTextModuleResult = LimitComposerTextModule(p2)
		UseRefResult.current = LimitComposerTextModuleResult
		UseBindingResult2(LimitComposerTextModuleResult)
		UseResult(nil)
	end, { UseBindingResult2, UseResult })
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult3 (copy), UseRefResult4 (copy)
		if UseRefResult3.current ~= nil then
			task.cancel(UseRefResult3.current)
			UseRefResult3.current = nil
		end
		UseRefResult4.current = nil
	end, {})
	local UseResult4 = ReactModule.useCallback(function(Current)
		-- upvalues: DraftStorage (copy), UseRefResult1 (copy), UseResult3 (copy), UseRefResult6 (copy), UseRefResult4 (copy), UseRefResult3 (copy)
		if DraftStorage == nil then return end
		UseRefResult1.current = Current
		UseResult3()
		local Current1 = UseRefResult6.current
		
		if Current1 ~= nil and Current1 ~= "" then
			UseRefResult4.current = { key = Current1, text = Current }
			UseRefResult3.current = task.delay(0.5, function()
				-- upvalues: UseRefResult3 (upval), UseRefResult4 (upval), DraftStorage (upval), Current1 (copy), Current (copy)
				UseRefResult3.current = nil
				UseRefResult4.current = nil
				DraftStorage.set(Current1, Current)
			end)
			
			return
		end
	end, { DraftStorage, UseResult3 })
	local UseResult5 = ReactModule.useCallback(function(Current)
		-- upvalues: DraftStorage (copy), UseRefResult6 (copy), UseRefResult1 (copy), UseResult3 (copy)
		if DraftStorage == nil then return end
		local Current1 = UseRefResult6.current
		
		if Current1 ~= nil and Current1 ~= "" then
			UseRefResult1.current = Current
			UseResult3()
			DraftStorage.set(Current1, Current)
			
			return
		end
	end, { DraftStorage, UseResult3 })
	local UseResult6 = ReactModule.useCallback(function(Current, p2)
		-- upvalues: DraftStorage (copy), UseRefResult1 (copy), UseResult3 (copy)
		if DraftStorage == nil then return end
		if p2 ~= nil and p2 ~= "" and UseRefResult1.current == Current then
			UseRefResult1.current = ""
			UseResult3()
			DraftStorage.set(p2, "")
			
			return
		end
	end, { DraftStorage, UseResult3 })
	local UseResult7 = ReactModule.useCallback(function(p2)
		-- upvalues: LimitComposerTextModule (upval), UseResult2 (copy), UseRefResult2 (copy), UseResult4 (copy)
		local LimitComposerTextModuleResult = LimitComposerTextModule(p2)
		UseResult2(LimitComposerTextModuleResult)
		local Current = UseRefResult2.current
		
		if Current == nil or LimitComposerTextModuleResult ~= Current then
			UseRefResult2.current = nil
			UseResult4(LimitComposerTextModuleResult)
			
			return
		end
	end, { UseResult2, UseResult4 })
	local UseResult8 = ReactModule.useCallback(function(p2)
		-- upvalues: LimitComposerTextModule (upval), UseRefResult2 (copy), UseResult2 (copy)
		local LimitComposerTextModuleResult = LimitComposerTextModule(p2)
		UseRefResult2.current = LimitComposerTextModuleResult
		UseResult2(LimitComposerTextModuleResult)
	end, { UseResult2 })
	ReactModule.useEffect(function()
		-- upvalues: DraftStorage (copy), DraftKey (copy), UseRefResult7 (copy), UseResult3 (copy), UseRefResult (copy), UseRefResult2 (copy), UseRefResult1 (copy), LimitComposerTextModule (upval), UseResult2 (copy), UseRefResult3 (copy)
		if DraftStorage == nil or DraftKey == nil or DraftKey == "" then return end
		local Current = UseRefResult7.current
		UseRefResult7.current = DraftKey
		UseResult3()
		
		if Current == nil and UseRefResult.current ~= "" and UseRefResult.current == UseRefResult2.current then
			UseRefResult1.current = DraftStorage.get(DraftKey) or ""
		elseif Current == nil and UseRefResult.current ~= "" then
			UseRefResult1.current = UseRefResult.current
			DraftStorage.set(DraftKey, UseRefResult.current)
		else
			local LimitComposerTextModuleResult = LimitComposerTextModule(DraftStorage.get(DraftKey) or "")
			UseRefResult1.current = LimitComposerTextModuleResult
			UseResult2(LimitComposerTextModuleResult)
		end
		return function()
			-- upvalues: UseRefResult3 (upval), UseResult3 (upval), DraftStorage (upval), DraftKey (upval), UseRefResult1 (upval)
			local HasCurrent = UseRefResult3.current ~= nil
			UseResult3()
			
			if HasCurrent then
				DraftStorage.set(DraftKey, UseRefResult1.current)
			end
		end
	end, { DraftStorage, DraftKey, UseResult3, UseResult2 })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult4 (copy), UseResult3 (copy), UseRefResult5 (copy)
		return function()
			-- upvalues: UseRefResult4 (upval), UseResult3 (upval), UseRefResult5 (upval)
			local Current = UseRefResult4.current
			UseResult3()
			
			if Current ~= nil and UseRefResult5.current ~= nil then
				UseRefResult5.current.set(Current.key, Current.text)
			end
		end
	end, { UseResult3 })
	local UseResult9 = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult8 (copy), UseStateResult2_2 (copy), UseResult (copy)
		UseRefResult8.current = Current
		UseStateResult2_2(Current)
		UseResult(nil)
	end, { UseResult })
	local UseResult10 = ReactModule.useCallback(function(ResourceAttachmentUri)
		-- upvalues: UseRefResult8 (copy), ChatTypesModule (upval)
		for i, value in UseRefResult8.current do
			if ChatTypesModule.getResourceAttachmentUri(value) == ResourceAttachmentUri then
				return i
			end
		end
		return nil
	end, {})
	local UseResult11 = ReactModule.useCallback(function(p2)
		-- upvalues: UseRefResult8 (copy), UseResult9 (copy)
		local Copy = table.clone(UseRefResult8.current)
		table.insert(Copy, p2)
		UseResult9(Copy)
	end, { UseResult9 })
	local UseResult12 = ReactModule.useCallback(function(Index)
		-- upvalues: UseRefResult8 (copy), UseResult9 (copy)
		local Copy = table.clone(UseRefResult8.current)
		table.remove(Copy, Index)
		UseResult9(Copy)
	end, { UseResult9 })
	local UseResult13 = ReactModule.useCallback(function()
		-- upvalues: UseResult9 (copy)
		UseResult9({})
	end, { UseResult9 })
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseRefResult9 (copy), p1 (copy), UseResult9 (copy)
		if UseRefResult9.current ~= p1.projectKey then
			UseResult9({})
		end
		UseRefResult9.current = p1.projectKey
	end, { p1.projectKey, UseResult9 })
	local AutoFocusComposer = p1.autoFocusComposer ~= nil and p1.autoFocusComposer
	local AutoFocusComposer1 = if p1.focusComposerWhen == nil then AutoFocusComposer else p1.focusComposerWhen
	ReactModule.useEffect(function()
		-- upvalues: AutoFocusComposer (copy), AutoFocusComposer1 (copy), UseRefResult10 (copy)
		if not AutoFocusComposer or not AutoFocusComposer1 then return end
		local Flag = false
		
		local function v59()
			-- upvalues: Flag (ref)
			return Flag
		end
		
		local v1 = 8
		
		local function tryFocus()
			-- upvalues: v59 (copy), UseRefResult10 (copy), v1 (ref), tryFocus (copy)
			if v59() then return end
			local Current = UseRefResult10.current
			
			if Current ~= nil then
				Current.focus()
				
				return
			end
			v1 -= 1
			
			if v1 > 0 then
				task.delay(0, tryFocus)
			end
		end
		
		task.defer(tryFocus)
		
		return function()
			-- upvalues: Flag (ref)
			Flag = true
		end
	end, { AutoFocusComposer, AutoFocusComposer1 })
	
	return {
		composerText = UseBindingResult,
		composerTextRef = UseRefResult,
		composerErrorText = UseStateResult,
		isRetryableComposerError = UseStateResult1,
		setComposerErrorText = UseResult,
		setRetryableComposerErrorText = UseResult1,
		setComposerText = UseResult7,
		setPrefilledComposerText = UseResult8,
		updateComposerTextWithoutPersist = UseResult2,
		flushDraft = UseResult5,
		clearSentDraft = UseResult6,
		composerResourceAttachments = UseStateResult3,
		composerResourceAttachmentsRef = UseRefResult8,
		setComposerResourceAttachments = UseResult9,
		findComposerResourceAttachmentIndexByUri = UseResult10,
		addComposerResourceAttachment = UseResult11,
		removeComposerResourceAttachmentAtIndex = UseResult12,
		clearComposerResourceAttachments = UseResult13,
		textBoxRef = UseRefResult10
	}
end