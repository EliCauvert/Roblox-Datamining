-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local ItemSlotsLayoutContextModule = require(script.Parent.ItemSlotsLayoutContext)
local UseSlidingOffsetModule = require(script.Parent.useSlidingOffset)
local v1 = 0

return function(p1)
	-- upvalues: ReactModule (copy), ItemSlotsLayoutContextModule (copy), UseTokensFunction (copy), v1 (ref), UseSlidingOffsetModule (copy), FoundationModule (copy)
	local ActiveChipId = p1.activeChipId
	local OnChipActivatedFunction = p1.onChipActivated
	local UseContextResult = ReactModule.useContext(ItemSlotsLayoutContextModule)
	local UseRefResult = ReactModule.useRef(nil)
	local UseTokensResult = UseTokensFunction()
	local UseStateResult, UseStateResult2 = ReactModule.useState(v1)
	local NewUseStateResult = UseStateResult + UseTokensResult.Padding.Medium * 2
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: v1 (upval), UseStateResult2 (copy)
		local Y = Frame.AbsoluteSize.Y
		
		if Y ~= 0 then
			v1 = Y
			UseStateResult2(Y)
		end
	end, {})
	local IsRowHidden = UseContextResult.isRowHidden
	UseSlidingOffsetModule(UseRefResult, if IsRowHidden then 0 else UseContextResult.contentInsetTop, IsRowHidden)
	local NewContentInsetTop = UseContextResult.contentInsetTop + NewUseStateResult
	local OnContentScrolled = UseContextResult.onContentScrolled
	local ShowRowFunction = UseContextResult.showRow
	ReactModule.useEffect(function()
		-- upvalues: ShowRowFunction (copy)
		ShowRowFunction()
	end, { ActiveChipId, ShowRowFunction })
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: NewContentInsetTop (copy), IsRowHidden (copy), OnContentScrolled (copy), ShowRowFunction (copy)
		return {
			contentInsetTop = NewContentInsetTop,
			isRowHidden = IsRowHidden,
			onContentScrolled = OnContentScrolled,
			showRow = ShowRowFunction
		}
	end, {
		NewContentInsetTop,
		IsRowHidden,
		OnContentScrolled,
		ShowRowFunction
	})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), ActiveChipId (copy), OnChipActivatedFunction (copy)
		local T = {}
		
		for i, Chip in p1.chips do
			local Id = Chip.id
			T[i] = {
				text = Chip.text,
				isChecked = Id == ActiveChipId,
				onActivated = function()
					-- upvalues: OnChipActivatedFunction (upval), Id (copy)
					OnChipActivatedFunction(Id)
				end
			}
		end
		return T
	end, { p1.chips, ActiveChipId, OnChipActivatedFunction })
	
	return ReactModule.createElement(FoundationModule.View, { tag = "size-full clip" }, {
		ContentContainer = ReactModule.createElement(FoundationModule.View, { tag = "size-full padding-x-medium", ZIndex = 1 }, {
			Provider = ReactModule.createElement(ItemSlotsLayoutContextModule.Provider, { value = UseMemoResult }, p1.children)
		}),
		ChipsContainer = ReactModule.createElement(FoundationModule.View, {
			tag = "padding-medium bg-surface-100",
			ZIndex = 2,
			Size = UDim2.new(1, 0, 0, NewUseStateResult),
			ref = UseRefResult
		}, {
			ChipsMeasure = ReactModule.createElement(FoundationModule.View, {
				tag = "size-full-0 auto-y",
				onAbsoluteSizeChanged = UseResult
			}, {
				Chips = ReactModule.createElement(FoundationModule.ChipGroup, { chips = UseMemoResult1 })
			})
		})
	})
end