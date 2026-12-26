-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.6ms ]]

return {
	Dark = function()
		return {
			ActionAlert = {
				Background = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(231, 240, 210)
				},
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(253, 121, 104) }
			},
			ActionEmphasis = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(51, 95, 255) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) }
			},
			ActionLink = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(246, 246, 244) }
			},
			ActionOverMedia = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(23, 25, 19) }
			},
			ActionSoftEmphasis = {
				Background = { Transparency = 0.6, Color3 = Color3.fromRGB(51, 95, 255) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(235, 241, 255) }
			},
			ActionStandard = {
				Background = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(231, 240, 210)
				},
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(246, 246, 244) }
			},
			ActionSubEmphasis = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(23, 25, 19) }
			},
			ActionSubtle = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 0, Color3 = Color3.fromRGB(227, 229, 223) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(246, 246, 244) }
			},
			ActionUtility = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(246, 246, 244) }
			},
			Common = {
				Backdrop = { Transparency = 0.25, Color3 = Color3.fromRGB(10, 10, 14) },
				HeavyDivider = { Transparency = 0.5, Color3 = Color3.fromRGB(0, 0, 0) },
				NavigationBar = { Transparency = 0, Color3 = Color3.fromRGB(29, 36, 4) },
				Scrim = { Transparency = 0.25, Color3 = Color3.fromRGB(10, 10, 14) },
				Shadow = { Transparency = 0.5, Color3 = Color3.fromRGB(0, 0, 0) },
				Shimmer = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(231, 240, 210)
				}
			},
			Content = {
				Default = { Transparency = 0, Color3 = Color3.fromRGB(227, 229, 223) },
				Emphasis = { Transparency = 0, Color3 = Color3.fromRGB(246, 246, 244) },
				Link = { Transparency = 0, Color3 = Color3.fromRGB(200, 222, 254) },
				Muted = { Transparency = 0, Color3 = Color3.fromRGB(188, 190, 182) }
			},
			None = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
			OverMedia = {
				OverMedia_0 = { Transparency = 0.08, Color3 = Color3.fromRGB(46, 60, 2) },
				OverMedia_100 = { Transparency = 0.08, Color3 = Color3.fromRGB(51, 66, 2) },
				OverMedia_200 = { Transparency = 0.08, Color3 = Color3.fromRGB(57, 74, 3) },
				OverMedia_300 = { Transparency = 0.08, Color3 = Color3.fromRGB(63, 81, 3) }
			},
			Selection = {
				End = { Transparency = 0, Color3 = Color3.fromRGB(255, 255, 255) },
				Start = { Transparency = 0, Color3 = Color3.fromRGB(255, 255, 255) }
			},
			Shift = {
				Shift_100 = {
					Transparency = 0.96,
					Color3 = Color3.fromRGB(231, 240, 210)
				},
				Shift_200 = {
					Transparency = 0.92,
					Color3 = Color3.fromRGB(231, 240, 210)
				},
				Shift_300 = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(231, 240, 210)
				},
				Shift_400 = {
					Transparency = 0.84,
					Color3 = Color3.fromRGB(231, 240, 210)
				}
			},
			State = {
				Hover = {
					Transparency = 0.92,
					Color3 = Color3.fromRGB(231, 240, 210)
				},
				Idle = { Transparency = 1, Color3 = Color3.fromRGB(255, 255, 255) },
				Press = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(231, 240, 210)
				}
			},
			Stroke = {
				Default = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(231, 240, 210)
				},
				Emphasis = {
					Transparency = 0.84,
					Color3 = Color3.fromRGB(231, 240, 210)
				},
				Muted = {
					Transparency = 0.92,
					Color3 = Color3.fromRGB(231, 240, 210)
				}
			},
			Surface = {
				Surface_0 = { Transparency = 0, Color3 = Color3.fromRGB(46, 60, 2) },
				Surface_100 = { Transparency = 0, Color3 = Color3.fromRGB(51, 66, 2) },
				Surface_200 = { Transparency = 0, Color3 = Color3.fromRGB(57, 74, 3) },
				Surface_300 = { Transparency = 0, Color3 = Color3.fromRGB(63, 81, 3) }
			},
			System = {
				Alert = { Transparency = 0, Color3 = Color3.fromRGB(223, 40, 31) },
				Contrast = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) },
				Emphasis = { Transparency = 0, Color3 = Color3.fromRGB(51, 95, 255) },
				Neutral = { Transparency = 0, Color3 = Color3.fromRGB(188, 190, 200) },
				Success = { Transparency = 0, Color3 = Color3.fromRGB(57, 197, 130) },
				Warning = { Transparency = 0, Color3 = Color3.fromRGB(242, 186, 42) }
			}
		}
	end,
	Light = function()
		return {
			ActionAlert = {
				Background = { Transparency = 0.88, Color3 = Color3.fromRGB(51, 60, 33) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(192, 24, 12) }
			},
			ActionEmphasis = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(51, 95, 255) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) }
			},
			ActionLink = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(23, 25, 19) }
			},
			ActionOverMedia = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(18, 18, 21) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(246, 246, 244) }
			},
			ActionSoftEmphasis = {
				Background = { Transparency = 0.7, Color3 = Color3.fromRGB(51, 95, 255) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(0, 20, 92) }
			},
			ActionStandard = {
				Background = { Transparency = 0.88, Color3 = Color3.fromRGB(51, 60, 33) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(23, 25, 19) }
			},
			ActionSubEmphasis = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(18, 18, 21) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(246, 246, 244) }
			},
			ActionSubtle = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 0, Color3 = Color3.fromRGB(73, 83, 90) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(23, 25, 19) }
			},
			ActionUtility = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(23, 25, 19) }
			},
			Common = {
				Backdrop = { Transparency = 0.5, Color3 = Color3.fromRGB(10, 10, 14) },
				HeavyDivider = { Transparency = 0.96, Color3 = Color3.fromRGB(51, 60, 33) },
				NavigationBar = { Transparency = 0, Color3 = Color3.fromRGB(191, 219, 107) },
				Scrim = { Transparency = 0.5, Color3 = Color3.fromRGB(10, 10, 14) },
				Shadow = { Transparency = 0.5, Color3 = Color3.fromRGB(0, 0, 0) },
				Shimmer = { Transparency = 0.88, Color3 = Color3.fromRGB(51, 60, 33) }
			},
			Content = {
				Default = { Transparency = 0, Color3 = Color3.fromRGB(80, 84, 72) },
				Emphasis = { Transparency = 0, Color3 = Color3.fromRGB(23, 25, 19) },
				Link = { Transparency = 0, Color3 = Color3.fromRGB(15, 25, 138) },
				Muted = { Transparency = 0, Color3 = Color3.fromRGB(97, 101, 90) }
			},
			None = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
			OverMedia = {
				OverMedia_0 = {
					Transparency = 0.08,
					Color3 = Color3.fromRGB(223, 241, 180)
				},
				OverMedia_100 = {
					Transparency = 0.08,
					Color3 = Color3.fromRGB(214, 235, 163)
				},
				OverMedia_200 = {
					Transparency = 0.08,
					Color3 = Color3.fromRGB(223, 241, 180)
				},
				OverMedia_300 = {
					Transparency = 0.08,
					Color3 = Color3.fromRGB(214, 235, 163)
				}
			},
			Selection = {
				End = { Transparency = 0, Color3 = Color3.fromRGB(51, 95, 255) },
				Start = { Transparency = 0, Color3 = Color3.fromRGB(51, 95, 255) }
			},
			Shift = {
				Shift_100 = { Transparency = 0.96, Color3 = Color3.fromRGB(51, 60, 33) },
				Shift_200 = { Transparency = 0.92, Color3 = Color3.fromRGB(51, 60, 33) },
				Shift_300 = { Transparency = 0.88, Color3 = Color3.fromRGB(51, 60, 33) },
				Shift_400 = { Transparency = 0.84, Color3 = Color3.fromRGB(51, 60, 33) }
			},
			State = {
				Hover = { Transparency = 0.92, Color3 = Color3.fromRGB(51, 60, 33) },
				Idle = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Press = { Transparency = 0.88, Color3 = Color3.fromRGB(51, 60, 33) }
			},
			Stroke = {
				Default = { Transparency = 0.88, Color3 = Color3.fromRGB(52, 60, 33) },
				Emphasis = { Transparency = 0.84, Color3 = Color3.fromRGB(52, 60, 33) },
				Muted = { Transparency = 0.92, Color3 = Color3.fromRGB(52, 60, 33) }
			},
			Surface = {
				Surface_0 = { Transparency = 0, Color3 = Color3.fromRGB(223, 241, 180) },
				Surface_100 = { Transparency = 0, Color3 = Color3.fromRGB(214, 235, 163) },
				Surface_200 = { Transparency = 0, Color3 = Color3.fromRGB(223, 241, 180) },
				Surface_300 = { Transparency = 0, Color3 = Color3.fromRGB(214, 235, 163) }
			},
			System = {
				Alert = { Transparency = 0, Color3 = Color3.fromRGB(223, 40, 31) },
				Contrast = { Transparency = 0, Color3 = Color3.fromRGB(18, 18, 21) },
				Emphasis = { Transparency = 0, Color3 = Color3.fromRGB(51, 95, 255) },
				Neutral = { Transparency = 0, Color3 = Color3.fromRGB(73, 77, 90) },
				Success = { Transparency = 0, Color3 = Color3.fromRGB(57, 197, 130) },
				Warning = { Transparency = 0, Color3 = Color3.fromRGB(140, 83, 3) }
			}
		}
	end
}