-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local ReactModule = require(Parent.React)
local CryoModule = require(Parent.Cryo)
local GetFFlagEnableAuditSystemModule = require(AuthCommon.Flags.GetFFlagEnableAuditSystem)
local UseStateFunction = ReactModule.useState
local UseMemoFunction = ReactModule.useMemo
local UseContextFunction = ReactModule.useContext
local UseCallbackFunction = ReactModule.useCallback
local UseEffectFunction = ReactModule.useEffect
local Context = ReactModule.createContext({
	capturedAuditContent = {},
	additionalAuditContent = {},
	setCapturedAuditContentItem = function() end,
	removeCapturedAuditContentItem = function() end,
	setAdditionalAuditContentItem = function() end,
	removeAdditionalAuditContentItem = function() end
})

return {
	Context = Context,
	Provider = function(p1)
		-- upvalues: UseStateFunction (copy), UseCallbackFunction (copy), CryoModule (copy), UseMemoFunction (copy), ReactModule (copy), Context (copy)
		local UseStateResult, UseStateResult2 = UseStateFunction({})
		local UseStateResult1, UseStateResult2_1 = UseStateFunction({})
		local UseCallbackResult = UseCallbackFunction(function(p2, p3)
			-- upvalues: UseStateResult2 (copy), CryoModule (upval)
			UseStateResult2(function(p4)
				-- upvalues: CryoModule (upval), p2 (copy), p3 (copy)
				return (CryoModule.Dictionary.join(p4, { [p2] = p3 }))
			end)
		end, { UseStateResult2 })
		local UseCallbackResult1 = UseCallbackFunction(function(p2)
			-- upvalues: UseStateResult2 (copy), CryoModule (upval)
			UseStateResult2(function(p3)
				-- upvalues: CryoModule (upval), p2 (copy)
				return (CryoModule.Dictionary.join(p3, { [p2] = CryoModule.None }))
			end)
		end, { UseStateResult2 })
		local UseCallbackResult2 = UseCallbackFunction(function(p2, p3)
			-- upvalues: UseStateResult2_1 (copy), CryoModule (upval)
			UseStateResult2_1(function(p4)
				-- upvalues: CryoModule (upval), p2 (copy), p3 (copy)
				return CryoModule.Dictionary.join(p4, { [p2] = p3 })
			end)
		end, { UseStateResult2_1 })
		local UseCallbackResult3 = UseCallbackFunction(function(p2)
			-- upvalues: UseStateResult2_1 (copy), CryoModule (upval)
			UseStateResult2_1(function(p3)
				-- upvalues: CryoModule (upval), p2 (copy)
				return CryoModule.Dictionary.join(p3, { [p2] = CryoModule.None })
			end)
		end, { UseStateResult2_1 })
		
		return ReactModule.createElement(Context.Provider, {
			value = UseMemoFunction(function()
				-- upvalues: UseStateResult (copy), UseStateResult1 (copy), UseCallbackResult (copy), UseCallbackResult1 (copy), UseCallbackResult2 (copy), UseCallbackResult3 (copy)
				return {
					capturedAuditContent = UseStateResult,
					additionalAuditContent = UseStateResult1,
					setCapturedAuditContentItem = UseCallbackResult,
					removeCapturedAuditContentItem = UseCallbackResult1,
					setAdditionalAuditContentItem = UseCallbackResult2,
					removeAdditionalAuditContentItem = UseCallbackResult3
				}
			end, { UseStateResult, UseStateResult1 })
		}, p1.children)
	end,
	useCapturedAuditContent = function(p1, p2)
		-- upvalues: UseContextFunction (copy), Context (copy), UseEffectFunction (copy), GetFFlagEnableAuditSystemModule (copy)
		local UseContextResult = UseContextFunction(Context)
		UseEffectFunction(function()
			-- upvalues: GetFFlagEnableAuditSystemModule (upval), p1 (copy), p2 (copy), UseContextResult (copy)
			if not GetFFlagEnableAuditSystemModule() then return end
			if p1 and p2 then
				UseContextResult.setCapturedAuditContentItem(p1, p2)
			end
		end, { p1, p2 })
		UseEffectFunction(function()
			-- upvalues: GetFFlagEnableAuditSystemModule (upval), p1 (copy), UseContextResult (copy)
			return function()
				-- upvalues: GetFFlagEnableAuditSystemModule (upval), p1 (upval), UseContextResult (upval)
				if not GetFFlagEnableAuditSystemModule() then return end
				if p1 then
					UseContextResult.removeCapturedAuditContentItem(p1)
				end
			end
		end, { p1 })
	end,
	useAdditionalAuditContent = function(p1, p2)
		-- upvalues: UseContextFunction (copy), Context (copy), UseEffectFunction (copy), GetFFlagEnableAuditSystemModule (copy)
		local UseContextResult = UseContextFunction(Context)
		UseEffectFunction(function()
			-- upvalues: GetFFlagEnableAuditSystemModule (upval), p1 (copy), p2 (copy), UseContextResult (copy)
			if not GetFFlagEnableAuditSystemModule() then return end
			if p1 and p2 then
				UseContextResult.setAdditionalAuditContentItem(p1, p2)
			end
		end, { p1, p2 })
		UseEffectFunction(function()
			-- upvalues: GetFFlagEnableAuditSystemModule (upval), p1 (copy), UseContextResult (copy)
			return function()
				-- upvalues: GetFFlagEnableAuditSystemModule (upval), p1 (upval), UseContextResult (upval)
				if not GetFFlagEnableAuditSystemModule() then return end
				if p1 then
					UseContextResult.removeAdditionalAuditContentItem(p1)
				end
			end
		end, { p1 })
	end,
	useAuditContentContext = function()
		-- upvalues: UseContextFunction (copy), Context (copy)
		local UseContextResult = UseContextFunction(Context)
		
		return {
			capturedAuditContent = UseContextResult.capturedAuditContent,
			additionalAuditContent = UseContextResult.additionalAuditContent,
			setCapturedAuditContentItem = UseContextResult.setCapturedAuditContentItem,
			removeCapturedAuditContentItem = UseContextResult.removeCapturedAuditContentItem,
			setAdditionalAuditContentItem = UseContextResult.setAdditionalAuditContentItem,
			removeAdditionalAuditContentItem = UseContextResult.removeAdditionalAuditContentItem
		}
	end
}