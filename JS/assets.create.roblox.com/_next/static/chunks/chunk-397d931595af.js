;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "08347027-d5d9-fce5-0f9b-e8066c3aff73")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, (() => {
    "use strict";
    return [29506, a => {
        var b = a.i(643766);
        a.i(498072);
        var c = "u" > typeof window ? b.useLayoutEffect : b.useEffect,
            d = "u" < typeof window;
        a.s(["f", 0, function(a) {
            let {
                defaultValue: e = !1,
                initializeWithValue: f = !0
            } = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {}, g = a => d ? e : window.matchMedia(a).matches, [h, i] = (0, b.useState)(() => f ? g(a) : e);

            function j() {
                i(g(a))
            }
            return c(() => {
                let b = window.matchMedia(a);
                return j(), b.addListener ? b.addListener(j) : b.addEventListener("change", j), () => {
                    b.removeListener ? b.removeListener(j) : b.removeEventListener("change", j)
                }
            }, [a]), h
        }])
    }, 345187, a => {
        var b = a.i(368999),
            c = a.i(613175),
            d = a.i(249024),
            e = a.i(885404),
            f = a.i(335020),
            g = a.i(643766),
            h = a.i(637068);
        let i = {
                Small: "XSmall",
                Medium: "Small",
                Large: "Medium"
            },
            j = {
                Small: ["height-600", "text-label-small"],
                Medium: ["height-800", "text-label-medium"],
                Large: ["height-1000", "text-label-medium"]
            },
            k = {
                Small: "padding-left-small",
                Medium: "padding-left-medium",
                Large: "padding-left-large"
            },
            l = {
                Small: "padding-left-small",
                Medium: "padding-left-medium",
                Large: "padding-left-medium"
            },
            m = {
                Small: "padding-right-small",
                Medium: "padding-right-medium",
                Large: "padding-right-large"
            },
            n = {
                Small: "padding-right-small",
                Medium: "padding-right-medium",
                Large: "padding-right-medium"
            },
            o = {
                Small: "padding-left-xsmall",
                Medium: "padding-left-[var(--size-150)]",
                Large: "padding-left-small"
            },
            p = {
                Small: "padding-right-[var(--size-150)]",
                Medium: "padding-right-small",
                Large: "padding-right-[var(--size-250)]"
            },
            q = {
                Standard: "bg-shift-300",
                Utility: "bg-none"
            },
            r = {
                Small: "size-[var(--icon-size-xsmall)]",
                Medium: "size-[var(--icon-size-small)]",
                Large: "size-[var(--icon-size-medium)]"
            },
            s = a => {
                let {
                    iconName: b,
                    node: c,
                    size: e
                } = a;
                return null != b ? g.default.createElement(d.f, {
                    name: b,
                    size: i[e]
                }) : null != c ? g.default.createElement("span", {
                    className: (0, f.U)("inline-flex items-center justify-center shrink-0", r[e])
                }, c) : null
            },
            t = (0, g.forwardRef)((a, d) => {
                var i;
                let {
                    className: r,
                    style: t,
                    text: u,
                    isDisabled: v = !1,
                    size: w = "Medium",
                    variant: x = "Standard",
                    leadingIconName: y,
                    leadingIconNode: z,
                    trailingIconName: A,
                    trailingIconNode: B,
                    ...C
                } = a, D = (0, g.useContext)(e.f), E = null != (i = null == D ? void 0 : D.size) ? i : w, F = v || (null == D ? void 0 : D.isDisabled) || !1, G = null != y || null != z, H = null != A || null != B, I = (0, f.U)(F ? c.f : [b.Y, "cursor-pointer"], "relative flex justify-center items-center radius-circle stroke-none", G ? l[E] : k[E], H ? n[E] : m[E], j[E], r), J = g.default.createElement(g.default.Fragment, null, g.default.createElement(b.v, null), g.default.createElement(s, {
                    iconName: y,
                    node: z,
                    size: E
                }), g.default.createElement("span", {
                    className: (0, f.U)("padding-y-xsmall text-no-wrap text-truncate-end", G && o[E], H && p[E])
                }, u), g.default.createElement(s, {
                    iconName: A,
                    node: B,
                    size: E
                })), K = {
                    textDecoration: "none",
                    ...t
                };
                if (C.asChild) {
                    let {
                        as: a,
                        asChild: b,
                        children: c,
                        ...e
                    } = C, i = g.default.Children.only(c), j = a => {
                        a.preventDefault(), a.stopPropagation()
                    };
                    return g.default.createElement(h.M, {
                        ref: d,
                        ...e,
                        "aria-disabled": F || void 0,
                        tabIndex: F ? -1 : e.tabIndex,
                        onClickCapture: F ? j : e.onClickCapture,
                        onAuxClickCapture: F ? j : e.onAuxClickCapture,
                        className: (0, f.U)(I, q[x], "content-action-utility"),
                        style: K
                    }, g.default.cloneElement(i, {}, J))
                }
                if ("a" === C.as) {
                    let {
                        as: a,
                        href: b,
                        ...c
                    } = C;
                    return g.default.createElement("a", {
                        ref: d,
                        ...c,
                        "aria-disabled": F,
                        href: F ? void 0 : b,
                        className: (0, f.U)(I, q[x], "content-action-utility"),
                        style: K
                    }, J)
                }
                let {
                    as: L,
                    isChecked: M,
                    onCheckedChange: N,
                    ...O
                } = C;
                return g.default.createElement("button", {
                    ref: d,
                    type: "button",
                    ...O,
                    className: (0, f.U)(M ? "bg-inverse-surface-0" : q[x], M ? "content-inverse-emphasis" : "content-action-utility", I),
                    style: K,
                    "aria-pressed": M,
                    disabled: F,
                    onClick: null == N ? void 0 : () => N(!M)
                }, J)
            });
        a.s(["f", 0, t])
    }, 781510, a => {
        var b = a.i(335020),
            c = a.i(643766);
        let d = {
                "1:1": "aspect-1-1",
                "5:4": "aspect-5-4",
                "4:5": "aspect-4-5",
                "4:3": "aspect-4-3",
                "16:9": "aspect-16-9",
                "2:1": "aspect-2-1"
            },
            e = (0, c.forwardRef)((a, e) => {
                let {
                    className: f,
                    aspectRatio: g = "1:1",
                    alt: h,
                    containerClassName: i,
                    ...j
                } = a;
                return c.default.createElement("div", {
                    className: (0, b.U)("foundation-web-media clip", d[g], i)
                }, c.default.createElement("img", {
                    ref: e,
                    className: (0, b.U)("foundation-web-media-image", f),
                    alt: h,
                    ...j
                }))
            });
        e.displayName = "Media", a.s(["f", 0, e])
    }, 829238, a => {
        var b = a.i(249024),
            c = a.i(368999),
            d = a.i(307640),
            e = a.i(335020),
            f = a.i(643766);
        let g = {
                Small: "XSmall",
                Medium: "Small"
            },
            h = {
                Small: "size-600",
                Medium: "size-800"
            },
            i = {
                Small: "text-label-small",
                Medium: "text-label-medium"
            },
            j = (a, b) => b ? "Page ".concat(a, ", current page") : "Go to page ".concat(a),
            k = (0, f.forwardRef)((a, b) => {
                let {
                    currentPage: k,
                    totalPages: l,
                    onPageChange: m,
                    navType: n = "MultiPage",
                    size: o = "Medium",
                    hasFirstLastButtons: p,
                    firstPageLabel: q,
                    previousPageLabel: r,
                    nextPageLabel: s,
                    lastPageLabel: t,
                    pageLabel: u = j,
                    isAlwaysVisible: v = !1,
                    className: w,
                    "aria-label": x,
                    ...y
                } = a, z = Math.max(0, Math.floor(l)), A = Math.min(Math.max(1, Math.floor(k)), Math.max(1, z)), B = 0 === z || 1 === A, C = 0 === z || A === z;
                if (z <= 1 && !v) return null;
                let D = [];
                if ("MultiPage" === n) D = z <= 7 ? Array.from({
                    length: z
                }, (a, b) => b + 1) : A <= 4 ? [1, 2, 3, 4, 5, "trailing-ellipsis", z] : A >= z - 3 ? [1, "leading-ellipsis", z - 4, z - 3, z - 2, z - 1, z] : [1, "leading-ellipsis", A - 1, A, A + 1, "trailing-ellipsis", z];
                else "SinglePage" === n && z > 0 && (D = [A]);
                let E = g[o];
                return f.default.createElement("nav", {
                    ref: b,
                    "aria-label": x,
                    className: (0, e.U)("foundation-web-pagination inline-flex items-center gap-small", w),
                    ...y
                }, f.default.createElement("div", {
                    className: "flex items-center gap-xsmall"
                }, p && f.default.createElement(d.f, {
                    icon: "icon-regular-double-chevron-large-left",
                    ariaLabel: q,
                    size: E,
                    variant: "Utility",
                    isCircular: !0,
                    isDisabled: B,
                    onClick: () => m(1)
                }), f.default.createElement(d.f, {
                    icon: "icon-regular-chevron-small-left",
                    ariaLabel: r,
                    size: E,
                    variant: "Utility",
                    isCircular: !0,
                    isDisabled: B,
                    onClick: () => m(A - 1)
                })), D.length > 0 && f.default.createElement("div", {
                    className: "flex items-center gap-xsmall"
                }, D.map(a => "number" != typeof a ? f.default.createElement("span", {
                    key: a,
                    "aria-hidden": "true",
                    className: (0, e.U)("inline-flex items-center justify-center content-action-utility select-none", h[o], i[o])
                }, "…") : a === A ? f.default.createElement("span", {
                    key: a,
                    role: "img",
                    "aria-current": "page",
                    "aria-label": u(a, !0),
                    className: (0, e.U)("inline-flex items-center justify-center radius-circle bg-inverse-surface-0 content-inverse-emphasis select-none", h[o], i[o])
                }, a) : f.default.createElement("button", {
                    key: a,
                    type: "button",
                    "aria-label": u(a, !1),
                    className: (0, e.U)("relative clip group/interactable focus-visible:outline-focus disabled:outline-none", "relative inline-flex items-center justify-center radius-circle stroke-none bg-none content-action-utility cursor-pointer", h[o], i[o]),
                    onClick: () => m(a)
                }, f.default.createElement(c.v, null), a))), f.default.createElement("div", {
                    className: "flex items-center gap-xsmall"
                }, f.default.createElement(d.f, {
                    icon: "icon-regular-chevron-small-right",
                    ariaLabel: s,
                    size: E,
                    variant: "Utility",
                    isCircular: !0,
                    isDisabled: C,
                    onClick: () => m(A + 1)
                }), p && f.default.createElement(d.f, {
                    icon: "icon-regular-double-chevron-large-right",
                    ariaLabel: t,
                    size: E,
                    variant: "Utility",
                    isCircular: !0,
                    isDisabled: C,
                    onClick: () => m(z)
                })))
            });
        k.displayName = "Pagination";
        let l = (0, f.createContext)(null),
            m = a => {
                let b = (0, f.useContext)(l);
                if (!b) throw Error("".concat(a, " must be used within a <Table>"));
                return b
            },
            n = {
                XSmall: "height-800",
                Small: "height-1200",
                Medium: "height-1500"
            },
            o = {
                XSmall: "padding-x-medium",
                Small: "padding-x-large",
                Medium: "padding-x-xlarge"
            },
            p = {
                XSmall: "padding-y-xsmall",
                Small: "padding-y-small",
                Medium: "padding-y-medium"
            },
            q = {
                XSmall: "text-title-small",
                Small: "text-title-small",
                Medium: "text-title-medium"
            },
            r = {
                XSmall: "text-body-small",
                Small: "text-body-small",
                Medium: "text-body-medium"
            },
            s = {
                start: "text-align-x-start",
                center: "text-align-x-center",
                end: "text-align-x-end"
            },
            t = {
                start: "justify-start",
                center: "justify-center",
                end: "justify-end"
            },
            u = (0, f.forwardRef)((a, b) => {
                let {
                    children: c,
                    size: d = "Medium",
                    variant: g = "Divided",
                    hasDivider: h = !0,
                    className: i,
                    ...j
                } = a, k = (0, f.useMemo)(() => ({
                    size: d,
                    variant: g
                }), [d, g]), m = "Framed" === g;
                return f.default.createElement(l.Provider, {
                    value: k
                }, f.default.createElement("div", {
                    className: (0, e.U)("width-full", m && "radius-medium clip stroke-standard stroke-default")
                }, f.default.createElement("table", {
                    ref: b,
                    className: (0, e.U)("foundation-web-table width-full content-default", h && "foundation-web-table-column-dividers", i),
                    ...j
                }, c)))
            });
        u.displayName = "Table";
        let v = (0, f.forwardRef)((a, b) => {
            let {
                children: c,
                className: d,
                ...g
            } = a;
            return m("TableHeader"), f.default.createElement("thead", {
                ref: b,
                className: (0, e.U)("foundation-web-table-header", d),
                ...g
            }, c)
        });
        v.displayName = "TableHeader";
        let w = (0, f.forwardRef)((a, b) => {
            let {
                children: c,
                className: d,
                ...g
            } = a;
            return m("TableBody"), f.default.createElement("tbody", {
                ref: b,
                className: (0, e.U)("foundation-web-table-body", d),
                ...g
            }, c)
        });
        w.displayName = "TableBody";
        let x = (0, f.forwardRef)((a, b) => {
            let {
                children: c,
                className: d,
                isInteractive: g = !1,
                isHoverable: h = !1,
                isSelected: i = !1,
                isDisabled: j = !1,
                onClick: k,
                onKeyDown: l,
                tabIndex: n,
                role: o,
                ...p
            } = a;
            m("TableRow");
            let q = g ? {
                role: null != o ? o : "row",
                tabIndex: null != n ? n : 0,
                onClick: j ? void 0 : k,
                onKeyDown: a => {
                    j || (null == l || l(a), a.defaultPrevented || ("Enter" === a.key || " " === a.key) && (a.preventDefault(), null == k || k(a)))
                }
            } : {
                role: o,
                tabIndex: n,
                onClick: k,
                onKeyDown: l
            };
            return f.default.createElement("tr", {
                ref: b,
                "aria-selected": g ? i : void 0,
                "aria-disabled": !!g && !!j || void 0,
                "data-selected": i || void 0,
                className: (0, e.U)("foundation-web-table-row", (g || h) && "hover:bg-shift-100", g && !j && "cursor-pointer", g && j && "opacity-disabled pointer-events-none", i && "bg-shift-200", d),
                ...q,
                ...p
            }, c)
        });
        x.displayName = "TableRow";
        let y = (0, f.forwardRef)((a, c) => {
            let {
                children: d,
                className: g,
                sortDirection: h,
                onSort: i,
                align: j = "start",
                sortLabel: k,
                scope: l,
                ...n
            } = a, {
                size: r
            } = m("TableHeaderCell"), u = !!i, v = null != h ? h : "none", w = u && f.default.createElement(b.f, {
                name: "descending" === v ? "icon-regular-arrow-small-down" : "icon-regular-arrow-small-up",
                size: "XSmall",
                className: (0, e.U)("shrink-0 content-muted", "none" === v && "invisible group-hover/sort:visible group-focus-visible/sort:visible")
            }), x = f.default.createElement("div", {
                className: (0, e.U)("flex items-center gap-xsmall", q[r], "content-muted", t[j])
            }, "end" === j && w, u && "center" === j && f.default.createElement("span", {
                "aria-hidden": !0,
                "data-testid": "foundation-web-table-sort-icon-spacer",
                className: "shrink-0 invisible size-[var(--icon-size-xsmall)]"
            }), f.default.createElement("span", {
                className: "text-truncate-end"
            }, d), "end" !== j && w), y = "string" == typeof d ? "Sort by ".concat(d) : void 0;
            return f.default.createElement("th", {
                ref: c,
                scope: null != l ? l : "col",
                "aria-sort": u ? v : void 0,
                className: (0, e.U)("foundation-web-table-header-cell foundation-web-table-header-cell-divider", p[r], o[r], s[j], "content-muted", g),
                ...n
            }, u ? f.default.createElement("button", {
                type: "button",
                className: "group/sort bg-none stroke-none padding-none margin-none cursor-pointer width-full content-inherit [font:inherit] [text-align:inherit] focus-visible:outline-focus hover:content-default radius-small",
                onClick: i,
                "aria-label": null != k ? k : y
            }, x) : x)
        });
        y.displayName = "TableHeaderCell";
        let z = (0, f.forwardRef)((a, b) => {
            let {
                children: c,
                className: d,
                align: g = "start",
                ...h
            } = a, {
                size: i
            } = m("TableCell");
            return f.default.createElement("td", {
                ref: b,
                className: (0, e.U)("foundation-web-table-cell foundation-web-table-row-divider", n[i], o[i], r[i], s[g], "content-default", d),
                ...h
            }, c)
        });
        z.displayName = "TableCell";
        let A = {
                XSmall: "padding-x-small",
                Small: "padding-x-medium",
                Medium: "padding-x-large"
            },
            B = {
                XSmall: "padding-y-xsmall",
                Small: "padding-y-small",
                Medium: "padding-y-medium"
            },
            C = {
                XSmall: "text-title-small",
                Small: "text-title-small",
                Medium: "text-title-small"
            },
            D = {
                XSmall: "text-body-small",
                Small: "text-body-small",
                Medium: "text-body-medium"
            },
            E = (0, f.forwardRef)((a, b) => {
                let {
                    size: c = "Medium",
                    page: d,
                    rowsPerPage: g,
                    totalRows: h,
                    rowsPerPageOptions: i = [10, 25, 50],
                    onPageChange: j,
                    onRowsPerPageChange: l,
                    paginationAriaLabel: m,
                    rowsPerPageLabel: n = "Rows per page",
                    firstPageLabel: o = "First page",
                    previousPageLabel: p = "Previous page",
                    nextPageLabel: q = "Next page",
                    lastPageLabel: r = "Last page",
                    rangeLabel: s,
                    className: t,
                    ...u
                } = a, v = Math.max(1, Math.ceil(h / g)), w = 0 === h ? 0 : d * g + 1, x = Math.min((d + 1) * g, h), y = (0, f.useCallback)(a => {
                    let b = Number(a.target.value);
                    null == l || l(b), j(0)
                }, [l, j]);
                return f.default.createElement("div", {
                    ref: b,
                    className: (0, e.U)("flex items-center justify-end", A[c], B[c], t),
                    ...u
                }, f.default.createElement("div", {
                    className: "flex items-center gap-large"
                }, f.default.createElement("div", {
                    className: "flex items-center gap-xlarge"
                }, l && f.default.createElement("div", {
                    className: "flex items-center gap-small"
                }, f.default.createElement("span", {
                    className: (0, e.U)(C[c], "content-default")
                }, n), f.default.createElement("div", {
                    className: "foundation-web-table-pagination-select-wrapper relative"
                }, f.default.createElement("select", {
                    className: (0, e.U)("foundation-web-table-pagination-select", C[c], "content-default bg-action-standard radius-small cursor-pointer", "Medium" === c ? "height-800 padding-x-medium" : "height-600 padding-x-small"),
                    value: g,
                    onChange: y,
                    "aria-label": n
                }, i.map(a => f.default.createElement("option", {
                    key: a,
                    value: a
                }, a))))), f.default.createElement("span", {
                    className: (0, e.U)(D[c], "content-default")
                }, s ? s(w, x, h) : "".concat(w, "-").concat(x, " of ").concat(h))), f.default.createElement(k, {
                    "aria-label": m,
                    currentPage: d + 1,
                    totalPages: v,
                    navType: "NoPage",
                    size: "Medium" === c ? "Medium" : "Small",
                    hasFirstLastButtons: !0,
                    isAlwaysVisible: !0,
                    firstPageLabel: o,
                    previousPageLabel: p,
                    nextPageLabel: q,
                    lastPageLabel: r,
                    onPageChange: a => j(a - 1)
                })))
            });
        E.displayName = "TablePagination", a.s(["E", 0, v, "N", 0, x, "U", 0, y, "c", 0, E, "d", 0, z, "s", 0, u, "z", 0, w], 829238)
    }, 151841, a => {
        var b = a.i(613175),
            c = a.i(249024),
            d = a.i(975421),
            e = a.i(634753),
            f = a.i(200921),
            g = a.i(335020),
            h = a.i(643766);
        let i = {
                XSmall: "padding-x-small",
                Small: "padding-x-medium",
                Medium: "padding-x-medium",
                Large: "padding-x-medium"
            },
            j = {
                XSmall: "gap-x-xsmall",
                Small: "gap-x-small",
                Medium: "gap-x-small",
                Large: "gap-x-small"
            },
            k = {
                XSmall: "height-600",
                Small: "height-800",
                Medium: "height-1000",
                Large: "height-1200"
            },
            l = {
                XSmall: "radius-small",
                Small: "radius-medium",
                Medium: "radius-medium",
                Large: "radius-medium"
            },
            m = {
                XSmall: "text-title-small",
                Small: "text-title-small",
                Medium: "text-title-medium",
                Large: "text-title-large"
            },
            n = {
                XSmall: ["text-body-small", "placeholder:text-body-small"],
                Small: ["text-body-small", "placeholder:text-body-small"],
                Medium: ["text-body-medium", "placeholder:text-body-medium"],
                Large: ["text-body-large", "placeholder:text-body-large"]
            },
            o = (0, h.forwardRef)((a, o) => {
                let {
                    label: p,
                    labelTooltip: q,
                    leadingIconName: r,
                    trailingIconName: s,
                    leadingIconNode: t,
                    trailingIconNode: u,
                    hasError: v,
                    error: w,
                    helperText: x,
                    size: y,
                    variant: z = "Standard",
                    isRequired: A,
                    isDisabled: B,
                    className: C,
                    style: D,
                    inputContainerClassName: E,
                    inputContainerClassStyle: F,
                    id: G,
                    ...H
                } = a, I = (0, d.f)(), J = G || I, K = "".concat(J, "-description"), L = null != y ? y : "Large", M = v || !!w, N = w || x, O = (0, h.useMemo)(() => r ? h.default.createElement(c.f, {
                    name: r,
                    size: L,
                    className: "content-emphasis",
                    "data-testid": "text-input-leading-icon"
                }) : t, [r, t, L]), P = (0, h.useMemo)(() => s ? h.default.createElement(c.f, {
                    name: s,
                    size: L,
                    className: "content-emphasis",
                    "data-testid": "text-input-trailing-icon"
                }) : u, [L, s, u]), Q = p ? h.default.createElement("label", {
                    htmlFor: J,
                    className: (0, g.U)(m[L], "content-emphasis")
                }, p, A && h.default.createElement(h.default.Fragment, null, " ", h.default.createElement("span", {
                    className: "content-default"
                }, "*"))) : null;
                return h.default.createElement("div", {
                    "data-testid": "text-input-wrapper",
                    className: (0, g.U)("flex width-full flex-col gap-small ".concat(C), {
                        [b.f]: B
                    }),
                    style: D
                }, Q && (q ? h.default.createElement("div", {
                    className: "flex items-center gap-xsmall"
                }, Q, h.default.createElement(e.f, q)) : Q), h.default.createElement("div", {
                    "data-testid": "text-input-container",
                    className: (0, g.U)("foundation-web-input flex items-center width-full", f.U[z], f.L[z], E, k[L], l[L], i[L], j[L], M ? "stroke-system-alert focus-within:stroke-system-alert" : "stroke-contrast-alpha focus-within:stroke-system-emphasis"),
                    style: F
                }, O, h.default.createElement("input", {
                    type: "text",
                    id: J,
                    ref: o,
                    className: (0, g.U)("width-full padding-none bg-none stroke-none outline-none content-emphasis placeholder:content-muted", n[L]),
                    style: {
                        appearance: "none"
                    },
                    "aria-invalid": M,
                    "aria-describedby": N ? K : void 0,
                    required: A,
                    ...H,
                    disabled: B
                }), P), N && h.default.createElement("span", {
                    id: K,
                    className: (0, g.U)("text-caption-small", {
                        "content-system-alert": M,
                        "content-default": !M
                    })
                }, N))
            });
        o.displayName = "TextInput", a.s(["f", 0, o])
    }, 967677, a => {
        var b = a.i(225226),
            c = a.i(643766),
            d = a.i(231543),
            e = a.i(130933),
            f = a.i(179183),
            g = a.i(433659),
            h = a.i(365434),
            i = a.i(677484),
            j = a.i(785517),
            k = a.i(422166),
            l = a.i(268953);

        function m(a) {
            return (0, g.g)("MuiAlertTitle", a)
        }(0, i.g)("MuiAlertTitle", ["root"]);
        let n = ["className"],
            o = (0, h.s)(k.T, {
                name: "MuiAlertTitle",
                slot: "Root",
                overridesResolver: (a, b) => b.root
            })(a => {
                let {
                    theme: b
                } = a;
                return {
                    fontWeight: b.typography.fontWeightMedium,
                    marginTop: -2
                }
            }),
            p = c.forwardRef(function(a, b) {
                let c = (0, l.u)({
                        props: a,
                        name: "MuiAlertTitle"
                    }),
                    {
                        className: d
                    } = c,
                    e = (0, g._)(c, n),
                    i = (a => {
                        let {
                            classes: b
                        } = a;
                        return (0, h.a)({
                            root: ["root"]
                        }, m, b)
                    })(c);
                return (0, j.jsx)(o, (0, f._)({
                    gutterBottom: !0,
                    component: "div",
                    ownerState: c,
                    ref: b,
                    className: (0, h.c)(i.root, d)
                }, e))
            });
        var q = (0, d.f)({
                name: "AlertTitle"
            })(function(a) {
                return {
                    root: (0, b._)((0, b._)({}, a.typography.alertTitle), {
                        margin: "-1px 0"
                    })
                }
            }),
            r = (0, c.forwardRef)(function(a, d) {
                var f = a.classes,
                    g = a.className,
                    h = (0, b.a)(a, ["classes", "className"]),
                    i = q(void 0, {
                        props: {
                            classes: (0, e.f)(f, g)
                        }
                    });
                return c.default.createElement(p, (0, b._)({}, h, {
                    classes: i.classes,
                    ref: d
                }))
            });
        a.s(["f", 0, r], 967677)
    }, 649499, a => {
        var b = a.i(277199);
        a.s(["f", () => b.N])
    }, 391864, a => {
        var b = a.i(225226),
            c = a.i(643766),
            d = a.i(231543),
            e = a.i(130933),
            f = a.i(677484),
            g = a.i(433659),
            h = a.i(179183),
            i = a.i(365434),
            j = a.i(629156),
            k = a.i(266062),
            l = a.i(785517),
            m = a.i(350134),
            n = a.i(268953),
            o = a.i(171847);
        a.i(475252);
        var p = (0, k.c)((0, l.jsx)("path", {
                d: "M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm0 18c-4.42 0-8-3.58-8-8s3.58-8 8-8 8 3.58 8 8-3.58 8-8 8z"
            }), "RadioButtonUnchecked"),
            q = (0, k.c)((0, l.jsx)("path", {
                d: "M8.465 8.465C9.37 7.56 10.62 7 12 7C14.76 7 17 9.24 17 12C17 13.38 16.44 14.63 15.535 15.535C14.63 16.44 13.38 17 12 17C9.24 17 7 14.76 7 12C7 10.62 7.56 9.37 8.465 8.465Z"
            }), "RadioButtonChecked");
        let r = (0, i.s)("span", {
                name: "MuiRadioButtonIcon",
                shouldForwardProp: i.r
            })({
                position: "relative",
                display: "flex"
            }),
            s = (0, i.s)(p, {
                name: "MuiRadioButtonIcon"
            })({
                transform: "scale(1)"
            }),
            t = (0, i.s)(q, {
                name: "MuiRadioButtonIcon"
            })(a => {
                let {
                    theme: b,
                    ownerState: c
                } = a;
                return (0, h._)({
                    left: 0,
                    position: "absolute",
                    transform: "scale(0)",
                    transition: b.transitions.create("transform", {
                        easing: b.transitions.easing.easeIn,
                        duration: b.transitions.duration.shortest
                    })
                }, c.checked && {
                    transform: "scale(1)",
                    transition: b.transitions.create("transform", {
                        easing: b.transitions.easing.easeOut,
                        duration: b.transitions.duration.shortest
                    })
                })
            });

        function u(a) {
            let {
                checked: b = !1,
                classes: c = {},
                fontSize: d
            } = a, e = (0, h._)({}, a, {
                checked: b
            });
            return (0, l.jsxs)(r, {
                className: c.root,
                ownerState: e,
                children: [(0, l.jsx)(s, {
                    fontSize: d,
                    className: c.background,
                    ownerState: e
                }), (0, l.jsx)(t, {
                    fontSize: d,
                    className: c.dot,
                    ownerState: e
                })]
            })
        }

        function v(a) {
            return (0, g.g)("MuiRadio", a)
        }
        var w = (0, f.g)("MuiRadio", ["root", "checked", "disabled", "colorPrimary", "colorSecondary", "sizeSmall"]);
        let x = ["checked", "checkedIcon", "color", "icon", "name", "onChange", "size", "className"],
            y = (0, i.s)(j.S, {
                shouldForwardProp: a => (0, i.r)(a) || "classes" === a,
                name: "MuiRadio",
                slot: "Root",
                overridesResolver: (a, b) => {
                    let {
                        ownerState: c
                    } = a;
                    return [b.root, "medium" !== c.size && b["size".concat((0, g.a)(c.size))], b["color".concat((0, g.a)(c.color))]]
                }
            })(a => {
                let {
                    theme: b,
                    ownerState: c
                } = a;
                return (0, h._)({
                    color: (b.vars || b).palette.text.secondary
                }, !c.disableRipple && {
                    "&:hover": {
                        backgroundColor: b.vars ? "rgba(".concat("default" === c.color ? b.vars.palette.action.activeChannel : b.vars.palette[c.color].mainChannel, " / ").concat(b.vars.palette.action.hoverOpacity, ")") : (0, g.b)("default" === c.color ? b.palette.action.active : b.palette[c.color].main, b.palette.action.hoverOpacity),
                        "@media (hover: none)": {
                            backgroundColor: "transparent"
                        }
                    }
                }, "default" !== c.color && {
                    ["&.".concat(w.checked)]: {
                        color: (b.vars || b).palette[c.color].main
                    }
                }, {
                    ["&.".concat(w.disabled)]: {
                        color: (b.vars || b).palette.action.disabled
                    }
                })
            }),
            z = (0, l.jsx)(u, {
                checked: !0
            }),
            A = (0, l.jsx)(u, {}),
            B = c.forwardRef(function(a, b) {
                var d, e, f, j;
                let k = (0, n.u)({
                        props: a,
                        name: "MuiRadio"
                    }),
                    {
                        checked: p,
                        checkedIcon: q = z,
                        color: r = "primary",
                        icon: s = A,
                        name: t,
                        onChange: u,
                        size: w = "medium",
                        className: B
                    } = k,
                    C = (0, g._)(k, x),
                    D = (0, h._)({}, k, {
                        color: r,
                        size: w
                    }),
                    E = (a => {
                        let {
                            classes: b,
                            color: c,
                            size: d
                        } = a, e = {
                            root: ["root", "color".concat((0, g.a)(c)), "medium" !== d && "size".concat((0, g.a)(d))]
                        };
                        return (0, h._)({}, b, (0, i.a)(e, v, b))
                    })(D),
                    F = c.useContext(m.R),
                    G = p,
                    H = (0, o.c)(u, F && F.onChange),
                    I = t;
                return F && (void 0 === G && (f = F.value, G = "object" == typeof(j = k.value) && null !== j ? f === j : String(f) === String(j)), void 0 === I && (I = F.name)), (0, l.jsx)(y, (0, h._)({
                    type: "radio",
                    icon: c.cloneElement(s, {
                        fontSize: null != (d = A.props.fontSize) ? d : w
                    }),
                    checkedIcon: c.cloneElement(q, {
                        fontSize: null != (e = z.props.fontSize) ? e : w
                    }),
                    ownerState: D,
                    classes: E,
                    name: I,
                    checked: G,
                    onChange: H,
                    ref: b,
                    className: (0, i.c)(E.root, B)
                }, C))
            });
        var C = (0, d.f)({
                name: "Radio"
            })(function(a) {
                var b, c;
                return {
                    root: {
                        color: a.palette.states.active
                    },
                    colorPrimary: ((b = {
                        color: a.palette.content.muted
                    })["&.".concat(w.checked)] = {
                        color: a.palette.actionV2.primaryBrand.fill
                    }, b),
                    colorSecondary: {
                        color: a.palette.actionV2.primary.fill
                    },
                    disabled: ((c = {
                        color: a.palette.states.disabled
                    })["&.".concat(w.colorPrimary, ".").concat(w.checked)] = {
                        color: a.palette.states.disabled
                    }, c)
                }
            }),
            D = (0, c.forwardRef)(function(a, d) {
                var f = a.classes,
                    g = a.color,
                    h = a.inputProps,
                    i = a["aria-label"],
                    j = a.className,
                    k = (0, b.a)(a, ["classes", "color", "inputProps", "aria-label", "className"]),
                    l = C(void 0, {
                        props: {
                            classes: (0, e.f)(f, j)
                        }
                    });
                return c.default.createElement(B, (0, b._)({}, k, {
                    classes: l.classes,
                    color: void 0 === g ? "primary" : g,
                    ref: d,
                    inputProps: (0, b._)({
                        "aria-label": i
                    }, h)
                }))
            });
        a.s(["f", 0, D], 391864)
    }, 350134, a => {
        let b = a.i(643766).createContext(void 0);
        a.s(["R", 0, b])
    }, 924147, a => {
        a.s(["v", 0, {
            border: 0,
            clip: "rect(0 0 0 0)",
            height: "1px",
            margin: "-1px",
            overflow: "hidden",
            padding: 0,
            position: "absolute",
            whiteSpace: "nowrap",
            width: "1px"
        }])
    }, 138726, a => {
        var b = a.i(785517),
            c = a.i(643766),
            d = a.i(128252),
            e = a.i(209754),
            f = a.i(458451),
            g = a.i(725924),
            h = a.i(969687),
            i = a.i(676061),
            j = a.i(67243),
            k = a.i(71375),
            l = a.i(806001);
        let m = (0, j.f)()(a => ({
            loading: {
                width: "50%",
                maxWidth: 250,
                margin: "250px auto"
            },
            background: {
                ...(0, h.S)(),
                height: "100%",
                width: "100%",
                margin: "0"
            },
            content: {
                ".studio-webview &": {
                    alignItems: "center",
                    display: "flex",
                    height: "100%"
                },
                maxWidth: 1500,
                width: "100%",
                margin: "auto",
                padding: 32,
                [a.breakpoints.down("XLarge")]: {
                    padding: 24
                }
            }
        }));
        a.s(["f", 0, a => {
            let {
                children: h,
                getLoginArgs: j
            } = a, {
                classes: {
                    loading: n,
                    content: o,
                    background: p
                }
            } = m(), {
                status: q,
                user: r,
                login: s
            } = (0, f.s)(), t = (0, g.f)(), [u, v] = (0, c.useState)(!1);
            (0, c.useEffect)(() => {
                "unauthenticated" === q && s(null == j ? void 0 : j()).catch(a => {
                    (0, e.y)(a), v(!0)
                }), "logged-out" === q && d.default.push(l.f.getUrl())
            }, [j, s, q]);
            let w = (0, b.jsx)("div", {
                className: p,
                children: (0, b.jsx)("div", {
                    className: o,
                    children: (0, b.jsx)(i.f, {
                        classes: {
                            root: n
                        },
                        title: "loading"
                    })
                })
            });
            return "initial" !== q && "loading" !== q && t ? "error" === q || u ? (0, b.jsx)("div", {
                className: p,
                children: (0, b.jsx)("div", {
                    className: o,
                    children: (0, b.jsx)(k.f, {
                        onReload: () => {
                            d.default.reload()
                        }
                    })
                })
            }) : "moderated" === q ? (0, b.jsx)(b.Fragment, {
                children: h
            }) : "success" !== q || null === r ? w : (0, b.jsx)(b.Fragment, {
                children: h
            }) : w
        }])
    }, 358763, a => {
        var b = a.i(643766),
            c = a.i(296380);
        let d = () => {};
        a.s(["f", 0, function(a, e) {
            let {
                debounceDelay: f,
                intersectionObserverThreshold: g,
                resetOncePer: h
            } = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {}, i = (0, b.useRef)(!1), j = (0, b.useCallback)(a => {
                !a || i.current || (i.current = !0, e())
            }, [e]), [k, l] = (0, c.D)(j, null != f ? f : 250), m = (0, b.useCallback)(a => {
                let [b] = a;
                k(b.isIntersecting)
            }, [k]), n = null != h ? h : "instance";
            (0, b.useMemo)(() => {
                "callback" === n && (i.current = !1)
            }, [e]), (0, b.useEffect)(() => {
                if (!a.current) return d;
                let b = new IntersectionObserver(m, {
                    threshold: null != g ? g : .5
                });
                return b.observe(a.current), () => {
                    b.disconnect(), l()
                }
            }, [l, a, g, m])
        }])
    }, 29929, a => {
        var b, c, d, e, f, g, h, i, j, k, l, m, n, o, p, q, r, s = a.i(650502),
            t = a.i(864392),
            u = ((b = {}).ShowVrDeviceOption = "showVrDeviceOption", b.ShowIXPClientTest = "showIXPClientTest", b.ShowMemoryStoresDashboard = "showMemoryStoresDashboard", b.ShowAdvancedSettingsPage = "showAdvancedSettingsPage", b.EnableIA = "enableIA", b.EnableDevexEarnedRobux = "enableDevexEarnedRobux", b.EnableExperienceGenre = "enableExperienceGenre", b.EnablePlayerFeedbackTranslationsWeb = "EnablePlayerFeedbackTranslationsWeb", b.EnablePlayerFeedbackTranslationRetries = "EnablePlayerFeedbackTranslationRetries", b.EnablePlayerFeedbackDetailedFilter = "enablePlayerFeedbackDetailedFilter", b.EnableEventRequestFeaturing = "enableEventRequestFeaturing", b.EnableCollaboratorsPageV2 = "enableCollaboratorsPageV2", b),
            v = ((c = {}).EnableRightsManager = "enableRightsManager", c.EnableBulkFiling = "enableBulkFiling", c.EnableOnDemandSearch = "enableOnDemandSearch", c.EnableEditRegistration = "enableEditRegistration", c.EnableImageSearch = "enableImageSearch", c.EnableClaimsAgainstMe = "enableClaimsAgainstMe", c.EnableGenAiOptOut = "enableGenAiOptOut", c.EnableInExperienceIpReporting = "enableInExperienceIpReporting", c.EnableIpContentSearch = "enableIpContentSearch", c.EnableTrademark = "enableTrademark", c),
            w = ((d = {}).EnableIPRecommender = "enableIPRecommender", d.EnableContentBadges = "enableContentBadges", d),
            x = ((e = x || {}).EnableVideoOnboarding = "enableVideoOnboarding", e),
            y = ((f = y || {}).LicenseSwimlanePlacement = "licenseSwimlanePlacement", f),
            z = ((g = z || {}).EnableSignalLookup = "enableSignalLookup", g.AlwaysShow = "alwaysShow", g),
            A = A || {},
            B = ((h = B || {}).mobileVariant = "mobileVariant", h),
            C = C || {},
            D = ((i = {}).ShowEditInStudioButton = "showEditInStudioButton", i.EnableCreationsNavLayout = "enableCreationsIPNavLayout", i),
            E = ((j = {}).EnableMultiAssetSearch = "enableMultiAssetSearch", j),
            F = ((k = {}).EnableAudienceReachOnOverview = "enableAudienceReachOnOverviewPage", k.EnableAudienceControls = "enableAudienceControls", k.EnableAtRiskAnnotationOnExperiences = "enableAtRiskAnnotationOnExperiences", k.EnableAudiencesReplacement = "enableAudiencesReplacement", k),
            G = ((l = {}).EnableTalentHubV2 = "enableTalentHubV2", l.EnableTalentHubV2M2 = "enableTalentHubV2M2", l),
            H = ((m = H || {}).EnableExperienceWebhooks = "enableExperienceWebhooks", m),
            I = ((n = I || {}).GameAppealsEnabled = "gameAppealsEnabled", n),
            J = ((o = J || {}).EnableExperienceDataTileV2 = "enableExperienceDataTileV2", o),
            K = ((p = {}).CreatorDashboard = "CreatorDashboard", p.CreatorHubHomePage = "CreatorHub.HomePage.UserId", p.CreatorHomeDiscovery = "CreatorHomeDiscovery", p.CreatorHubHomePageExperienceTile = "CreatorHub.HomePage.ExperienceTile.UserId", p.CreatorHubHomePageOpportunitiesSection = "CreatorHub.HomePage.OpportunitiesSection.UserId", p.CreatorHubLandingPage = "CreatorHub.LandingPage", p.CreatorHubLandingPageUserId = "CreatorHub.LandingPage.UserId", p.CreatorHubNavigation = "CreatorHub.Navigation", p.CreatorHubNavigationUser = "CreatorHub.Navigation.User", p.CreatorHubPublishing = "CreatorHub.Publishing.UserId", p.LicenseManager = "CreatorDashboard.LicenseManager", p.RightsManager = "CreatorDashboard.RightsManager", p.CreatorSuccessOrganizations = "CreatorSuccess.OrganizationsV2", p.CreatorHubDocumentationSearch = "CreatorHub.CreatorDocumentation.Search.UserId", p.CreatorHubCreationsPermission = "CreatorHub.Creations.Permission", p.CreatorHubExperienceWebhooks = "CreatorHub.ExperienceWebhooks.UserId", p.CreatorHubGameAppeals = "CreatorHub.GameAppeals.UserId", p.TalentHub = "CreatorHub.TalentHub.UserId", p),
            L = ((q = L || {}).ShowMemoryStoresDashboard = "showMemoryStoresDashboard", q.ShowSecrets = "showSecrets", q.ShowQualitySignalCards = "showQualitySignalCards", q);
        let M = {
                CreatorDashboard: u,
                "CreatorHub.HomePage.UserId": x,
                CreatorHomeDiscovery: y,
                "CreatorHub.HomePage.OpportunitiesSection.UserId": z,
                "CreatorHub.LandingPage": A,
                "CreatorHub.LandingPage.UserId": B,
                "CreatorHub.Navigation": C,
                "CreatorHub.Navigation.User": D,
                "CreatorHub.Publishing.UserId": E,
                "CreatorDashboard.LicenseManager": w,
                "CreatorDashboard.RightsManager": v,
                "CreatorSuccess.OrganizationsV2": {},
                "CreatorHub.CreatorDocumentation.Search.UserId": ((r = {}).SearchVersion = "searchVersion", r),
                "CreatorHub.Creations.Permission": F,
                "CreatorHub.ExperienceWebhooks.UserId": H,
                "CreatorHub.GameAppeals.UserId": I,
                "CreatorHub.HomePage.ExperienceTile.UserId": J,
                "CreatorHub.TalentHub.UserId": G
            },
            N = (0, t.f)(async function(a) {
                let b = (0, s.l)("product-experimentation-platform"),
                    c = Object.values(M[a]).join(","),
                    d = "".concat(b, "/v1/projects/1/layers/").concat(a, "/values?parameters=").concat(c);
                return (await fetch(d, {
                    credentials: "include"
                })).json()
            });
        a.s(["B", 0, N, "G", 0, F, "H", 0, w, "R", 0, G, "f", 0, K, "q", 0, E])
    }, 864392, a => {
        a.s(["f", 0, function(a) {
            let b = new Map;
            return c => {
                if (b.has(c)) return b.get(c);
                let d = a(c);
                return b.set(c, d), d
            }
        }])
    }, 177608, a => {
        var b = a.i(785517),
            c = a.i(643766),
            d = a.i(37819),
            e = a.i(602635),
            f = a.i(79187),
            g = a.i(649499),
            h = a.i(966501);
        a.s(["f", 0, a => {
            let {
                product: i,
                children: j,
                beta: k,
                title: l,
                secondarySize: m = "large",
                secondaryRail: n,
                pageBanner: o,
                omitPageTitle: p,
                PageProvider: q,
                analyticsAssistantChatHref: r,
                analyticsAssistantChatUniverseId: s,
                ...t
            } = a, {
                noBreadCrumbs: u,
                leftNavigationContents: v
            } = t, {
                translate: w
            } = (0, f.A)(), x = "string" == typeof l ? w(l) : c.default.isValidElement(l) && l.type === f.c ? w(l.props.translationKey, l.props.args) : void 0;
            return (0, b.jsxs)(g.f, {
                children: [u && x && (0, b.jsx)(d.i, {
                    title: x
                }), (0, b.jsx)(e.G, {
                    currentProduct: null != i ? i : "CreatorDashboard",
                    drawerVariant: "belowAppBar",
                    analyticsAssistantChatHref: r,
                    analyticsAssistantChatUniverseId: s,
                    children: (0, b.jsx)(h.U, {
                        beta: k,
                        title: l,
                        secondaryRail: null != n ? n : v,
                        pageBanner: o,
                        useBreadcrumbs: !u,
                        secondarySize: m,
                        omitPageTitle: p,
                        PageProvider: q,
                        children: j
                    })
                })]
            })
        }])
    }, 296380, a => {
        var b = a.i(643766);
        let c = (a, c) => {
            let d = (0, b.useRef)(null),
                e = (0, b.useCallback)(() => {
                    null !== d.current && (clearTimeout(d.current), d.current = null)
                }, [d]);
            return [(0, b.useCallback)(function() {
                for (var b = arguments.length, f = Array(b), g = 0; g < b; g++) f[g] = arguments[g];
                e(), d.current = window.setTimeout(() => {
                    a(...f), d.current = null
                }, c)
            }, [a, c, e]), e, d]
        };
        a.s(["D", 0, c, "U", 0, c])
    }, 60373, a => {
        var b = a.i(643766),
            c = a.i(29929);
        let d = function(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                try {
                    let c = window.localStorage.getItem(a);
                    return c ? JSON.parse(c) : b
                } catch (a) {
                    return b
                }
            },
            e = function(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                try {
                    window.localStorage.setItem(a, JSON.stringify(b))
                } catch (a) {
                    console.warn("Unable to write to local storage", a)
                }
            };
        a.s(["f", 0, function(a, f) {
            var g;
            let h = null != (g = null == f ? void 0 : f.cacheOnly) && g,
                [i, j] = (0, b.useState)(() => h ? {
                    params: d(a),
                    status: "success",
                    isFetched: !0
                } : {
                    params: (null == f ? void 0 : f.restoreInitialValueFromCache) ? d(a) : {},
                    status: "initial",
                    isFetched: !1
                });
            return (0, b.useEffect)(() => {
                h || (async () => {
                    let b = {};
                    try {
                        j(a => ({
                            ...a,
                            status: "loading"
                        })), b = await (0, c.B)(a), j({
                            params: b,
                            isFetched: !0,
                            status: "success"
                        }), e(a, b)
                    } catch (a) {
                        j(a => ({
                            ...a,
                            isFetched: !0,
                            status: "error"
                        }))
                    }
                })()
            }, []), i
        }])
    }, 198528, a => {
        var b = a.i(643766),
            c = a.i(128252);
        a.s(["U", 0, (a, d) => {
            let e = (0, c.useRouter)(),
                f = e.query;
            return [(0, b.useMemo)(() => {
                let b = null != f ? f : {},
                    c = {};
                for (let d of a) c[d] = b[d];
                return c
            }, [a, f]), (0, b.useCallback)(function(b) {
                var c;
                let f = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {
                        skipHistory: !1
                    },
                    g = null != (c = e.query) ? c : {},
                    h = {
                        ...g
                    };
                a.forEach(a => {
                    if (!Object.hasOwn(b, a)) return;
                    let c = b[a];
                    null == c ? delete h[a] : Array.isArray(c) ? h[a] = c.map(a => a.toString()) : h[a] = c.toString()
                }), Array.from(new Set([...Object.keys(g), ...Object.keys(h)])).every(a => ((a, b) => {
                    if (null == a && null == b) return !0;
                    if (null == a || null == b) return !1;
                    let c = Array.isArray(a) ? a : [a],
                        d = Array.isArray(b) ? b : [b];
                    return c.length === d.length && c.every((a, b) => a === d[b])
                })(g[a], h[a])) || (f.skipHistory ? e.replace({
                    pathname: e.pathname,
                    query: h
                }) : e.push({
                    pathname: e.pathname,
                    query: h
                }, void 0, d))
            }, [e, a, d])]
        }, "j", 0, a => {
            let b = Array.isArray(a) ? a[0] : a;
            return "" === b || null == b ? void 0 : b
        }])
    }, 780880, a => {
        var b = a.i(198528);
        a.s(["f", () => b.U])
    }, 806001, a => {
        var b = a.i(726474);
        a.s(["f", 0, b])
    }, 829425, a => {
        var b = a.i(726474);
        a.s(["f", 0, b])
    }, 969687, a => {
        var b, c, d, e, f, g, h, i = a.i(694612),
            j = a.i(776203),
            k = a.i(252842),
            l = a.i(79187),
            m = a.i(643766),
            n = a.i(209754),
            o = a.i(533414),
            p = ((e = {}).TIMED_OUT = "TIMED_OUT", e.WEBVIEW_NOT_INITIALIZED = "WEBVIEW_NOT_INITIALIZED", e.WEBVIEW_NOT_FOUND = "WEBVIEW_NOT_FOUND", e.INVALID_MESSAGE = "INVALID_MESSAGE", e);
        class q extends Error {
            constructor(a, b, c) {
                let d = "MessageBusError, code: ".concat(a);
                b && (d += ", eventName: ".concat(b)), c && (d += ", type: ".concat(c)), super(d), (0, j._)(this, "code", void 0), (0, j._)(this, "eventName", void 0), (0, j._)(this, "eventType", void 0), this.code = a, this.eventName = b, this.eventType = c
            }
        }
        var r = ((f = r || {}).DarkFoundation = "darkFoundation", f.LightFoundation = "lightFoundation", f);
        let s = "darkFoundation";
        var t = ((g = {}).Fire = "fire", g.Response = "response", g.Request = "request", g);

        function u() {
            var a, b, c, d, e, f;
            let g = null == (b = window) || null == (a = b.navigator) ? void 0 : a.userAgent;
            return (null == (d = window) || null == (c = d.rbx) ? void 0 : c.studio.isPrewarm) !== !0 && (null == (f = window) || null == (e = f.rbx) ? void 0 : e.postMessage) !== void 0 && void 0 !== g && g.includes("RobloxStudio")
        }

        function v() {
            var a, b, c, d;
            return (null != (a = null == (d = window) || null == (c = d.rbx) || null == (b = c.studio) ? void 0 : b.osPlatform) ? a : "").toLowerCase().startsWith("win")
        }
        class w {
            enqueueMessage(a) {
                this.queue.push(a), this.debouncedFlush()
            }
            flush() {
                let a = "".concat(this.url, "?"),
                    b = 0;
                for (let c of this.queue) {
                    let d = a + "msg".concat(b, "=").concat(encodeURIComponent(c), "&");
                    if (d.length > this.maxUrlLength) {
                        if (b > 0) {
                            this.queue = this.queue.slice(b), this.postFrameMessage(a), this.debouncedFlush();
                            return
                        }
                        console.warn("Message too large: (".concat(d.length, "), attempting to send anyway")), this.queue = this.queue.slice(1), this.postFrameMessage(d), this.queue.length > 0 && this.debouncedFlush();
                        return
                    }
                    a = d, b += 1
                }
                b > 0 && (this.queue = this.queue.slice(b), this.postFrameMessage(a))
            }
            postFrameMessage(a) {
                let b = document.createElement("iframe");
                b.style.display = "none", b.src = a, document.body.appendChild(b), setTimeout(() => {
                    document.body.removeChild(b)
                }, this.frameRemoveDelay)
            }
            constructor(a, b = {}) {
                (0, j._)(this, "debouncedFlush", void 0), (0, j._)(this, "frameRemoveDelay", void 0), (0, j._)(this, "maxUrlLength", void 0), (0, j._)(this, "queue", []), (0, j._)(this, "url", void 0);
                let {
                    flushInterval: c = 10,
                    frameRemoveDelay: d = 10,
                    maxUrlLength: e = 64e3
                } = b;
                this.url = a, this.frameRemoveDelay = d, this.maxUrlLength = e, [this.debouncedFlush] = (0, k.A)(() => this.flush(), c)
            }
        }
        let x = l.v.English;
        class y {
            getStudioConfiguration() {
                var a;
                if (!u() || !(null == (a = window.rbx) ? void 0 : a.messageBus)) throw new q(p.WEBVIEW_NOT_INITIALIZED);
                let b = window.rbx.studio;
                return Object.values(l.v).includes(b.locale) || (console.warn("Locale: ".concat(b.locale, " is not valid. Defaulting to ").concat(x, ".")), b.locale = x), Object.values(r).includes(b.theme) || (console.warn("Theme: ".concat(b.theme, " is not valid. Defaulting to ").concat(s, ".")), b.theme = s), b
            }
            getOrCreateEventListenersMap(a) {
                let b = a.events;
                if (b) return b;
                let c = new Map;
                return a.events = c, c
            }
            loadWebView() {
                var a, b, c, d;
                if (!u() || !(null == (a = window.rbx) ? void 0 : a.messageBus)) throw new q(p.WEBVIEW_NOT_INITIALIZED);
                if ((null == (b = window.rbx) ? void 0 : b.postMessageFrameUrl) && (null == (d = window.webkit) || null == (c = d.messageHandlers) ? void 0 : c.roblox)) {
                    let a = new w(window.rbx.postMessageFrameUrl);
                    window.webkit.messageHandlers.roblox.postMessage = b => {
                        a.enqueueMessage(b)
                    }
                }
                let e = this.getOrCreateEventListenersMap(window.rbx.messageBus);
                window.rbx.messageBus = {
                    dispatchEvent: (a, b, c) => {
                        let d = e.get(a),
                            f = null == d ? void 0 : d.uuidSpecificListeners,
                            g = null == d ? void 0 : d.generalListeners;
                        if (void 0 !== f) {
                            var h;
                            let a = f.get(null != (h = b.uuid) ? h : "");
                            a && a(c, b)
                        }
                        void 0 !== g && g.forEach(a => a(c, b))
                    },
                    events: e
                }
            }
            async initHandshake(a) {
                return this.call("internal:init", a, 0)
            }
            getFullEventName(a) {
                return String(a).includes("internal") ? a.toString() : "".concat(this.namespace, ":").concat(String(a))
            }
            postMessage(a, b, c) {
                var d;
                if (!u() || !(null == (d = window.rbx) ? void 0 : d.postMessage)) throw new q(p.WEBVIEW_NOT_FOUND, a, b.type);
                let e = JSON.stringify(b),
                    f = JSON.stringify(c);
                if (e.includes("|")) throw new q(p.INVALID_MESSAGE, a, b.type);
                let g = "1|".concat(a, "|").concat(e, "|").concat(f);
                window.rbx.postMessage("messageBusEvent", g)
            }
            setListenerInternal(a, b, c) {
                var d;
                let e = null == (d = window.rbx) ? void 0 : d.messageBus;
                if (!u() || !e) throw new q(p.WEBVIEW_NOT_FOUND, String(a));
                let f = this.getFullEventName(a),
                    g = this.getOrCreateEventListenersMap(e),
                    h = new Map,
                    i = g.get(f);
                i ? i.uuidSpecificListeners ? h = i.uuidSpecificListeners : i.uuidSpecificListeners = h : g.set(f, {
                    uuidSpecificListeners: h,
                    generalListeners: []
                }), h.set(c, b)
            }
            removeListenerInternal(a, b) {
                var c;
                let d = this.getFullEventName(a),
                    e = null == (c = window.rbx) ? void 0 : c.messageBus.events;
                if (!e) return;
                let f = e.get(d),
                    g = null == f ? void 0 : f.uuidSpecificListeners;
                void 0 !== g && g.has(b) && g.delete(b)
            }
            setListener(a, b) {
                var c;
                let d = null == (c = window.rbx) ? void 0 : c.messageBus;
                if (!u() || !d) throw new q(p.WEBVIEW_NOT_FOUND, String(a));
                let e = this.getFullEventName(a),
                    f = (a, c) => {
                        var d;
                        let f = null != (d = b(a)) ? d : {};
                        c.type === t.Request && this.postMessage(e, {
                            type: t.Response,
                            uuid: c.uuid
                        }, f)
                    },
                    g = this.getOrCreateEventListenersMap(d),
                    h = [],
                    i = g.get(e);
                return i ? i.generalListeners ? h = i.generalListeners : i.generalListeners = h : g.set(e, {
                    uuidSpecificListeners: new Map,
                    generalListeners: h
                }), h.push(f), f
            }
            removeListener(a, b) {
                var c;
                let d = this.getFullEventName(a),
                    e = null == (c = window.rbx) ? void 0 : c.messageBus.events;
                if (!e) return;
                let f = e.get(d),
                    g = null == f ? void 0 : f.generalListeners;
                if (void 0 === g || 0 === g.length) return;
                let h = g.indexOf(b);
                h > -1 && g.splice(h, 1)
            }
            async call(a, b) {
                let c, d = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 3e3;
                if (!u()) throw new q(p.WEBVIEW_NOT_FOUND, String(a), t.Request);
                let e = c => new Promise(d => {
                        let e = (b, e) => {
                            this.removeListenerInternal(a, c), d(b)
                        };
                        this.setListenerInternal(a, e, c), this.postMessage(this.getFullEventName(a), {
                            type: t.Request,
                            uuid: c
                        }, b)
                    }),
                    f = k.L.generateRandomUuid();
                return d <= 0 ? e(f) : Promise.race([new Promise((b, e) => {
                    c = setTimeout(() => {
                        this.removeListenerInternal(a, f), e(new q(p.TIMED_OUT, String(a), t.Request))
                    }, d)
                }), e(f).then(a => (c && clearTimeout(c), a))])
            }
            fire(a, b) {
                if (!u()) throw new q(p.WEBVIEW_NOT_FOUND, String(a), t.Fire);
                let c = k.L.generateRandomUuid();
                this.postMessage(this.getFullEventName(a), {
                    type: t.Fire,
                    uuid: c
                }, b)
            }
            constructor(a) {
                (0, j._)(this, "namespace", void 0), this.namespace = a.namespace
            }
        }
        var z = ((h = {}).changeTheme = "internal:changeTheme", h.changeVolume = "internal:changeVolume", h.hideSnackbar = "internal:hideSnackbar", h.init = "internal:init", h.showSnackbar = "internal:showSnackbar", h.deprecatedSendAnalyticsCounterEvent = "sendAnalyticsCounterEvent", h.deprecatedSendAnalyticsEvent = "sendAnalyticsEvent", h);

        function A(a, b) {
            let c = a.getElementsByTagName("video"),
                d = a.getElementsByTagName("audio");
            c.length > 0 && Array.from(c).forEach(a => {
                a.volume = b
            }), d.length > 0 && Array.from(d).forEach(a => {
                a.volume = b
            })
        }
        let B = !1,
            C = a => {
                var b;
                return null != (b = Object.values(l.v).find(b => b === a)) ? b : null
            },
            D = () => {
                var a, b, c;
                (null == (a = window.rbx) ? void 0 : a.postMessage) && !B && (B = !0, null == (c = window.rbx) || null == (b = c.postMessage) || b.call(c, "loadprogress", "afterInteractive"))
            },
            E = () => {
                "loading" === document.readyState ? document.addEventListener("DOMContentLoaded", D, {
                    once: !0
                }) : D()
            };
        (null == (b = window.rbx) ? void 0 : b.postMessage) && (null == (d = window.rbx) || null == (c = d.postMessage) || c.call(d, "loadprogress", "beforeInteractive"), v() || E());
        let F = [],
            G = !1;

        function H() {}
        let I = () => () => H;
        a.s(["C", 0, function(a) {
            var b, c;
            let {
                children: d,
                useContextHook: e,
                capabilities: f = F,
                isReadyToInitialize: g
            } = a, {
                isWebView: h,
                getStudioConfiguration: i,
                setStudioThemeOverride: j,
                initHandshake: k,
                removeListener: l,
                setListener: o,
                loadWebView: p,
                studioVersion: q
            } = e(), r = (0, m.useRef)(h && null != (b = i().volume) ? b : 1), s = (0, m.useRef)(h ? (c = () => r.current, new MutationObserver(a => {
                a.forEach(a => {
                    "childList" === a.type && a.addedNodes.forEach(a => {
                        a instanceof Element && (("AUDIO" === a.tagName || "VIDEO" === a.tagName) && (a.volume = c()), a.children.length > 0 && A(a, c()))
                    })
                })
            })) : null), t = (0, m.useCallback)(a => {
                let {
                    theme: b
                } = a;
                j(b)
            }, [j]), u = (0, m.useCallback)(a => {
                let {
                    volume: b
                } = a;
                r.current = b, A(document.body, b)
            }, [r]);
            return (0, m.useEffect)(() => {
                var a;
                n.z("isWebView", h), h && (A(document.body, r.current), null == (a = s.current) || a.observe(document.body, {
                    childList: !0,
                    subtree: !0
                }), window.addEventListener("dragover", a => a.preventDefault(), !0), window.addEventListener("drop", a => a.preventDefault(), !0))
            }, [h]), (0, m.useEffect)(() => {
                h && q && n.z("studioVersion", q)
            }, [h, q]), (0, m.useEffect)(() => {
                if (h) {
                    var a;
                    void 0 === (null == (a = window.rbx) ? void 0 : a.messageBus.dispatchEvent) && p();
                    let b = o(z.changeTheme, t),
                        c = o(z.changeVolume, u);
                    return () => {
                        l(z.changeTheme, b), l(z.changeVolume, c)
                    }
                }
                return () => {}
            }, [t, u, h, p, l, o]), (0, m.useEffect)(() => {
                !h || G || v() && !1 === g || (G = !0, E(), k({
                    capabilities: f
                }))
            }, [h, k, f, g]), m.default.createElement(m.default.Fragment, null, d)
        }, "R", 0, class extends y {
            async initHandshake(a) {
                let {
                    capabilities: b
                } = a;
                return {
                    capabilities: b
                }
            }
            async call() {
                return {}
            }
            getStudioConfiguration() {
                return this.studioConfiguration
            }
            constructor(a) {
                var b, c, d, e, f, g;
                super({
                    namespace: a
                }), (0, j._)(this, "studioConfiguration", void 0), (0, j._)(this, "loadWebView", H), (0, j._)(this, "setListener", I), (0, j._)(this, "fire", H), this.studioConfiguration = {
                    theme: r.DarkFoundation,
                    locale: l.v.English,
                    isPrewarm: !1
                }, window.rbx = {
                    ...window.rbx,
                    studio: null != (b = null == (e = window.rbx) ? void 0 : e.studio) ? b : this.studioConfiguration,
                    messageBus: null != (c = null == (f = window.rbx) ? void 0 : f.messageBus) ? c : {
                        events: new Map,
                        dispatchEvent: H
                    },
                    postMessage: null != (d = null == (g = window.rbx) ? void 0 : g.postMessage) ? d : H
                }
            }
        }, "S", 0, function(a) {
            return {
                ".studio-webview &": {
                    height: "100vh",
                    position: "fixed",
                    width: "100vw",
                    backgroundColor: "light-dark(#FFFFFF, #191A1F)",
                    color: null == a ? void 0 : "light-dark(".concat(a.lightColor, ", ").concat(a.darkColor, ")")
                }
            }
        }, "T", 0, a => {
            let {
                namespace: b,
                useSearchParams: c,
                MockMessageBus: d,
                defaultToMockWebView: e = !1
            } = a, f = (0, m.createContext)(null), g = new y({
                namespace: b
            }), h = (a => {
                let {
                    context: b,
                    bus: c,
                    useSearchParams: d,
                    MockMessageBus: e,
                    defaultToMockWebView: f
                } = a;
                return function(a) {
                    let {
                        children: g
                    } = a, h = (0, m.useMemo)(() => u(), []), j = d(), [k, n] = (0, o._)("mock_web_view", null), p = (0, m.useRef)(null), q = !h && (!0 === k || f), t = h || q, v = (0, m.useMemo)(() => q ? (null != p.current || (p.current = new e), p.current) : c, [q]), w = (0, m.useCallback)((a, b, c) => v.call(a, b, c), [v]), x = (0, m.useCallback)((a, b) => {
                        v.fire(a, b)
                    }, [v]), y = (0, m.useCallback)(() => v.getStudioConfiguration(), [v]), [z, A] = (0, m.useState)(null), B = (0, m.useCallback)(async a => {
                        let b = await v.initHandshake(a);
                        return A(b), b
                    }, [v]), D = (0, m.useCallback)(() => {
                        v.loadWebView()
                    }, [v]), E = (0, m.useMemo)(() => {
                        var a;
                        return !!(null == (a = window.rbx) ? void 0 : a.studio.isPrewarm)
                    }, []), F = (0, m.useMemo)(() => {
                        var a, b;
                        let c;
                        return void 0 === (c = null == (b = window) || null == (a = b.navigator) ? void 0 : a.deviceMemory) || c >= 8
                    }, []), G = (0, m.useMemo)(() => (function() {
                        var a, b;
                        let c = null == (b = window) || null == (a = b.navigator) ? void 0 : a.userAgent;
                        if (!c) return "";
                        let d = c.match(/RobloxApp\/([\d.]+)/);
                        return d && d.length > 1 ? d[1] : ""
                    })(), []), H = (0, m.useCallback)((a, b) => v.setListener(a, b), [v]), I = (0, m.useCallback)((a, b) => {
                        v.removeListener(a, b)
                    }, [v]), [J, K] = (0, o._)("web_view_theme_override", null), [L, M] = (0, o._)("web_view_locale_override", null), N = j.get("locale"), O = C(N);
                    (0, m.useEffect)(() => {
                        let a = j.get("mockWebview"),
                            b = "true" === i.default.env.NEXT_PUBLIC_MOCK_WEB_VIEW || "true" === a;
                        if (h || (b ? n(!0) : "false" === a && n(!1)), q) {
                            let a = j.get("theme");
                            a && K(a.includes("light") ? r.LightFoundation : r.DarkFoundation), O ? M(O) : N && console.warn("Ignoring unsupported mocked Studio locale: ".concat(N))
                        }
                    }, [h, j, n, N, O, M, K, q]);
                    let P = (0, m.useMemo)(() => {
                            let a = t && 1 ? y().theme : s;
                            return null != J ? J : a
                        }, [y, t, J]),
                        Q = (0, m.useMemo)(() => {
                            var a;
                            let b = t && 1 ? y().locale : l.v.English;
                            return q && null != (a = null != O ? O : C(L)) ? a : b
                        }, [y, q, t, O, L]),
                        R = (0, m.useMemo)(() => ({
                            call: w,
                            currentStudioLocale: Q,
                            currentStudioTheme: P,
                            fire: x,
                            getStudioConfiguration: y,
                            initHandshake: B,
                            initHandshakeResponse: z,
                            isPrewarm: E,
                            isRecommendedSpecOrAbove: F,
                            isWebView: t,
                            isWebViewAvailable: t,
                            loadWebView: D,
                            removeListener: I,
                            setListener: H,
                            setStudioThemeOverride: K,
                            studioVersion: G
                        }), [w, Q, x, y, B, z, E, F, t, D, I, H, K, P, G]);
                    return m.default.createElement(b.Provider, {
                        value: R
                    }, g)
                }
            })({
                bus: g,
                context: f,
                defaultToMockWebView: e,
                MockMessageBus: d,
                useSearchParams: c
            });
            return {
                bus: g,
                context: f,
                provider: h,
                useContextHook: () => {
                    let a = (0, m.useContext)(f);
                    if (!a) throw Error("StudioWebViewMessageBusProviderContext not found");
                    return a
                }
            }
        }, "c", 0, r, "t", 0, u])
    }]
})(), 498072, (a, b, c) => {
    var d = /^\s+|\s+$/g,
        e = /^[-+]0x[0-9a-f]+$/i,
        f = /^0b[01]+$/i,
        g = /^0o[0-7]+$/i,
        h = parseInt,
        i = a.g && a.g.Object === Object && a.g,
        j = "object" == typeof self && self && self.Object === Object && self,
        k = i || j || Function("return this")(),
        l = Object.prototype.toString,
        m = Math.max,
        n = Math.min,
        o = function() {
            return k.Date.now()
        };

    function p(a) {
        var b = typeof a;
        return !!a && ("object" == b || "function" == b)
    }

    function q(a) {
        if ("number" == typeof a) return a;
        if ("symbol" == typeof(b = a) || b && "object" == typeof b && "[object Symbol]" == l.call(b)) return 0 / 0;
        if (p(a)) {
            var b, c = "function" == typeof a.valueOf ? a.valueOf() : a;
            a = p(c) ? c + "" : c
        }
        if ("string" != typeof a) return 0 === a ? a : +a;
        a = a.replace(d, "");
        var i = f.test(a);
        return i || g.test(a) ? h(a.slice(2), i ? 2 : 8) : e.test(a) ? 0 / 0 : +a
    }
    b.exports = function(a, b, c) {
        var d, e, f, g, h, i, j = 0,
            k = !1,
            l = !1,
            r = !0;
        if ("function" != typeof a) throw TypeError("Expected a function");

        function s(b) {
            var c = d,
                f = e;
            return d = e = void 0, j = b, g = a.apply(f, c)
        }

        function t(a) {
            var c = a - i,
                d = a - j;
            return void 0 === i || c >= b || c < 0 || l && d >= f
        }

        function u() {
            var a, c, d, e = o();
            if (t(e)) return v(e);
            h = setTimeout(u, (a = e - i, c = e - j, d = b - a, l ? n(d, f - c) : d))
        }

        function v(a) {
            return (h = void 0, r && d) ? s(a) : (d = e = void 0, g)
        }

        function w() {
            var a, c = o(),
                f = t(c);
            if (d = arguments, e = this, i = c, f) {
                if (void 0 === h) return j = a = i, h = setTimeout(u, b), k ? s(a) : g;
                if (l) return h = setTimeout(u, b), s(i)
            }
            return void 0 === h && (h = setTimeout(u, b)), g
        }
        return b = q(b) || 0, p(c) && (k = !!c.leading, f = (l = "maxWait" in c) ? m(q(c.maxWait) || 0, b) : f, r = "trailing" in c ? !!c.trailing : r), w.cancel = function() {
            void 0 !== h && clearTimeout(h), j = 0, d = i = e = h = void 0
        }, w.flush = function() {
            return void 0 === h ? g : v(o())
        }, w
    }
}]);

//# debugId=08347027-d5d9-fce5-0f9b-e8066c3aff73
//# sourceMappingURL=340wb2ea8goj0.js.map