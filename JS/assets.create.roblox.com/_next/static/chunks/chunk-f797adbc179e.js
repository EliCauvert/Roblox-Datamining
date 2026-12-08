;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "aaaf76b6-e83d-4774-595d-66ced2a6ccfd")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 50971, a => {
    "use strict";
    var b = a.i(225226),
        c = a.i(696053);

    function d() {
        for (var a = [], b = 0; b < arguments.length; b++) a[b] = arguments[b];
        return ["".concat(a[0], "px ").concat(a[1], "px ").concat(a[2], "px ").concat(a[3], "px rgba(0, 0, 0, ").concat(.2, ")"), "".concat(a[4], "px ").concat(a[5], "px ").concat(a[6], "px ").concat(a[7], "px rgba(0, 0, 0, ").concat(.14, ")"), "".concat(a[8], "px ").concat(a[9], "px ").concat(a[10], "px ").concat(a[11], "px rgba(0, 0, 0, ").concat(.12, ")")].join(",")
    }
    var e = ["none", d(0, 1, 3, 0, 0, 1, 1, 0, 0, 2, 1, -1), d(0, 1, 5, 0, 0, 2, 2, 0, 0, 3, 1, -2), d(0, 1, 8, 0, 0, 3, 4, 0, 0, 3, 3, -2), d(0, 2, 4, -1, 0, 4, 5, 0, 0, 1, 10, 0), d(0, 3, 5, -1, 0, 5, 8, 0, 0, 1, 14, 0), d(0, 3, 5, -1, 0, 6, 10, 0, 0, 1, 18, 0), d(0, 4, 5, -2, 0, 7, 10, 1, 0, 2, 16, 1), d(0, 5, 5, -3, 0, 8, 10, 1, 0, 3, 14, 2), d(0, 5, 6, -3, 0, 9, 12, 1, 0, 3, 16, 2), d(0, 6, 6, -3, 0, 10, 14, 1, 0, 4, 18, 3), d(0, 6, 7, -4, 0, 11, 15, 1, 0, 4, 20, 3), d(0, 7, 8, -4, 0, 12, 17, 2, 0, 5, 22, 4), d(0, 7, 8, -4, 0, 13, 19, 2, 0, 5, 24, 4), d(0, 7, 9, -4, 0, 14, 21, 2, 0, 5, 26, 4), d(0, 8, 9, -5, 0, 15, 22, 2, 0, 6, 28, 5), d(0, 8, 10, -5, 0, 16, 24, 2, 0, 6, 30, 5), d(0, 8, 11, -5, 0, 17, 26, 2, 0, 6, 32, 5), d(0, 9, 11, -5, 0, 18, 28, 2, 0, 7, 34, 6), d(0, 9, 12, -6, 0, 19, 29, 2, 0, 7, 36, 6), d(0, 10, 13, -6, 0, 20, 31, 3, 0, 8, 38, 7), d(0, 10, 13, -6, 0, 21, 33, 3, 0, 8, 40, 7), d(0, 10, 14, -6, 0, 22, 35, 3, 0, 8, 42, 7), d(0, 11, 14, -7, 0, 23, 36, 3, 0, 9, 44, 8), d(0, 11, 15, -7, 0, 24, 38, 3, 0, 9, 46, 8)];
    (B = C || (C = {})).BottomLeft = "borderBottomLeftRadius", B.BottomRight = "borderBottomRightRadius", B.TopLeft = "borderTopLeftRadius", B.TopRight = "borderTopRightRadius", B.All = "borderRadius";
    var f = function(a, b) {
            var c;
            return (c = {})[b] = a, c
        },
        g = function(a) {
            return {
                none: f(0, a),
                xsmall: f("4px", a),
                small: f("6px", a),
                medium: f("8px", a),
                large: f("12px", a),
                circle: f("50%", a)
            }
        },
        h = {
            radius: (0, b._)((0, b._)({}, g(C.All)), {
                bottomLeft: g(C.BottomLeft),
                bottomRight: g(C.BottomRight),
                topLeft: g(C.TopLeft),
                topRight: g(C.TopRight)
            })
        },
        i = function(a) {
            return a.split("").map(function(a, b) {
                return a.toUpperCase() === a ? "".concat(0 !== b ? "-" : "").concat(a.toLowerCase()) : a
            }).join("")
        },
        j = function() {
            for (var a = [], b = 0; b < arguments.length; b++) a[b] = arguments[b];
            return a.reduce(function(a, b) {
                return "".concat(a).concat(b)
            }, "")
        },
        k = a.i(806205),
        l = a.i(678606),
        m = "#000000",
        n = "#FFFFFF",
        o = {
            1200: .96,
            1100: .88,
            1e3: .8,
            900: .72,
            800: .64,
            700: .56,
            600: .48,
            500: .4,
            400: .32,
            300: .24,
            250: .2,
            200: .16,
            150: .12,
            125: .1,
            100: .08,
            75: .06,
            50: .04,
            0: 0
        },
        p = function(a) {
            return Object.fromEntries(Object.entries(o).map(function(b) {
                var c = b[0],
                    d = b[1];
                return [c, (0, l.a)(a, d)]
            }))
        },
        q = {
            black: m,
            1200: "#111216",
            1100: "#18191D",
            1e3: "#1F2024",
            900: "#25272C",
            800: "#2B2D33",
            700: "#313339",
            650: "#696A6D",
            600: "#A1A2A5",
            500: "#BBBCBE",
            400: "#D5D5D7",
            300: "#E5E5E6",
            200: "#F2F2F3",
            100: "#F9F9F9",
            white: n
        },
        r = {
            1200: "#270402",
            1100: "#3B0703",
            1e3: "#580A04",
            900: "#881007",
            800: "#B0140C",
            700: "#D5241A",
            600: "#EF2F25",
            500: "#F45B52",
            400: "#F57E75",
            300: "#F89C95",
            200: "#FAB4AF",
            100: "#FCD0CD"
        },
        s = {
            1200: "#291D00",
            1100: "#3D2C00",
            1e3: "#634700",
            900: "#946A00",
            800: "#B28410",
            700: "#D4A121",
            600: "#F3BA2B",
            500: "#F5C73D",
            400: "#F7D469",
            300: "#FADE89",
            200: "#FBE6AD",
            100: "#FDF0CE"
        },
        t = {
            1200: "#022716",
            1100: "#02311B",
            1e3: "#044E2C",
            900: "#036D3D",
            800: "#06844B",
            700: "#0F995B",
            600: "#0FB369",
            500: "#27C473",
            400: "#44DA87",
            300: "#60E6A1",
            200: "#8FEAB7",
            100: "#C3F4DA"
        },
        u = {
            1400: "#00145C",
            1300: "#001B7A",
            1200: "#002299",
            1100: "#0027B8",
            1e3: "#002DD6",
            900: "#0035F5",
            800: "#1446FF",
            700: "#335FFF",
            600: "#528BFF",
            500: "#70A0FF",
            400: "#8FB4FF",
            300: "#ADC9FF",
            200: "#CCDDFF",
            100: "#EBF1FF"
        },
        v = {
            black: p(m),
            white: p(n),
            mutedBlue: {
                dark: p("#333B4C"),
                light: p("#BBC2D1")
            }
        },
        w = "#009E57",
        x = "#CF2017",
        y = "#DEA517",
        z = {},
        A = {};
    Object.defineProperty(A, "__esModule", {
        value: !0
    }), A.TokensDark = void 0, A.TokensDark = {
        Color: {
            ActionAlert: {
                Background: "rgba(208, 217, 251, 0.12)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(240, 68, 51)"
            },
            ActionEmphasis: {
                Background: "rgb(51, 95, 255)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(247, 247, 248)"
            },
            ActionLink: {
                Background: "rgba(0, 0, 0, 0)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(247, 247, 248)"
            },
            ActionOverMedia: {
                Background: "rgb(247, 247, 248)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(32, 34, 39)"
            },
            ActionSoftEmphasis: {
                Background: "rgba(51, 95, 255, 0.4)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(235, 241, 255)"
            },
            ActionStandard: {
                Background: "rgba(208, 217, 251, 0.12)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(247, 247, 248)"
            },
            ActionSubEmphasis: {
                Background: "rgb(247, 247, 248)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(32, 34, 39)"
            },
            ActionSubtle: {
                Background: "rgba(0, 0, 0, 0)",
                Border: "rgb(213, 215, 221)",
                Foreground: "rgb(247, 247, 248)"
            },
            ActionUtility: {
                Background: "rgba(0, 0, 0, 0)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(247, 247, 248)"
            },
            Common: {
                Backdrop: "rgba(10, 10, 14, 0.75)",
                HeavyDivider: "rgba(0, 0, 0, 0.5)",
                NavigationBar: "rgb(18, 18, 21)",
                Scrim: "rgba(10, 10, 14, 0.75)",
                Shadow: "rgba(0, 0, 0, 0.5)",
                Shimmer: "rgba(208, 217, 251, 0.12)"
            },
            Content: {
                Default: "rgb(213, 215, 221)",
                Emphasis: "rgb(247, 247, 248)",
                Link: "rgb(82, 139, 255)",
                Muted: "rgb(188, 190, 200)"
            },
            Extended: {
                Black: {
                    Black_0: "rgba(0, 0, 0, 0)",
                    Black_03: "rgba(0, 0, 0, 0.03)",
                    Black_05: "rgba(0, 0, 0, 0.05)",
                    Black_10: "rgba(0, 0, 0, 0.1)",
                    Black_15: "rgba(0, 0, 0, 0.15)",
                    Black_20: "rgba(0, 0, 0, 0.2)",
                    Black_30: "rgba(0, 0, 0, 0.3)",
                    Black_40: "rgba(0, 0, 0, 0.4)",
                    Black_50: "rgba(0, 0, 0, 0.5)",
                    Black_60: "rgba(0, 0, 0, 0.6)",
                    Black_70: "rgba(0, 0, 0, 0.7)",
                    Black_80: "rgba(0, 0, 0, 0.8)",
                    Black_85: "rgba(0, 0, 0, 0.85)",
                    Black_90: "rgba(0, 0, 0, 0.9)",
                    Black_95: "rgba(0, 0, 0, 0.95)",
                    Black_97: "rgba(0, 0, 0, 0.97)",
                    Black_100: "rgb(0, 0, 0)"
                },
                Blue: {
                    Blue_100: "rgb(235, 241, 255)",
                    Blue_200: "rgb(204, 221, 255)",
                    Blue_300: "rgb(173, 201, 255)",
                    Blue_400: "rgb(143, 180, 255)",
                    Blue_500: "rgb(112, 160, 255)",
                    Blue_600: "rgb(82, 139, 255)",
                    Blue_700: "rgb(51, 95, 255)",
                    Blue_800: "rgb(20, 70, 255)",
                    Blue_900: "rgb(0, 53, 245)",
                    Blue_1000: "rgb(0, 45, 214)",
                    Blue_1100: "rgb(0, 39, 184)",
                    Blue_1200: "rgb(0, 34, 153)",
                    Blue_1300: "rgb(0, 27, 122)",
                    Blue_1400: "rgb(0, 20, 92)"
                },
                Gray: {
                    Gray_100: "rgb(247, 247, 248)",
                    Gray_200: "rgb(238, 239, 241)",
                    Gray_300: "rgb(230, 231, 234)",
                    Gray_400: "rgb(213, 215, 221)",
                    Gray_500: "rgb(188, 190, 200)",
                    Gray_600: "rgb(106, 111, 129)",
                    Gray_700: "rgb(73, 77, 90)",
                    Gray_800: "rgb(53, 55, 65)",
                    Gray_900: "rgb(39, 41, 48)",
                    Gray_1000: "rgb(32, 34, 39)",
                    Gray_1100: "rgb(25, 26, 31)",
                    Gray_1200: "rgb(18, 18, 21)"
                },
                Green: {
                    Green_100: "rgb(208, 251, 227)",
                    Green_200: "rgb(176, 246, 208)",
                    Green_300: "rgb(142, 233, 182)",
                    Green_400: "rgb(101, 215, 157)",
                    Green_500: "rgb(57, 197, 130)",
                    Green_600: "rgb(29, 177, 106)",
                    Green_700: "rgb(12, 155, 90)",
                    Green_800: "rgb(1, 133, 75)",
                    Green_900: "rgb(2, 114, 64)",
                    Green_1000: "rgb(1, 95, 53)",
                    Green_1100: "rgb(0, 74, 41)",
                    Green_1200: "rgb(1, 56, 31)",
                    Green_1300: "rgb(10, 38, 18)",
                    Green_1400: "rgb(0, 22, 12)"
                },
                Magenta: {
                    Magenta_100: "rgb(253, 232, 249)",
                    Magenta_200: "rgb(253, 221, 253)",
                    Magenta_300: "rgb(245, 200, 252)",
                    Magenta_400: "rgb(239, 170, 250)",
                    Magenta_500: "rgb(232, 139, 248)",
                    Magenta_600: "rgb(223, 106, 247)",
                    Magenta_700: "rgb(213, 64, 245)",
                    Magenta_800: "rgb(192, 10, 232)",
                    Magenta_900: "rgb(165, 14, 200)",
                    Magenta_1000: "rgb(138, 12, 167)",
                    Magenta_1100: "rgb(110, 7, 133)",
                    Magenta_1200: "rgb(84, 4, 103)",
                    Magenta_1300: "rgb(60, 2, 74)",
                    Magenta_1400: "rgb(35, 4, 42)"
                },
                Orange: {
                    Orange_100: "rgb(253, 232, 216)",
                    Orange_200: "rgb(252, 222, 199)",
                    Orange_300: "rgb(251, 206, 174)",
                    Orange_400: "rgb(251, 178, 134)",
                    Orange_500: "rgb(250, 148, 90)",
                    Orange_600: "rgb(245, 118, 48)",
                    Orange_700: "rgb(220, 100, 35)",
                    Orange_800: "rgb(192, 80, 20)",
                    Orange_900: "rgb(169, 67, 11)",
                    Orange_1000: "rgb(144, 51, 0)",
                    Orange_1100: "rgb(115, 40, 0)",
                    Orange_1200: "rgb(87, 30, 0)",
                    Orange_1300: "rgb(60, 21, 0)",
                    Orange_1400: "rgb(33, 13, 1)"
                },
                Pink: {
                    Pink_100: "rgb(255, 230, 242)",
                    Pink_200: "rgb(254, 220, 236)",
                    Pink_300: "rgb(250, 202, 224)",
                    Pink_400: "rgb(247, 173, 207)",
                    Pink_500: "rgb(243, 143, 184)",
                    Pink_600: "rgb(238, 114, 161)",
                    Pink_700: "rgb(231, 78, 144)",
                    Pink_800: "rgb(205, 55, 123)",
                    Pink_900: "rgb(180, 43, 106)",
                    Pink_1000: "rgb(153, 29, 88)",
                    Pink_1100: "rgb(99, 3, 53)",
                    Pink_1200: "rgb(99, 3, 53)",
                    Pink_1300: "rgb(70, 4, 36)",
                    Pink_1400: "rgb(43, 2, 21)"
                },
                Purple: {
                    Purple_100: "rgb(241, 231, 255)",
                    Purple_200: "rgb(233, 222, 251)",
                    Purple_300: "rgb(226, 206, 253)",
                    Purple_400: "rgb(212, 181, 252)",
                    Purple_500: "rgb(197, 156, 249)",
                    Purple_600: "rgb(182, 130, 247)",
                    Purple_700: "rgb(167, 102, 245)",
                    Purple_800: "rgb(147, 72, 240)",
                    Purple_900: "rgb(130, 46, 231)",
                    Purple_1000: "rgb(108, 33, 198)",
                    Purple_1100: "rgb(86, 20, 165)",
                    Purple_1200: "rgb(65, 8, 134)",
                    Purple_1300: "rgb(45, 4, 96)",
                    Purple_1400: "rgb(28, 2, 59)"
                },
                Red: {
                    Red_100: "rgb(255, 234, 233)",
                    Red_200: "rgb(255, 223, 222)",
                    Red_300: "rgb(247, 205, 203)",
                    Red_400: "rgb(243, 178, 174)",
                    Red_500: "rgb(238, 151, 145)",
                    Red_600: "rgb(235, 121, 115)",
                    Red_700: "rgb(231, 87, 80)",
                    Red_800: "rgb(223, 40, 31)",
                    Red_900: "rgb(197, 18, 10)",
                    Red_1000: "rgb(164, 17, 9)",
                    Red_1100: "rgb(131, 15, 7)",
                    Red_1200: "rgb(100, 12, 5)",
                    Red_1300: "rgb(71, 8, 4)",
                    Red_1400: "rgb(40, 6, 3)"
                },
                Turquoise: {
                    Turquoise_100: "rgb(200, 246, 255)",
                    Turquoise_200: "rgb(163, 239, 254)",
                    Turquoise_300: "rgb(126, 229, 248)",
                    Turquoise_400: "rgb(92, 210, 232)",
                    Turquoise_500: "rgb(57, 189, 216)",
                    Turquoise_600: "rgb(22, 169, 199)",
                    Turquoise_700: "rgb(4, 148, 178)",
                    Turquoise_800: "rgb(18, 125, 152)",
                    Turquoise_900: "rgb(5, 108, 130)",
                    Turquoise_1000: "rgb(5, 90, 106)",
                    Turquoise_1100: "rgb(4, 71, 84)",
                    Turquoise_1200: "rgb(2, 53, 63)",
                    Turquoise_1300: "rgb(2, 37, 44)",
                    Turquoise_1400: "rgb(2, 20, 24)"
                },
                White: {
                    White_0: "rgba(255, 255, 255, 0)",
                    White_03: "rgba(255, 255, 255, 0.03)",
                    White_05: "rgba(255, 255, 255, 0.05)",
                    White_10: "rgba(255, 255, 255, 0.1)",
                    White_15: "rgba(255, 255, 255, 0.15)",
                    White_20: "rgba(255, 255, 255, 0.2)",
                    White_30: "rgba(255, 255, 255, 0.3)",
                    White_40: "rgba(255, 255, 255, 0.4)",
                    White_50: "rgba(255, 255, 255, 0.5)",
                    White_60: "rgba(255, 255, 255, 0.6)",
                    White_70: "rgba(255, 255, 255, 0.7)",
                    White_80: "rgba(255, 255, 255, 0.8)",
                    White_85: "rgba(255, 255, 255, 0.85)",
                    White_90: "rgba(255, 255, 255, 0.9)",
                    White_95: "rgba(255, 255, 255, 0.95)",
                    White_97: "rgba(255, 255, 255, 0.97)",
                    White_100: "rgb(255, 255, 255)"
                },
                Yellow: {
                    Yellow_100: "rgb(253, 236, 193)",
                    Yellow_200: "rgb(250, 228, 170)",
                    Yellow_300: "rgb(247, 210, 115)",
                    Yellow_400: "rgb(242, 186, 42)",
                    Yellow_500: "rgb(219, 166, 31)",
                    Yellow_600: "rgb(196, 147, 21)",
                    Yellow_700: "rgb(174, 128, 11)",
                    Yellow_800: "rgb(151, 108, 0)",
                    Yellow_900: "rgb(129, 93, 0)",
                    Yellow_1000: "rgb(107, 76, 0)",
                    Yellow_1100: "rgb(83, 61, 2)",
                    Yellow_1200: "rgb(63, 45, 1)",
                    Yellow_1300: "rgb(44, 31, 0)",
                    Yellow_1400: "rgb(24, 17, 0)"
                }
            },
            None: "rgba(0, 0, 0, 0)",
            OverMedia: {
                OverMedia_0: "rgba(18, 18, 21, 0.92)",
                OverMedia_100: "rgba(25, 26, 31, 0.92)",
                OverMedia_200: "rgba(32, 34, 39, 0.92)",
                OverMedia_300: "rgba(39, 41, 48, 0.92)"
            },
            Selection: {
                End: "rgb(255, 255, 255)",
                Start: "rgb(255, 255, 255)"
            },
            Shift: {
                Shift_100: "rgba(208, 217, 251, 0.04)",
                Shift_200: "rgba(208, 217, 251, 0.08)",
                Shift_300: "rgba(208, 217, 251, 0.12)",
                Shift_400: "rgba(208, 217, 251, 0.16)"
            },
            State: {
                Hover: "rgba(208, 217, 251, 0.08)",
                Idle: "rgba(255, 255, 255, 0)",
                Press: "rgba(208, 217, 251, 0.12)"
            },
            Stroke: {
                Default: "rgba(208, 217, 251, 0.12)",
                Emphasis: "rgba(208, 217, 251, 0.16)",
                Muted: "rgba(208, 217, 251, 0.08)"
            },
            Surface: {
                Surface_0: "rgb(18, 18, 21)",
                Surface_100: "rgb(25, 26, 31)",
                Surface_200: "rgb(32, 34, 39)",
                Surface_300: "rgb(39, 41, 48)"
            },
            System: {
                Alert: "rgb(223, 40, 31)",
                Contrast: "rgb(247, 247, 248)",
                Emphasis: "rgb(51, 95, 255)",
                Neutral: "rgb(188, 190, 200)",
                Success: "rgb(57, 197, 130)",
                Warning: "rgb(242, 186, 42)"
            }
        },
        Component: {
            BaseMenu: {
                BackgroundColor: "rgb(39, 41, 48)",
                BorderRadius: 8
            },
            ControllerBar: {
                BackgroundColor: "rgba(208, 217, 251, 0.04)",
                BorderRadius: {
                    LeadingBottom: 9999,
                    LeadingTop: 9999,
                    TrailingBottom: 9999,
                    TrailingTop: 9999
                },
                Gap: 16,
                Spacing: {
                    Bottom: 8,
                    Leading: 12,
                    Top: 8,
                    Trailing: 12
                }
            },
            ControllerBarShortcut: {
                Container: {
                    ContentColor: "rgb(247, 247, 248)",
                    Gap: 4
                },
                Icon: {
                    Size: 36
                },
                Label: {
                    Typography: {
                        Font: '600 14/1.4 "Builder Sans"',
                        FontFamily: '"Builder Sans"',
                        FontSize: 14,
                        FontWeight: "600",
                        LetterSpacing: 0,
                        LineHeight: 1.4
                    }
                }
            },
            Facepile: {
                Badge: {
                    BackgroundColor: "rgb(51, 95, 255)",
                    BorderColor: "rgb(39, 41, 48)",
                    BorderRadius: 9999,
                    BorderWidth: 2,
                    ContentColor: "rgb(247, 247, 248)",
                    Height: 16,
                    MinWidth: 16,
                    Spacing: 4,
                    Typography: {
                        Font: '600 10/1.4 "Builder Sans"',
                        FontFamily: '"Builder Sans"',
                        FontSize: 10,
                        FontWeight: "600",
                        LetterSpacing: 0,
                        LineHeight: 1.4
                    }
                },
                Container: {
                    Gap: 4
                },
                Face: {
                    BackgroundColor: "rgb(213, 215, 221)",
                    BorderColor: "rgb(39, 41, 48)",
                    BorderRadius: 9999,
                    BorderWidth: 2,
                    Height: 16,
                    Width: 16
                },
                FaceGroup: {
                    Gap: -6
                },
                Label: {
                    ContentColor: "rgb(188, 190, 200)",
                    Typography: {
                        Font: '400 12/1.4 "Builder Sans"',
                        FontFamily: '"Builder Sans"',
                        FontSize: 12,
                        FontWeight: "400",
                        LetterSpacing: 0,
                        LineHeight: 1.4
                    }
                }
            },
            HelperText: {
                Base: {
                    ContentColor: "rgb(213, 215, 221)",
                    Opacity: 1,
                    Padding: {
                        Top: 4
                    },
                    Typography: {
                        Font: '600 10/1.4 "Builder Sans"',
                        FontFamily: '"Builder Sans"',
                        FontSize: 10,
                        FontWeight: "600",
                        LetterSpacing: 0,
                        LineHeight: 1.4
                    }
                },
                Error: {
                    ContentColor: "rgb(240, 68, 51)"
                }
            },
            InputLabel: {
                Base: {
                    ContentColor: "rgb(213, 215, 221)",
                    Opacity: 1,
                    Spacing: {
                        Bottom: 4
                    },
                    Typography: {
                        Font: '400 12/1.4 "Builder Sans"',
                        FontFamily: '"Builder Sans"',
                        FontSize: 12,
                        FontWeight: "400",
                        LetterSpacing: 0,
                        LineHeight: 1.4
                    }
                },
                Disabled: {
                    Opacity: .32
                }
            },
            MediaTile: {
                Container: {
                    BorderRadius: 8
                },
                Icon: {
                    Size: 36
                }
            },
            MenuCell: {
                Base: {
                    CheckFrame: {
                        Size: 32
                    },
                    Container: {
                        BackgroundColor: "rgb(39, 41, 48)",
                        BorderColor: "rgba(208, 217, 251, 0.16)",
                        BorderRadius: {
                            BottomLeading: 0,
                            BottomTrailing: 0,
                            TopLeading: 0,
                            TopTrailing: 0
                        },
                        BorderWidth: 0,
                        ContentColor: "rgb(247, 247, 248)",
                        Height: 56,
                        Spacing: {
                            Bottom: 0,
                            Leading: 12,
                            Top: 0,
                            Trailing: 12
                        }
                    },
                    IconFrame: {
                        Size: 32
                    },
                    Text: {
                        Typography: {
                            Font: '700 16/1.4 "Builder Sans"',
                            FontFamily: '"Builder Sans"',
                            FontSize: 16,
                            FontWeight: "700",
                            LetterSpacing: 0,
                            LineHeight: 1.4
                        }
                    },
                    TextFrame: {
                        Spacing: {
                            Bottom: 0,
                            Leading: 12,
                            Top: 0,
                            Trailing: 12
                        }
                    }
                },
                Disabled: {
                    Container: {
                        ContentColor: "rgba(247, 247, 248, 0.5)"
                    }
                },
                Divider: {
                    Container: {
                        BorderWidth: 1
                    }
                },
                HasRoundBottom: {
                    Container: {
                        BorderRadius: {
                            BottomLeading: 8,
                            BottomTrailing: 8
                        }
                    }
                },
                HasRoundTop: {
                    Container: {
                        BorderRadius: {
                            TopLeading: 8,
                            TopTrailing: 8
                        }
                    }
                }
            },
            PlayerCount: {
                Container: {
                    BackgroundColor: "rgba(0, 0, 0, 0)",
                    BorderRadius: 0,
                    Spacing: 8
                }
            },
            PlayerTileSmall: {
                Base: {
                    Container: {
                        Gap: 8,
                        Spacing: {
                            Bottom: 8,
                            Leading: 8,
                            Top: 8,
                            Trailing: 8
                        }
                    },
                    Content: {
                        ContentColor: "rgb(247, 247, 248)",
                        Gap: 2,
                        Typography: {
                            Font: '600 14/1.4 "Builder Sans"',
                            FontFamily: '"Builder Sans"',
                            FontSize: 14,
                            FontWeight: "600",
                            LetterSpacing: 0,
                            LineHeight: 1.4
                        }
                    },
                    Icon: {
                        Size: 16
                    },
                    Image: {
                        BackgroundColor: "rgb(39, 41, 48)",
                        BorderColor: "rgba(208, 217, 251, 0.16)",
                        BorderRadius: 9999,
                        BorderWidth: 3,
                        Size: 96
                    },
                    Presence: {
                        ContentColor: "rgb(213, 215, 221)"
                    },
                    Status: {
                        BackgroundColor: "rgb(57, 197, 130)",
                        BorderColor: "rgb(18, 18, 21)",
                        BorderWidth: 2.5,
                        Size: 16
                    }
                }
            },
            RateCount: {
                ButtonGroup: {
                    Gap: 8
                },
                Container: {
                    BackgroundColor: "rgba(208, 217, 251, 0.16)",
                    BorderRadius: 8,
                    Gap: 8,
                    Spacing: 8
                }
            },
            SelectionCursor: {
                BorderWidth: 3,
                Gradient: {
                    End: "rgb(255, 255, 255)",
                    Start: "rgb(255, 255, 255)"
                },
                Inset: 0,
                Offset: 6
            },
            StatGroup: {
                Gap: 8
            },
            StatItem: {
                Container: {
                    ContentColor: "rgb(188, 190, 200)",
                    Gap: 2
                },
                Icon: {
                    Size: 16
                },
                Label: {
                    Typography: {
                        Font: '400 12/1.4 "Builder Sans"',
                        FontFamily: '"Builder Sans"',
                        FontSize: 12,
                        FontWeight: "400",
                        LetterSpacing: 0,
                        LineHeight: 1.4
                    }
                }
            },
            StatWidget: {
                Container: {
                    ContentColor: "rgb(247, 247, 248)",
                    Gap: 8
                },
                Data: {
                    Typography: {
                        Font: '700 28/1.2 "Builder Sans"',
                        FontFamily: '"Builder Sans"',
                        FontSize: 28,
                        FontWeight: "700",
                        LetterSpacing: -.01,
                        LineHeight: 1.2
                    }
                },
                DataGroup: {
                    Gap: 0
                },
                Icon: {
                    Size: 48
                },
                Label: {
                    Typography: {
                        Font: '700 16/1.4 "Builder Sans"',
                        FontFamily: '"Builder Sans"',
                        FontSize: 16,
                        FontWeight: "700",
                        LetterSpacing: 0,
                        LineHeight: 1.4
                    }
                }
            },
            StateLayer: {
                Base: {
                    BorderWidth: 1
                },
                Darken: {
                    Default: {
                        Color: "rgba(0, 0, 0, 0)"
                    },
                    Disabled: {
                        Color: "rgba(0, 0, 0, 0)"
                    },
                    Hover: {
                        Color: "rgba(27, 37, 75, 0.08)"
                    },
                    Initialize: {
                        Color: "rgba(0, 0, 0, 0)"
                    },
                    Pressed: {
                        Color: "rgba(27, 37, 75, 0.12)"
                    },
                    Selected: {
                        Color: "rgba(0, 0, 0, 0)"
                    },
                    SelectedPressed: {
                        Color: "rgba(27, 37, 75, 0.12)"
                    }
                },
                Inverse: {
                    Default: {
                        Color: "rgba(0, 0, 0, 0)"
                    },
                    Disabled: {
                        Color: "rgba(0, 0, 0, 0)"
                    },
                    Hover: {
                        Color: "rgba(27, 37, 75, 0.08)"
                    },
                    Initialize: {
                        Color: "rgba(0, 0, 0, 0)"
                    },
                    Pressed: {
                        Color: "rgba(27, 37, 75, 0.12)"
                    },
                    Selected: {
                        Color: "rgba(0, 0, 0, 0)"
                    },
                    SelectedPressed: {
                        Color: "rgba(27, 37, 75, 0.12)"
                    }
                },
                Lighten: {
                    Default: {
                        Color: "rgba(255, 255, 255, 0)"
                    },
                    Disabled: {
                        Color: "rgba(255, 255, 255, 0)"
                    },
                    Hover: {
                        Color: "rgba(208, 217, 251, 0.08)"
                    },
                    Initialize: {
                        Color: "rgba(255, 255, 255, 0)"
                    },
                    Pressed: {
                        Color: "rgba(208, 217, 251, 0.12)"
                    },
                    Selected: {
                        Color: "rgba(255, 255, 255, 0)"
                    },
                    SelectedPressed: {
                        Color: "rgba(208, 217, 251, 0.12)"
                    }
                },
                Standard: {
                    Default: {
                        Color: "rgba(255, 255, 255, 0)"
                    },
                    Disabled: {
                        Color: "rgba(255, 255, 255, 0)"
                    },
                    Hover: {
                        Color: "rgba(208, 217, 251, 0.08)"
                    },
                    Initialize: {
                        Color: "rgba(255, 255, 255, 0)"
                    },
                    Pressed: {
                        Color: "rgba(208, 217, 251, 0.12)"
                    },
                    Selected: {
                        Color: "rgba(255, 255, 255, 0)"
                    },
                    SelectedPressed: {
                        Color: "rgba(208, 217, 251, 0.12)"
                    }
                }
            },
            TextField: {
                Base: {
                    Field: {
                        BorderColor: "rgba(208, 217, 251, 0.16)",
                        BorderRadius: 8,
                        Gap: 8,
                        Opacity: 1,
                        Spacing: {
                            Leading: 12,
                            Trailing: 12
                        },
                        Typography: {
                            Font: '400 16/1.4 "Builder Sans"',
                            FontFamily: '"Builder Sans"',
                            FontSize: 16,
                            FontWeight: "400",
                            LetterSpacing: 0,
                            LineHeight: 1.4
                        }
                    },
                    FieldValue: {
                        ContentColor: "rgb(247, 247, 248)"
                    },
                    IconLeading: {
                        ContentColor: "rgb(188, 190, 200)",
                        Size: 16
                    },
                    PlaceholderText: {
                        ContentColor: "rgb(188, 190, 200)"
                    }
                },
                Disabled: {
                    Field: {
                        Opacity: .32
                    }
                },
                Error: {
                    Field: {
                        BorderColor: "rgba(0, 0, 0, 0)"
                    }
                }
            },
            VerticalScrollView: {
                Base: {
                    Handle: {
                        BackgroundColor: "rgba(208, 217, 251, 0.16)",
                        BorderRadius: 9999,
                        ContentColor: "rgb(247, 247, 248)"
                    },
                    Icon: {
                        Size: 36
                    },
                    Track: {
                        Opacity: 0,
                        Spacing: {
                            Bottom: 4,
                            Top: 4
                        }
                    }
                },
                Compact: {
                    Handle: {
                        Width: 2
                    },
                    Track: {
                        Width: 12
                    }
                },
                Gamepad: {
                    Handle: {
                        Width: 16
                    },
                    Track: {
                        Width: 16
                    }
                },
                Wide: {
                    Handle: {
                        Width: 8
                    },
                    Track: {
                        Width: 16
                    }
                }
            },
            VerticalTile: {
                Base: {
                    Container: {
                        Background: "rgb(39, 41, 48)",
                        BorderColor: "rgba(208, 217, 251, 0.16)",
                        BorderRadius: {
                            LeadingBottom: 8,
                            LeadingTop: 8,
                            TrailingBottom: 8,
                            TrailingTop: 8
                        },
                        BorderWidth: 1,
                        DropShadow: {
                            Blur: 8,
                            Color: "rgba(10, 10, 14, 0.75)",
                            X: 0,
                            Y: 4
                        }
                    },
                    ContentBottom: {
                        Spacing: {
                            Bottom: 8,
                            Leading: 8,
                            Top: 8,
                            Trailing: 8
                        }
                    },
                    ContentTop: {
                        Spacing: {
                            Bottom: 0,
                            Leading: 0,
                            Top: 0,
                            Trailing: 0
                        }
                    }
                }
            }
        },
        Config: {
            ColorMode: {
                IsDark: "true",
                IsLight: "false",
                Name: "Dark"
            },
            Text: {
                Font: '"Builder Sans"',
                Interval: 4,
                InverseScale: 1,
                NominalScale: 1,
                Scale: 1
            },
            Theme: {
                IsFoundation: "true",
                IsUIBlox: "false",
                Name: "Foundation"
            },
            UI: {
                Interval: 4,
                Scale: 1,
                StrokeBase: 1
            }
        },
        DarkMode: {
            ActionAlert: {
                Background: "rgba(208, 217, 251, 0.12)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(240, 68, 51)"
            },
            ActionEmphasis: {
                Background: "rgb(51, 95, 255)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(247, 247, 248)"
            },
            ActionLink: {
                Background: "rgba(0, 0, 0, 0)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(247, 247, 248)"
            },
            ActionOverMedia: {
                Background: "rgb(247, 247, 248)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(32, 34, 39)"
            },
            ActionSoftEmphasis: {
                Background: "rgba(51, 95, 255, 0.4)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(235, 241, 255)"
            },
            ActionStandard: {
                Background: "rgba(208, 217, 251, 0.12)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(247, 247, 248)"
            },
            ActionSubEmphasis: {
                Background: "rgb(247, 247, 248)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(32, 34, 39)"
            },
            ActionSubtle: {
                Background: "rgba(0, 0, 0, 0)",
                Border: "rgb(213, 215, 221)",
                Foreground: "rgb(247, 247, 248)"
            },
            ActionUtility: {
                Background: "rgba(0, 0, 0, 0)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(247, 247, 248)"
            },
            Common: {
                Backdrop: "rgba(10, 10, 14, 0.75)",
                HeavyDivider: "rgba(0, 0, 0, 0.5)",
                NavigationBar: "rgb(18, 18, 21)",
                Scrim: "rgba(10, 10, 14, 0.75)",
                Shadow: "rgba(0, 0, 0, 0.5)",
                Shimmer: "rgba(208, 217, 251, 0.12)"
            },
            Content: {
                Default: "rgb(213, 215, 221)",
                Emphasis: "rgb(247, 247, 248)",
                Link: "rgb(82, 139, 255)",
                Muted: "rgb(188, 190, 200)"
            },
            None: "rgba(0, 0, 0, 0)",
            OverMedia: {
                OverMedia_0: "rgba(18, 18, 21, 0.92)",
                OverMedia_100: "rgba(25, 26, 31, 0.92)",
                OverMedia_200: "rgba(32, 34, 39, 0.92)",
                OverMedia_300: "rgba(39, 41, 48, 0.92)"
            },
            Selection: {
                End: "rgb(255, 255, 255)",
                Start: "rgb(255, 255, 255)"
            },
            Shift: {
                Shift_100: "rgba(208, 217, 251, 0.04)",
                Shift_200: "rgba(208, 217, 251, 0.08)",
                Shift_300: "rgba(208, 217, 251, 0.12)",
                Shift_400: "rgba(208, 217, 251, 0.16)"
            },
            State: {
                Hover: "rgba(208, 217, 251, 0.08)",
                Idle: "rgba(255, 255, 255, 0)",
                Press: "rgba(208, 217, 251, 0.12)"
            },
            Stroke: {
                Default: "rgba(208, 217, 251, 0.12)",
                Emphasis: "rgba(208, 217, 251, 0.16)",
                Muted: "rgba(208, 217, 251, 0.08)"
            },
            Surface: {
                Surface_0: "rgb(18, 18, 21)",
                Surface_100: "rgb(25, 26, 31)",
                Surface_200: "rgb(32, 34, 39)",
                Surface_300: "rgb(39, 41, 48)"
            },
            System: {
                Alert: "rgb(223, 40, 31)",
                Contrast: "rgb(247, 247, 248)",
                Emphasis: "rgb(51, 95, 255)",
                Neutral: "rgb(188, 190, 200)",
                Success: "rgb(57, 197, 130)",
                Warning: "rgb(242, 186, 42)"
            }
        },
        Ease: {
            ExpressiveIn: {
                Bezier: "cubic-bezier(0.25, 0, 0.5, -1)",
                Raw: [.25, 0, .5, -1]
            },
            ExpressiveOut: {
                Bezier: "cubic-bezier(0.25, 1.5, 0.5, 1)",
                Raw: [.25, 1.5, .5, 1]
            },
            Linear: {
                Bezier: "cubic-bezier(0, 0, 1, 1)",
                Raw: [0, 0, 1, 1]
            },
            StandardIn: {
                Bezier: "cubic-bezier(0.8, 0, 0.4, 1)",
                Raw: [.8, 0, .4, 1]
            },
            StandardOut: {
                Bezier: "cubic-bezier(0.2, 0, 0, 1)",
                Raw: [.2, 0, 0, 1]
            }
        },
        FontSize: {
            FontSize_200: 8,
            FontSize_250: 10,
            FontSize_300: 12,
            FontSize_350: 14,
            FontSize_400: 16,
            FontSize_500: 20,
            FontSize_600: 24,
            FontSize_700: 28,
            FontSize_800: 32,
            FontSize_900: 36,
            FontSize_1000: 40,
            FontSize_1100: 44,
            FontSize_1200: 48,
            FontSize_1300: 52,
            FontSize_1400: 56,
            FontSize_1500: 60,
            FontSize_1600: 64,
            FontSize_1700: 68,
            FontSize_1800: 72,
            FontSize_1900: 76,
            FontSize_2000: 80,
            FontSize_2100: 84,
            FontSize_2200: 88,
            FontSize_2300: 92,
            FontSize_2400: 96,
            FontSize_2500: 100,
            FontSize_2600: 104,
            FontSize_2700: 108,
            FontSize_2800: 112,
            FontSize_2900: 116,
            FontSize_3000: 120
        },
        FontWeight: {
            FontWeight_300: "300",
            FontWeight_400: "400",
            FontWeight_500: "500",
            FontWeight_600: "600",
            FontWeight_700: "700",
            FontWeight_800: "800"
        },
        Gap: {
            Large: 16,
            Medium: 12,
            None: 0,
            Small: 8,
            XLarge: 20,
            XSmall: 4,
            XXLarge: 24,
            XXSmall: 2
        },
        Global: {
            Color: {
                Alabaster: "rgb(247, 247, 248)",
                Ash: "rgb(230, 231, 234)",
                Black: "rgb(0, 0, 0)",
                Blue: "rgb(51, 95, 255)",
                Carbon: "rgb(25, 26, 31)",
                Chalk: "rgb(213, 215, 221)",
                Flint: "rgb(39, 41, 48)",
                Graphite: "rgb(73, 77, 90)",
                Green: "rgb(57, 197, 130)",
                None: "rgba(0, 0, 0, 0)",
                Obsidian: "rgb(18, 18, 21)",
                Pumice: "rgb(188, 190, 200)",
                Red: "rgb(223, 40, 31)",
                Slate: "rgb(32, 34, 39)",
                Smoke: "rgb(53, 55, 65)",
                White: "rgb(255, 255, 255)"
            },
            Family: {
                Standard: '""Builder Sans""'
            },
            FontSize_25: 10,
            FontSize_50: 12,
            FontSize_75: 14,
            FontSize_100: 16,
            FontSize_200: 20,
            FontSize_300: 24,
            FontSize_400: 28,
            FontSize_500: 34,
            FontSize_600: 40,
            FontSize_700: 48,
            FontSize_800: 58,
            FontSize_900: 68,
            FontSize_1000: 82,
            LetterSpacing: {
                Default: 0
            },
            LineHeight_100: 1,
            LineHeight_200: 1.2,
            LineHeight_300: 1.3,
            LineHeight_400: 1.4,
            Opacity_0: 0,
            Opacity_8: .08,
            Opacity_12: .12,
            Opacity_16: .16,
            Opacity_32: .32,
            Opacity_68: .68,
            Opacity_84: .84,
            Opacity_88: .88,
            Opacity_92: .92,
            Opacity_100: 1,
            Size_0: 0,
            Size_25: 2,
            Size_50: 4,
            Size_75: 6,
            Size_100: 8,
            Size_150: 12,
            Size_200: 16,
            Size_250: 20,
            Size_300: 24,
            Size_350: 28,
            Size_400: 32,
            Size_450: 36,
            Size_500: 40,
            Size_600: 48,
            Size_700: 56,
            Size_800: 64,
            Size_900: 72,
            Size_1000: 80,
            Size_1100: 88,
            Size_1200: 96,
            Size_1300: 104,
            Size_1400: 112,
            Space_0: 0,
            Space_25: 2,
            Space_50: 4,
            Space_75: 6,
            Space_100: 8,
            Space_150: 12,
            Space_200: 16,
            Space_250: 20,
            Space_300: 24,
            Space_400: 32,
            Space_500: 40,
            Space_600: 48,
            Space_800: 64,
            Space_1000: 80,
            Stroke_50: .5,
            Stroke_100: 1,
            Stroke_150: 1.5,
            Stroke_200: 2,
            Stroke_250: 2.5,
            Stroke_300: 3,
            Stroke_400: 4,
            Weight_300: "300",
            Weight_400: "400",
            Weight_600: "500",
            Weight_700: "700",
            Weight_900: "800"
        },
        Gutter: {
            Large: 16,
            Medium: 12,
            None: 0,
            Small: 8,
            XLarge: 20,
            XXLarge: 24
        },
        IconSize: {
            Large: 24,
            Medium: 20,
            Small: 16,
            XLarge: 28,
            XSmall: 12
        },
        InputSize: {
            Large: 48,
            Medium: 40,
            Small: 32,
            XSmall: 24
        },
        Inverse: {
            ActionAlert: {
                Background: "rgba(27, 37, 75, 0.12)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(217, 28, 21)"
            },
            ActionEmphasis: {
                Background: "rgb(51, 95, 255)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(247, 247, 248)"
            },
            ActionLink: {
                Background: "rgba(0, 0, 0, 0)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(32, 34, 39)"
            },
            ActionOverMedia: {
                Background: "rgb(32, 34, 39)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(247, 247, 248)"
            },
            ActionSoftEmphasis: {
                Background: "rgba(51, 95, 255, 0.3)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(0, 20, 92)"
            },
            ActionStandard: {
                Background: "rgba(27, 37, 75, 0.12)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(32, 34, 39)"
            },
            ActionSubEmphasis: {
                Background: "rgb(32, 34, 39)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(247, 247, 248)"
            },
            ActionSubtle: {
                Background: "rgba(0, 0, 0, 0)",
                Border: "rgb(73, 77, 90)",
                Foreground: "rgb(32, 34, 39)"
            },
            ActionUtility: {
                Background: "rgba(0, 0, 0, 0)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(32, 34, 39)"
            },
            Common: {
                Backdrop: "rgba(10, 10, 14, 0.5)",
                HeavyDivider: "rgba(27, 37, 75, 0.04)",
                NavigationBar: "rgb(255, 255, 255)",
                Scrim: "rgba(10, 10, 14, 0.5)",
                Shadow: "rgba(0, 0, 0, 0.5)",
                Shimmer: "rgba(27, 37, 75, 0.12)"
            },
            Content: {
                Default: "rgb(73, 77, 90)",
                Emphasis: "rgb(32, 34, 39)",
                Link: "rgb(20, 70, 255)",
                Muted: "rgb(106, 111, 129)"
            },
            None: "rgba(0, 0, 0, 0)",
            OverMedia: {
                OverMedia_0: "rgba(255, 255, 255, 0.92)",
                OverMedia_100: "rgba(247, 247, 248, 0.92)",
                OverMedia_200: "rgba(255, 255, 255, 0.92)",
                OverMedia_300: "rgba(247, 247, 248, 0.92)"
            },
            Selection: {
                End: "rgb(51, 95, 255)",
                Start: "rgb(51, 95, 255)"
            },
            Shift: {
                Shift_100: "rgba(27, 37, 75, 0.04)",
                Shift_200: "rgba(27, 37, 75, 0.08)",
                Shift_300: "rgba(27, 37, 75, 0.12)",
                Shift_400: "rgba(27, 37, 75, 0.16)"
            },
            State: {
                Hover: "rgba(27, 37, 75, 0.08)",
                Idle: "rgba(0, 0, 0, 0)",
                Press: "rgba(27, 37, 75, 0.12)"
            },
            Stroke: {
                Default: "rgba(27, 37, 75, 0.12)",
                Emphasis: "rgba(27, 37, 75, 0.16)",
                Muted: "rgba(27, 37, 75, 0.08)"
            },
            Surface: {
                Surface_0: "rgb(255, 255, 255)",
                Surface_100: "rgb(247, 247, 248)",
                Surface_200: "rgb(255, 255, 255)",
                Surface_300: "rgb(247, 247, 248)"
            },
            System: {
                Alert: "rgb(223, 40, 31)",
                Contrast: "rgb(32, 34, 39)",
                Emphasis: "rgb(51, 95, 255)",
                Neutral: "rgb(73, 77, 90)",
                Success: "rgb(57, 197, 130)",
                Warning: "rgb(242, 186, 42)"
            }
        },
        LetterSpacing: {
            Default: 0,
            Loose: .01,
            Tight: -.01
        },
        LightMode: {
            ActionAlert: {
                Background: "rgba(27, 37, 75, 0.12)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(217, 28, 21)"
            },
            ActionEmphasis: {
                Background: "rgb(51, 95, 255)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(247, 247, 248)"
            },
            ActionLink: {
                Background: "rgba(0, 0, 0, 0)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(32, 34, 39)"
            },
            ActionOverMedia: {
                Background: "rgb(32, 34, 39)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(247, 247, 248)"
            },
            ActionSoftEmphasis: {
                Background: "rgba(51, 95, 255, 0.3)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(0, 20, 92)"
            },
            ActionStandard: {
                Background: "rgba(27, 37, 75, 0.12)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(32, 34, 39)"
            },
            ActionSubEmphasis: {
                Background: "rgb(32, 34, 39)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(247, 247, 248)"
            },
            ActionSubtle: {
                Background: "rgba(0, 0, 0, 0)",
                Border: "rgb(73, 77, 90)",
                Foreground: "rgb(32, 34, 39)"
            },
            ActionUtility: {
                Background: "rgba(0, 0, 0, 0)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(32, 34, 39)"
            },
            Common: {
                Backdrop: "rgba(10, 10, 14, 0.5)",
                HeavyDivider: "rgba(27, 37, 75, 0.04)",
                NavigationBar: "rgb(255, 255, 255)",
                Scrim: "rgba(10, 10, 14, 0.5)",
                Shadow: "rgba(0, 0, 0, 0.5)",
                Shimmer: "rgba(27, 37, 75, 0.12)"
            },
            Content: {
                Default: "rgb(73, 77, 90)",
                Emphasis: "rgb(32, 34, 39)",
                Link: "rgb(20, 70, 255)",
                Muted: "rgb(106, 111, 129)"
            },
            None: "rgba(0, 0, 0, 0)",
            OverMedia: {
                OverMedia_0: "rgba(255, 255, 255, 0.92)",
                OverMedia_100: "rgba(247, 247, 248, 0.92)",
                OverMedia_200: "rgba(255, 255, 255, 0.92)",
                OverMedia_300: "rgba(247, 247, 248, 0.92)"
            },
            Selection: {
                End: "rgb(51, 95, 255)",
                Start: "rgb(51, 95, 255)"
            },
            Shift: {
                Shift_100: "rgba(27, 37, 75, 0.04)",
                Shift_200: "rgba(27, 37, 75, 0.08)",
                Shift_300: "rgba(27, 37, 75, 0.12)",
                Shift_400: "rgba(27, 37, 75, 0.16)"
            },
            State: {
                Hover: "rgba(27, 37, 75, 0.08)",
                Idle: "rgba(0, 0, 0, 0)",
                Press: "rgba(27, 37, 75, 0.12)"
            },
            Stroke: {
                Default: "rgba(27, 37, 75, 0.12)",
                Emphasis: "rgba(27, 37, 75, 0.16)",
                Muted: "rgba(27, 37, 75, 0.08)"
            },
            Surface: {
                Surface_0: "rgb(255, 255, 255)",
                Surface_100: "rgb(247, 247, 248)",
                Surface_200: "rgb(255, 255, 255)",
                Surface_300: "rgb(247, 247, 248)"
            },
            System: {
                Alert: "rgb(223, 40, 31)",
                Contrast: "rgb(32, 34, 39)",
                Emphasis: "rgb(51, 95, 255)",
                Neutral: "rgb(73, 77, 90)",
                Success: "rgb(57, 197, 130)",
                Warning: "rgb(242, 186, 42)"
            }
        },
        LineHeight: {
            LineHeight_100: 1,
            LineHeight_120: 1.2,
            LineHeight_130: 1.3,
            LineHeight_140: 1.4
        },
        Margin: {
            Large: 48,
            Medium: 24,
            None: 0,
            Small: 20
        },
        Padding: {
            Large: 16,
            Medium: 12,
            None: 0,
            Small: 8,
            XLarge: 20,
            XSmall: 4,
            XXLarge: 24,
            XXSmall: 2
        },
        Platform: {
            Base: 4,
            Rem: 8,
            Scale: 1
        },
        Radius: {
            Circle: 9999,
            Large: 16,
            Medium: 8,
            None: 0,
            Small: 4,
            XSmall: 2
        },
        Semantic: {
            Color: {
                Action: {
                    Alert: {
                        Background: "rgba(208, 217, 251, 0.12)",
                        Border: "rgba(0, 0, 0, 0)",
                        Content: "rgb(240, 68, 51)"
                    },
                    Primary: {
                        Background: "rgb(247, 247, 248)",
                        Border: "rgba(0, 0, 0, 0)",
                        Content: "rgb(32, 34, 39)"
                    },
                    PrimaryBrand: {
                        Background: "rgb(51, 95, 255)",
                        Border: "rgba(0, 0, 0, 0)",
                        Content: "rgb(247, 247, 248)"
                    },
                    Secondary: {
                        Background: "rgba(0, 0, 0, 0)",
                        Border: "rgb(213, 215, 221)",
                        Content: "rgb(247, 247, 248)"
                    },
                    Subtle: {
                        Background: "rgba(0, 0, 0, 0)",
                        Border: "rgba(0, 0, 0, 0)",
                        Content: "rgb(247, 247, 248)"
                    }
                },
                Background: {
                    Contrast: "rgb(25, 26, 31)",
                    Default: "rgb(18, 18, 21)",
                    Muted: "rgb(32, 34, 39)",
                    OnHover: "rgba(208, 217, 251, 0.08)",
                    OnPress: "rgba(208, 217, 251, 0.12)"
                },
                BackgroundUi: {
                    Contrast: "rgba(18, 18, 21, 0.92)",
                    Default: "rgb(39, 41, 48)"
                },
                Common: {
                    Alert: "rgb(223, 40, 31)",
                    Badge: "rgb(247, 247, 248)",
                    BadgeContent: "rgb(32, 34, 39)",
                    Divider: "rgba(208, 217, 251, 0.16)",
                    DropShadow: "rgba(0, 0, 0, 0.5)",
                    NavigationBar: "rgb(18, 18, 21)",
                    Offline: "rgb(188, 190, 200)",
                    Online: "rgb(57, 197, 130)",
                    Overlay: "rgba(10, 10, 14, 0.75)",
                    Placeholder: "rgba(208, 217, 251, 0.12)",
                    Success: "rgb(57, 197, 130)"
                },
                Focus: {
                    End: "rgb(255, 255, 255)",
                    Gradient: "rgb(255, 255, 255)",
                    Start: "rgb(255, 255, 255)"
                },
                Icon: {
                    Default: "rgb(213, 215, 221)",
                    Emphasis: "rgb(247, 247, 248)",
                    OnHover: "rgb(247, 247, 248)"
                },
                State: {
                    Darken: {
                        Default: "rgba(0, 0, 0, 0)",
                        Hover: "rgba(27, 37, 75, 0.08)",
                        Pressed: "rgba(27, 37, 75, 0.12)"
                    },
                    Inverse: {
                        Default: "rgba(0, 0, 0, 0)",
                        Hover: "rgba(27, 37, 75, 0.08)",
                        Pressed: "rgba(27, 37, 75, 0.12)"
                    },
                    Lighten: {
                        Default: "rgba(255, 255, 255, 0)",
                        Hover: "rgba(208, 217, 251, 0.08)",
                        Pressed: "rgba(208, 217, 251, 0.12)"
                    },
                    Standard: {
                        Default: "rgba(255, 255, 255, 0)",
                        Hover: "rgba(208, 217, 251, 0.08)",
                        Pressed: "rgba(208, 217, 251, 0.12)"
                    }
                },
                Text: {
                    Default: "rgb(213, 215, 221)",
                    Emphasis: "rgb(247, 247, 248)",
                    Inverse: "rgb(73, 77, 90)",
                    Link: "rgb(82, 139, 255)",
                    Muted: "rgb(188, 190, 200)"
                },
                Ui: {
                    Default: "rgba(208, 217, 251, 0.08)",
                    Emphasis: "rgba(208, 217, 251, 0.16)",
                    Muted: "rgba(208, 217, 251, 0.04)"
                }
            },
            Icon: {
                Size: {
                    Large: 48,
                    Medium: 36,
                    Small: 16,
                    XLarge: 96,
                    XXLarge: 192
                }
            },
            Offset: {
                Focus: {
                    Inset: 0,
                    Standard: 6
                }
            },
            Opacity: {
                State: {
                    Darken: {
                        Hover: .12,
                        Pressed: .2
                    },
                    Lighten: {
                        Hover: .12,
                        Pressed: .2
                    }
                }
            },
            Radius: {
                Circle: 9999,
                Large: 12,
                Medium: 8,
                None: 0,
                Small: 4,
                XLarge: 16
            },
            Stroke: {
                Focus: 3,
                Input: 1
            },
            Typography: {
                Body: {
                    Font: '400 16/1.4 "Builder Sans"',
                    FontFamily: '"Builder Sans"',
                    FontSize: 16,
                    FontWeight: "400",
                    LetterSpacing: 0,
                    LineHeight: 1.4
                },
                CaptionBody: {
                    Font: '400 12/1.4 "Builder Sans"',
                    FontFamily: '"Builder Sans"',
                    FontSize: 12,
                    FontWeight: "400",
                    LetterSpacing: 0,
                    LineHeight: 1.4
                },
                CaptionHeader: {
                    Font: '600 14/1.4 "Builder Sans"',
                    FontFamily: '"Builder Sans"',
                    FontSize: 14,
                    FontWeight: "600",
                    LetterSpacing: 0,
                    LineHeight: 1.4
                },
                Footer: {
                    Font: '600 10/1.4 "Builder Sans"',
                    FontFamily: '"Builder Sans"',
                    FontSize: 10,
                    FontWeight: "600",
                    LetterSpacing: 0,
                    LineHeight: 1.4
                },
                Header: {
                    Font: '700 20/1.2 "Builder Sans"',
                    FontFamily: '"Builder Sans"',
                    FontSize: 20,
                    FontWeight: "700",
                    LetterSpacing: -.01,
                    LineHeight: 1.2
                },
                Subheader: {
                    Font: '700 16/1.4 "Builder Sans"',
                    FontFamily: '"Builder Sans"',
                    FontSize: 16,
                    FontWeight: "700",
                    LetterSpacing: 0,
                    LineHeight: 1.4
                },
                Title: {
                    Font: '700 28/1.2 "Builder Sans"',
                    FontFamily: '"Builder Sans"',
                    FontSize: 28,
                    FontWeight: "700",
                    LetterSpacing: -.01,
                    LineHeight: 1.2
                }
            }
        },
        Size: {
            Size_0: 0,
            Size_50: 2,
            Size_100: 4,
            Size_150: 6,
            Size_200: 8,
            Size_250: 10,
            Size_300: 12,
            Size_350: 14,
            Size_400: 16,
            Size_500: 20,
            Size_600: 24,
            Size_700: 28,
            Size_800: 32,
            Size_900: 36,
            Size_1000: 40,
            Size_1100: 44,
            Size_1200: 48,
            Size_1300: 52,
            Size_1400: 56,
            Size_1500: 60,
            Size_1600: 64,
            Size_1700: 68,
            Size_1800: 72,
            Size_1900: 76,
            Size_2000: 80,
            Size_2100: 84,
            Size_2200: 88,
            Size_2300: 92,
            Size_2400: 96,
            Size_2500: 100,
            Size_2600: 104,
            Size_2700: 108,
            Size_2800: 112,
            Size_2900: 116,
            Size_3000: 120
        },
        Stroke: {
            None: 0,
            Standard: 1,
            Thick: 1.5,
            Thicker: 3,
            Thin: .5
        },
        Time: {
            Time_50: .05,
            Time_100: .1,
            Time_200: .2,
            Time_300: .3,
            Time_400: .4,
            Time_500: .5,
            Time_600: .6,
            Time_700: .7,
            Time_800: .8,
            Time_900: .9,
            Time_1000: 1
        },
        ToggleSize: {
            Large: 28,
            Medium: 24,
            Small: 20,
            XSmall: 16
        },
        Typography: {
            BodyLarge: {
                Font: '400 16/1.4 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 16,
                FontWeight: "400",
                LetterSpacing: 0,
                LineHeight: 1.4
            },
            BodyMedium: {
                Font: '400 14/1.4 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 14,
                FontWeight: "400",
                LetterSpacing: 0,
                LineHeight: 1.4
            },
            BodySmall: {
                Font: '400 12/1.4 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 12,
                FontWeight: "400",
                LetterSpacing: 0,
                LineHeight: 1.4
            },
            CaptionLarge: {
                Font: '600 14/1.4 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 14,
                FontWeight: "600",
                LetterSpacing: 0,
                LineHeight: 1.4
            },
            CaptionMedium: {
                Font: '600 12/1.4 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 12,
                FontWeight: "600",
                LetterSpacing: 0,
                LineHeight: 1.4
            },
            CaptionSmall: {
                Font: '600 10/1.4 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 10,
                FontWeight: "600",
                LetterSpacing: 0,
                LineHeight: 1.4
            },
            DisplayLarge: {
                Font: '700 80/1.2 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 80,
                FontWeight: "700",
                LetterSpacing: -.01,
                LineHeight: 1.2
            },
            DisplayMedium: {
                Font: '700 56/1.2 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 56,
                FontWeight: "700",
                LetterSpacing: -.01,
                LineHeight: 1.2
            },
            DisplaySmall: {
                Font: '700 40/1.2 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 40,
                FontWeight: "700",
                LetterSpacing: -.01,
                LineHeight: 1.2
            },
            HeadingLarge: {
                Font: '700 28/1.2 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 28,
                FontWeight: "700",
                LetterSpacing: -.01,
                LineHeight: 1.2
            },
            HeadingMedium: {
                Font: '700 24/1.2 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 24,
                FontWeight: "700",
                LetterSpacing: -.01,
                LineHeight: 1.2
            },
            HeadingSmall: {
                Font: '700 20/1.2 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 20,
                FontWeight: "700",
                LetterSpacing: -.01,
                LineHeight: 1.2
            },
            LabelLarge: {
                Font: '600 16/1 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 16,
                FontWeight: "600",
                LetterSpacing: 0,
                LineHeight: 1
            },
            LabelMedium: {
                Font: '600 14/1 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 14,
                FontWeight: "600",
                LetterSpacing: 0,
                LineHeight: 1
            },
            LabelSmall: {
                Font: '600 12/1 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 12,
                FontWeight: "600",
                LetterSpacing: 0,
                LineHeight: 1
            },
            TitleLarge: {
                Font: '700 16/1.4 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 16,
                FontWeight: "700",
                LetterSpacing: 0,
                LineHeight: 1.4
            },
            TitleMedium: {
                Font: '700 14/1.4 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 14,
                FontWeight: "700",
                LetterSpacing: 0,
                LineHeight: 1.4
            },
            TitleSmall: {
                Font: '700 12/1.4 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 12,
                FontWeight: "700",
                LetterSpacing: 0,
                LineHeight: 1.4
            }
        }
    };
    var B, C, D, E, F = {};
    Object.defineProperty(F, "__esModule", {
        value: !0
    }), F.TokensLight = void 0, F.TokensLight = {
        Color: {
            ActionAlert: {
                Background: "rgba(27, 37, 75, 0.12)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(217, 28, 21)"
            },
            ActionEmphasis: {
                Background: "rgb(51, 95, 255)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(247, 247, 248)"
            },
            ActionLink: {
                Background: "rgba(0, 0, 0, 0)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(32, 34, 39)"
            },
            ActionOverMedia: {
                Background: "rgb(32, 34, 39)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(247, 247, 248)"
            },
            ActionSoftEmphasis: {
                Background: "rgba(51, 95, 255, 0.3)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(0, 20, 92)"
            },
            ActionStandard: {
                Background: "rgba(27, 37, 75, 0.12)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(32, 34, 39)"
            },
            ActionSubEmphasis: {
                Background: "rgb(32, 34, 39)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(247, 247, 248)"
            },
            ActionSubtle: {
                Background: "rgba(0, 0, 0, 0)",
                Border: "rgb(73, 77, 90)",
                Foreground: "rgb(32, 34, 39)"
            },
            ActionUtility: {
                Background: "rgba(0, 0, 0, 0)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(32, 34, 39)"
            },
            Common: {
                Backdrop: "rgba(10, 10, 14, 0.5)",
                HeavyDivider: "rgba(27, 37, 75, 0.04)",
                NavigationBar: "rgb(255, 255, 255)",
                Scrim: "rgba(10, 10, 14, 0.5)",
                Shadow: "rgba(0, 0, 0, 0.5)",
                Shimmer: "rgba(27, 37, 75, 0.12)"
            },
            Content: {
                Default: "rgb(73, 77, 90)",
                Emphasis: "rgb(32, 34, 39)",
                Link: "rgb(20, 70, 255)",
                Muted: "rgb(106, 111, 129)"
            },
            Extended: {
                Black: {
                    Black_0: "rgba(0, 0, 0, 0)",
                    Black_03: "rgba(0, 0, 0, 0.03)",
                    Black_05: "rgba(0, 0, 0, 0.05)",
                    Black_10: "rgba(0, 0, 0, 0.1)",
                    Black_15: "rgba(0, 0, 0, 0.15)",
                    Black_20: "rgba(0, 0, 0, 0.2)",
                    Black_30: "rgba(0, 0, 0, 0.3)",
                    Black_40: "rgba(0, 0, 0, 0.4)",
                    Black_50: "rgba(0, 0, 0, 0.5)",
                    Black_60: "rgba(0, 0, 0, 0.6)",
                    Black_70: "rgba(0, 0, 0, 0.7)",
                    Black_80: "rgba(0, 0, 0, 0.8)",
                    Black_85: "rgba(0, 0, 0, 0.85)",
                    Black_90: "rgba(0, 0, 0, 0.9)",
                    Black_95: "rgba(0, 0, 0, 0.95)",
                    Black_97: "rgba(0, 0, 0, 0.97)",
                    Black_100: "rgb(0, 0, 0)"
                },
                Blue: {
                    Blue_100: "rgb(235, 241, 255)",
                    Blue_200: "rgb(204, 221, 255)",
                    Blue_300: "rgb(173, 201, 255)",
                    Blue_400: "rgb(143, 180, 255)",
                    Blue_500: "rgb(112, 160, 255)",
                    Blue_600: "rgb(82, 139, 255)",
                    Blue_700: "rgb(51, 95, 255)",
                    Blue_800: "rgb(20, 70, 255)",
                    Blue_900: "rgb(0, 53, 245)",
                    Blue_1000: "rgb(0, 45, 214)",
                    Blue_1100: "rgb(0, 39, 184)",
                    Blue_1200: "rgb(0, 34, 153)",
                    Blue_1300: "rgb(0, 27, 122)",
                    Blue_1400: "rgb(0, 20, 92)"
                },
                Gray: {
                    Gray_100: "rgb(247, 247, 248)",
                    Gray_200: "rgb(238, 239, 241)",
                    Gray_300: "rgb(230, 231, 234)",
                    Gray_400: "rgb(213, 215, 221)",
                    Gray_500: "rgb(188, 190, 200)",
                    Gray_600: "rgb(106, 111, 129)",
                    Gray_700: "rgb(73, 77, 90)",
                    Gray_800: "rgb(53, 55, 65)",
                    Gray_900: "rgb(39, 41, 48)",
                    Gray_1000: "rgb(32, 34, 39)",
                    Gray_1100: "rgb(25, 26, 31)",
                    Gray_1200: "rgb(18, 18, 21)"
                },
                Green: {
                    Green_100: "rgb(208, 251, 227)",
                    Green_200: "rgb(176, 246, 208)",
                    Green_300: "rgb(142, 233, 182)",
                    Green_400: "rgb(101, 215, 157)",
                    Green_500: "rgb(57, 197, 130)",
                    Green_600: "rgb(29, 177, 106)",
                    Green_700: "rgb(12, 155, 90)",
                    Green_800: "rgb(1, 133, 75)",
                    Green_900: "rgb(2, 114, 64)",
                    Green_1000: "rgb(1, 95, 53)",
                    Green_1100: "rgb(0, 74, 41)",
                    Green_1200: "rgb(1, 56, 31)",
                    Green_1300: "rgb(10, 38, 18)",
                    Green_1400: "rgb(0, 22, 12)"
                },
                Magenta: {
                    Magenta_100: "rgb(253, 232, 249)",
                    Magenta_200: "rgb(253, 221, 253)",
                    Magenta_300: "rgb(245, 200, 252)",
                    Magenta_400: "rgb(239, 170, 250)",
                    Magenta_500: "rgb(232, 139, 248)",
                    Magenta_600: "rgb(223, 106, 247)",
                    Magenta_700: "rgb(213, 64, 245)",
                    Magenta_800: "rgb(192, 10, 232)",
                    Magenta_900: "rgb(165, 14, 200)",
                    Magenta_1000: "rgb(138, 12, 167)",
                    Magenta_1100: "rgb(110, 7, 133)",
                    Magenta_1200: "rgb(84, 4, 103)",
                    Magenta_1300: "rgb(60, 2, 74)",
                    Magenta_1400: "rgb(35, 4, 42)"
                },
                Orange: {
                    Orange_100: "rgb(253, 232, 216)",
                    Orange_200: "rgb(252, 222, 199)",
                    Orange_300: "rgb(251, 206, 174)",
                    Orange_400: "rgb(251, 178, 134)",
                    Orange_500: "rgb(250, 148, 90)",
                    Orange_600: "rgb(245, 118, 48)",
                    Orange_700: "rgb(220, 100, 35)",
                    Orange_800: "rgb(192, 80, 20)",
                    Orange_900: "rgb(169, 67, 11)",
                    Orange_1000: "rgb(144, 51, 0)",
                    Orange_1100: "rgb(115, 40, 0)",
                    Orange_1200: "rgb(87, 30, 0)",
                    Orange_1300: "rgb(60, 21, 0)",
                    Orange_1400: "rgb(33, 13, 1)"
                },
                Pink: {
                    Pink_100: "rgb(255, 230, 242)",
                    Pink_200: "rgb(254, 220, 236)",
                    Pink_300: "rgb(250, 202, 224)",
                    Pink_400: "rgb(247, 173, 207)",
                    Pink_500: "rgb(243, 143, 184)",
                    Pink_600: "rgb(238, 114, 161)",
                    Pink_700: "rgb(231, 78, 144)",
                    Pink_800: "rgb(205, 55, 123)",
                    Pink_900: "rgb(180, 43, 106)",
                    Pink_1000: "rgb(153, 29, 88)",
                    Pink_1100: "rgb(99, 3, 53)",
                    Pink_1200: "rgb(99, 3, 53)",
                    Pink_1300: "rgb(70, 4, 36)",
                    Pink_1400: "rgb(43, 2, 21)"
                },
                Purple: {
                    Purple_100: "rgb(241, 231, 255)",
                    Purple_200: "rgb(233, 222, 251)",
                    Purple_300: "rgb(226, 206, 253)",
                    Purple_400: "rgb(212, 181, 252)",
                    Purple_500: "rgb(197, 156, 249)",
                    Purple_600: "rgb(182, 130, 247)",
                    Purple_700: "rgb(167, 102, 245)",
                    Purple_800: "rgb(147, 72, 240)",
                    Purple_900: "rgb(130, 46, 231)",
                    Purple_1000: "rgb(108, 33, 198)",
                    Purple_1100: "rgb(86, 20, 165)",
                    Purple_1200: "rgb(65, 8, 134)",
                    Purple_1300: "rgb(45, 4, 96)",
                    Purple_1400: "rgb(28, 2, 59)"
                },
                Red: {
                    Red_100: "rgb(255, 234, 233)",
                    Red_200: "rgb(255, 223, 222)",
                    Red_300: "rgb(247, 205, 203)",
                    Red_400: "rgb(243, 178, 174)",
                    Red_500: "rgb(238, 151, 145)",
                    Red_600: "rgb(235, 121, 115)",
                    Red_700: "rgb(231, 87, 80)",
                    Red_800: "rgb(223, 40, 31)",
                    Red_900: "rgb(197, 18, 10)",
                    Red_1000: "rgb(164, 17, 9)",
                    Red_1100: "rgb(131, 15, 7)",
                    Red_1200: "rgb(100, 12, 5)",
                    Red_1300: "rgb(71, 8, 4)",
                    Red_1400: "rgb(40, 6, 3)"
                },
                Turquoise: {
                    Turquoise_100: "rgb(200, 246, 255)",
                    Turquoise_200: "rgb(163, 239, 254)",
                    Turquoise_300: "rgb(126, 229, 248)",
                    Turquoise_400: "rgb(92, 210, 232)",
                    Turquoise_500: "rgb(57, 189, 216)",
                    Turquoise_600: "rgb(22, 169, 199)",
                    Turquoise_700: "rgb(4, 148, 178)",
                    Turquoise_800: "rgb(18, 125, 152)",
                    Turquoise_900: "rgb(5, 108, 130)",
                    Turquoise_1000: "rgb(5, 90, 106)",
                    Turquoise_1100: "rgb(4, 71, 84)",
                    Turquoise_1200: "rgb(2, 53, 63)",
                    Turquoise_1300: "rgb(2, 37, 44)",
                    Turquoise_1400: "rgb(2, 20, 24)"
                },
                White: {
                    White_0: "rgba(255, 255, 255, 0)",
                    White_03: "rgba(255, 255, 255, 0.03)",
                    White_05: "rgba(255, 255, 255, 0.05)",
                    White_10: "rgba(255, 255, 255, 0.1)",
                    White_15: "rgba(255, 255, 255, 0.15)",
                    White_20: "rgba(255, 255, 255, 0.2)",
                    White_30: "rgba(255, 255, 255, 0.3)",
                    White_40: "rgba(255, 255, 255, 0.4)",
                    White_50: "rgba(255, 255, 255, 0.5)",
                    White_60: "rgba(255, 255, 255, 0.6)",
                    White_70: "rgba(255, 255, 255, 0.7)",
                    White_80: "rgba(255, 255, 255, 0.8)",
                    White_85: "rgba(255, 255, 255, 0.85)",
                    White_90: "rgba(255, 255, 255, 0.9)",
                    White_95: "rgba(255, 255, 255, 0.95)",
                    White_97: "rgba(255, 255, 255, 0.97)",
                    White_100: "rgb(255, 255, 255)"
                },
                Yellow: {
                    Yellow_100: "rgb(253, 236, 193)",
                    Yellow_200: "rgb(250, 228, 170)",
                    Yellow_300: "rgb(247, 210, 115)",
                    Yellow_400: "rgb(242, 186, 42)",
                    Yellow_500: "rgb(219, 166, 31)",
                    Yellow_600: "rgb(196, 147, 21)",
                    Yellow_700: "rgb(174, 128, 11)",
                    Yellow_800: "rgb(151, 108, 0)",
                    Yellow_900: "rgb(129, 93, 0)",
                    Yellow_1000: "rgb(107, 76, 0)",
                    Yellow_1100: "rgb(83, 61, 2)",
                    Yellow_1200: "rgb(63, 45, 1)",
                    Yellow_1300: "rgb(44, 31, 0)",
                    Yellow_1400: "rgb(24, 17, 0)"
                }
            },
            None: "rgba(0, 0, 0, 0)",
            OverMedia: {
                OverMedia_0: "rgba(255, 255, 255, 0.92)",
                OverMedia_100: "rgba(247, 247, 248, 0.92)",
                OverMedia_200: "rgba(255, 255, 255, 0.92)",
                OverMedia_300: "rgba(247, 247, 248, 0.92)"
            },
            Selection: {
                End: "rgb(51, 95, 255)",
                Start: "rgb(51, 95, 255)"
            },
            Shift: {
                Shift_100: "rgba(27, 37, 75, 0.04)",
                Shift_200: "rgba(27, 37, 75, 0.08)",
                Shift_300: "rgba(27, 37, 75, 0.12)",
                Shift_400: "rgba(27, 37, 75, 0.16)"
            },
            State: {
                Hover: "rgba(27, 37, 75, 0.08)",
                Idle: "rgba(0, 0, 0, 0)",
                Press: "rgba(27, 37, 75, 0.12)"
            },
            Stroke: {
                Default: "rgba(27, 37, 75, 0.12)",
                Emphasis: "rgba(27, 37, 75, 0.16)",
                Muted: "rgba(27, 37, 75, 0.08)"
            },
            Surface: {
                Surface_0: "rgb(255, 255, 255)",
                Surface_100: "rgb(247, 247, 248)",
                Surface_200: "rgb(255, 255, 255)",
                Surface_300: "rgb(247, 247, 248)"
            },
            System: {
                Alert: "rgb(223, 40, 31)",
                Contrast: "rgb(32, 34, 39)",
                Emphasis: "rgb(51, 95, 255)",
                Neutral: "rgb(73, 77, 90)",
                Success: "rgb(57, 197, 130)",
                Warning: "rgb(242, 186, 42)"
            }
        },
        Component: {
            BaseMenu: {
                BackgroundColor: "rgb(247, 247, 248)",
                BorderRadius: 8
            },
            ControllerBar: {
                BackgroundColor: "rgba(27, 37, 75, 0.04)",
                BorderRadius: {
                    LeadingBottom: 9999,
                    LeadingTop: 9999,
                    TrailingBottom: 9999,
                    TrailingTop: 9999
                },
                Gap: 16,
                Spacing: {
                    Bottom: 8,
                    Leading: 12,
                    Top: 8,
                    Trailing: 12
                }
            },
            ControllerBarShortcut: {
                Container: {
                    ContentColor: "rgb(32, 34, 39)",
                    Gap: 4
                },
                Icon: {
                    Size: 36
                },
                Label: {
                    Typography: {
                        Font: '600 14/1.4 "Builder Sans"',
                        FontFamily: '"Builder Sans"',
                        FontSize: 14,
                        FontWeight: "600",
                        LetterSpacing: 0,
                        LineHeight: 1.4
                    }
                }
            },
            Facepile: {
                Badge: {
                    BackgroundColor: "rgb(51, 95, 255)",
                    BorderColor: "rgb(247, 247, 248)",
                    BorderRadius: 9999,
                    BorderWidth: 2,
                    ContentColor: "rgb(247, 247, 248)",
                    Height: 16,
                    MinWidth: 16,
                    Spacing: 4,
                    Typography: {
                        Font: '600 10/1.4 "Builder Sans"',
                        FontFamily: '"Builder Sans"',
                        FontSize: 10,
                        FontWeight: "600",
                        LetterSpacing: 0,
                        LineHeight: 1.4
                    }
                },
                Container: {
                    Gap: 4
                },
                Face: {
                    BackgroundColor: "rgb(73, 77, 90)",
                    BorderColor: "rgb(247, 247, 248)",
                    BorderRadius: 9999,
                    BorderWidth: 2,
                    Height: 16,
                    Width: 16
                },
                FaceGroup: {
                    Gap: -6
                },
                Label: {
                    ContentColor: "rgb(106, 111, 129)",
                    Typography: {
                        Font: '400 12/1.4 "Builder Sans"',
                        FontFamily: '"Builder Sans"',
                        FontSize: 12,
                        FontWeight: "400",
                        LetterSpacing: 0,
                        LineHeight: 1.4
                    }
                }
            },
            HelperText: {
                Base: {
                    ContentColor: "rgb(73, 77, 90)",
                    Opacity: 1,
                    Padding: {
                        Top: 4
                    },
                    Typography: {
                        Font: '600 10/1.4 "Builder Sans"',
                        FontFamily: '"Builder Sans"',
                        FontSize: 10,
                        FontWeight: "600",
                        LetterSpacing: 0,
                        LineHeight: 1.4
                    }
                },
                Error: {
                    ContentColor: "rgb(217, 28, 21)"
                }
            },
            InputLabel: {
                Base: {
                    ContentColor: "rgb(73, 77, 90)",
                    Opacity: 1,
                    Spacing: {
                        Bottom: 4
                    },
                    Typography: {
                        Font: '400 12/1.4 "Builder Sans"',
                        FontFamily: '"Builder Sans"',
                        FontSize: 12,
                        FontWeight: "400",
                        LetterSpacing: 0,
                        LineHeight: 1.4
                    }
                },
                Disabled: {
                    Opacity: .32
                }
            },
            MediaTile: {
                Container: {
                    BorderRadius: 8
                },
                Icon: {
                    Size: 36
                }
            },
            MenuCell: {
                Base: {
                    CheckFrame: {
                        Size: 32
                    },
                    Container: {
                        BackgroundColor: "rgb(247, 247, 248)",
                        BorderColor: "rgba(27, 37, 75, 0.16)",
                        BorderRadius: {
                            BottomLeading: 0,
                            BottomTrailing: 0,
                            TopLeading: 0,
                            TopTrailing: 0
                        },
                        BorderWidth: 0,
                        ContentColor: "rgb(32, 34, 39)",
                        Height: 56,
                        Spacing: {
                            Bottom: 0,
                            Leading: 12,
                            Top: 0,
                            Trailing: 12
                        }
                    },
                    IconFrame: {
                        Size: 32
                    },
                    Text: {
                        Typography: {
                            Font: '700 16/1.4 "Builder Sans"',
                            FontFamily: '"Builder Sans"',
                            FontSize: 16,
                            FontWeight: "700",
                            LetterSpacing: 0,
                            LineHeight: 1.4
                        }
                    },
                    TextFrame: {
                        Spacing: {
                            Bottom: 0,
                            Leading: 12,
                            Top: 0,
                            Trailing: 12
                        }
                    }
                },
                Disabled: {
                    Container: {
                        ContentColor: "rgba(32, 34, 39, 0.5)"
                    }
                },
                Divider: {
                    Container: {
                        BorderWidth: 1
                    }
                },
                HasRoundBottom: {
                    Container: {
                        BorderRadius: {
                            BottomLeading: 8,
                            BottomTrailing: 8
                        }
                    }
                },
                HasRoundTop: {
                    Container: {
                        BorderRadius: {
                            TopLeading: 8,
                            TopTrailing: 8
                        }
                    }
                }
            },
            PlayerCount: {
                Container: {
                    BackgroundColor: "rgba(0, 0, 0, 0)",
                    BorderRadius: 0,
                    Spacing: 8
                }
            },
            PlayerTileSmall: {
                Base: {
                    Container: {
                        Gap: 8,
                        Spacing: {
                            Bottom: 8,
                            Leading: 8,
                            Top: 8,
                            Trailing: 8
                        }
                    },
                    Content: {
                        ContentColor: "rgb(32, 34, 39)",
                        Gap: 2,
                        Typography: {
                            Font: '600 14/1.4 "Builder Sans"',
                            FontFamily: '"Builder Sans"',
                            FontSize: 14,
                            FontWeight: "600",
                            LetterSpacing: 0,
                            LineHeight: 1.4
                        }
                    },
                    Icon: {
                        Size: 16
                    },
                    Image: {
                        BackgroundColor: "rgb(247, 247, 248)",
                        BorderColor: "rgba(27, 37, 75, 0.16)",
                        BorderRadius: 9999,
                        BorderWidth: 3,
                        Size: 96
                    },
                    Presence: {
                        ContentColor: "rgb(73, 77, 90)"
                    },
                    Status: {
                        BackgroundColor: "rgb(57, 197, 130)",
                        BorderColor: "rgb(255, 255, 255)",
                        BorderWidth: 2.5,
                        Size: 16
                    }
                }
            },
            RateCount: {
                ButtonGroup: {
                    Gap: 8
                },
                Container: {
                    BackgroundColor: "rgba(27, 37, 75, 0.16)",
                    BorderRadius: 8,
                    Gap: 8,
                    Spacing: 8
                }
            },
            SelectionCursor: {
                BorderWidth: 3,
                Gradient: {
                    End: "rgb(51, 95, 255)",
                    Start: "rgb(51, 95, 255)"
                },
                Inset: 0,
                Offset: 6
            },
            StatGroup: {
                Gap: 8
            },
            StatItem: {
                Container: {
                    ContentColor: "rgb(106, 111, 129)",
                    Gap: 2
                },
                Icon: {
                    Size: 16
                },
                Label: {
                    Typography: {
                        Font: '400 12/1.4 "Builder Sans"',
                        FontFamily: '"Builder Sans"',
                        FontSize: 12,
                        FontWeight: "400",
                        LetterSpacing: 0,
                        LineHeight: 1.4
                    }
                }
            },
            StatWidget: {
                Container: {
                    ContentColor: "rgb(32, 34, 39)",
                    Gap: 8
                },
                Data: {
                    Typography: {
                        Font: '700 28/1.2 "Builder Sans"',
                        FontFamily: '"Builder Sans"',
                        FontSize: 28,
                        FontWeight: "700",
                        LetterSpacing: -.01,
                        LineHeight: 1.2
                    }
                },
                DataGroup: {
                    Gap: 0
                },
                Icon: {
                    Size: 48
                },
                Label: {
                    Typography: {
                        Font: '700 16/1.4 "Builder Sans"',
                        FontFamily: '"Builder Sans"',
                        FontSize: 16,
                        FontWeight: "700",
                        LetterSpacing: 0,
                        LineHeight: 1.4
                    }
                }
            },
            StateLayer: {
                Base: {
                    BorderWidth: 1
                },
                Darken: {
                    Default: {
                        Color: "rgba(0, 0, 0, 0)"
                    },
                    Disabled: {
                        Color: "rgba(0, 0, 0, 0)"
                    },
                    Hover: {
                        Color: "rgba(27, 37, 75, 0.08)"
                    },
                    Initialize: {
                        Color: "rgba(0, 0, 0, 0)"
                    },
                    Pressed: {
                        Color: "rgba(27, 37, 75, 0.12)"
                    },
                    Selected: {
                        Color: "rgba(0, 0, 0, 0)"
                    },
                    SelectedPressed: {
                        Color: "rgba(27, 37, 75, 0.12)"
                    }
                },
                Inverse: {
                    Default: {
                        Color: "rgba(255, 255, 255, 0)"
                    },
                    Disabled: {
                        Color: "rgba(255, 255, 255, 0)"
                    },
                    Hover: {
                        Color: "rgba(208, 217, 251, 0.08)"
                    },
                    Initialize: {
                        Color: "rgba(255, 255, 255, 0)"
                    },
                    Pressed: {
                        Color: "rgba(208, 217, 251, 0.12)"
                    },
                    Selected: {
                        Color: "rgba(255, 255, 255, 0)"
                    },
                    SelectedPressed: {
                        Color: "rgba(208, 217, 251, 0.12)"
                    }
                },
                Lighten: {
                    Default: {
                        Color: "rgba(255, 255, 255, 0)"
                    },
                    Disabled: {
                        Color: "rgba(255, 255, 255, 0)"
                    },
                    Hover: {
                        Color: "rgba(208, 217, 251, 0.08)"
                    },
                    Initialize: {
                        Color: "rgba(255, 255, 255, 0)"
                    },
                    Pressed: {
                        Color: "rgba(208, 217, 251, 0.12)"
                    },
                    Selected: {
                        Color: "rgba(255, 255, 255, 0)"
                    },
                    SelectedPressed: {
                        Color: "rgba(208, 217, 251, 0.12)"
                    }
                },
                Standard: {
                    Default: {
                        Color: "rgba(0, 0, 0, 0)"
                    },
                    Disabled: {
                        Color: "rgba(0, 0, 0, 0)"
                    },
                    Hover: {
                        Color: "rgba(27, 37, 75, 0.08)"
                    },
                    Initialize: {
                        Color: "rgba(0, 0, 0, 0)"
                    },
                    Pressed: {
                        Color: "rgba(27, 37, 75, 0.12)"
                    },
                    Selected: {
                        Color: "rgba(0, 0, 0, 0)"
                    },
                    SelectedPressed: {
                        Color: "rgba(27, 37, 75, 0.12)"
                    }
                }
            },
            TextField: {
                Base: {
                    Field: {
                        BorderColor: "rgba(27, 37, 75, 0.16)",
                        BorderRadius: 8,
                        Gap: 8,
                        Opacity: 1,
                        Spacing: {
                            Leading: 12,
                            Trailing: 12
                        },
                        Typography: {
                            Font: '400 16/1.4 "Builder Sans"',
                            FontFamily: '"Builder Sans"',
                            FontSize: 16,
                            FontWeight: "400",
                            LetterSpacing: 0,
                            LineHeight: 1.4
                        }
                    },
                    FieldValue: {
                        ContentColor: "rgb(32, 34, 39)"
                    },
                    IconLeading: {
                        ContentColor: "rgb(106, 111, 129)",
                        Size: 16
                    },
                    PlaceholderText: {
                        ContentColor: "rgb(106, 111, 129)"
                    }
                },
                Disabled: {
                    Field: {
                        Opacity: .32
                    }
                },
                Error: {
                    Field: {
                        BorderColor: "rgba(0, 0, 0, 0)"
                    }
                }
            },
            VerticalScrollView: {
                Base: {
                    Handle: {
                        BackgroundColor: "rgba(27, 37, 75, 0.16)",
                        BorderRadius: 9999,
                        ContentColor: "rgb(32, 34, 39)"
                    },
                    Icon: {
                        Size: 36
                    },
                    Track: {
                        Opacity: 0,
                        Spacing: {
                            Bottom: 4,
                            Top: 4
                        }
                    }
                },
                Compact: {
                    Handle: {
                        Width: 2
                    },
                    Track: {
                        Width: 12
                    }
                },
                Gamepad: {
                    Handle: {
                        Width: 16
                    },
                    Track: {
                        Width: 16
                    }
                },
                Wide: {
                    Handle: {
                        Width: 8
                    },
                    Track: {
                        Width: 16
                    }
                }
            },
            VerticalTile: {
                Base: {
                    Container: {
                        Background: "rgb(247, 247, 248)",
                        BorderColor: "rgba(27, 37, 75, 0.16)",
                        BorderRadius: {
                            LeadingBottom: 8,
                            LeadingTop: 8,
                            TrailingBottom: 8,
                            TrailingTop: 8
                        },
                        BorderWidth: 1,
                        DropShadow: {
                            Blur: 8,
                            Color: "rgba(10, 10, 14, 0.5)",
                            X: 0,
                            Y: 4
                        }
                    },
                    ContentBottom: {
                        Spacing: {
                            Bottom: 8,
                            Leading: 8,
                            Top: 8,
                            Trailing: 8
                        }
                    },
                    ContentTop: {
                        Spacing: {
                            Bottom: 0,
                            Leading: 0,
                            Top: 0,
                            Trailing: 0
                        }
                    }
                }
            }
        },
        Config: {
            ColorMode: {
                IsDark: "false",
                IsLight: "true",
                Name: "Light"
            },
            Text: {
                Font: '"Builder Sans"',
                Interval: 4,
                InverseScale: 1,
                NominalScale: 1,
                Scale: 1
            },
            Theme: {
                IsFoundation: "true",
                IsUIBlox: "false",
                Name: "Foundation"
            },
            UI: {
                Interval: 4,
                Scale: 1,
                StrokeBase: 1
            }
        },
        DarkMode: {
            ActionAlert: {
                Background: "rgba(208, 217, 251, 0.12)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(240, 68, 51)"
            },
            ActionEmphasis: {
                Background: "rgb(51, 95, 255)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(247, 247, 248)"
            },
            ActionLink: {
                Background: "rgba(0, 0, 0, 0)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(247, 247, 248)"
            },
            ActionOverMedia: {
                Background: "rgb(247, 247, 248)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(32, 34, 39)"
            },
            ActionSoftEmphasis: {
                Background: "rgba(51, 95, 255, 0.4)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(235, 241, 255)"
            },
            ActionStandard: {
                Background: "rgba(208, 217, 251, 0.12)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(247, 247, 248)"
            },
            ActionSubEmphasis: {
                Background: "rgb(247, 247, 248)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(32, 34, 39)"
            },
            ActionSubtle: {
                Background: "rgba(0, 0, 0, 0)",
                Border: "rgb(213, 215, 221)",
                Foreground: "rgb(247, 247, 248)"
            },
            ActionUtility: {
                Background: "rgba(0, 0, 0, 0)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(247, 247, 248)"
            },
            Common: {
                Backdrop: "rgba(10, 10, 14, 0.75)",
                HeavyDivider: "rgba(0, 0, 0, 0.5)",
                NavigationBar: "rgb(18, 18, 21)",
                Scrim: "rgba(10, 10, 14, 0.75)",
                Shadow: "rgba(0, 0, 0, 0.5)",
                Shimmer: "rgba(208, 217, 251, 0.12)"
            },
            Content: {
                Default: "rgb(213, 215, 221)",
                Emphasis: "rgb(247, 247, 248)",
                Link: "rgb(82, 139, 255)",
                Muted: "rgb(188, 190, 200)"
            },
            None: "rgba(0, 0, 0, 0)",
            OverMedia: {
                OverMedia_0: "rgba(18, 18, 21, 0.92)",
                OverMedia_100: "rgba(25, 26, 31, 0.92)",
                OverMedia_200: "rgba(32, 34, 39, 0.92)",
                OverMedia_300: "rgba(39, 41, 48, 0.92)"
            },
            Selection: {
                End: "rgb(255, 255, 255)",
                Start: "rgb(255, 255, 255)"
            },
            Shift: {
                Shift_100: "rgba(208, 217, 251, 0.04)",
                Shift_200: "rgba(208, 217, 251, 0.08)",
                Shift_300: "rgba(208, 217, 251, 0.12)",
                Shift_400: "rgba(208, 217, 251, 0.16)"
            },
            State: {
                Hover: "rgba(208, 217, 251, 0.08)",
                Idle: "rgba(255, 255, 255, 0)",
                Press: "rgba(208, 217, 251, 0.12)"
            },
            Stroke: {
                Default: "rgba(208, 217, 251, 0.12)",
                Emphasis: "rgba(208, 217, 251, 0.16)",
                Muted: "rgba(208, 217, 251, 0.08)"
            },
            Surface: {
                Surface_0: "rgb(18, 18, 21)",
                Surface_100: "rgb(25, 26, 31)",
                Surface_200: "rgb(32, 34, 39)",
                Surface_300: "rgb(39, 41, 48)"
            },
            System: {
                Alert: "rgb(223, 40, 31)",
                Contrast: "rgb(247, 247, 248)",
                Emphasis: "rgb(51, 95, 255)",
                Neutral: "rgb(188, 190, 200)",
                Success: "rgb(57, 197, 130)",
                Warning: "rgb(242, 186, 42)"
            }
        },
        Ease: {
            ExpressiveIn: {
                Bezier: "cubic-bezier(0.25, 0, 0.5, -1)",
                Raw: [.25, 0, .5, -1]
            },
            ExpressiveOut: {
                Bezier: "cubic-bezier(0.25, 1.5, 0.5, 1)",
                Raw: [.25, 1.5, .5, 1]
            },
            Linear: {
                Bezier: "cubic-bezier(0, 0, 1, 1)",
                Raw: [0, 0, 1, 1]
            },
            StandardIn: {
                Bezier: "cubic-bezier(0.8, 0, 0.4, 1)",
                Raw: [.8, 0, .4, 1]
            },
            StandardOut: {
                Bezier: "cubic-bezier(0.2, 0, 0, 1)",
                Raw: [.2, 0, 0, 1]
            }
        },
        FontSize: {
            FontSize_200: 8,
            FontSize_250: 10,
            FontSize_300: 12,
            FontSize_350: 14,
            FontSize_400: 16,
            FontSize_500: 20,
            FontSize_600: 24,
            FontSize_700: 28,
            FontSize_800: 32,
            FontSize_900: 36,
            FontSize_1000: 40,
            FontSize_1100: 44,
            FontSize_1200: 48,
            FontSize_1300: 52,
            FontSize_1400: 56,
            FontSize_1500: 60,
            FontSize_1600: 64,
            FontSize_1700: 68,
            FontSize_1800: 72,
            FontSize_1900: 76,
            FontSize_2000: 80,
            FontSize_2100: 84,
            FontSize_2200: 88,
            FontSize_2300: 92,
            FontSize_2400: 96,
            FontSize_2500: 100,
            FontSize_2600: 104,
            FontSize_2700: 108,
            FontSize_2800: 112,
            FontSize_2900: 116,
            FontSize_3000: 120
        },
        FontWeight: {
            FontWeight_300: "300",
            FontWeight_400: "400",
            FontWeight_500: "500",
            FontWeight_600: "600",
            FontWeight_700: "700",
            FontWeight_800: "800"
        },
        Gap: {
            Large: 16,
            Medium: 12,
            None: 0,
            Small: 8,
            XLarge: 20,
            XSmall: 4,
            XXLarge: 24,
            XXSmall: 2
        },
        Global: {
            Color: {
                Alabaster: "rgb(247, 247, 248)",
                Ash: "rgb(230, 231, 234)",
                Black: "rgb(0, 0, 0)",
                Blue: "rgb(51, 95, 255)",
                Carbon: "rgb(25, 26, 31)",
                Chalk: "rgb(213, 215, 221)",
                Flint: "rgb(39, 41, 48)",
                Graphite: "rgb(73, 77, 90)",
                Green: "rgb(57, 197, 130)",
                None: "rgba(0, 0, 0, 0)",
                Obsidian: "rgb(18, 18, 21)",
                Pumice: "rgb(188, 190, 200)",
                Red: "rgb(223, 40, 31)",
                Slate: "rgb(32, 34, 39)",
                Smoke: "rgb(53, 55, 65)",
                White: "rgb(255, 255, 255)"
            },
            Family: {
                Standard: '""Builder Sans""'
            },
            FontSize_25: 10,
            FontSize_50: 12,
            FontSize_75: 14,
            FontSize_100: 16,
            FontSize_200: 20,
            FontSize_300: 24,
            FontSize_400: 28,
            FontSize_500: 34,
            FontSize_600: 40,
            FontSize_700: 48,
            FontSize_800: 58,
            FontSize_900: 68,
            FontSize_1000: 82,
            LetterSpacing: {
                Default: 0
            },
            LineHeight_100: 1,
            LineHeight_200: 1.2,
            LineHeight_300: 1.3,
            LineHeight_400: 1.4,
            Opacity_0: 0,
            Opacity_8: .08,
            Opacity_12: .12,
            Opacity_16: .16,
            Opacity_32: .32,
            Opacity_68: .68,
            Opacity_84: .84,
            Opacity_88: .88,
            Opacity_92: .92,
            Opacity_100: 1,
            Size_0: 0,
            Size_25: 2,
            Size_50: 4,
            Size_75: 6,
            Size_100: 8,
            Size_150: 12,
            Size_200: 16,
            Size_250: 20,
            Size_300: 24,
            Size_350: 28,
            Size_400: 32,
            Size_450: 36,
            Size_500: 40,
            Size_600: 48,
            Size_700: 56,
            Size_800: 64,
            Size_900: 72,
            Size_1000: 80,
            Size_1100: 88,
            Size_1200: 96,
            Size_1300: 104,
            Size_1400: 112,
            Space_0: 0,
            Space_25: 2,
            Space_50: 4,
            Space_75: 6,
            Space_100: 8,
            Space_150: 12,
            Space_200: 16,
            Space_250: 20,
            Space_300: 24,
            Space_400: 32,
            Space_500: 40,
            Space_600: 48,
            Space_800: 64,
            Space_1000: 80,
            Stroke_50: .5,
            Stroke_100: 1,
            Stroke_150: 1.5,
            Stroke_200: 2,
            Stroke_250: 2.5,
            Stroke_300: 3,
            Stroke_400: 4,
            Weight_300: "300",
            Weight_400: "400",
            Weight_600: "500",
            Weight_700: "700",
            Weight_900: "800"
        },
        Gutter: {
            Large: 16,
            Medium: 12,
            None: 0,
            Small: 8,
            XLarge: 20,
            XXLarge: 24
        },
        IconSize: {
            Large: 24,
            Medium: 20,
            Small: 16,
            XLarge: 28,
            XSmall: 12
        },
        InputSize: {
            Large: 48,
            Medium: 40,
            Small: 32,
            XSmall: 24
        },
        Inverse: {
            ActionAlert: {
                Background: "rgba(208, 217, 251, 0.12)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(240, 68, 51)"
            },
            ActionEmphasis: {
                Background: "rgb(51, 95, 255)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(247, 247, 248)"
            },
            ActionLink: {
                Background: "rgba(0, 0, 0, 0)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(247, 247, 248)"
            },
            ActionOverMedia: {
                Background: "rgb(247, 247, 248)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(32, 34, 39)"
            },
            ActionSoftEmphasis: {
                Background: "rgba(51, 95, 255, 0.4)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(235, 241, 255)"
            },
            ActionStandard: {
                Background: "rgba(208, 217, 251, 0.12)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(247, 247, 248)"
            },
            ActionSubEmphasis: {
                Background: "rgb(247, 247, 248)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(32, 34, 39)"
            },
            ActionSubtle: {
                Background: "rgba(0, 0, 0, 0)",
                Border: "rgb(213, 215, 221)",
                Foreground: "rgb(247, 247, 248)"
            },
            ActionUtility: {
                Background: "rgba(0, 0, 0, 0)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(247, 247, 248)"
            },
            Common: {
                Backdrop: "rgba(10, 10, 14, 0.75)",
                HeavyDivider: "rgba(0, 0, 0, 0.5)",
                NavigationBar: "rgb(18, 18, 21)",
                Scrim: "rgba(10, 10, 14, 0.75)",
                Shadow: "rgba(0, 0, 0, 0.5)",
                Shimmer: "rgba(208, 217, 251, 0.12)"
            },
            Content: {
                Default: "rgb(213, 215, 221)",
                Emphasis: "rgb(247, 247, 248)",
                Link: "rgb(82, 139, 255)",
                Muted: "rgb(188, 190, 200)"
            },
            None: "rgba(0, 0, 0, 0)",
            OverMedia: {
                OverMedia_0: "rgba(18, 18, 21, 0.92)",
                OverMedia_100: "rgba(25, 26, 31, 0.92)",
                OverMedia_200: "rgba(32, 34, 39, 0.92)",
                OverMedia_300: "rgba(39, 41, 48, 0.92)"
            },
            Selection: {
                End: "rgb(255, 255, 255)",
                Start: "rgb(255, 255, 255)"
            },
            Shift: {
                Shift_100: "rgba(208, 217, 251, 0.04)",
                Shift_200: "rgba(208, 217, 251, 0.08)",
                Shift_300: "rgba(208, 217, 251, 0.12)",
                Shift_400: "rgba(208, 217, 251, 0.16)"
            },
            State: {
                Hover: "rgba(208, 217, 251, 0.08)",
                Idle: "rgba(255, 255, 255, 0)",
                Press: "rgba(208, 217, 251, 0.12)"
            },
            Stroke: {
                Default: "rgba(208, 217, 251, 0.12)",
                Emphasis: "rgba(208, 217, 251, 0.16)",
                Muted: "rgba(208, 217, 251, 0.08)"
            },
            Surface: {
                Surface_0: "rgb(18, 18, 21)",
                Surface_100: "rgb(25, 26, 31)",
                Surface_200: "rgb(32, 34, 39)",
                Surface_300: "rgb(39, 41, 48)"
            },
            System: {
                Alert: "rgb(223, 40, 31)",
                Contrast: "rgb(247, 247, 248)",
                Emphasis: "rgb(51, 95, 255)",
                Neutral: "rgb(188, 190, 200)",
                Success: "rgb(57, 197, 130)",
                Warning: "rgb(242, 186, 42)"
            }
        },
        LetterSpacing: {
            Default: 0,
            Loose: .01,
            Tight: -.01
        },
        LightMode: {
            ActionAlert: {
                Background: "rgba(27, 37, 75, 0.12)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(217, 28, 21)"
            },
            ActionEmphasis: {
                Background: "rgb(51, 95, 255)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(247, 247, 248)"
            },
            ActionLink: {
                Background: "rgba(0, 0, 0, 0)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(32, 34, 39)"
            },
            ActionOverMedia: {
                Background: "rgb(32, 34, 39)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(247, 247, 248)"
            },
            ActionSoftEmphasis: {
                Background: "rgba(51, 95, 255, 0.3)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(0, 20, 92)"
            },
            ActionStandard: {
                Background: "rgba(27, 37, 75, 0.12)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(32, 34, 39)"
            },
            ActionSubEmphasis: {
                Background: "rgb(32, 34, 39)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(247, 247, 248)"
            },
            ActionSubtle: {
                Background: "rgba(0, 0, 0, 0)",
                Border: "rgb(73, 77, 90)",
                Foreground: "rgb(32, 34, 39)"
            },
            ActionUtility: {
                Background: "rgba(0, 0, 0, 0)",
                Border: "rgba(0, 0, 0, 0)",
                Foreground: "rgb(32, 34, 39)"
            },
            Common: {
                Backdrop: "rgba(10, 10, 14, 0.5)",
                HeavyDivider: "rgba(27, 37, 75, 0.04)",
                NavigationBar: "rgb(255, 255, 255)",
                Scrim: "rgba(10, 10, 14, 0.5)",
                Shadow: "rgba(0, 0, 0, 0.5)",
                Shimmer: "rgba(27, 37, 75, 0.12)"
            },
            Content: {
                Default: "rgb(73, 77, 90)",
                Emphasis: "rgb(32, 34, 39)",
                Link: "rgb(20, 70, 255)",
                Muted: "rgb(106, 111, 129)"
            },
            None: "rgba(0, 0, 0, 0)",
            OverMedia: {
                OverMedia_0: "rgba(255, 255, 255, 0.92)",
                OverMedia_100: "rgba(247, 247, 248, 0.92)",
                OverMedia_200: "rgba(255, 255, 255, 0.92)",
                OverMedia_300: "rgba(247, 247, 248, 0.92)"
            },
            Selection: {
                End: "rgb(51, 95, 255)",
                Start: "rgb(51, 95, 255)"
            },
            Shift: {
                Shift_100: "rgba(27, 37, 75, 0.04)",
                Shift_200: "rgba(27, 37, 75, 0.08)",
                Shift_300: "rgba(27, 37, 75, 0.12)",
                Shift_400: "rgba(27, 37, 75, 0.16)"
            },
            State: {
                Hover: "rgba(27, 37, 75, 0.08)",
                Idle: "rgba(0, 0, 0, 0)",
                Press: "rgba(27, 37, 75, 0.12)"
            },
            Stroke: {
                Default: "rgba(27, 37, 75, 0.12)",
                Emphasis: "rgba(27, 37, 75, 0.16)",
                Muted: "rgba(27, 37, 75, 0.08)"
            },
            Surface: {
                Surface_0: "rgb(255, 255, 255)",
                Surface_100: "rgb(247, 247, 248)",
                Surface_200: "rgb(255, 255, 255)",
                Surface_300: "rgb(247, 247, 248)"
            },
            System: {
                Alert: "rgb(223, 40, 31)",
                Contrast: "rgb(32, 34, 39)",
                Emphasis: "rgb(51, 95, 255)",
                Neutral: "rgb(73, 77, 90)",
                Success: "rgb(57, 197, 130)",
                Warning: "rgb(242, 186, 42)"
            }
        },
        LineHeight: {
            LineHeight_100: 1,
            LineHeight_120: 1.2,
            LineHeight_130: 1.3,
            LineHeight_140: 1.4
        },
        Margin: {
            Large: 48,
            Medium: 24,
            None: 0,
            Small: 20
        },
        Padding: {
            Large: 16,
            Medium: 12,
            None: 0,
            Small: 8,
            XLarge: 20,
            XSmall: 4,
            XXLarge: 24,
            XXSmall: 2
        },
        Platform: {
            Base: 4,
            Rem: 8,
            Scale: 1
        },
        Radius: {
            Circle: 9999,
            Large: 16,
            Medium: 8,
            None: 0,
            Small: 4,
            XSmall: 2
        },
        Semantic: {
            Color: {
                Action: {
                    Alert: {
                        Background: "rgba(27, 37, 75, 0.12)",
                        Border: "rgba(0, 0, 0, 0)",
                        Content: "rgb(217, 28, 21)"
                    },
                    Primary: {
                        Background: "rgb(32, 34, 39)",
                        Border: "rgba(0, 0, 0, 0)",
                        Content: "rgb(247, 247, 248)"
                    },
                    PrimaryBrand: {
                        Background: "rgb(51, 95, 255)",
                        Border: "rgba(0, 0, 0, 0)",
                        Content: "rgb(247, 247, 248)"
                    },
                    Secondary: {
                        Background: "rgba(0, 0, 0, 0)",
                        Border: "rgb(73, 77, 90)",
                        Content: "rgb(32, 34, 39)"
                    },
                    Subtle: {
                        Background: "rgba(0, 0, 0, 0)",
                        Border: "rgba(0, 0, 0, 0)",
                        Content: "rgb(32, 34, 39)"
                    }
                },
                Background: {
                    Contrast: "rgb(247, 247, 248)",
                    Default: "rgb(255, 255, 255)",
                    Muted: "rgb(255, 255, 255)",
                    OnHover: "rgba(27, 37, 75, 0.08)",
                    OnPress: "rgba(27, 37, 75, 0.12)"
                },
                BackgroundUi: {
                    Contrast: "rgba(255, 255, 255, 0.92)",
                    Default: "rgb(247, 247, 248)"
                },
                Common: {
                    Alert: "rgb(223, 40, 31)",
                    Badge: "rgb(32, 34, 39)",
                    BadgeContent: "rgb(247, 247, 248)",
                    Divider: "rgba(27, 37, 75, 0.16)",
                    DropShadow: "rgba(0, 0, 0, 0.5)",
                    NavigationBar: "rgb(255, 255, 255)",
                    Offline: "rgb(73, 77, 90)",
                    Online: "rgb(57, 197, 130)",
                    Overlay: "rgba(10, 10, 14, 0.5)",
                    Placeholder: "rgba(27, 37, 75, 0.12)",
                    Success: "rgb(57, 197, 130)"
                },
                Focus: {
                    End: "rgb(51, 95, 255)",
                    Gradient: "rgb(51, 95, 255)",
                    Start: "rgb(51, 95, 255)"
                },
                Icon: {
                    Default: "rgb(73, 77, 90)",
                    Emphasis: "rgb(32, 34, 39)",
                    OnHover: "rgb(32, 34, 39)"
                },
                State: {
                    Darken: {
                        Default: "rgba(0, 0, 0, 0)",
                        Hover: "rgba(27, 37, 75, 0.08)",
                        Pressed: "rgba(27, 37, 75, 0.12)"
                    },
                    Inverse: {
                        Default: "rgba(255, 255, 255, 0)",
                        Hover: "rgba(208, 217, 251, 0.08)",
                        Pressed: "rgba(208, 217, 251, 0.12)"
                    },
                    Lighten: {
                        Default: "rgba(255, 255, 255, 0)",
                        Hover: "rgba(208, 217, 251, 0.08)",
                        Pressed: "rgba(208, 217, 251, 0.12)"
                    },
                    Standard: {
                        Default: "rgba(0, 0, 0, 0)",
                        Hover: "rgba(27, 37, 75, 0.08)",
                        Pressed: "rgba(27, 37, 75, 0.12)"
                    }
                },
                Text: {
                    Default: "rgb(73, 77, 90)",
                    Emphasis: "rgb(32, 34, 39)",
                    Inverse: "rgb(213, 215, 221)",
                    Link: "rgb(20, 70, 255)",
                    Muted: "rgb(106, 111, 129)"
                },
                Ui: {
                    Default: "rgba(27, 37, 75, 0.08)",
                    Emphasis: "rgba(27, 37, 75, 0.16)",
                    Muted: "rgba(27, 37, 75, 0.04)"
                }
            },
            Icon: {
                Size: {
                    Large: 48,
                    Medium: 36,
                    Small: 16,
                    XLarge: 96,
                    XXLarge: 192
                }
            },
            Offset: {
                Focus: {
                    Inset: 0,
                    Standard: 6
                }
            },
            Opacity: {
                State: {
                    Darken: {
                        Hover: .12,
                        Pressed: .2
                    },
                    Lighten: {
                        Hover: .12,
                        Pressed: .2
                    }
                }
            },
            Radius: {
                Circle: 9999,
                Large: 12,
                Medium: 8,
                None: 0,
                Small: 4,
                XLarge: 16
            },
            Stroke: {
                Focus: 3,
                Input: 1
            },
            Typography: {
                Body: {
                    Font: '400 16/1.4 "Builder Sans"',
                    FontFamily: '"Builder Sans"',
                    FontSize: 16,
                    FontWeight: "400",
                    LetterSpacing: 0,
                    LineHeight: 1.4
                },
                CaptionBody: {
                    Font: '400 12/1.4 "Builder Sans"',
                    FontFamily: '"Builder Sans"',
                    FontSize: 12,
                    FontWeight: "400",
                    LetterSpacing: 0,
                    LineHeight: 1.4
                },
                CaptionHeader: {
                    Font: '600 14/1.4 "Builder Sans"',
                    FontFamily: '"Builder Sans"',
                    FontSize: 14,
                    FontWeight: "600",
                    LetterSpacing: 0,
                    LineHeight: 1.4
                },
                Footer: {
                    Font: '600 10/1.4 "Builder Sans"',
                    FontFamily: '"Builder Sans"',
                    FontSize: 10,
                    FontWeight: "600",
                    LetterSpacing: 0,
                    LineHeight: 1.4
                },
                Header: {
                    Font: '700 20/1.2 "Builder Sans"',
                    FontFamily: '"Builder Sans"',
                    FontSize: 20,
                    FontWeight: "700",
                    LetterSpacing: -.01,
                    LineHeight: 1.2
                },
                Subheader: {
                    Font: '700 16/1.4 "Builder Sans"',
                    FontFamily: '"Builder Sans"',
                    FontSize: 16,
                    FontWeight: "700",
                    LetterSpacing: 0,
                    LineHeight: 1.4
                },
                Title: {
                    Font: '700 28/1.2 "Builder Sans"',
                    FontFamily: '"Builder Sans"',
                    FontSize: 28,
                    FontWeight: "700",
                    LetterSpacing: -.01,
                    LineHeight: 1.2
                }
            }
        },
        Size: {
            Size_0: 0,
            Size_50: 2,
            Size_100: 4,
            Size_150: 6,
            Size_200: 8,
            Size_250: 10,
            Size_300: 12,
            Size_350: 14,
            Size_400: 16,
            Size_500: 20,
            Size_600: 24,
            Size_700: 28,
            Size_800: 32,
            Size_900: 36,
            Size_1000: 40,
            Size_1100: 44,
            Size_1200: 48,
            Size_1300: 52,
            Size_1400: 56,
            Size_1500: 60,
            Size_1600: 64,
            Size_1700: 68,
            Size_1800: 72,
            Size_1900: 76,
            Size_2000: 80,
            Size_2100: 84,
            Size_2200: 88,
            Size_2300: 92,
            Size_2400: 96,
            Size_2500: 100,
            Size_2600: 104,
            Size_2700: 108,
            Size_2800: 112,
            Size_2900: 116,
            Size_3000: 120
        },
        Stroke: {
            None: 0,
            Standard: 1,
            Thick: 1.5,
            Thicker: 3,
            Thin: .5
        },
        Time: {
            Time_50: .05,
            Time_100: .1,
            Time_200: .2,
            Time_300: .3,
            Time_400: .4,
            Time_500: .5,
            Time_600: .6,
            Time_700: .7,
            Time_800: .8,
            Time_900: .9,
            Time_1000: 1
        },
        ToggleSize: {
            Large: 28,
            Medium: 24,
            Small: 20,
            XSmall: 16
        },
        Typography: {
            BodyLarge: {
                Font: '400 16/1.4 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 16,
                FontWeight: "400",
                LetterSpacing: 0,
                LineHeight: 1.4
            },
            BodyMedium: {
                Font: '400 14/1.4 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 14,
                FontWeight: "400",
                LetterSpacing: 0,
                LineHeight: 1.4
            },
            BodySmall: {
                Font: '400 12/1.4 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 12,
                FontWeight: "400",
                LetterSpacing: 0,
                LineHeight: 1.4
            },
            CaptionLarge: {
                Font: '600 14/1.4 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 14,
                FontWeight: "600",
                LetterSpacing: 0,
                LineHeight: 1.4
            },
            CaptionMedium: {
                Font: '600 12/1.4 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 12,
                FontWeight: "600",
                LetterSpacing: 0,
                LineHeight: 1.4
            },
            CaptionSmall: {
                Font: '600 10/1.4 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 10,
                FontWeight: "600",
                LetterSpacing: 0,
                LineHeight: 1.4
            },
            DisplayLarge: {
                Font: '700 80/1.2 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 80,
                FontWeight: "700",
                LetterSpacing: -.01,
                LineHeight: 1.2
            },
            DisplayMedium: {
                Font: '700 56/1.2 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 56,
                FontWeight: "700",
                LetterSpacing: -.01,
                LineHeight: 1.2
            },
            DisplaySmall: {
                Font: '700 40/1.2 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 40,
                FontWeight: "700",
                LetterSpacing: -.01,
                LineHeight: 1.2
            },
            HeadingLarge: {
                Font: '700 28/1.2 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 28,
                FontWeight: "700",
                LetterSpacing: -.01,
                LineHeight: 1.2
            },
            HeadingMedium: {
                Font: '700 24/1.2 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 24,
                FontWeight: "700",
                LetterSpacing: -.01,
                LineHeight: 1.2
            },
            HeadingSmall: {
                Font: '700 20/1.2 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 20,
                FontWeight: "700",
                LetterSpacing: -.01,
                LineHeight: 1.2
            },
            LabelLarge: {
                Font: '600 16/1 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 16,
                FontWeight: "600",
                LetterSpacing: 0,
                LineHeight: 1
            },
            LabelMedium: {
                Font: '600 14/1 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 14,
                FontWeight: "600",
                LetterSpacing: 0,
                LineHeight: 1
            },
            LabelSmall: {
                Font: '600 12/1 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 12,
                FontWeight: "600",
                LetterSpacing: 0,
                LineHeight: 1
            },
            TitleLarge: {
                Font: '700 16/1.4 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 16,
                FontWeight: "700",
                LetterSpacing: 0,
                LineHeight: 1.4
            },
            TitleMedium: {
                Font: '700 14/1.4 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 14,
                FontWeight: "700",
                LetterSpacing: 0,
                LineHeight: 1.4
            },
            TitleSmall: {
                Font: '700 12/1.4 "Builder Sans"',
                FontFamily: '"Builder Sans"',
                FontSize: 12,
                FontWeight: "700",
                LetterSpacing: 0,
                LineHeight: 1.4
            }
        }
    }, D = k.c && k.c.__createBinding || (Object.create ? function(a, b, c, d) {
        void 0 === d && (d = c), Object.defineProperty(a, d, {
            enumerable: !0,
            get: function() {
                return b[c]
            }
        })
    } : function(a, b, c, d) {
        void 0 === d && (d = c), a[d] = b[c]
    }), E = k.c && k.c.__exportStar || function(a, b) {
        for (var c in a) "default" === c || Object.prototype.hasOwnProperty.call(b, c) || D(b, a, c)
    }, Object.defineProperty(z, "__esModule", {
        value: !0
    }), E(A, z), E(F, z);
    var G = {
            primary: {
                main: u[800],
                light: u[300],
                dark: u[700],
                contrastText: q[1200]
            },
            statePrimary: {
                containedHoverBackground: "#3C87B3",
                outlinedHoverBackground: "#292D2F",
                outlinedRestingBorder: "#4E768E"
            },
            secondary: {
                main: q[300],
                light: q[100],
                dark: q[500],
                contrastText: (0, l.a)(q.black, .87)
            },
            stateSecondary: {
                containedHoverBackground: "#898989",
                outlinedHoverBackground: (0, l.a)(q[100], .16),
                outlinedRestingBorder: q[600]
            },
            error: {
                main: r[500],
                dark: r[700],
                light: r[300],
                contrastText: q[1200]
            },
            stateError: {
                containedHoverBackground: "#AB2F26",
                outlinedHoverBackground: (0, l.a)("#F44336", .08),
                outlinedRestingBorder: (0, l.a)("#F44336", .5)
            },
            alertError: {
                content: r[300],
                background: r[1100]
            },
            info: {
                main: u[500],
                dark: u[700],
                light: u[300],
                contrastText: q[1200]
            },
            stateInfo: {
                containedHoverBackground: "#0071B3",
                outlinedHoverBackground: (0, l.a)(u[600], .5),
                outlinedRestingBorder: (0, l.a)(u[600], .16)
            },
            alertInfo: {
                content: u[300],
                background: u[1100]
            },
            warning: {
                main: s[500],
                dark: s[700],
                light: s[300],
                contrastText: (0, l.a)(q[1200], .87)
            },
            stateWarning: {
                containedHoverBackground: "#AD8B30",
                outlinedHoverBackground: (0, l.a)(s[600], .5),
                outlinedRestingBorder: (0, l.a)(s[600], .16)
            },
            alertWarning: {
                content: s[300],
                background: s[1100]
            },
            success: {
                main: t[500],
                dark: t[700],
                light: t[300],
                contrastText: q[1200]
            },
            stateSuccess: {
                containedHoverBackground: "#008146",
                outlinedHoverBackground: (0, l.a)(t[500], .5),
                outlinedRestingBorder: (0, l.a)(t[500], .16)
            },
            alertSuccess: {
                content: t[300],
                background: t[1100]
            },
            text: {
                primary: q.white,
                secondary: q[500],
                disabled: q[600]
            },
            action: {
                active: q[100],
                hover: v.white[100],
                selected: v.white[150],
                disabled: q[600],
                disabledBackground: q[800],
                focus: (0, l.a)(q.white, .12)
            },
            background: {
                default: z.TokensDark.Color.Surface.Surface_0,
                tooltips: q[700],
                media: q[900],
                snackbar: q[900],
                paper: q[1e3]
            },
            foreground: {
                paper: q[900],
                main: q[700],
                secondary: q[600]
            },
            media: {
                secondaryBackground: q[1e3],
                toolbar: q[800],
                divider: q[700],
                bottomOverlay: "linear-gradient(0deg, rgba(29, 29, 29, 0.6), rgba(29, 29, 29, 0))",
                inlineCodeBackground: q[800],
                topOverlay: "linear-gradient(180deg, rgba(29, 29, 29, 0.6), rgba(29, 29, 29, 0))"
            },
            layout: {
                divider: q.black
            },
            stickyFooter: {
                defaultFill: (0, l.a)(q[1200], .8)
            },
            divider: q[700],
            outlineBorder: q[700],
            standardInputLine: (0, l.a)(q.white, .42),
            backdropOverlay: (0, l.a)(q[1e3], .5),
            activeRating: s[700],
            filledInputBackground: (0, l.a)(q.white, .09)
        },
        H = {
            primary: {
                main: u[800],
                light: u[500],
                dark: u[700],
                contrastText: q.white
            },
            statePrimary: {
                containedHoverBackground: u[800],
                outlinedHoverBackground: v.mutedBlue.dark[75],
                outlinedRestingBorder: v.black[150]
            },
            secondary: {
                main: q[1200],
                light: q[100],
                dark: q[1200],
                contrastText: q.white
            },
            stateSecondary: {
                containedHoverBackground: q[800],
                outlinedHoverBackground: v.mutedBlue.dark[75],
                outlinedRestingBorder: v.black[150]
            },
            error: {
                main: x,
                dark: x,
                light: x,
                contrastText: q.white
            },
            stateError: {
                containedHoverBackground: r[800],
                outlinedHoverBackground: v.mutedBlue.dark[75],
                outlinedRestingBorder: v.black[150]
            },
            alertError: {
                content: r[1e3],
                background: r[100]
            },
            info: {
                main: u[700],
                light: u[500],
                dark: u[700],
                contrastText: q.white
            },
            stateInfo: {
                containedHoverBackground: u[800],
                outlinedHoverBackground: v.mutedBlue.dark[75],
                outlinedRestingBorder: v.black[150]
            },
            alertInfo: {
                content: u[1e3],
                background: u[100]
            },
            warning: {
                main: y,
                dark: y,
                light: y,
                contrastText: q[1200]
            },
            stateWarning: {
                containedHoverBackground: s[500],
                outlinedHoverBackground: v.mutedBlue.dark[75],
                outlinedRestingBorder: v.black[150]
            },
            alertWarning: {
                content: s[1e3],
                background: s[100]
            },
            success: {
                main: w,
                dark: w,
                light: w,
                contrastText: q[1200]
            },
            stateSuccess: {
                containedHoverBackground: t[500],
                outlinedHoverBackground: v.mutedBlue.dark[75],
                outlinedRestingBorder: v.black[150]
            },
            alertSuccess: {
                content: t[1e3],
                background: t[100]
            },
            text: {
                primary: q[1200],
                secondary: q[700],
                disabled: q[600]
            },
            action: {
                active: q[700],
                hover: v.mutedBlue.dark[75],
                selected: v.mutedBlue.dark[150],
                disabled: q[600],
                disabledBackground: v.mutedBlue.dark[75],
                focus: v.mutedBlue.dark[150]
            },
            background: {
                default: z.TokensLight.Color.Surface.Surface_0,
                tooltips: q[300],
                media: q[300],
                snackbar: q.white,
                paper: q.white
            },
            foreground: {
                paper: q.white,
                main: q[200],
                secondary: q[300]
            },
            media: {
                secondaryBackground: q.white,
                toolbar: q[300],
                divider: v.black[150],
                bottomOverlay: "linear-gradient(0deg, rgba(29, 29, 29, 0.6), rgba(29, 29, 29, 0))",
                inlineCodeBackground: q[300],
                topOverlay: "linear-gradient(180deg, rgba(29, 29, 29, 0.6), rgba(29, 29, 29, 0))"
            },
            layout: {
                divider: v.black[150]
            },
            stickyFooter: {
                defaultFill: (0, l.a)("#F9F9F9", .8)
            },
            divider: v.black[150],
            outlineBorder: v.black[150],
            standardInputLine: z.TokensLight.Color.Stroke.Default,
            backdropOverlay: v.black[600],
            activeRating: s[600],
            filledInputBackground: v.mutedBlue.dark[100]
        },
        I = {
            active: z.TokensDark.Color.System.Neutral,
            disabled: z.TokensDark.Color.Extended.Gray.Gray_600,
            dragged: z.TokensDark.Color.Shift.Shift_100,
            disabledBackground: z.TokensDark.Color.State.Hover,
            focusVisible: z.TokensDark.Color.Shift.Shift_300,
            focus: z.TokensDark.Color.State.Press,
            selected: z.TokensDark.Color.State.Press,
            hover: z.TokensDark.Color.State.Hover
        },
        J = {
            outline: z.TokensDark.Color.Stroke.Emphasis,
            400: z.TokensDark.Color.Shift.Shift_100,
            300: z.TokensDark.Color.Surface.Surface_300,
            200: z.TokensDark.Color.Surface.Surface_200,
            100: z.TokensDark.Color.Surface.Surface_100,
            0: z.TokensDark.Color.Surface.Surface_0
        },
        K = {
            primaryBrand: {
                fill: z.TokensDark.Color.System.Emphasis,
                containedHoverFocus: z.TokensDark.Color.Extended.Blue.Blue_600
            },
            primary: {
                fill: z.TokensDark.Color.Content.Default,
                containedHoverFocus: z.TokensDark.Color.Content.Emphasis
            },
            secondary: {
                fill: z.TokensDark.Color.ActionStandard.Background,
                containedHoverFocus: z.TokensDark.Color.Shift.Shift_400
            },
            important: {
                fill: z.TokensDark.Color.System.Alert,
                containedHoverFocus: z.TokensDark.Color.Extended.Red.Red_700
            },
            notice: {
                fill: z.TokensDark.Color.System.Warning,
                containedHoverFocus: z.TokensDark.Color.Extended.Yellow.Yellow_300
            },
            active: {
                fill: z.TokensDark.Color.System.Success,
                containedHoverFocus: z.TokensDark.Color.Extended.Green.Green_400
            }
        },
        L = {
            standard: z.TokensDark.Color.Content.Emphasis,
            muted: z.TokensDark.Color.Content.Default,
            disabled: z.TokensDark.Color.Content.Muted,
            inverse: z.TokensDark.Inverse.Content.Emphasis,
            action: z.TokensDark.Color.Content.Link,
            static: {
                light: z.TokensDark.LightMode.Surface.Surface_0,
                dark: z.TokensDark.DarkMode.Surface.Surface_0
            },
            alert: {
                inform: z.TokensDark.Color.System.Emphasis,
                important: z.TokensDark.Color.System.Alert,
                active: z.TokensDark.Color.System.Success,
                notice: z.TokensDark.Color.System.Warning
            }
        },
        M = {
            divider: z.TokensDark.Color.Stroke.Default,
            input: {
                filled: {
                    enableFill: z.TokensDark.Color.Surface.Surface_200,
                    hoverFill: z.TokensDark.Color.Surface.Surface_300
                },
                outlined: {
                    enabledBorder: z.TokensDark.Color.Stroke.Default,
                    hoverBorder: z.TokensDark.Color.Content.Default,
                    focusBorder: z.TokensDark.Color.Content.Default,
                    errorBorder: z.TokensDark.Color.System.Alert
                }
            },
            alert: {
                importantContent: z.TokensDark.DarkMode.Content.Emphasis,
                importantFill: "rgba(223, 40, 31, 0.16)",
                noticeContent: z.TokensDark.DarkMode.Content.Emphasis,
                noticeFill: "rgba(242, 186, 42, 0.16)",
                informContent: z.TokensDark.DarkMode.Content.Emphasis,
                informFill: "rgba(51, 95, 255, 0.16)",
                activeContent: z.TokensDark.DarkMode.Content.Emphasis,
                activeFill: "rgba(57, 197, 130, 0.16)"
            },
            backdrop: {
                fill: z.TokensDark.Color.Common.Scrim
            },
            button: {
                disabled: z.TokensDark.Color.Content.Muted,
                destructiveContainedContent: z.TokensDark.Color.Content.Emphasis
            },
            label: {
                warningText: z.TokensDark.Color.System.Warning,
                importantContent: r[300],
                importantFill: r[1100],
                noticeContent: s[300],
                noticeFill: s[1100],
                informContent: u[300],
                informFill: u[1100],
                activeContent: t[300],
                activeFill: t[1100]
            },
            rating: {
                enabledBorder: z.TokensDark.Color.System.Warning,
                activeFill: z.TokensDark.Color.ActionStandard.Foreground
            },
            stickyFooter: {
                fill: z.TokensDark.Color.Common.Scrim
            },
            media: {
                fill: z.TokensDark.Color.OverMedia.OverMedia_300,
                toolbar: z.TokensDark.Color.Common.NavigationBar,
                overlay: z.TokensDark.DarkMode.OverMedia.OverMedia_200
            },
            mediaButtons: {
                onMediaLight: {
                    fill: z.TokensDark.DarkMode.Common.Shadow,
                    hover: z.TokensDark.DarkMode.Common.Scrim,
                    focus: z.TokensDark.DarkMode.Common.Scrim
                },
                onMediaDark: {
                    fill: z.TokensDark.Color.OverMedia.OverMedia_0,
                    hover: z.TokensDark.Color.OverMedia.OverMedia_300,
                    focus: z.TokensDark.Color.OverMedia.OverMedia_300
                },
                outlined: {
                    enabledBorder: J.outline,
                    hoverBorder: z.TokensDark.Color.Stroke.Emphasis,
                    focusBorder: z.TokensDark.Color.Stroke.Emphasis,
                    errorBorder: z.TokensDark.Color.System.Alert
                }
            },
            avatar: {
                fill: z.TokensDark.Color.Shift.Shift_400
            },
            slider: {
                trackInvertedBackground: (0, l.l)(L.disabled, .62),
                trackInvertedBorder: (0, l.l)(L.disabled, .62)
            },
            switch: {
                slideFill: z.TokensDark.Inverse.Content.Muted,
                knobFill: z.TokensDark.Color.Content.Emphasis,
                disabledKnob: z.TokensDark.Inverse.Content.Muted
            },
            inlineCode: {
                asText: {
                    fill: z.TokensDark.Color.Shift.Shift_400,
                    color: L.standard
                },
                asLink: {
                    fill: z.TokensDark.Color.Shift.Shift_400,
                    color: z.TokensDark.Color.Content.Link
                }
            },
            linearProgress: {
                backgroundSecondary: z.TokensDark.Inverse.Content.Muted
            },
            typography: {
                errorContent: z.TokensDark.Color.Extended.Red.Red_700,
                infoContent: z.TokensDark.Color.Extended.Blue.Blue_600,
                warningContent: K.notice.fill,
                successContent: K.active.fill
            }
        },
        N = {
            global: z.TokensDark.Color.Common.NavigationBar,
            default: z.TokensDark.Color.Common.NavigationBar
        },
        O = (0, b._)({
            mode: "dark",
            common: {
                black: z.TokensDark.DarkMode.Surface.Surface_0,
                white: z.TokensDark.LightMode.Surface.Surface_0
            },
            actionV2: K,
            content: L,
            states: I,
            surface: J,
            navigation: N,
            components: M
        }, G),
        P = {
            active: z.TokensLight.Color.System.Neutral,
            disabled: z.TokensLight.Color.Extended.Gray.Gray_200,
            dragged: z.TokensLight.Color.Shift.Shift_100,
            disabledBackground: z.TokensLight.Color.State.Hover,
            focusVisible: z.TokensLight.Color.Shift.Shift_300,
            focus: z.TokensLight.Color.State.Press,
            selected: z.TokensLight.Color.State.Press,
            hover: z.TokensLight.Color.State.Hover
        },
        Q = {
            outline: z.TokensLight.Color.Stroke.Emphasis,
            400: z.TokensLight.Color.Shift.Shift_100,
            300: z.TokensLight.Color.Surface.Surface_300,
            200: z.TokensLight.Color.Surface.Surface_200,
            100: z.TokensLight.Color.Surface.Surface_100,
            0: z.TokensLight.Color.Surface.Surface_0
        },
        R = {
            primaryBrand: {
                fill: z.TokensLight.Color.System.Emphasis,
                containedHoverFocus: z.TokensLight.Color.Extended.Blue.Blue_800
            },
            primary: {
                fill: z.TokensLight.Color.Content.Default,
                containedHoverFocus: z.TokensLight.Color.Content.Emphasis
            },
            secondary: {
                fill: z.TokensLight.Color.ActionStandard.Background,
                containedHoverFocus: z.TokensLight.Color.Shift.Shift_400
            },
            important: {
                fill: z.TokensLight.Color.System.Alert,
                containedHoverFocus: z.TokensLight.Color.Extended.Red.Red_900
            },
            notice: {
                fill: z.TokensLight.Color.System.Warning,
                containedHoverFocus: z.TokensLight.Color.Extended.Yellow.Yellow_500
            },
            active: {
                fill: z.TokensLight.Color.System.Success,
                containedHoverFocus: z.TokensLight.Color.Extended.Green.Green_600
            }
        },
        S = {
            standard: z.TokensLight.Color.Content.Emphasis,
            muted: z.TokensLight.Color.Content.Default,
            disabled: z.TokensLight.Color.Content.Muted,
            inverse: z.TokensLight.Inverse.Content.Emphasis,
            action: z.TokensLight.Color.Content.Link,
            static: {
                light: z.TokensLight.LightMode.Surface.Surface_0,
                dark: z.TokensLight.DarkMode.Surface.Surface_0
            },
            alert: {
                inform: z.TokensLight.Color.System.Emphasis,
                important: z.TokensLight.Color.System.Alert,
                active: z.TokensLight.Color.System.Success,
                notice: z.TokensLight.Color.System.Warning
            }
        },
        T = {
            divider: z.TokensLight.Color.Stroke.Default,
            input: {
                filled: {
                    enableFill: z.TokensLight.Color.Surface.Surface_200,
                    hoverFill: z.TokensLight.Color.Surface.Surface_300
                },
                outlined: {
                    enabledBorder: z.TokensLight.Color.Stroke.Default,
                    hoverBorder: z.TokensLight.Color.Content.Default,
                    focusBorder: z.TokensLight.Color.Content.Default,
                    errorBorder: z.TokensLight.Color.System.Alert
                }
            },
            alert: {
                importantContent: z.TokensLight.LightMode.Content.Emphasis,
                importantFill: "rgba(223, 40, 31, 0.16)",
                noticeContent: z.TokensLight.LightMode.Content.Emphasis,
                noticeFill: "rgba(242, 186, 42, 0.16)",
                informContent: z.TokensLight.LightMode.Content.Emphasis,
                informFill: "rgba(51, 95, 255, 0.16)",
                activeContent: z.TokensLight.LightMode.Content.Emphasis,
                activeFill: "rgba(57, 197, 130, 0.16)"
            },
            backdrop: {
                fill: z.TokensLight.Color.Common.Scrim
            },
            label: {
                warningText: z.TokensLight.Color.Extended.Yellow.Yellow_800,
                importantContent: r[1e3],
                importantFill: r[100],
                noticeContent: s[1e3],
                noticeFill: s[100],
                informContent: u[1e3],
                informFill: u[100],
                activeContent: t[1e3],
                activeFill: t[100]
            },
            button: {
                disabled: z.TokensLight.Color.Content.Muted,
                destructiveContainedContent: z.TokensDark.Color.Content.Emphasis
            },
            rating: {
                enabledBorder: z.TokensLight.Color.System.Warning,
                activeFill: z.TokensLight.Color.ActionStandard.Foreground
            },
            stickyFooter: {
                fill: z.TokensLight.Color.Common.Scrim
            },
            media: {
                fill: z.TokensLight.Color.OverMedia.OverMedia_300,
                toolbar: z.TokensLight.Color.Common.NavigationBar,
                overlay: z.TokensLight.DarkMode.OverMedia.OverMedia_200
            },
            mediaButtons: {
                onMediaLight: {
                    fill: z.TokensLight.DarkMode.Common.Shadow,
                    hover: z.TokensLight.DarkMode.Common.Scrim,
                    focus: z.TokensLight.DarkMode.Common.Scrim
                },
                onMediaDark: {
                    fill: z.TokensLight.Color.OverMedia.OverMedia_0,
                    hover: z.TokensLight.Color.OverMedia.OverMedia_300,
                    focus: z.TokensLight.Color.OverMedia.OverMedia_300
                },
                outlined: {
                    enabledBorder: Q.outline,
                    hoverBorder: z.TokensLight.Color.Stroke.Emphasis,
                    focusBorder: z.TokensLight.Color.Stroke.Emphasis,
                    errorBorder: z.TokensLight.Color.System.Alert
                }
            },
            avatar: {
                fill: z.TokensLight.Color.Shift.Shift_400
            },
            slider: {
                trackInvertedBackground: (0, l.l)(S.disabled, .62),
                trackInvertedBorder: (0, l.l)(S.disabled, .62)
            },
            switch: {
                slideFill: z.TokensLight.Inverse.Content.Muted,
                knobFill: z.TokensLight.Color.Content.Emphasis,
                disabledKnob: z.TokensLight.Inverse.Content.Muted
            },
            inlineCode: {
                asText: {
                    fill: z.TokensLight.Color.Shift.Shift_400,
                    color: S.standard
                },
                asLink: {
                    fill: z.TokensLight.Color.Shift.Shift_400,
                    color: z.TokensLight.Color.Content.Link
                }
            },
            linearProgress: {
                backgroundSecondary: z.TokensLight.Inverse.Content.Muted
            },
            typography: {
                errorContent: S.alert.important,
                infoContent: z.TokensLight.Color.Extended.Blue.Blue_800,
                warningContent: z.TokensLight.Color.Extended.Yellow.Yellow_800,
                successContent: z.TokensLight.Color.Extended.Green.Green_800
            }
        },
        U = {
            global: z.TokensLight.Color.Common.NavigationBar,
            default: z.TokensLight.Color.Common.NavigationBar
        },
        V = (0, b._)({
            mode: "light",
            common: {
                black: z.TokensLight.DarkMode.Surface.Surface_0,
                white: z.TokensLight.LightMode.Surface.Surface_0
            },
            actionV2: R,
            content: S,
            states: P,
            surface: Q,
            navigation: U,
            components: T
        }, H),
        W = {
            outline: "var(--dark-mode-stroke-emphasis)",
            400: "var(--dark-mode-shift-100)",
            300: "var(--dark-mode-surface-300)",
            200: "var(--dark-mode-surface-200)",
            100: "var(--dark-mode-surface-100)",
            0: "var(--dark-mode-surface-0)"
        },
        X = {
            primaryBrand: {
                fill: "var(--dark-mode-system-emphasis)",
                containedHoverFocus: "var(--color-extended-blue-600)"
            },
            primary: {
                fill: "var(--dark-mode-content-default)",
                containedHoverFocus: "var(--dark-mode-content-emphasis)"
            },
            secondary: {
                fill: "var(--dark-mode-action-standard-background)",
                containedHoverFocus: "var(--dark-mode-shift-400)"
            },
            important: {
                fill: "var(--dark-mode-system-alert)",
                containedHoverFocus: "var(--color-extended-red-700)"
            },
            notice: {
                fill: "var(--dark-mode-system-warning)",
                containedHoverFocus: "var(--color-extended-yellow-300)"
            },
            active: {
                fill: "var(--dark-mode-system-success)",
                containedHoverFocus: "var(--color-extended-green-400)"
            }
        },
        Y = {
            standard: "var(--dark-mode-content-emphasis)",
            muted: "var(--dark-mode-content-default)",
            disabled: "var(--dark-mode-content-muted)",
            inverse: "var(--light-mode-content-emphasis)",
            action: "var(--dark-mode-content-link)",
            static: {
                light: "var(--light-mode-surface-0)",
                dark: "var(--dark-mode-surface-0)"
            },
            alert: {
                inform: "var(--dark-mode-system-emphasis)",
                important: "var(--dark-mode-system-alert)",
                active: "var(--dark-mode-system-success)",
                notice: "var(--dark-mode-system-warning)"
            }
        },
        Z = (0, b._)({
            mode: "dark",
            common: {
                black: "var(--dark-mode-surface-0)",
                white: "var(--light-mode-surface-0)"
            },
            actionV2: X,
            content: Y,
            states: {
                active: "var(--dark-mode-system-neutral)",
                disabled: "var(--color-extended-gray-600)",
                dragged: "var(--dark-mode-shift-100)",
                disabledBackground: "var(--dark-mode-state-hover)",
                focusVisible: "var(--dark-mode-shift-300)",
                focus: "var(--dark-mode-state-press)",
                selected: "var(--dark-mode-state-press)",
                hover: "var(--dark-mode-state-hover)"
            },
            surface: W,
            navigation: {
                global: "var(--dark-mode-common-navigation-bar)",
                default: "var(--dark-mode-common-navigation-bar)"
            },
            components: {
                divider: "var(--dark-mode-stroke-default)",
                input: {
                    filled: {
                        enableFill: "var(--dark-mode-surface-200)",
                        hoverFill: "var(--dark-mode-surface-300)"
                    },
                    outlined: {
                        enabledBorder: "var(--dark-mode-stroke-default)",
                        hoverBorder: "var(--dark-mode-content-default)",
                        focusBorder: "var(--dark-mode-content-default)",
                        errorBorder: "var(--dark-mode-system-alert)"
                    }
                },
                alert: {
                    importantContent: "var(--dark-mode-content-emphasis)",
                    importantFill: "rgba(223, 40, 31, 0.16)",
                    noticeContent: "var(--dark-mode-content-emphasis)",
                    noticeFill: "rgba(242, 186, 42, 0.16)",
                    informContent: "var(--dark-mode-content-emphasis)",
                    informFill: "rgba(51, 95, 255, 0.16)",
                    activeContent: "var(--dark-mode-content-emphasis)",
                    activeFill: "rgba(57, 197, 130, 0.16)"
                },
                backdrop: {
                    fill: "var(--dark-mode-common-scrim)"
                },
                button: {
                    disabled: "var(--dark-mode-content-muted)",
                    destructiveContainedContent: "var(--dark-mode-content-emphasis)"
                },
                label: {
                    warningText: "var(--dark-mode-system-warning)",
                    importantContent: r[300],
                    importantFill: r[1100],
                    noticeContent: s[300],
                    noticeFill: s[1100],
                    informContent: u[300],
                    informFill: u[1100],
                    activeContent: t[300],
                    activeFill: t[1100]
                },
                rating: {
                    enabledBorder: "var(--dark-mode-system-warning)",
                    activeFill: "var(--dark-mode-action-standard-foreground)"
                },
                stickyFooter: {
                    fill: "var(--dark-mode-common-scrim)"
                },
                media: {
                    fill: "var(--dark-mode-over-media-300)",
                    toolbar: "var(--dark-mode-common-navigation-bar)",
                    overlay: "var(--dark-mode-over-media-200)"
                },
                mediaButtons: {
                    onMediaLight: {
                        fill: "var(--dark-mode-common-shadow)",
                        hover: "var(--dark-mode-common-scrim)",
                        focus: "var(--dark-mode-common-scrim)"
                    },
                    onMediaDark: {
                        fill: "var(--dark-mode-over-media-0)",
                        hover: "var(--dark-mode-over-media-300)",
                        focus: "var(--dark-mode-over-media-300)"
                    },
                    outlined: {
                        enabledBorder: W.outline,
                        hoverBorder: "var(--dark-mode-stroke-emphasis)",
                        focusBorder: "var(--dark-mode-stroke-emphasis)",
                        errorBorder: "var(--dark-mode-system-alert)"
                    }
                },
                avatar: {
                    fill: "var(--dark-mode-shift-400)"
                },
                slider: {
                    trackInvertedBackground: "color-mix(in srgb, white 62%, var(--dark-mode-content-muted))",
                    trackInvertedBorder: "color-mix(in srgb, white 62%, var(--dark-mode-content-muted))"
                },
                switch: {
                    slideFill: "var(--light-mode-content-muted)",
                    knobFill: "var(--dark-mode-content-emphasis)",
                    disabledKnob: "var(--light-mode-content-muted)"
                },
                inlineCode: {
                    asText: {
                        fill: "var(--dark-mode-shift-400)",
                        color: Y.standard
                    },
                    asLink: {
                        fill: "var(--dark-mode-shift-400)",
                        color: "var(--dark-mode-content-link)"
                    }
                },
                linearProgress: {
                    backgroundSecondary: "var(--light-mode-content-muted)"
                },
                typography: {
                    errorContent: "var(--color-extended-red-700)",
                    infoContent: "var(--color-extended-blue-600)",
                    warningContent: X.notice.fill,
                    successContent: X.active.fill
                }
            }
        }, G),
        $ = {
            outline: "var(--light-mode-stroke-emphasis)",
            400: "var(--light-mode-shift-100)",
            300: "var(--light-mode-surface-300)",
            200: "var(--light-mode-surface-200)",
            100: "var(--light-mode-surface-100)",
            0: "var(--light-mode-surface-0)"
        },
        _ = {
            standard: "var(--light-mode-content-emphasis)",
            muted: "var(--light-mode-content-default)",
            disabled: "var(--light-mode-content-muted)",
            inverse: "var(--dark-mode-content-emphasis)",
            action: "var(--light-mode-content-link)",
            static: {
                light: "var(--light-mode-surface-0)",
                dark: "var(--dark-mode-surface-0)"
            },
            alert: {
                inform: "var(--light-mode-system-emphasis)",
                important: "var(--light-mode-system-alert)",
                active: "var(--light-mode-system-success)",
                notice: "var(--light-mode-system-warning)"
            }
        },
        aa = (0, b._)({
            mode: "light",
            common: {
                black: "var(--dark-mode-surface-0)",
                white: "var(--light-mode-surface-0)"
            },
            actionV2: {
                primaryBrand: {
                    fill: "var(--light-mode-system-emphasis)",
                    containedHoverFocus: "var(--color-extended-blue-800)"
                },
                primary: {
                    fill: "var(--light-mode-content-default)",
                    containedHoverFocus: "var(--light-mode-content-emphasis)"
                },
                secondary: {
                    fill: "var(--light-mode-action-standard-background)",
                    containedHoverFocus: "var(--light-mode-shift-400)"
                },
                important: {
                    fill: "var(--light-mode-system-alert)",
                    containedHoverFocus: "var(--color-extended-red-900)"
                },
                notice: {
                    fill: "var(--light-mode-system-warning)",
                    containedHoverFocus: "var(--color-extended-yellow-500)"
                },
                active: {
                    fill: "var(--light-mode-system-success)",
                    containedHoverFocus: "var(--color-extended-green-600)"
                }
            },
            content: _,
            states: {
                active: "var(--light-mode-system-neutral)",
                disabled: "var(--color-extended-gray-200)",
                dragged: "var(--light-mode-shift-100)",
                disabledBackground: "var(--light-mode-state-hover)",
                focusVisible: "var(--light-mode-shift-300)",
                focus: "var(--light-mode-state-press)",
                selected: "var(--light-mode-state-press)",
                hover: "var(--light-mode-state-hover)"
            },
            surface: $,
            navigation: {
                global: "var(--light-mode-common-navigation-bar)",
                default: "var(--light-mode-common-navigation-bar)"
            },
            components: {
                divider: "var(--light-mode-stroke-default)",
                input: {
                    filled: {
                        enableFill: "var(--light-mode-surface-200)",
                        hoverFill: "var(--light-mode-surface-300)"
                    },
                    outlined: {
                        enabledBorder: "var(--light-mode-stroke-default)",
                        hoverBorder: "var(--light-mode-content-default)",
                        focusBorder: "var(--light-mode-content-default)",
                        errorBorder: "var(--light-mode-system-alert)"
                    }
                },
                alert: {
                    importantContent: "var(--light-mode-content-emphasis)",
                    importantFill: "rgba(223, 40, 31, 0.16)",
                    noticeContent: "var(--light-mode-content-emphasis)",
                    noticeFill: "rgba(242, 186, 42, 0.16)",
                    informContent: "var(--light-mode-content-emphasis)",
                    informFill: "rgba(51, 95, 255, 0.16)",
                    activeContent: "var(--light-mode-content-emphasis)",
                    activeFill: "rgba(57, 197, 130, 0.16)"
                },
                backdrop: {
                    fill: "var(--light-mode-common-scrim)"
                },
                label: {
                    warningText: "var(--light-mode-extended-yellow-800)",
                    importantContent: r[1e3],
                    importantFill: r[100],
                    noticeContent: s[1e3],
                    noticeFill: s[100],
                    informContent: u[1e3],
                    informFill: u[100],
                    activeContent: t[1e3],
                    activeFill: t[100]
                },
                button: {
                    disabled: "var(--light-mode-content-muted)",
                    destructiveContainedContent: "var(--dark-mode-content-emphasis)"
                },
                rating: {
                    enabledBorder: "var(--light-mode-system-warning)",
                    activeFill: "var(--light-mode-action-standard-foreground)"
                },
                stickyFooter: {
                    fill: "var(--light-mode-common-scrim)"
                },
                media: {
                    fill: "var(--light-mode-over-media-300)",
                    toolbar: "var(--light-mode-common-navigation-bar)",
                    overlay: "var(--dark-mode-over-media-200)"
                },
                mediaButtons: {
                    onMediaLight: {
                        fill: "var(--dark-mode-common-shadow)",
                        hover: "var(--dark-mode-common-scrim)",
                        focus: "var(--dark-mode-common-scrim)"
                    },
                    onMediaDark: {
                        fill: "var(--light-mode-over-media-0)",
                        hover: "var(--light-mode-over-media-300)",
                        focus: "var(--light-mode-over-media-300)"
                    },
                    outlined: {
                        enabledBorder: $.outline,
                        hoverBorder: "var(--light-mode-stroke-emphasis)",
                        focusBorder: "var(--light-mode-stroke-emphasis)",
                        errorBorder: "var(--light-mode-system-alert)"
                    }
                },
                avatar: {
                    fill: "var(--light-mode-shift-400)"
                },
                slider: {
                    trackInvertedBackground: "color-mix(in srgb, white 62%, var(--light-mode-content-muted))",
                    trackInvertedBorder: "color-mix(in srgb, white 62%, var(--light-mode-content-muted))"
                },
                switch: {
                    slideFill: "var(--dark-mode-content-muted)",
                    knobFill: "var(--light-mode-content-emphasis)",
                    disabledKnob: "var(--dark-mode-content-muted)"
                },
                inlineCode: {
                    asText: {
                        fill: "var(--light-mode-shift-400)",
                        color: _.standard
                    },
                    asLink: {
                        fill: "var(--light-mode-shift-400)",
                        color: "var(--light-mode-content-link)"
                    }
                },
                linearProgress: {
                    backgroundSecondary: "var(--dark-mode-content-muted)"
                },
                typography: {
                    errorContent: _.alert.important,
                    infoContent: "var(--color-extended-blue-800)",
                    warningContent: "var(--color-extended-yellow-800)",
                    successContent: "var(--color-extended-green-800)"
                }
            }
        }, H),
        ab = {
            outlined: "0px 0px 0px 1px rgba(255, 255, 255, 0.10)",
            subtle: "0px 1px 4px 0px rgba(0, 0, 0, 0.12), 0px 1px 1px 0px rgba(0, 0, 0, 0.12)",
            overlay: "0px 6px 20px 0px rgba(0, 0, 0, 0.08), 0px 4px 16px 0px rgba(0, 0, 0, 0.04)"
        },
        ac = {
            outlined: "0px 0px 0px 1px rgba(187, 194, 209, 0.12)",
            subtle: "0px 1px 4px 0px rgba(0, 0, 0, 0.24), 0px 1px 1px 0px rgba(0, 0, 0, 0.16)",
            overlay: "0px 6px 20px 0px rgba(0, 0, 0, 0.16), 0px 4px 16px 0px rgba(0, 0, 0, 0.12)"
        },
        ad = a.i(433659),
        ae = a.i(555825),
        af = a.i(462803);
    a.i(643766);
    var ag = function(a, d) {
            var f, g, k, l;
            return {
                typography: c.U,
                palette: a,
                shadows: e,
                elevation: d,
                border: h,
                breakpoints: {
                    values: {
                        xs: 0,
                        sm: 601,
                        md: 1141,
                        lg: 1521,
                        xl: 1921,
                        XSmall: 0,
                        Small: 361,
                        Medium: 601,
                        Large: 1141,
                        XLarge: 1521,
                        XXLarge: 1921
                    }
                },
                components: {
                    MuiSvgIcon: {
                        variants: [{
                            props: {
                                fontSize: "large"
                            },
                            style: {
                                fontSize: 24
                            }
                        }, {
                            props: {
                                fontSize: "medium"
                            },
                            style: {
                                fontSize: 20
                            }
                        }, {
                            props: {
                                fontSize: "small"
                            },
                            style: {
                                fontSize: 16
                            }
                        }]
                    },
                    MuiCssBaseline: {
                        styleOverrides: j(c.I.reduce(function(a, b) {
                            return "".concat(a, "@font-face {\n    ").concat(Object.keys(b).map(function(a) {
                                return "".concat(i(a), ": ").concat(b[a], ";")
                            }).join("\n"), "\n}\n")
                        }, ""), (l = c.U.body2, "body {\n  ".concat(Object.keys(l).map(function(a) {
                            return "".concat(i(a), ": ").concat(l[a], ";")
                        }).join("\n"), "\n}\n")))
                    },
                    MuiMenuItem: {
                        styleOverrides: {
                            root: ((f = {})["&.".concat(ae.m.selected)] = ((g = {
                                backgroundColor: a.action.selected
                            })["&.".concat(ae.m.focusVisible)] = {
                                backgroundColor: a.action.selected
                            }, g["&:hover"] = {
                                backgroundColor: a.action.selected
                            }, g), f)
                        }
                    },
                    MuiPopper: {
                        defaultProps: {
                            sx: (0, b._)({}, h.radius.large)
                        }
                    },
                    MuiPaper: {
                        styleOverrides: {
                            root: ((k = {
                                "&.MuiPickersPopper-paper": (0, b._)({}, h.radius.large)
                            })["&.".concat(af.p.elevation)] = {
                                backgroundImage: "none"
                            }, k)
                        }
                    }
                }
            }
        },
        ah = (0, ad.f)(ag(O, ac)),
        ai = (0, ad.f)(ag(V, ab)),
        aj = (0, ad.f)(ag(Z, ac)),
        ak = (0, ad.f)(ag(aa, ab));
    a.s(["L", 0, aj, "_", 0, ak, "i", 0, ai, "q", 0, ah], 50971)
}]);

//# debugId=aaaf76b6-e83d-4774-595d-66ced2a6ccfd
//# sourceMappingURL=178cw242qm4p0.js.map