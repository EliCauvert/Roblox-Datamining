local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local _ = Components.VideoPlayer
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseResult = TypedReactModule.useCallback(function(p2)
		-- upvalues: ViewModel (copy)
		ViewModel.onVideoFrameChanged(p2)
	end, { ViewModel })
	
	if UseViewModelModuleResult(ViewModel.hasVideo) then
		local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.thumbnail)
		local Offset = UseViewModelModuleResult(ViewModel.cornerRadius)
		
		return TypedReactModule.createElement("Frame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ClipsDescendants = true,
			Selectable = false,
			[TypedReactModule.Tag] = "data-testid=VideoPlayerView"
		}, {
			Corner = if Offset == nil then nil else TypedReactModule.createElement("UICorner", { CornerRadius = UDim.new(0, Offset) }),
			Poster = if UseViewModelModuleResultResult == nil or UseViewModelModuleResultResult == "" then p1.thumbnailComponent else TypedReactModule.createElement(FoundationModule.Image, {
				ZIndex = 2,
				testId = "VideoPlayerThumbnail",
				Image = UseViewModelModuleResultResult,
				ScaleType = UseViewModelModuleResult(ViewModel.scaleType),
				Size = UDim2.fromScale(1, 1)
			}),
			Skeleton = if UseViewModelModuleResult(ViewModel.isSkeletonShown) then TypedReactModule.createElement(FoundationModule.Skeleton, {
				ZIndex = 3,
				testId = "VideoPlayerSkeleton",
				Size = UDim2.fromScale(1, 1)
			}) else nil,
			VideoFrame = TypedReactModule.createElement("VideoFrame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Selectable = false,
				ZIndex = 4,
				Size = UDim2.fromScale(1, 1),
				Video = UseViewModelModuleResult(ViewModel.videoUri),
				Playing = UseViewModelModuleResult(ViewModel.isPlaying),
				Looped = UseViewModelModuleResult(ViewModel.isLooped),
				Volume = if UseViewModelModuleResult(ViewModel.isSilent) then 0 else 1,
				ref = UseResult
			})
		})
	else
		return nil
	end
end