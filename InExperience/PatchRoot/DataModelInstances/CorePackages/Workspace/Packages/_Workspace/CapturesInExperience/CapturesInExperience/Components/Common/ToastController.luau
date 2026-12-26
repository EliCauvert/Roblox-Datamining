-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local Parent = script.Parent.Parent.Parent.Parent
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local FoundationModule = require(Parent.Foundation)
local Toast = FoundationModule.Toast
local View = FoundationModule.View
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local ToastWithIconActionModule = require(script.Parent.ToastWithIconAction)
local Config = { dampingRatio = 1, frequency = 3 }
local _UDim = UDim.new(0, 296)

return function(p1)
	-- upvalues: ReactModule (copy), ReactOtterModule (copy), Config (copy), ButtonVariant (copy), View (copy), ToastWithIconActionModule (copy), _UDim (copy), Toast (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult (copy), p1 (copy)
		if not UseStateResult then
			p1.onDismissed()
		end
	end, { UseStateResult, p1.onDismissed })
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(-200, UseResult)
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), Config (upval)
		UseStateResult2(false)
		UseAnimatedBindingResult2(ReactOtterModule.spring(-200, Config))
	end, { UseAnimatedBindingResult2 })
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseStateResult2 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), Config (upval), UseResult1 (copy)
		if p1.show then
			UseStateResult2(true)
			UseAnimatedBindingResult2(ReactOtterModule.spring(20, Config))
		else
			UseResult1()
		end
	end, { p1.show, UseAnimatedBindingResult2, UseResult1 })
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseResult1 (copy)
		if p1.show and p1.duration > 0 then
			local DelayedThread = task.delay(p1.duration, function()
				-- upvalues: UseResult1 (upval)
				UseResult1()
			end)
			
			return function()
				-- upvalues: DelayedThread (copy)
				task.cancel(DelayedThread)
			end
		else
			return nil
		end
	end, { p1.show, p1.duration, UseResult1 })
	local OnActionFunction = p1.onAction
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), OnActionFunction (copy), UseResult1 (copy), ButtonVariant (upval)
		return if p1.actionText then {
			{
				text = p1.actionText,
				onActivated = function()
					-- upvalues: OnActionFunction (upval), UseResult1 (upval)
					if OnActionFunction then
						OnActionFunction()
					end
					UseResult1()
				end,
				variant = ButtonVariant.Emphasis
			}
		} else nil
	end, { p1.actionText, OnActionFunction, UseResult1 })
	local IconAction = p1.iconAction
	
	return ReactModule.createElement(View, {
		tag = "size-full-0 auto-y col align-x-center anchor-top-center",
		Position = UseAnimatedBindingResult:map(function(YOffset): UDim2
			return UDim2.new(0.5, 0, 0, YOffset)
		end)
	}, {
		Toast = if IconAction and UseMemoResult then ReactModule.createElement(ToastWithIconActionModule, {
			title = p1.title,
			text = p1.text,
			icon = p1.icon,
			actionText = UseMemoResult[1].text,
			onAction = UseMemoResult[1].onActivated,
			iconActionIcon = IconAction.icon,
			onIconAction = function()
				-- upvalues: IconAction (copy), UseResult1 (copy)
				IconAction.onActivated()
				UseResult1()
			end,
			width = _UDim
		}) else ReactModule.createElement(Toast, {
			title = p1.title,
			text = p1.text,
			icon = p1.icon,
			actions = UseMemoResult,
			width = _UDim
		})
	})
end