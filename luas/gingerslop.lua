-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
local T_ = {}
T_.fn_26 = require("ffi")
T_.fn_27 = require("neverlose/base64")
local base64_codec = T_.fn_27
T_.fn_28 = require("neverlose/clipboard")
local clipboard_api = T_.fn_28
T_.fn_29 = require("neverlose/lambotruck")
require("neverlose/inspect")
T_.require_result_5 = require("neverlose/csgo_weapons")
local pui_compat = {}
local pui_menu = {}
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
local pui_groups = {}
local pui_elements = {}
local pui_deps = {}
local pui_methods = {}
local pui_group_methods = {}
local pui_last_refresh = -1
local pui_icon_cache = {}

local function pui_icon(name)
    local cached = pui_icon_cache[name]
    if cached ~= nil then
        return cached
    end
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    local ok, glyph = pcall(ui.get_icon, name)
    if not ok or type(glyph) ~= "string" or glyph == "" or glyph:find("<", 1, true) then
        glyph = ""
    end
    pui_icon_cache[name] = glyph
    return glyph
end

local function pui_display_text(value)
    if type(value) ~= "string" then
        return value
    end
    local display = value:gsub("\f<([%w_%-]+)>", pui_icon)
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    display = display:gsub("\v", ""):gsub("\r", ""):gsub("\f", "")
    display = display:gsub("^%s+", ""):gsub("%s+$", "")
    display = display:gsub("  +", " ")
    return display
end

local function pui_display_options(items)
    local display = {}
    for k, v in pairs(items) do
        display[k] = pui_display_text(v)
    end
    return display
end


-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
local function pui_unpack(value)
    if type(value) == "table" and value.__name == "pui::element" then
        return value:get()
    end
    return value
end

local function pui_index(value, opts)
    if type(value) == "number" then
        return value
    end
    if type(value) == "string" then
        for i = 1, #opts do
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            if opts[i] == value or pui_display_text(opts[i]) == value then
                return i
            end
        end
    end
    return value
end

local function pui_wrap_item(ref, kind, items)
    assert(ref ~= nil, "Neverlose could not create menu item: " .. tostring(kind))
    local item = setmetatable({__name = "pui::element", _native = ref, _kind = kind, _items = items or {}, _children = {}}, {
        __index = function(self, key)
            if key == "value" then
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                return self:get()
            end
            return pui_methods[key]
        end,
        __call = function(self, ...)
            return self:get(...)
        end
    })
    pui_elements[#pui_elements + 1] = item
    return item
end

local function pui_wrap_group(ref)
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    assert(ref ~= nil, "Neverlose could not create a menu group")
    return setmetatable({_native = ref}, {__index = pui_group_methods})
end

local function pui_native_group(path)
    local key = tostring(path[1]) .. "\0" .. tostring(path[2]) .. "\0" .. tostring(path[3])
    if not pui_groups[key] then
        pui_groups[key] = pui_wrap_group(ui.create(pui_display_text(path[1]), pui_display_text(path[2]), path[3]))
    end
    return pui_groups[key]
end

local function pui_make_item(group, kind, name, ...)
    local args = {...}
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    local callback
    if kind == "combo" and type(args[1]) == "table" and type(args[2]) == "function" and #args == 2 then
        callback = table.remove(args)
    elseif type(args[#args]) == "function" and (kind == "switch" or kind == "label") then
        callback = table.remove(args)
    end
    local opts = ((kind == "combo" or kind == "list" or kind == "selectable") and type(args[1]) == "table") and args[1] or nil
    local ref
    local color_value
    name = pui_display_text(name)
    if opts ~= nil then
        args[1] = pui_display_options(opts)
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    end
    if kind == "label" and args[1] ~= nil then
        local ok = pcall(function()
            return args[1]:to_hex()
        end)
        if ok then
            color_value = args[1]
        end
    end
    if kind == "label" then
        ref = group._native:label(name)
    elseif kind == "slider" then
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        local lower = tonumber(args[1]) or 0
        local upper = tonumber(args[2]) or lower + 1
        if upper < lower then
            lower, upper = upper, lower
        end
        local initial = tonumber(args[3]) or lower
        initial = math.max(lower, math.min(upper, initial))
        ref = group._native:slider(name, lower, upper, initial, args[4] or 1, args[5])
    elseif kind == "button" then
        ref = group._native:button(name, unpack(args))
    elseif kind == "switch" then
        ref = group._native:switch(name, args[1])
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    else
        ref = group._native[kind](group._native, name, unpack(args))
    end
    local result = pui_wrap_item(ref, kind, opts)
    if color_value then
        result.color = pui_wrap_item(ref:color_picker(color_value), "color_picker")
    end
    if callback then
        local child_group = result:create()
        local children = callback(child_group)
        if type(children) == "table" then
            for key, value in pairs(children) do
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                result[key] = value
                result._children[key] = value
            end
        end
    end
    return result
end

for _, kind in ipairs({"label", "list", "combo", "switch", "selectable", "slider", "button", "input"}) do
    pui_menu[kind] = function(path, name, ...)
        return pui_make_item(pui_native_group(path), kind, name, ...)
    end
    pui_group_methods[kind] = function(group, name, ...)
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        return pui_make_item(group, kind, name, ...)
    end
end

function pui_methods:get(...)
    local value = self._native:get(...)
    if self._kind == "list" then
        return pui_index(value, self._items)
    end
    if self._kind == "combo" and type(value) == "number" then
        return self._items[value] or value
    end
    return value
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
end

function pui_methods:set(value, ...)
    self._native:set(value, ...)
    return self
end

function pui_methods:override(value, ...)
    self._native:override(value, ...)
    return self
end

function pui_methods:visibility(value)
    if value ~= nil then
        self._native:visibility(value)
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    end
    return self
end

function pui_methods:disabled(value)
    self._native:disabled(value)
    return self
end

function pui_methods:tooltip(value)
    self._native:tooltip(pui_display_text(value))
    return self
end

function pui_methods:update(value, ...)
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    local opts = value
    if (self._kind == "list" or self._kind == "combo" or self._kind == "selectable") and type(value) == "table" then
        opts = pui_display_options(value)
        self._items = value
    end
    self._native:update(opts, ...)
    return self
end

function pui_methods:name(value)
    return self._native:name(value == nil and nil or pui_display_text(value))
end

function pui_methods:set_callback(callback, call_now)
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    self._native:set_callback(function()
        callback(self)
    end, call_now)
    return self
end

function pui_methods:create()
    return pui_wrap_group(self._native:create())
end

function pui_methods:key()
    return 0
end

function pui_methods:get_color()
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    if self._kind == "color_picker" then
        return self:get()
    end
    if self.color then
        return self.color:get()
    end
    return color(255, 255, 255, 255)
end

function pui_methods:depend(...)
    local args = {...}
    for i = 1, #args do
        local dep = args[i]
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        if type(dep) == "table" and dep[1] ~= nil then
            pui_deps[#pui_deps + 1] = {self, dep[1], dep[2]}
        end
    end
    return self
end

function pui_methods:export()
    return json.stringify(self:get())
end

function pui_methods:import(data)
    local ok, decoded = pcall(json.parse, data)
    if ok then
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        self:set(decoded)
    end
    return self
end

local function pui_refresh_dependencies()
    if ui.get_alpha() <= 0 then
        return
    end
    local now = tonumber(globals.realtime) or 0
    if now >= pui_last_refresh and now - pui_last_refresh < 0.08 then
        return
    end
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    pui_last_refresh = now
    local visible = {}
    for i = 1, #pui_deps do
        local dep = pui_deps[i]
        local current = pui_unpack(dep[2])
        local expected = dep[3]
        local passed
        if type(expected) == "function" then
            local ok, value = pcall(expected, current)
            passed = ok and value == true
        else
            passed = current == expected
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            if not passed and type(current) == "table" then
                if current[expected] == true then
                    passed = true
                else
                    for j = 1, #current do
                        if current[j] == expected then
                            passed = true
                            break
                        end
                    end
                end
            end
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        end
        local item = dep[1]
        if visible[item] == nil then
            visible[item] = passed
        else
            visible[item] = visible[item] and passed
        end
    end
    for item, status in pairs(visible) do
        item:visibility(status)
    end
end

-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
events.render:set(pui_refresh_dependencies)

pui_compat.accent = ui.get_style()["Link Active"] or color(158, 155, 178, 255)
pui_compat.string = pui_display_text

function pui_compat.traverse(tbl, callback)
    local seen = {}
    local function walk(node, path)
        if type(node) ~= "table" or seen[node] then
            return
        end
        seen[node] = true
        if node.__name == "pui::element" then
            callback(node, path)
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            return
        end
        for key, value in pairs(node) do
            local next_path = {unpack(path)}
            next_path[#next_path + 1] = key
            walk(value, next_path)
        end
    end
    walk(tbl, {})
end

local function pui_save_tree(value, visited)
    if type(value) ~= "table" or visited[value] then
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        return nil
    end
    visited[value] = true
    if value.__name == "pui::element" then
        local ok, result = pcall(value.get, value)
        if not ok then
            return nil
        end
        local node = {}
        if value._kind == "color_picker" then
            if result ~= nil then
                node.rgba = {result.r, result.g, result.b, result.a}
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            end
        else
            node.value = result
        end
        if value.color then
            local ok_color, clr = pcall(value.get_color, value)
            if ok_color and clr then
                node.rgba = {clr.r, clr.g, clr.b, clr.a}
            end
        end
        for key, child in pairs(value._children) do
            node[tostring(key)] = pui_save_tree(child, visited)
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        end
        return node
    end
    local out = {}
    for key, child in pairs(value) do
        if type(child) == "table" then
            local sub = pui_save_tree(child, visited)
            if sub ~= nil then
                out[tostring(key)] = sub
            end
        end
    end
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    return out
end

local function pui_load_tree(tree, data, visited)
    if type(tree) ~= "table" or type(data) ~= "table" or visited[tree] then
        return
    end
    visited[tree] = true
    if tree.__name == "pui::element" then
        if data.value ~= nil and tree._kind ~= "label" and tree._kind ~= "button" then
            pcall(tree.set, tree, data.value)
        end
        if type(data.rgba) == "table" and #data.rgba == 4 then
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            if tree._kind == "color_picker" then
                pcall(tree.set, tree, color(unpack(data.rgba)))
            elseif tree.color then
                pcall(tree.color.set, tree.color, color(unpack(data.rgba)))
            end
        end
        for key, child in pairs(tree._children) do
            pui_load_tree(child, data[tostring(key)], visited)
        end
        return
    end
    for key, child in pairs(tree) do
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        if type(child) == "table" then
            pui_load_tree(child, data[tostring(key)], visited)
        end
    end
end

function pui_compat.setup(tree)
    return {
        save = function()
            return pui_save_tree(tree, {}) or {}
        end,
        load = function(_, data)
            pui_load_tree(tree, data, {})
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        end
    }
end
T_.fn_26.cdef("        typedef struct { float m[3][4]; } mat34_t;\n        typedef struct {\n            void *mem; int alloc; int grow; int size; void *elems;\n        } utlvec_t;\n        typedef struct {\n            mat34_t to_world;\n            float   ang[3];\n            float   vel[3];\n            int     packed;\n        } attach_t;\n    ")
local min = math.min
local max = math.max
local floor = math.floor
local abs = math.abs
T_.sqrt = math.sqrt
local random = math.random
T_.cos = math.cos
local sin = math.sin
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
T_.rad = math.rad
local band = bit.band
local bor = bit.bor
local format = string.format
local insert = table.insert
local remove = table.remove
T_.concat = table.concat
local cast = T_.fn_26.cast
T_.copy = T_.fn_26.copy
local native_ffi = T_.fn_26.C
T_.lshift_result = bit.lshift(1, 11)
local tbl_11 = {
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    ANIM_LAYERS = 10640,
    ANIM_STATE = 39264,
    RENDER_ANGLES = 12776,
    POSE_PARAMS = 10104,
    BONE_CACHE = 10516,
    BONE_COUNT = 10528,
    EFFECTS = 240,
    EFLAGS = 232,
    ATTACHMENTS = 10548,
    AIM_ANGLES = 120,
    FEET_YAW = 128,
}
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
T_.sizeof_result = T_.fn_26.sizeof("mat34_t")
T_.sizeof_result_2 = T_.fn_26.sizeof("float[3]")
T_.fn_30 = function(arg1)
    return nil
end
local v_38 = T_.fn_30
local result_8 = nil
local result_9 = nil
local result_10 = nil
T_.result_11 = nil
local result_12 = nil
T_.num_5 = nil
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
T_.result_13 = T_.fn_30("56 8B F1 E8 ? ? ? ? 8D 86 ? ? ? ? 5E C3 8B 41")
T_.fn_30 = T_.result_13
if T_.result_13 then
    result_8 = cast("float*(__thiscall*)(void*)", T_.fn_30)
end
T_.fn_30 = v_38("55 8B EC 83 E4 ? 83 EC ? 53 56 57 8B F1 E8 ? ? ? ? 8B 7D ? F3 0F 10 07")
T_.result_13 = T_.fn_30
if T_.fn_30 then
    result_9 = cast("void(__thiscall*)(void*, float*)", T_.result_13)
end
T_.fn_30 = v_38("55 8B EC 83 E4 ? B8 ? ? ? ? E8 ? ? ? ? 56 57 8B F9 8B 0D")
T_.result_13 = T_.fn_30
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
if T_.fn_30 then
    result_10 = cast("bool(__thiscall*)(void*, mat34_t*, int, int, float)", T_.result_13)
end
T_.fn_30 = v_38("55 8B EC 83 EC 48 53 8B 5D 08 89 4D F4")
T_.result_13 = T_.fn_30
if T_.fn_30 then
    T_.result_11 = cast("void(__thiscall*)(void*, void*)", T_.result_13)
end
T_.fn_30 = v_38("55 8B EC 83 E4 F8 83 EC 0C 53 8B 5D 08 8B C3 56 83 E0 04")
T_.result_13 = T_.fn_30
if T_.fn_30 then
    result_12 = cast("void(__thiscall*)(void*, int)", T_.result_13)
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
end
T_.fn_30 = v_38("8B B7 ? ? ? ? 89 74 24 20")
v_38 = T_.fn_30
if T_.fn_30 then
    T_.num_5 = cast("int*", cast("uintptr_t", v_38) + 2)[0] + 4
end
T_.fn_30 = function()
    local v
    local cond = result_8 ~= v
    if cond then
        cond = result_9 ~= v
    end
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    if cond then
        cond = result_10 ~= v
    end
    return cond
end
v_38 = {
    abs = T_.fn_26.new("float[3]"),
    layers = T_.fn_26.new("char[728]"),
    pose = T_.fn_26.new("float[24]"),
    aim = T_.fn_26.new("float[2]"),
    feet = T_.fn_26.new("float[1]"),
}
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
T_.result_13 = {
    abs = T_.fn_26.new("float[3]"),
    render = T_.fn_26.new("float[2]"),
    layers = T_.fn_26.new("char[728]"),
    pose = T_.fn_26.new("float[24]"),
    feet = T_.fn_26.new("float[1]"),
}
T_.new_result_3 = T_.fn_26.new("float[3]")
T_.new_result_4 = T_.fn_26.new("mat34_t[128]")
T_.new_result_5 = T_.fn_26.new("attach_t[128]")
T_.tbl_14 = { "terrorist", "counter-terrorist" }
local team_names = T_.tbl_14
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
T_.tbl_15 = { "standing", "running", "walking", "crouching", "crouch moving", "jumping", "crouch jumping" }
local movement_states = T_.tbl_15
T_.tbl_16 = { "builder", "extras" }
local builder_tabs = T_.tbl_16
T_.tbl_17 = {
    "\v\f<palette>\r    Visual",
    "\v\f<crosshairs>\r    Rage",
    "\v\f<person-falling>\r    Movement",
    "\v\f<person-falling-burst>\r   Anims",
}
T_.tbl_18 = {
    [0] = "generic",
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    [1] = "head",
    [2] = "chest",
    [3] = "stomach",
    [4] = "left arm",
    [5] = "right arm",
    [6] = "left leg",
    [7] = "right leg",
    [8] = "neck",
    [9] = "generic",
    [10] = "gear",
}
T_.num_6 = math.pi * 2
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
T_.fn_32 = function(arg1, arg2, arg3)
    return arg1 + (arg2 - arg1) * arg3
end
T_.fn_33 = function(arg1, arg2, arg3)
    return max(arg2, min(arg3, arg1))
end
local fn_34 = function(arg1, arg2)
    local exit_3 = false
    for i = 1, #arg1 do
        if arg1[i] ~= arg2 then
        else
            exit_3 = true
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            break
        end
    end
    if exit_3 then
        return true
    else
        return false
    end
end
T_.fn_35 = function(arg1)
    local tbl = {}
    local n = 0
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    local v = arg1
    local gmatch = arg1.gmatch
    for key, value in gmatch(v, ".[\128-\191]*") do
        n = n + 1
        tbl[n] = key
    end
    return tbl, n
end
local fn_36 = function(arg1)
    return band(arg1.m_fFlags, 1) == 0
end
T_.fn_37 = function(arg1)
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    return band(arg1.m_fFlags, 4) == 4
end
T_.fn_38 = function(arg1, arg2)
    return max(arg1.m_flNextPrimaryAttack, arg2.m_flNextAttack) - globals.tickinterval - globals.curtime < 0
end
T_.fn_39 = function(arg1)
    local v
    local get_classname_result = arg1:get_classname()
    return get_classname_result:find("Grenade") ~= v
end
local tbl_19 = {}
T_.tbl_20 = {
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    enable = ui.find("Aimbot", "Anti Aim", "Angles", "Enabled"),
    pitch = ui.find("Aimbot", "Anti aim", "Angles", "Pitch"),
    yaw = ui.find("Aimbot", "Anti aim", "Angles", "Yaw"),
    hidden = ui.find("Aimbot", "Anti Aim", "Angles", "Yaw", "Hidden"),
    yaw_offset = ui.find("Aimbot", "Anti aim", "Angles", "Yaw", "Offset"),
    yaw_modifier = ui.find("Aimbot", "Anti aim", "Angles", "Yaw Modifier"),
    yaw_mod_amt = ui.find("Aimbot", "Anti aim", "Angles", "Yaw Modifier", "Offset"),
    body_opt = ui.find("Aimbot", "Anti Aim", "Angles", "Body Yaw", "Options"),
    left_fake = ui.find("Aimbot", "Anti Aim", "Angles", "Body Yaw", "Left Limit"),
    right_fake = ui.find("Aimbot", "Anti Aim", "Angles", "Body Yaw", "Right Limit"),
    slowwalk = ui.find("Aimbot", "Anti Aim", "Misc", "Slow Walk"),
    body_yaw = ui.find("Aimbot", "Anti Aim", "Angles", "Body Yaw"),
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    freestanding = ui.find("Aimbot", "Anti Aim", "Angles", "Freestanding"),
    yaw_target = ui.find("Aimbot", "Anti Aim", "Angles", "Yaw", "Base"),
    inverter = ui.find("Aimbot", "Anti Aim", "Angles", "Body Yaw", "Inverter"),
    legs = ui.find("Aimbot", "Anti Aim", "Misc", "Leg Movement"),
    avoid_backstab = ui.find("Aimbot", "Anti Aim", "Angles", "Yaw", "Avoid Backstab"),
    quick_peek = ui.find("Aimbot", "Ragebot", "Main", "Peek Assist"),
}
tbl_19.aa = T_.tbl_20
T_.tbl_20 = {
    dt = ui.find("Aimbot", "Ragebot", "Main", "Double Tap"),
    hs = ui.find("Aimbot", "Ragebot", "Main", "Hide Shots"),
    dtlag = ui.find("Aimbot", "Ragebot", "Main", "Double Tap", "Lag Options"),
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    min_dmg = ui.find("Aimbot", "Ragebot", "Selection", "Min. Damage"),
    fl_limit = ui.find("Aimbot", "Ragebot", "Main", "Double Tap", "Fake Lag Limit"),
    teleport = ui.find("Aimbot", "Ragebot", "Main", "Double Tap", "Immediate Teleport"),
    fd = ui.find("Aimbot", "Anti Aim", "Misc", "Fake Duck"),
    hit_chance = ui.find("Aimbot", "Ragebot", "Selection", "Hit Chance"),
    dt_hit_chance = ui.find("Aimbot", "Ragebot", "Selection", "Hit Chance", "Double Tap"),
    safe_points = ui.find("Aimbot", "Ragebot", "Safety", "Safe Points"),
    delay_shot = ui.find("Aimbot", "Ragebot", "Selection", "Min. Damage", "Delay Shot"),
    ensure_safety = ui.find("Aimbot", "Ragebot", "Safety", "Ensure Hitbox Safety"),
    ping = ui.find("Miscellaneous", "Main", "Other", "Fake Latency"),
    air_strafe = ui.find("Miscellaneous", "Main", "Movement", "Air Strafe"),
    strafe_assist = ui.find("Miscellaneous", "Main", "Movement", "Strafe Assist"),
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
}
tbl_19.rage = T_.tbl_20
local item_11
item_11 = pui_compat.accent
local _ = "\8" .. item_11:to_hex() .. "\8FFFFFFFF"
item_11 = {}
T_.string_result = pui_compat.string("\v•\r  ")
pui_compat.string("\v»\r ")
pui_compat.string("\v-\r ")
pui_compat.string("\v~\r ")
item_11[1] = T_.string_result
item_11[2] = ""
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
T_.string_result = { "Spin", "Spin", "5-Way", "Spin", "3-Way", "Spin", "Random", "Spin", "Center" }
T_.tbl_24 = { "normal", "torpedo", "gingerbomber" }
T_.tbl_24 = { -1, -0.5, -0.333333, 0.333333, 0.5, 1 }
T_.tbl_24 = { left = -90, right = 90, forward = 180 }
T_.fn_40 = function(arg1)
    for i = #arg1, 2, -1 do
        local result = random(i)
        local item = arg1[result]
        arg1[result] = arg1[i]
        arg1[i] = item
    end
end
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
local new_class_result = new_class()
local result_19 = new_class_result:struct("menu_items")({})
new_class_result = result_19:struct("menu")
result_19 = {
    build = function(arg1)
        local menu_items = arg1.menu_items
        local label = pui_menu.label
        local tbl = { "\f<house>", "user", 1 }
        local get_username_result = common.get_username()
        label(tbl, "\v\f<user>\r    User : " .. get_username_result:lower())
        label = pui_menu.label
        tbl = { "\f<house>", "user", 1 }
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        label(tbl, "\v\f<lightbulb>\r    Build: PompiCHAN>.<")
        label = pui_menu.label
        tbl = { "\f<house>", "user", 1 }
        label(tbl, "\v\f<shuffle>\r    Date: ai slop by pirex")
        label = pui_menu.label
        tbl = { "\f<house>", "watermark", 1 }
        menu_items.watermark_label = label(tbl, "\v\f<image>\r    Custom watermark", function(arg1)
            local fn = function(arg1)
                local tbl = { "Default", "Pixel", "Console", "Bold" }
                local item = tbl[arg1]
                if not item then
                    item = "Default"
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                end
                return item
            end
            local tbl = {
                watermark_text = arg1:input(""),
                watermark_color = arg1:label("\v\f<palette>\r    Color 1", color(158, 155, 178, 255)),
                watermark_color2 = arg1:label("\v\f<palette>\r    Color 2", color(255, 255, 255, 255)),
                watermark_color3 = arg1:label("\v\f<palette>\r    Color 3", color(158, 155, 178, 255)),
                watermark_color4 = arg1:label("\v\f<palette>\r    Color 4", color(255, 255, 255, 255)),
                watermark_color5 = arg1:label("\v\f<palette>\r    Color 5", color(158, 155, 178, 255)),
            }
            local combo = arg1.combo
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            local tbl_2 = { "2-color", "Rainbow", "5-color" }
            tbl.watermark_gradient = combo(arg1, "Gradient Mode", tbl_2)
            local function watermark_color_visibility()
                local mode = tbl.watermark_gradient:get()
                local visible = mode == "5-color"
                local has_colors = mode ~= "Rainbow"
                tbl.watermark_color:visibility(has_colors)
                tbl.watermark_color2:visibility(has_colors)
                tbl.watermark_color3:visibility(visible)
                tbl.watermark_color4:visibility(visible)
                tbl.watermark_color5:visibility(visible)
            end
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            tbl.watermark_gradient:set_callback(watermark_color_visibility, true)
            tbl.watermark_color:depend({tbl.watermark_gradient, function(mode) return mode ~= "Rainbow" end})
            tbl.watermark_color2:depend({tbl.watermark_gradient, function(mode) return mode ~= "Rainbow" end})
            tbl.watermark_color3:depend({tbl.watermark_gradient, "5-color"})
            tbl.watermark_color4:depend({tbl.watermark_gradient, "5-color"})
            tbl.watermark_color5:depend({tbl.watermark_gradient, "5-color"})
            tbl.watermark_encoded = arg1:switch("Encoded Text", false)
            tbl.watermark_speed = arg1:slider("Speed", 1, 100, 10)
            tbl.watermark_font = arg1:slider("font", 1, 4, 0, 1, fn)
            local slider_result = arg1:slider("posx", -16384, 16384, 900)
            tbl.pos_x = slider_result:visibility(false)
            local slider_result_2 = arg1:slider("posy", -16384, 16384, 900)
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            tbl.pos_y = slider_result_2:visibility(false)
            return tbl
        end)
        label = pui_menu.list
        tbl = { "\f<gear>", "builder ", 1 }
        get_username_result = label(tbl, "", team_names)
        label = pui_menu.list
        tbl = { "\f<gear>", "builder ", 1 }
        local result_2 = label(tbl, "", movement_states)
        label = pui_menu.label
        tbl = { "\f<gear>", "builder ", 1 }
        label(tbl, "                                      ")
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        label = pui_menu.list
        tbl = { "\f<gear>", "YAW", 2 }
        local result_3 = label(tbl, "", builder_tabs)
        label = pui_menu.combo
        tbl = { "\f<gear>", "YAW", 2 }
        local tbl_10 = { "backward", "left", "right", "forward" }
        local result_4 = label(tbl, "\v\f<hand-holding-heart>\r    Manual", tbl_10)
        label = result_4
        tbl = result_4.depend
        tbl_10 = { result_3, 2 }
        menu_items.manual = tbl(label, tbl_10)
        label = pui_menu.switch
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        tbl = { "\f<gear>", "YAW", 2 }
        tbl_10 = label(tbl, "\v\f<shield-slash>\r    Freestanding", false, function(arg1)
            local tbl = { disablers = arg1:selectable("\v\f<user>\r    Disablers", movement_states) }
            return tbl
        end)
        label = tbl_10
        tbl = tbl_10.depend
        tbl_10 = { result_3, 2 }
        menu_items.freestanding = tbl(label, tbl_10)
        label = pui_menu.switch
        tbl = { "\f<gear>", "YAW", 2 }
        tbl_10 = label(tbl, "\v\f<loader>\r    Airlag", false)
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        label = tbl_10
        tbl = tbl_10.depend
        tbl_10 = { result_3, 2 }
        menu_items.airlag = tbl(label, tbl_10)
        label = pui_menu.switch
        tbl = { "\f<gear>", "YAW", 2 }
        tbl_10 = label(tbl, "\v\f<loader>\r    Auto Teleport", false)
        label = tbl_10
        tbl = tbl_10.depend
        tbl_10 = { result_3, 2 }
        menu_items.auto_teleport = tbl(label, tbl_10)
        label = pui_menu.selectable
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        tbl = { "\f<gear>", "YAW", 2 }
        tbl_10 = { "warmup aa", "round end aa", "safe head", "anti backstab" }
        result_4 = label(tbl, "\v\f<plug>\r    Addons", tbl_10)
        label = result_4
        tbl = result_4.depend
        tbl_10 = { result_3, 2 }
        menu_items.addons = tbl(label, tbl_10)
        for key, value in ipairs(team_names) do
            menu_items[value] = {}
            for key_2, value_2 in ipairs(movement_states) do
                menu_items[value][value_2] = {}
                local item = menu_items[value][value_2]
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                local slider = pui_menu.slider
                local tbl_21 = {}
                local text = "\v" .. value_2 .. " " .. item_11[2] .. "YAW"
                tbl_21[1] = "\f<gear>"
                tbl_21[2] = text
                tbl_21[3] = 2
                item.yaw_mode = slider(tbl_21, "\v\f<star-shooting>\r    Yaw", 0, 1, 0, 1, function(arg1)
                    if arg1 == 0 then
                        return "1-way"
                    else
                        return "2-way"
                    end
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                end)
                slider = item.yaw_mode
                tbl_21 = slider:create()
                item.show_delays = tbl_21:slider("Delay Settings state", 0, 1, 0)
                item.delays_btn = tbl_21:button("\v\f<clock>\r    Delays", function()
                    local show_delays = item.show_delays
                    show_delays:set(1)
                end, true)
                slider = item.delays_btn
                text = slider
                local depend_6 = slider.depend
                slider = { item.show_delays, 0 }
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                depend_6(text, slider)
                item.back_btn = tbl_21:button("\v\f<arrow-up>    \rBack", function()
                    local show_delays = item.show_delays
                    show_delays:set(0)
                end, true)
                slider = item.back_btn
                text = slider
                depend_6 = slider.depend
                slider = { item.show_delays, 1 }
                depend_6(text, slider)
                slider = tbl_21.combo
                text = { "at target", "local view" }
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                depend_6 = slider(tbl_21, "\v\f<compass>\r    Yaw base", text)
                slider = depend_6
                text = depend_6.depend
                depend_6 = { item.show_delays, 0 }
                item.yaw_base = text(slider, depend_6)
                slider = tbl_21.combo
                text = { "fixed", "random", "custom" }
                item.delay_type = slider(tbl_21, "\v\f<timer>\r    Delay Type", text)
                slider = item.delay_type
                text = slider
                depend_6 = slider.depend
                slider = { item.show_delays, 1 }
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                depend_6(text, slider)
                slider = tbl_21.combo
                text = { "normal", "ways" }
                item.delay_random_type = slider(tbl_21, "\v\f<timer>\r    Type", text)
                slider = item.delay_random_type
                text = slider
                depend_6 = slider.depend
                slider = { item.show_delays, 1 }
                depend_6(text, slider)
                slider = item.delay_random_type
                text = slider
                depend_6 = slider.depend
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                slider = { item.delay_type, "random" }
                depend_6(text, slider)
                item.normal_min = tbl_21:slider("   \v⤷\r    Min Ticks", 1, 24, 4, 1)
                slider = item.normal_min
                text = slider
                depend_6 = slider.depend
                slider = { item.show_delays, 1 }
                depend_6(text, slider)
                slider = item.normal_min
                text = slider
                depend_6 = slider.depend
                slider = { item.delay_type, "random" }
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                depend_6(text, slider)
                slider = item.normal_min
                text = slider
                depend_6 = slider.depend
                slider = { item.delay_random_type, "normal" }
                depend_6(text, slider)
                item.normal_max = tbl_21:slider("   \v⤷\r    Max Ticks", 1, 24, 12, 1)
                slider = item.normal_max
                text = slider
                depend_6 = slider.depend
                slider = { item.show_delays, 1 }
                depend_6(text, slider)
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                slider = item.normal_max
                text = slider
                depend_6 = slider.depend
                slider = { item.delay_type, "random" }
                depend_6(text, slider)
                slider = item.normal_max
                text = slider
                depend_6 = slider.depend
                slider = { item.delay_random_type, "normal" }
                depend_6(text, slider)
                item.normal_fixed = tbl_21:slider("   \v⤷\r    Fixed Ticks", 1, 24, 1, 1)
                slider = item.normal_fixed
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                text = slider
                depend_6 = slider.depend
                slider = { item.show_delays, 1 }
                depend_6(text, slider)
                slider = item.normal_fixed
                text = slider
                depend_6 = slider.depend
                slider = { item.delay_type, "fixed" }
                depend_6(text, slider)
                item.delay_ways_sliders = tbl_21:slider("   \v⤷\r    Sliders", 2, 10, 4, 1)
                slider = item.delay_ways_sliders
                text = slider
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                depend_6 = slider.depend
                slider = { item.show_delays, 1 }
                depend_6(text, slider)
                slider = item.delay_ways_sliders
                text = slider
                depend_6 = slider.depend
                slider = { item.delay_random_type, "ways" }
                depend_6(text, slider)
                slider = item.delay_ways_sliders
                text = slider
                depend_6 = slider.depend
                slider = { item.delay_type, "random" }
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                depend_6(text, slider)
                for i = 1, 10 do
                    item["ways_jitter" .. i] = tbl_21:slider("   \v⤷\r    " .. i .. "\n" .. value_2 .. value .. "\n", 1, 24, 1, 1)
                    local item_2 = item["ways_jitter" .. i]
                    local v_23 = item_2
                    local depend_23 = item_2.depend
                    local tbl_42 = { item.show_delays, 1 }
                    depend_23(v_23, tbl_42)
                    local item_3 = item["ways_jitter" .. i]
                    local v_24 = item_3
                    local depend_24 = item_3.depend
                    local tbl_43 = { item.delay_random_type, "ways" }
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    depend_24(v_24, tbl_43)
                    local item_4 = item["ways_jitter" .. i]
                    local v_25 = item_4
                    local depend_25 = item_4.depend
                    local tbl_44 = { item.delay_ways_sliders, i, 14 }
                    depend_25(v_25, tbl_44)
                    local item_5 = item["ways_jitter" .. i]
                    local v_26 = item_5
                    local depend_26 = item_5.depend
                    local tbl_45 = { item.delay_type, "random" }
                    depend_26(v_26, tbl_45)
                end
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                for i_2 = 1, 6 do
                    item["custom_delay" .. i_2] = tbl_21:slider("   \v⤷\r    " .. i_2 .. "\n" .. value_2 .. value .. "\n", 1, 24, 8, 1)
                    local item_6 = item["custom_delay" .. i_2]
                    local v_27 = item_6
                    local depend_27 = item_6.depend
                    local tbl_46 = { item.show_delays, 1 }
                    depend_27(v_27, tbl_46)
                    local item_7 = item["custom_delay" .. i_2]
                    local v_28 = item_7
                    local depend_28 = item_7.depend
                    local tbl_47 = { item.delay_type, "custom" }
                    depend_28(v_28, tbl_47)
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                end
                slider = tbl_21:slider("   \v⤷\r    Left", -180, 180, 0, 1)
                text = slider
                depend_6 = slider.depend
                slider = { item.yaw_mode, 1 }
                local result_10 = depend_6(text, slider)
                slider = result_10
                text = result_10.depend
                depend_6 = { item.show_delays, 0 }
                item.yaw_left = text(slider, depend_6)
                slider = tbl_21:slider("   \v⤷\r    Right", -180, 180, 0, 1)
                text = slider
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                depend_6 = slider.depend
                slider = { item.yaw_mode, 1 }
                result_10 = depend_6(text, slider)
                slider = result_10
                text = result_10.depend
                depend_6 = { item.show_delays, 0 }
                item.yaw_right = text(slider, depend_6)
                slider = tbl_21:slider("   \v⤷\r    Yaw", -180, 180, 0, 1)
                text = slider
                depend_6 = slider.depend
                slider = { item.yaw_mode, 0 }
                result_10 = depend_6(text, slider)
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                slider = result_10
                text = result_10.depend
                depend_6 = { item.show_delays, 0 }
                item.yaw_value = text(slider, depend_6)
                slider = tbl_21:slider("   \v⤷\r    Randomization", 0, 90, 0, 1, function(arg1)
                    return arg1 .. "%"
                end)
                tbl_21 = slider
                text = slider.depend
                slider = { item.show_delays, 0 }
                item.randomizer = text(tbl_21, slider)
                slider = pui_menu.combo
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                tbl_21 = {}
                text = "\v" .. value_2 .. " " .. item_11[2] .. "YAW"
                tbl_21[1] = "\f<gear>"
                tbl_21[2] = text
                tbl_21[3] = 2
                text = { "off", "offset", "center", "random", "spin", "3-way", "5-way", "burger" }
                item.jitter = slider(tbl_21, "\v\f<arrows-left-right>\r    Jitter", text, function(arg1, arg2)
                    local tbl = {}
                    local combo = arg1.combo
                    local tbl_2 = { "normal", "ways" }
                    tbl.jitter_value_type = combo(arg1, "\v\f<squarespace>\r  Jitter value method", tbl_2)
                    local slider_result = arg1:slider("\v\f<wave-square>\r    Offset", -90, 90, 0, 1)
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    local v = slider_result
                    local depend = slider_result.depend
                    local tbl_3 = { tbl.jitter_value_type, "normal" }
                    tbl.jitter_value = depend(v, tbl_3)
                    local slider_result_2 = arg1:slider("\v⤷\r    Sliders", 2, 10, 4, 1)
                    local v_2 = slider_result_2
                    local depend_2 = slider_result_2.depend
                    local tbl_4 = { tbl.jitter_value_type, "ways" }
                    tbl.jitter_ways_sliders = depend_2(v_2, tbl_4)
                    for i = 1, 10 do
                        local slider_result_3 = arg1:slider("   \v⤷\r    " .. i .. "\n" .. value_2 .. value .. "\n", -180, 180, 0, 1)
                        local v_3 = slider_result_3
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        local depend_3 = slider_result_3.depend
                        local tbl_5 = { tbl.jitter_value_type, "ways" }
                        local result = depend_3(v_3, tbl_5)
                        local v_4 = result
                        local depend_4 = result.depend
                        local tbl_6 = { tbl.jitter_ways_sliders, i, 14 }
                        tbl["ways_jitter" .. i] = depend_4(v_4, tbl_6)
                    end
                    return tbl
                end)
                slider = pui_menu.combo
                tbl_21 = {}
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                text = "\v" .. value_2 .. " " .. item_11[2] .. "YAW Modify"
                tbl_21[1] = "\f<gear>"
                tbl_21[2] = text
                tbl_21[3] = 2
                text = { "off", "normal" }
                item.body_yaw = slider(tbl_21, "\v\f<rotate>\r    Desync", text)
                slider = pui_menu.combo
                tbl_21 = {}
                text = "\v" .. value_2 .. " " .. item_11[2] .. "YAW Modify"
                tbl_21[1] = "\f<gear>"
                tbl_21[2] = text
                tbl_21[3] = 2
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                text = { "Static", "Ticks", "Random" }
                item.body_yaw_mode = slider(tbl_21, "\v\f<angle>\r    Mode", text)
                slider = pui_menu.slider
                tbl_21 = {}
                text = "\v" .. value_2 .. " " .. item_11[2] .. "YAW Modify"
                tbl_21[1] = "\f<gear>"
                tbl_21[2] = text
                tbl_21[3] = 2
                text = slider(tbl_21, "   \v⤷\r    Ticks", 1, 24, 1, 1)
                slider = text
                tbl_21 = text.depend
                text = { item.body_yaw_mode, "Ticks" }
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                item.body_yaw_mode_ticks = tbl_21(slider, text)
                slider = pui_menu.slider
                tbl_21 = {}
                text = value_2 .. " " .. item_11[2] .. "YAW Modify"
                tbl_21[1] = "\f<gear>"
                tbl_21[2] = "\v" .. text
                tbl_21[3] = 2
                text = slider(tbl_21, "   \v⤷\r    Random Ticks", 1, 24, 1, 1)
                slider = text
                tbl_21 = text.depend
                text = { item.body_yaw_mode, "Random" }
                item.body_yaw_mode_random1 = tbl_21(slider, text)
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                slider = pui_menu.slider
                tbl_21 = {}
                text = "\v" .. value_2 .. " " .. item_11[2] .. "YAW Modify"
                tbl_21[1] = "\f<gear>"
                tbl_21[2] = text
                tbl_21[3] = 2
                text = slider(tbl_21, "   \v⤷\r    Fake Limit", 0, 61, 60, 1, function(arg1)
                    local cond = arg1 == 61
                    if cond then
                        cond = "random"
                    end
                    if not cond then
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        cond = tostring(arg1)
                    end
                    return cond
                end)
                slider = text
                tbl_21 = text.depend
                text = { item.body_yaw, "off", true }
                item.limit = tbl_21(slider, text)
                slider = pui_menu.slider
                tbl_21 = {}
                text = "\v" .. value_2 .. " " .. item_11[2] .. "YAW Modify"
                tbl_21[1] = "\f<gear>"
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                tbl_21[2] = text
                tbl_21[3] = 2
                text = slider(tbl_21, "   \v⤷\r    Limit 1", 0, 60, 60, 1)
                slider = text
                tbl_21 = text.depend
                text = { item.limit, 61 }
                depend_6 = tbl_21(slider, text)
                slider = depend_6
                tbl_21 = depend_6.depend
                text = { item.body_yaw, "off", true }
                item.randomize_limit_value = tbl_21(slider, text)
                slider = pui_menu.slider
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                tbl_21 = {}
                text = "\v" .. value_2 .. " " .. item_11[2] .. "YAW Modify"
                tbl_21[1] = "\f<gear>"
                tbl_21[2] = text
                tbl_21[3] = 2
                text = slider(tbl_21, "   \v⤷\r    Limit 2", 0, 60, 60, 1)
                slider = text
                tbl_21 = text.depend
                text = { item.limit, 61 }
                depend_6 = tbl_21(slider, text)
                slider = depend_6
                tbl_21 = depend_6.depend
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                text = { item.body_yaw, "off", true }
                item.randomize_limit_value2 = tbl_21(slider, text)
                slider = pui_menu.switch
                tbl_21 = { "\f<gear>", "YAW", 2 }
                item.antibrute = slider(tbl_21, "\v\f<shield-slash>\r    Anti-Bruteforce", false)
                slider = pui_menu.switch
                tbl_21 = { "\f<gear>", "YAW", 2 }
                item.defensive_handler = slider(tbl_21, "\v\f<shield-slash>\r    Force Defensive", false, function(arg1)
                    local tbl = {}
                    local combo = arg1.combo
                    local tbl_2 = { "neverlose", "gingerslop" }
                    tbl.method = combo(arg1, "\v\f<gear>\r    Method", tbl_2)
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    local slider_result = arg1:slider("\v\f<angle-90>\r    Min Choke", 1, 24, 12, 1)
                    local v = slider_result
                    local depend = slider_result.depend
                    local tbl_3 = { tbl.method, "gingerslop" }
                    tbl.min_choke = depend(v, tbl_3)
                    local slider_result_2 = arg1:slider("\v\f<angle-90>\r    Max Choke", 1, 24, 12, 1)
                    local v_2 = slider_result_2
                    local depend_2 = slider_result_2.depend
                    local tbl_4 = { tbl.method, "gingerslop" }
                    tbl.max_choke = depend_2(v_2, tbl_4)
                    return tbl
                end)
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                slider = pui_menu.button
                tbl_21 = { "\f<gear>", "YAW", 2 }
                text = slider(tbl_21, "                \v\f<user-plus>\r Send to Opposite Team                ", function()
                    local value_3 = value
                    local value_2_2 = value_2
                    local cond = value == "counter-terrorist"
                    if cond then
                        cond = "terrorist"
                    end
                    if not cond then
                        cond = "counter-terrorist"
                    end
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    local setup = pui_compat.setup
                    local tbl = { menu_items[value_3][value_2] }
                    local result = setup(tbl, true)
                    local encode_result = base64_codec.encode(json.stringify(result:save()))
                    local setup_2 = pui_compat.setup
                    local tbl_2 = { menu_items[cond][value_2_2] }
                    local result_2 = setup_2(tbl_2, true)
                    result_2:load(json.parse(base64_codec.decode(encode_result)))
                end, true)
                slider = text
                tbl_21 = text.depend
                text = { result_2, key_2 }
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                depend_6 = tbl_21(slider, text)
                slider = depend_6
                tbl_21 = depend_6.depend
                text = { get_username_result, key }
                tbl_21(slider, text)
                for key_3, value_3 in pairs(item) do
                    if type(value_3) == "table" and type(value_3.depend) == "function" then
                        local depend_45 = value_3.depend
                        local tbl_78 = { result_2, key_2 }
                        depend_45(value_3, tbl_78)
                        local depend_46 = value_3.depend
                        local tbl_79 = { get_username_result, key }
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        depend_46(value_3, tbl_79)
                        if key_3 == "antibrute" or key_3 == "defensive_handler" then
                            local depend_47 = value_3.depend
                            local tbl_80 = { result_3, 2 }
                            depend_47(value_3, tbl_80)
                        else
                            if key_3 == "show_delays" then
                                local depend_48 = value_3.depend
                                local tbl_81 = { item.yaw_base, "mies" }
                                depend_48(value_3, tbl_81)
                            else
                                local depend_49 = value_3.depend
                                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                local tbl_82 = { result_3, 1 }
                                depend_49(value_3, tbl_82)
                            end
                        end
                    end
                end
            end
        end
        label = pui_menu.list
        tbl = { "\f<face-smile>", "Selector", 1 }
        get_username_result = label(tbl, "", T_.tbl_17)
        label = pui_menu.switch
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        tbl = { "\f<face-smile>", "visual", 2 }
        result_2 = label(tbl, "\v\f<sliders>\r    Aspect Ratio", false, function(arg1, arg2)
            local tbl = {}
            local slider_result = arg1:slider("\v\f<sliders>\r    Amount", 0, 200, 0, 0.01)
            local v = slider_result
            local depend = slider_result.depend
            local tbl_2 = { arg2, true }
            tbl.amount = depend(v, tbl_2)
            return tbl
        end)
        label = result_2
        tbl = result_2.depend
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        result_2 = { get_username_result, 1 }
        menu_items.aspect_ratio = tbl(label, result_2)
        label = pui_menu.switch
        tbl = { "\f<face-smile>", "visual", 2 }
        result_2 = label(tbl, "\v\f<palette>\r    Viewmodel", false, function(arg1, arg2)
            local fn = function(arg1)
                local depend = arg1.depend
                local tbl = { arg2, true }
                return depend(arg1, tbl)
            end
            local tbl = {
                fov = fn(arg1:slider("\v\f<binoculars>\r    FOV", 0, 1000, 690, 0.1)),
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                x = fn(arg1:slider("\v\f<sliders>\r    X", -150, 150, 25, 0.1)),
                y = fn(arg1:slider("\v\f<sliders>\r    Y", -150, 150, 25, 0.1)),
                z = fn(arg1:slider("\v\f<sliders>\r    Z", -150, 150, 25, 0.1)),
            }
            return tbl
        end)
        label = result_2
        tbl = result_2.depend
        result_2 = { get_username_result, 1 }
        menu_items.viewmodel = tbl(label, result_2)
        label = pui_menu.switch
        tbl = { "\f<face-smile>", "visual", 2 }
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        result_2 = label(tbl, "\v\f<sitemap>\r    Scope Overlay", false, function(arg1, arg2)
            local fn = function(arg1)
                local depend = arg1.depend
                local tbl = { arg2, true }
                return depend(arg1, tbl)
            end
            local tbl = {
                color = fn(arg1:label("\v\f<palette>\r    Color", color(255, 255, 255, 255))),
                line = fn(arg1:slider("\v\f<sliders>\r    Line", 0, 200, 50, 1)),
                gap = fn(arg1:slider("\v\f<sliders>\r    Gap", 0, 200, 50, 1)),
                start_fade = fn(arg1:slider("\v\f<sliders>\r    Start Fade", 0, 50, 50, 1)),
                rotate = fn(arg1:switch("\v\f<rotate-right>\r    Rotate", false)),
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            }
            return tbl
        end)
        label = result_2
        tbl = result_2.depend
        result_2 = { get_username_result, 1 }
        menu_items.customscope = tbl(label, result_2)
        label = pui_menu.switch
        tbl = { "\f<face-smile>", "visual", 2 }
        result_2 = label(tbl, "\v\f<calendar-lines-pen>\r    Notifications", false, function(arg1, arg2)
            local fn = function(arg1)
                local depend = arg1.depend
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                local tbl = { arg2, true }
                return depend(arg1, tbl)
            end
            local tbl = {
                antibrute = fn(arg1:switch("\v\f<shield-slash>\r    Anti-Bruteforce", false)),
                hitlogs = fn(arg1:switch("\v\f<loader>\r    Hitlogs", false)),
            }
            return tbl
        end)
        label = result_2
        tbl = result_2.depend
        result_2 = { get_username_result, 1 }
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        menu_items.notifications = tbl(label, result_2)
        label = pui_menu.switch
        tbl = { "\f<face-smile>", "visual", 2 }
        result_2 = label(tbl, "\v\f<palette>\r    Log events", false, function(arg1, arg2)
            local fn = function(arg1)
                local depend = arg1.depend
                local tbl = { arg2, true }
                return depend(arg1, tbl)
            end
            local tbl = {
                hitlogs = fn(arg1:switch("\v\f<loader>\r    Hitlogs", false, color(131, 134, 204, 255))),
                purchase = fn(arg1:switch("\v\f<shield-slash>\r    Purchase", false, color(131, 134, 204, 255))),
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            }
            return tbl
        end)
        label = result_2
        tbl = result_2.depend
        result_2 = { get_username_result, 1 }
        menu_items.logs = tbl(label, result_2)
        label = pui_menu.switch
        tbl = { "\f<face-smile>", "visual", 2 }
        result_2 = label(tbl, "\v\f<crosshairs>\r    Show Min Damage", false, function(arg1, arg2)
            local tbl = {
                color = (function(arg1)
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    local depend = arg1.depend
                    local tbl = { arg2, true }
                    return depend(arg1, tbl)
                end)(arg1:label("\v\f<palette>\r    Color", color(255, 255, 255, 255))),
            }
            return tbl
        end)
        label = result_2
        tbl = result_2.depend
        result_2 = { get_username_result, 1 }
        menu_items.min_dmg = tbl(label, result_2)
        label = pui_menu.switch
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        tbl = { "\f<face-smile>", "movement", 2 }
        result_2 = label(tbl, "\v\f<person>\r    No Fall Damage", false)
        label = result_2
        tbl = result_2.depend
        result_2 = { get_username_result, 3 }
        menu_items.no_fall_damage = tbl(label, result_2)
        label = pui_menu.switch
        tbl = { "\f<face-smile>", "movement", 2 }
        result_2 = label(tbl, "\v\f<loader>\r    Fast Ladder", false, function(arg1, arg2)
            local tbl = {}
            local switch_result = arg1:switch("\v\f<duck>\r    Duck when leaving ladder", false)
            local v = switch_result
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            local depend = switch_result.depend
            local tbl_2 = { arg2, true }
            tbl.duck_option = depend(v, tbl_2)
            return tbl
        end)
        label = result_2
        tbl = result_2.depend
        result_2 = { get_username_result, 3 }
        menu_items.fast_ladder = tbl(label, result_2)
        label = pui_menu.switch
        tbl = { "\f<face-smile>", "movement", 2 }
        result_2 = label(tbl, "\v\f<shuffle>\r    Freezetime Fake Duck", false)
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        label = result_2
        tbl = result_2.depend
        result_2 = { get_username_result, 3 }
        menu_items.freezetime_fakeduck = tbl(label, result_2)
        label = pui_menu.switch
        tbl = { "\f<face-smile>", "movement", 2 }
        result_2 = label(tbl, "\v\f<bolt>\r    Unlock Fake Duck Speed", false)
        label = result_2
        tbl = result_2.depend
        result_2 = { get_username_result, 3 }
        menu_items.unlock_fakeduck_speed = tbl(label, result_2)
        label = pui_menu.switch
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        tbl = { "\f<face-smile>", "rage", 2 }
        result_2 = label(tbl, "\v\f<ghost>\r    Dormant Aimbot", false, function(arg1)
            local tbl = {}
            local selectable = arg1.selectable
            local tbl_2 = { "Head", "Chest", "Stomach", "Legs" }
            tbl.hitbox = selectable(arg1, "\v\f<crosshairs>\r    Hitbox", tbl_2)
            tbl.accuracy = arg1:slider("\v\f<crosshairs>\r    Accuracy", 50, 100, 90, 1, "%")
            tbl.point_scale = arg1:slider("\v\f<crosshairs>\r    Point Scale", 0, 90, 0, 1)
            tbl.logs = arg1:switch("\v\f<loader>\r    Logs", false)
            return tbl
        end)
        label = result_2
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        tbl = result_2.depend
        result_2 = { get_username_result, 2 }
        menu_items.dormant = tbl(label, result_2)
        label = pui_menu.switch
        tbl = { "\f<face-smile>", "rage", 2 }
        result_2 = label(tbl, "\v\f<gun>\r    Force Shoot", false, function(arg1, arg2)
            local tbl = { min_hc = arg1:slider("\v\f<crosshairs>\r    Min. Hc", 0, 100, 0, 1) }
            return tbl
        end)
        label = result_2
        tbl = result_2.depend
        result_2 = { get_username_result, 2 }
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        menu_items.force_shoot = tbl(label, result_2)
        label = pui_menu.slider
        tbl = { "\f<face-smile>", "rage", 2 }
        result_2 = label(tbl, "\v\f<timer>\r    Ping Amount", 0, 200, 0, 1)
        label = result_2
        tbl = result_2.depend
        result_2 = { get_username_result, 2 }
        menu_items.extended_ping_amount = tbl(label, result_2)
        label = pui_menu.list
        tbl = { "\f<house>", "configs", 2 }
        menu_items.cfg_list = label(tbl, "\n\v\f<folder-open>\r    Saved Configs", {})
        label = menu_items.cfg_list
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        label:set_callback(function()
            local config = arg1.config
            config:select_current()
        end)
        label = pui_menu.input
        tbl = { "\f<house>", "configs", 2 }
        menu_items.cfg_name = label(tbl, "\v\f<pen>\r    Config name")
        label = pui_menu.button
        tbl = { "\f<house>", "configs", 2 }
        result_2 = label(tbl, "\v\f<floppy-disk>\r", function()
            local config = arg1.config
            config:save()
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        end, true)
        result_2:tooltip("Save config")
        label = pui_menu.button
        tbl = { "\f<house>", "configs", 2 }
        result_2 = label(tbl, "\v\f<folder-open>\r", function()
            local config = arg1.config
            config:load()
        end, true)
        result_2:tooltip("Load config")
        label = pui_menu.button
        tbl = { "\f<house>", "configs", 2 }
        result_2 = label(tbl, "\v\f<trash>\r", function()
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            local config = arg1.config
            config:delete()
        end, true)
        result_2:tooltip("Remove config")
        label = pui_menu.button
        tbl = { "\f<house>", "configs", 2 }
        result_2 = label(tbl, "\v\f<file-export>\r", function()
            local config = arg1.config
            clipboard_api.set(config:export("config"))
        end, true)
        result_2:tooltip("Export config")
        label = pui_menu.button
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        tbl = { "\f<house>", "configs", 2 }
        result_2 = label(tbl, "\v\f<file-import>\r", function()
            local get_result = clipboard_api.get()
            if not (not get_result or get_result == "") then
                local config = arg1.config
                config:import(get_result, "config")
            end
        end, true)
        result_2:tooltip("Import config")
        label = pui_menu.switch
        tbl = { "\f<face-smile>", "anims", 2 }
        result_2 = label(tbl, "\v\f<person>\r    Jitter legs", false)
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        label = result_2
        tbl = result_2.depend
        result_2 = { get_username_result, 4 }
        menu_items.jitter_legs = tbl(label, result_2)
        label = menu_items.jitter_legs
        tbl = label:create()
        label = tbl:slider("\v\f<arrow-down>\r    From", 0, 100, 0, 1)
        result_2 = label
        result_3 = label.depend
        label = { menu_items.jitter_legs, true }
        tbl_10 = result_3(result_2, label)
        label = tbl_10
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        result_2 = tbl_10.depend
        result_3 = { get_username_result, 4 }
        menu_items.jitter_legs_off1 = result_2(label, result_3)
        label = tbl:slider("\v\f<arrow-up>\r    To", 0, 100, 100, 1)
        result_2 = label
        result_3 = label.depend
        label = { menu_items.jitter_legs, true }
        tbl_10 = result_3(result_2, label)
        label = tbl_10
        result_2 = tbl_10.depend
        result_3 = { get_username_result, 4 }
        menu_items.jitter_legs_off2 = result_2(label, result_3)
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        label = tbl:switch("\v\f<bolt>\r    Walking on dt", false)
        tbl = label
        result_2 = label.depend
        label = { menu_items.jitter_legs, true }
        result_3 = result_2(tbl, label)
        label = result_3
        tbl = result_3.depend
        result_2 = { get_username_result, 4 }
        menu_items.leg_fucker_dt = tbl(label, result_2)
        label = pui_menu.switch
        tbl = { "\f<face-smile>", "anims", 2 }
        result_2 = label(tbl, "\v\f<person>\r    Interpolating", false)
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        label = result_2
        tbl = result_2.depend
        result_2 = { get_username_result, 4 }
        menu_items.interpolating = tbl(label, result_2)
        label = pui_menu.slider
        tbl = { "\f<face-smile>", "anims", 2 }
        result_2 = label(tbl, "\v\f<angle>\r    Falling", 1, 100, 50, 1, function(arg1)
            return arg1 .. "%"
        end)
        label = result_2
        tbl = result_2.depend
        result_2 = { get_username_result, 4 }
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        menu_items.anim_fall = tbl(label, result_2)
        label = pui_menu.slider
        tbl = { "\f<face-smile>", "anims", 2 }
        result_2 = label(tbl, "\v\f<angle-90>\r    Leaning", 0, 100, 0, 1, function(arg1)
            return arg1 .. "%"
        end)
        label = result_2
        tbl = result_2.depend
        result_2 = { get_username_result, 4 }
        menu_items.anim_lean = tbl(label, result_2)
        label = pui_menu.slider
        tbl = { "\f<face-smile>", "anims", 2 }
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        result_2 = label(tbl, "\v\f<sliders>\r    Sliding", 1, 100, 50, 1, function(arg1)
            return arg1 .. "%"
        end)
        label = result_2
        tbl = result_2.depend
        result_2 = { menu_items.jitter_legs, false }
        result_3 = tbl(label, result_2)
        label = result_3
        tbl = result_3.depend
        result_2 = { get_username_result, 4 }
        menu_items.anim_slide = tbl(label, result_2)
    end,
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
}
T_.fn_28 = new_class_result(result_19)
T_.tbl_14 = T_.fn_28:struct("config")
T_.fn_28 = { storage = {} }
T_.tbl_15 = {
    hawiz = "{gingerslop:config}:eyJfX2tiIjp7ImFzcGVjdF9yYXRpbyI6IntcIjI3NzY5ODM3MFwiOnRydWUsXCI0MDUwNDgyMTUwXCI6e1wiMzYyNzUwNDUxNFwiOntcIjI3NzY5ODM3MFwiOjEyMn19fSIsImF1dG9fdGVsZXBvcnQiOiJ7XCIyNTQyNjkwNzdcIjpbe1wiMTQyNzg1NTgzNlwiOmZhbHNlLFwiMTczNTcwNjE4MlwiOmZhbHNlLFwiMTkyODIyOTYxXCI6dHJ1ZSxcIjE5MzQ5Njk3NFwiOjY3LFwiMjA5MDUxNTAxOFwiOjEsXCIyMzk5NDQwOTA1XCI6MCxcIjMzMDcwNjgzNjNcIjpmYWxzZX1dLFwiMjc3Njk4MzcwXCI6ZmFsc2V9IiwiY291bnRlci10ZXJyb3Jpc3QvY3JvdWNoIGp1bXBpbmcvZGVmZW5zaXZlX2hhbmRsZXIiOiJ7XCIyNzc2OTgzNzBcIjp0cnVlLFwiNDA1MDQ4MjE1MFwiOntcIjEzNTg1NDcxNzVcIjp7XCIyNzc2OTgzNzBcIjoxMn0sXCIyOTczODk2ODA1XCI6e1wiMjc3Njk4MzcwXCI6MTJ9LFwiMzc5MTg4OTk4MVwiOntcIjI3NzY5ODM3MFwiOjB9fX0iLCJjb3VudGVyLXRlcnJvcmlzdC9jcm91Y2gganVtcGluZy9qaXR0ZXIiOiJ7XCIyNzc2OTgzNzBcIjo3LFwiNDA1MDQ4MjE1MFwiOntcIjEwMzMxNjYyNjlcIjp7XCIyNzc2OTgzNzBcIjotMn0sXCIxNTQ0MDk0ODVcIjp7XCIyNzc2OTgzNzBcIjoxMH0sXCIxNTU3Mzg0NTA1XCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIxODA3MTM0Mjg2XCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIyMDgxNjAyNzQxXCI6e1wiMjc3Njk4MzcwXCI6LTF9LFwiMjUwMDA3MTc3MFwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMjkzODQ2NTkzM1wiOntcIjI3NzY5ODM3MFwiOjF9LFwiMzAyNDI5MDAwNlwiOntcIjI3NzY5ODM3MFwiOi0xfSxcIjM0NDI3NTkwMzVcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjM5NjY5NzcyNzFcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjQwMjkyMzcyMjFcIjp7XCIyNzc2OTgzNzBcIjotMX0sXCI2MTQ2OTcyNDBcIjp7XCIyNzc2OTgzNzBcIjozfSxcIjkwNDc5MDA0XCI6e1wiMjc3Njk4MzcwXCI6NH19fSIsImNvdW50ZXItdGVycm9yaXN0L2Nyb3VjaCBqdW1waW5nL3lhd19tb2RlIjoie1wiMjc3Njk4MzcwXCI6MSxcIjQwNTA0ODIxNTBcIjp7XCIxMDMzMTY2MjY5XCI6e1wiMjc3Njk4MzcwXCI6MTB9LFwiMTIxNTQwMzk2OVwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMTU1NzM4NDUwNVwiOntcIjI3NzY5ODM3MFwiOjJ9LFwiMTU1OTEwNzIyN1wiOntcIjI3NzY5ODM3MFwiOjExfSxcIjE2ODkxMzU0NDJcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjE5MzU3OTA3MzVcIjp7XCIyNzc2OTgzNzBcIjoxMH0sXCIyMDgxNjAyNzQxXCI6e1wiMjc3Njk4MzcwXCI6OH0sXCIyMjkyMTk3OTYwXCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIyMzgwMjcxOTIwXCI6e1wiMjc3Njk4MzcwXCI6MTV9LFwiMjUwMDA3MTc3MFwiOntcIjI3NzY5ODM3MFwiOjJ9LFwiMjU0MzAxMDI2OVwiOm51bGwsXCIyNjI3NjI1Mzc4XCI6e1wiMjc3Njk4MzcwXCI6LTIyfSxcIjI2NDQ2NzgyMTNcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjI4NTYyNjU1MFwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMzAyNDI5MDAwNlwiOntcIjI3NzY5ODM3MFwiOjE1fSxcIjMwOTc5NTYxOThcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjMxNzQ0NTY4NTdcIjp7XCIyNzc2OTgzNzBcIjo0fSxcIjM0NDI3NTkwMzVcIjp7XCIyNzc2OTgzNzBcIjoxNX0sXCIzNzk5MjIzODQyXCI6bnVsbCxcIjM4MjgzMDExNzFcIjp7XCIyNzc2OTgzNzBcIjoyfSxcIjM5NjY5NzcyNzFcIjp7XCIyNzc2OTgzNzBcIjoxMH0sXCIzOTkyNjIzMzA0XCI6e1wiMjc3Njk4MzcwXCI6MH0sXCI0MDI5MjM3MjIxXCI6e1wiMjc3Njk4MzcwXCI6Mn0sXCI0OTg4MDI4NjlcIjp7XCIyNzc2OTgzNzBcIjo4fSxcIjUxNzQ1ODQxM1wiOntcIjI3NzY5ODM3MFwiOjV9LFwiNTQ5NjI0OTA5XCI6e1wiMjc3Njk4MzcwXCI6MTB9LFwiNjE0Njk3MjQwXCI6e1wiMjc3Njk4MzcwXCI6NX0sXCI3NTkyMzkzN1wiOntcIjI3NzY5ODM3MFwiOjJ9LFwiODE5NTUxNjM3XCI6e1wiMjc3Njk4MzcwXCI6NDZ9LFwiOTA0NzkwMDRcIjp7XCIyNzc2OTgzNzBcIjo4fX19IiwiY291bnRlci10ZXJyb3Jpc3QvY3JvdWNoIG1vdmluZy9kZWZlbnNpdmVfaGFuZGxlciI6IntcIjI3NzY5ODM3MFwiOnRydWUsXCI0MDUwNDgyMTUwXCI6e1wiMTM1ODU0NzE3NVwiOntcIjI3NzY5ODM3MFwiOjEyfSxcIjI5NzM4OTY4MDVcIjp7XCIyNzc2OTgzNzBcIjoxMn0sXCIzNzkxODg5OTgxXCI6e1wiMjc3Njk4MzcwXCI6MH19fSIsImNvdW50ZXItdGVycm9yaXN0L2Nyb3VjaCBtb3Zpbmcvaml0dGVyIjoie1wiMjc3Njk4MzcwXCI6MyxcIjQwNTA0ODIxNTBcIjp7XCIxNDM3MDA3MzA3XCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIxNTQ0MDk0ODVcIjp7XCIyNzc2OTgzNzBcIjo0fSxcIjE3MjU4NzQ2MzZcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjE4MDcxMzQyODZcIjp7XCIyNzc2OTgzNzBcIjozfSxcIjIwMTQ3NDE5NjVcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjIzMDM2MDkyOTRcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjI1OTI0NzY2MjNcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjI4ODEzNDM5NTJcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjI5Mjc2ODIyOTlcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjI5Mzg0NjU5MzNcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjMxNzAyMTEyODFcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjM0NTkwNzg2MTBcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjM3NDc5NDU5MzlcIjp7XCIyNzc2OTgzNzBcIjowfX19IiwiY291bnRlci10ZXJyb3Jpc3QvY3JvdWNoIG1vdmluZy95YXdfbW9kZSI6IntcIjI3NzY5ODM3MFwiOjEsXCI0MDUwNDgyMTUwXCI6e1wiMTIxNTQwMzk2OVwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMTQyOTI5Mjk5OVwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMTQzNzAwNzMwN1wiOntcIjI3NzY5ODM3MFwiOjF9LFwiMTU1OTEwNzIyN1wiOntcIjI3NzY5ODM3MFwiOjZ9LFwiMTU2NjA5NjY4XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIxNTY3MjU0NjlcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjE1OTMyNDM5MzJcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjE2MTk1Nzc3NjNcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjE2ODkxMzU0NDJcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjE3MjU4NzQ2MzZcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjIwMTQ3NDE5NjVcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjIyOTIxOTc5NjBcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjIzMDM2MDkyOTRcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjI1NDMwMTAyNjlcIjpudWxsLFwiMjU5MjQ3NjYyM1wiOntcIjI3NzY5ODM3MFwiOjF9LFwiMjYyNzYyNTM3OFwiOntcIjI3NzY5ODM3MFwiOi0yMn0sXCIyNjQ0Njc4MjEzXCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIyODU2MjY1NTBcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjI4ODEzNDM5NTJcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjI5Mjc2ODIyOTlcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjMwOTc5NTYxOThcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjMxNzAyMTEyODFcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjMxNzQ0NTY4NTdcIjp7XCIyNzc2OTgzNzBcIjoyfSxcIjM0NTkwNzg2MTBcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjM3NDc5NDU5MzlcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjM3OTkyMjM4NDJcIjpudWxsLFwiMzk5MjYyMzMwNFwiOntcIjI3NzY5ODM3MFwiOjB9LFwiNTA1NDMxMTU4XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCI1NDk2MjQ5MDlcIjp7XCIyNzc2OTgzNzBcIjo0fSxcIjgxOTU1MTYzN1wiOntcIjI3NzY5ODM3MFwiOjM1fX19IiwiY291bnRlci10ZXJyb3Jpc3QvY3JvdWNoaW5nL2RlZmVuc2l2ZV9oYW5kbGVyIjoie1wiMjc3Njk4MzcwXCI6dHJ1ZSxcIjQwNTA0ODIxNTBcIjp7XCIxMzU4NTQ3MTc1XCI6e1wiMjc3Njk4MzcwXCI6MTJ9LFwiMjk3Mzg5NjgwNVwiOntcIjI3NzY5ODM3MFwiOjEyfSxcIjM3OTE4ODk5ODFcIjp7XCIyNzc2OTgzNzBcIjowfX19IiwiY291bnRlci10ZXJyb3Jpc3QvY3JvdWNoaW5nL2ppdHRlciI6IntcIjI3NzY5ODM3MFwiOjQsXCI0MDUwNDgyMTUwXCI6e1wiMTA3NTc3NDcyMVwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMTU0NDA5NDg1XCI6e1wiMjc3Njk4MzcwXCI6M30sXCIxNzAwNTAwNjAyXCI6e1wiMjc3Njk4MzcwXCI6Mn0sXCIxNzc4NTg4MDMyXCI6e1wiMjc3Njk4MzcwXCI6NH0sXCIxODA3MTM0Mjg2XCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIyNDAzMzEzOTEzXCI6e1wiMjc3Njk4MzcwXCI6N30sXCIyNDgxNDAxMzQzXCI6e1wiMjc3Njk4MzcwXCI6MTN9LFwiMjkzODQ2NTkzM1wiOntcIjI3NzY5ODM3MFwiOjF9LFwiMjk0ODczOTgwXCI6e1wiMjc3Njk4MzcwXCI6MTN9LFwiMzE4NDIxNDY1NFwiOntcIjI3NzY5ODM3MFwiOjZ9LFwiMzg4NzAyNzk2NVwiOntcIjI3NzY5ODM3MFwiOjN9LFwiMzk2MDg5NTAxN1wiOntcIjI3NzY5ODM3MFwiOjB9LFwiOTk3Njg3MjkxXCI6e1wiMjc3Njk4MzcwXCI6MH19fSIsImNvdW50ZXItdGVycm9yaXN0L2Nyb3VjaGluZy95YXdfbW9kZSI6IntcIjI3NzY5ODM3MFwiOjEsXCI0MDUwNDgyMTUwXCI6e1wiMTA3NTc3NDcyMVwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMTIwMTA2MDY5NlwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMTIxNTQwMzk2OVwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMTU1OTEwNzIyN1wiOntcIjI3NzY5ODM3MFwiOjEyfSxcIjE2ODkxMzU0NDJcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjE3MDA1MDA2MDJcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjE3Nzg1ODgwMzJcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjIxMTM4NzEzNzlcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjIyMTY2ODA3ODFcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjIyOTIxOTc5NjBcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjI0MDMzMTM5MTNcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjI0Mzc2NDAzODRcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjI0ODE0MDEzNDNcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjI1NDMwMTAyNjlcIjpudWxsLFwiMjYyNzYyNTM3OFwiOntcIjI3NzY5ODM3MFwiOi0yOH0sXCIyNjQ0Njc4MjEzXCI6e1wiMjc3Njk4MzcwXCI6MTB9LFwiMjg1NjI2NTUwXCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIyOTQ4NzM5ODBcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjMwOTc5NTYxOThcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjMxNzQ0NTY4NTdcIjp7XCIyNzc2OTgzNzBcIjo0fSxcIjMxODQyMTQ2NTRcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjM2MTM2NTM4NjdcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjM3OTkyMjM4NDJcIjpudWxsLFwiMzg4NzAyNzk2NVwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMzk2MDg5NTAxN1wiOntcIjI3NzY5ODM3MFwiOjF9LFwiMzk5MjYyMzMwNFwiOntcIjI3NzY5ODM3MFwiOjB9LFwiNTQ5NjI0OTA5XCI6e1wiMjc3Njk4MzcwXCI6NH0sXCI4MTk1NTE2MzdcIjp7XCIyNzc2OTgzNzBcIjozOH0sXCI5ODA5Mjc2NDRcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjk5NzY4NzI5MVwiOntcIjI3NzY5ODM3MFwiOjF9fX0iLCJjb3VudGVyLXRlcnJvcmlzdC9qdW1waW5nL2RlZmVuc2l2ZV9oYW5kbGVyIjoie1wiMjc3Njk4MzcwXCI6dHJ1ZSxcIjQwNTA0ODIxNTBcIjp7XCIxMzU4NTQ3MTc1XCI6e1wiMjc3Njk4MzcwXCI6MTJ9LFwiMjk3Mzg5NjgwNVwiOntcIjI3NzY5ODM3MFwiOjEyfSxcIjM3OTE4ODk5ODFcIjp7XCIyNzc2OTgzNzBcIjowfX19IiwiY291bnRlci10ZXJyb3Jpc3QvanVtcGluZy9qaXR0ZXIiOiJ7XCIyNzc2OTgzNzBcIjowLFwiNDA1MDQ4MjE1MFwiOntcIjEzMjg4MzUzNzdcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjE1NDQwOTQ4NVwiOntcIjI3NzY5ODM3MFwiOjR9LFwiMTY1NTUzODI5MFwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMTgwNzEzNDI4NlwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMTk4MjI0MTIwM1wiOntcIjI3NzY5ODM3MFwiOjB9LFwiMjMwODk0NDExNlwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMjYzNTY0NzAyOVwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMjkzODQ2NTkzM1wiOntcIjI3NzY5ODM3MFwiOjB9LFwiMjk2MjM0OTk0MlwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMzI4OTA1Mjg1NVwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMzQzMjM5MzgyNVwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMzYxNTc1NTc2OFwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMzk0MjQ1ODY4MVwiOntcIjI3NzY5ODM3MFwiOjB9fX0iLCJjb3VudGVyLXRlcnJvcmlzdC9qdW1waW5nL3lhd19tb2RlIjoie1wiMjc3Njk4MzcwXCI6MSxcIjQwNTA0ODIxNTBcIjp7XCIxMjE1NDAzOTY5XCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIxMzI4ODM1Mzc3XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIxNTU5MTA3MjI3XCI6e1wiMjc3Njk4MzcwXCI6MTJ9LFwiMTY1NTUzODI5MFwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMTY4OTEzNTQ0MlwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMTc0OTYwNTk5MlwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMTk4MjI0MTIwM1wiOntcIjI3NzY5ODM3MFwiOjF9LFwiMjExOTU3NDIzMFwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMjI5MjE5Nzk2MFwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMjMwODk0NDExNlwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMjU0MzAxMDI2OVwiOm51bGwsXCIyNjI3NjI1Mzc4XCI6e1wiMjc3Njk4MzcwXCI6LTE1fSxcIjI2MzU2NDcwMjlcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjI2NDQ2NzgyMTNcIjp7XCIyNzc2OTgzNzBcIjo1fSxcIjI4NTYyNDg1NDZcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjI4NTYyNjU1MFwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMjk2MjM0OTk0MlwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMzA5Nzk1NjE5OFwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMzE3NDQ1Njg1N1wiOntcIjI3NzY5ODM3MFwiOjR9LFwiMzE5ODA4OTc2MlwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMzI4OTA1Mjg1NVwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMzQzMjM5MzgyNVwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMzYxNTc1NTc2OFwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMzc5OTIyMzg0MlwiOm51bGwsXCIzOTQyNDU4NjgxXCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIzOTYyMDY1MzA4XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIzOTkyNjIzMzA0XCI6e1wiMjc3Njk4MzcwXCI6MH0sXCI1NDk2MjQ5MDlcIjp7XCIyNzc2OTgzNzBcIjo0fSxcIjgxOTU1MTYzN1wiOntcIjI3NzY5ODM3MFwiOjM5fSxcIjg5Mzg0NjlcIjp7XCIyNzc2OTgzNzBcIjoxfX19IiwiY291bnRlci10ZXJyb3Jpc3QvcnVubmluZy9kZWZlbnNpdmVfaGFuZGxlciI6IntcIjI3NzY5ODM3MFwiOmZhbHNlLFwiNDA1MDQ4MjE1MFwiOntcIjEzNTg1NDcxNzVcIjp7XCIyNzc2OTgzNzBcIjoxMn0sXCIyOTczODk2ODA1XCI6e1wiMjc3Njk4MzcwXCI6MTJ9LFwiMzc5MTg4OTk4MVwiOntcIjI3NzY5ODM3MFwiOjB9fX0iLCJjb3VudGVyLXRlcnJvcmlzdC9ydW5uaW5nL2ppdHRlciI6IntcIjI3NzY5ODM3MFwiOjAsXCI0MDUwNDgyMTUwXCI6e1wiMTI4NjIwNjA2XCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIxNTQ0MDk0ODVcIjp7XCIyNzc2OTgzNzBcIjo0fSxcIjE4MDcxMzQyODZcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjI0NjMzNzA0MjRcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjI3MTk2MTU3NlwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMjc5MDA3MzMzN1wiOntcIjI3NzY5ODM3MFwiOjB9LFwiMjkzODQ2NTkzM1wiOntcIjI3NzY5ODM3MFwiOjB9LFwiMzExNjc3NjI1MFwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMzQ0MzQ3OTE2M1wiOntcIjI3NzY5ODM3MFwiOjB9LFwiMzc3MDE4MjA3NlwiOntcIjI3NzY5ODM3MFwiOjB9LFwiNDA5Njg4NDk4OVwiOntcIjI3NzY5ODM3MFwiOjB9LFwiNDU1MzIzNTE5XCI6e1wiMjc3Njk4MzcwXCI6MH0sXCI3ODIwMjY0MzJcIjp7XCIyNzc2OTgzNzBcIjowfX19IiwiY291bnRlci10ZXJyb3Jpc3QvcnVubmluZy95YXdfbW9kZSI6IntcIjI3NzY5ODM3MFwiOjEsXCI0MDUwNDgyMTUwXCI6e1wiMTE4NTkyMDIxN1wiOntcIjI3NzY5ODM3MFwiOjF9LFwiMTIxNTQwMzk2OVwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMTI4NjIwNjA2XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIxNTU5MTA3MjI3XCI6e1wiMjc3Njk4MzcwXCI6MTJ9LFwiMTY4OTEzNTQ0MlwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMTkyMjU5NTI5MlwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMjI5MjE5Nzk2MFwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMjQ2MzM3MDQyNFwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMjU0MzAxMDI2OVwiOm51bGwsXCIyNjI3NjI1Mzc4XCI6e1wiMjc3Njk4MzcwXCI6LTI5fSxcIjI2NDQ2NzgyMTNcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjI3MTk2MTU3NlwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMjc5MDA3MzMzN1wiOntcIjI3NzY5ODM3MFwiOjF9LFwiMjg1NjI2NTUwXCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIzMDk3OTU2MTk4XCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIzMTE2Nzc2MjUwXCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIzMTc0NDU2ODU3XCI6e1wiMjc3Njk4MzcwXCI6NH0sXCIzNDQzNDc5MTYzXCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIzNzcwMTgyMDc2XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIzNzk5MjIzODQyXCI6bnVsbCxcIjM4NzUzNTY0MDdcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjM5OTI2MjMzMDRcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjQwMzMyMDUyNDdcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjQwOTY4ODQ5ODlcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjQ1NTMyMzUxOVwiOntcIjI3NzY5ODM3MFwiOjF9LFwiNTQ5NjI0OTA5XCI6e1wiMjc3Njk4MzcwXCI6NH0sXCI3ODIwMjY0MzJcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjgwMTAzNDU1XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCI4MTY3Nzg1MzBcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjgxOTU1MTYzN1wiOntcIjI3NzY5ODM3MFwiOjM1fX19IiwiY291bnRlci10ZXJyb3Jpc3Qvc3RhbmRpbmcvZGVmZW5zaXZlX2hhbmRsZXIiOiJ7XCIyNzc2OTgzNzBcIjpmYWxzZSxcIjQwNTA0ODIxNTBcIjp7XCIxMzU4NTQ3MTc1XCI6e1wiMjc3Njk4MzcwXCI6MTJ9LFwiMjk3Mzg5NjgwNVwiOntcIjI3NzY5ODM3MFwiOjEyfSxcIjM3OTE4ODk5ODFcIjp7XCIyNzc2OTgzNzBcIjowfX19IiwiY291bnRlci10ZXJyb3Jpc3Qvc3RhbmRpbmcvaml0dGVyIjoie1wiMjc3Njk4MzcwXCI6MCxcIjQwNTA0ODIxNTBcIjp7XCIxMDU5MDc4NzcxXCI6e1wiMjc3Njk4MzcwXCI6M30sXCIxMTQ2NjM0NTQ5XCI6e1wiMjc3Njk4MzcwXCI6LTF9LFwiMTIzNDE5MDMyN1wiOntcIjI3NzY5ODM3MFwiOjJ9LFwiMTU0NDA5NDg1XCI6e1wiMjc3Njk4MzcwXCI6OX0sXCIxNTgxOTE5MjYzXCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIxODA3MTM0Mjg2XCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIyOTM4NDY1OTMzXCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIzMDc1MjI4NzUyXCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIzMTYyNzg0NTMwXCI6e1wiMjc3Njk4MzcwXCI6LTJ9LFwiMzI1MDM0MDMwOFwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMzMzNzg5NjA4NlwiOntcIjI3NzY5ODM3MFwiOjF9LFwiODgzOTY3MjE1XCI6e1wiMjc3Njk4MzcwXCI6LTF9LFwiOTcxNTIyOTkzXCI6e1wiMjc3Njk4MzcwXCI6LTF9fX0iLCJjb3VudGVyLXRlcnJvcmlzdC9zdGFuZGluZy95YXdfbW9kZSI6IntcIjI3NzY5ODM3MFwiOjEsXCI0MDUwNDgyMTUwXCI6e1wiMTA1OTA3ODc3MVwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMTE0NjYzNDU0OVwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMTIxNTQwMzk2OVwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMTIzNDE5MDMyN1wiOntcIjI3NzY5ODM3MFwiOjF9LFwiMTI0MTYwMzczNVwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMTU1OTEwNzIyN1wiOntcIjI3NzY5ODM3MFwiOjExfSxcIjE1ODE5MTkyNjNcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjE2ODkxMzU0NDJcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjE3MTA0NDc2NVwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMjIwOTY5NjI0MlwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMjI5MjE5Nzk2MFwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMjU0MzAxMDI2OVwiOm51bGwsXCIyNjI3NjI1Mzc4XCI6e1wiMjc3Njk4MzcwXCI6LTIwfSxcIjI2NDQ2NzgyMTNcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjI4NTYyNjU1MFwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMjk2NjQ2NjA3OVwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMzA3NTIyODc1MlwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMzA5Nzk1NjE5OFwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMzE2Mjc4NDUzMFwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMzE3NDQ1Njg1N1wiOntcIjI3NzY5ODM3MFwiOjR9LFwiMzI1MDM0MDMwOFwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMzI3OTQwNDM3M1wiOntcIjI3NzY5ODM3MFwiOjF9LFwiMzMzNzg5NjA4NlwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMzc1NTY3NTQyN1wiOntcIjI3NzY5ODM3MFwiOjF9LFwiMzc5OTIyMzg0MlwiOm51bGwsXCIzOTkyNjIzMzA0XCI6e1wiMjc3Njk4MzcwXCI6MH0sXCI1NDk2MjQ5MDlcIjp7XCIyNzc2OTgzNzBcIjo0fSxcIjgxOTU1MTYzN1wiOntcIjI3NzY5ODM3MFwiOjUwfSxcIjg4Mzk2NzIxNVwiOntcIjI3NzY5ODM3MFwiOjF9LFwiOTcxNTIyOTkzXCI6e1wiMjc3Njk4MzcwXCI6MX19fSIsImNvdW50ZXItdGVycm9yaXN0L3dhbGtpbmcvZGVmZW5zaXZlX2hhbmRsZXIiOiJ7XCIyNzc2OTgzNzBcIjpmYWxzZSxcIjQwNTA0ODIxNTBcIjp7XCIxMzU4NTQ3MTc1XCI6e1wiMjc3Njk4MzcwXCI6MTJ9LFwiMjk3Mzg5NjgwNVwiOntcIjI3NzY5ODM3MFwiOjEyfSxcIjM3OTE4ODk5ODFcIjp7XCIyNzc2OTgzNzBcIjowfX19IiwiY291bnRlci10ZXJyb3Jpc3Qvd2Fsa2luZy9qaXR0ZXIiOiJ7XCIyNzc2OTgzNzBcIjowLFwiNDA1MDQ4MjE1MFwiOntcIjEwNDAwMzgxNTNcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjEzNjY3NDEwNjZcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjE1MTAwODIwMzZcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjE1NDQwOTQ4NVwiOntcIjI3NzY5ODM3MFwiOjR9LFwiMTY5MzQ0Mzk3OVwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMTgwNzEzNDI4NlwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMjAyMDE0Njg5MlwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMjkzODQ2NTkzM1wiOntcIjI3NzY5ODM3MFwiOjB9LFwiMzcwMTQ5MDg4NFwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMzg2NjMyMzI3XCI6e1wiMjc3Njk4MzcwXCI6MH0sXCI0MDI4MTkzNzk3XCI6e1wiMjc3Njk4MzcwXCI6MH0sXCI1OTkyOTQxNFwiOntcIjI3NzY5ODM3MFwiOjB9LFwiNzEzMzM1MjQwXCI6e1wiMjc3Njk4MzcwXCI6MH19fSIsImNvdW50ZXItdGVycm9yaXN0L3dhbGtpbmcveWF3X21vZGUiOiJ7XCIyNzc2OTgzNzBcIjowLFwiNDA1MDQ4MjE1MFwiOntcIjEwNDAwMzgxNTNcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjEwOTk4Njg5NjJcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjExOTE2MTU1MjFcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjEyMTU0MDM5NjlcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjEzNjY3NDEwNjZcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjE1MTAwODIwMzZcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjE1NTkxMDcyMjdcIjp7XCIyNzc2OTgzNzBcIjoxMn0sXCIxNjg5MTM1NDQyXCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIxNjkzNDQzOTc5XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIyMDA1MTQ4NjE2XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIyMDIwMTQ2ODkyXCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIyMDYxNzE1OThcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjIyOTIxOTc5NjBcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjI1MjMxNzg2OTBcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjI1NDMwMTAyNjlcIjpudWxsLFwiMjYyNzYyNTM3OFwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMjY0NDY3ODIxM1wiOntcIjI3NzY5ODM3MFwiOjF9LFwiMjg1NjI2NTUwXCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIzMDk3OTU2MTk4XCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIzMTc0NDU2ODU3XCI6e1wiMjc3Njk4MzcwXCI6NH0sXCIzMzA3MDYyMjNcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjM3MDE0OTA4ODRcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjM3OTkyMjM4NDJcIjpudWxsLFwiMzg2NjMyMzI3XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIzOTkyNjIzMzA0XCI6e1wiMjc3Njk4MzcwXCI6MH0sXCI0MDI4MTkzNzk3XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCI1NDk2MjQ5MDlcIjp7XCIyNzc2OTgzNzBcIjo0fSxcIjU5OTI5NDE0XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCI3MTMzMzUyNDBcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjgxOTU1MTYzN1wiOntcIjI3NzY5ODM3MFwiOjB9fX0iLCJjdXN0b21zY29wZSI6IntcIjI3NzY5ODM3MFwiOnRydWUsXCI0MDUwNDgyMTUwXCI6e1wiMjQyOTU5MTEwXCI6e1wiMjc3Njk4MzcwXCI6MTB9LFwiMzM3NjMyOTAwNVwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMzU2Njg3NTY3NlwiOntcIjI3NzY5ODM3MFwiOmZhbHNlfSxcIjM3MjI4NzE3NjZcIjp7XCIyNzc2OTgzNzBcIjozM30sXCIzODQ0Njg5NjkxXCI6e1wiMjU1NjY4ODA0XCI6e1wiMjc3Njk4MzcwXCI6e1wiMjA5MDE1NTkyNlwiOntcIjBcIjp7XCIyMDkwMTU1OTI2XCI6W3tcIjE3NzY3MFwiOjEuMCxcIjE3NzY3MVwiOjAuNTQxMTc2NDM4MzMxNjA0LFwiMTc3Njc2XCI6MC41NDExNzY0MzgzMzE2MDQsXCIxNzc2ODdcIjowLjU0MTE3NjQzODMzMTYwNH1dfX0sXCIyMDkwNTE1MDE4XCI6MH19fX19IiwiZG9ybWFudCI6IntcIjI3NzY5ODM3MFwiOnRydWUsXCI0MDUwNDgyMTUwXCI6e1wiMTM0MDQ3ODUwNFwiOntcIjI3NzY5ODM3MFwiOjV9LFwiMzQxNzE0NDYzMlwiOntcIjI3NzY5ODM3MFwiOnRydWV9fX0iLCJleHRlbmRlZF9waW5nX2Ftb3VudCI6IntcIjI1NDI2OTA3N1wiOlt7XCIxNDI3ODU1ODM2XCI6ZmFsc2UsXCIxNzM1NzA2MTgyXCI6MCxcIjE5MjgyMjk2MVwiOjY3LFwiMTkzNDk2OTc0XCI6ODAsXCIyMDkwNTE1MDE4XCI6MCxcIjIzOTk0NDA5MDVcIjowLFwiMzMwNzA2ODM2M1wiOnRydWV9XSxcIjI3NzY5ODM3MFwiOjB9IiwiZmFzdF9sYWRkZXIiOiJ7XCIyNzc2OTgzNzBcIjp0cnVlLFwiNDA1MDQ4MjE1MFwiOntcIjIwMDcwNDYxODNcIjp7XCIyNzc2OTgzNzBcIjp0cnVlfX19IiwiZm9yY2Vfc2hvb3QiOiJ7XCIyNTQyNjkwNzdcIjpbe1wiMTQyNzg1NTgzNlwiOmZhbHNlLFwiMTczNTcwNjE4MlwiOmZhbHNlLFwiMTkyODIyOTYxXCI6dHJ1ZSxcIjE5MzQ5Njk3NFwiOjExNCxcIjIwOTA1MTUwMThcIjowLFwiMjM5OTQ0MDkwNVwiOjAsXCIzMzA3MDY4MzYzXCI6ZmFsc2V9XSxcIjI3NzY5ODM3MFwiOmZhbHNlLFwiNDA1MDQ4MjE1MFwiOntcIjM3MzEwNjI2XCI6e1wiMjc3Njk4MzcwXCI6MTB9fX0iLCJmcmVlc3RhbmRpbmciOiJ7XCIyNTQyNjkwNzdcIjpbe1wiMTQyNzg1NTgzNlwiOmZhbHNlLFwiMTczNTcwNjE4MlwiOmZhbHNlLFwiMTkyODIyOTYxXCI6dHJ1ZSxcIjE5MzQ5Njk3NFwiOjc4LFwiMjA5MDUxNTAxOFwiOjEsXCIyMzk5NDQwOTA1XCI6MCxcIjMzMDcwNjgzNjNcIjpmYWxzZX1dLFwiMjc3Njk4MzcwXCI6ZmFsc2UsXCI0MDUwNDgyMTUwXCI6e1wiMzY0Njc3MTYxXCI6e1wiMjc3Njk4MzcwXCI6MH19fSIsImppdHRlcl9sZWdzIjoie1wiMjc3Njk4MzcwXCI6ZmFsc2UsXCI0MDUwNDgyMTUwXCI6e1wiMjAyNTE4MDgxXCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIyOTk1Nzk3ODM5XCI6e1wiMjc3Njk4MzcwXCI6MTAwfSxcIjM0MDMyOTQ1ODFcIjp7XCIyNzc2OTgzNzBcIjpmYWxzZX19fSIsImxvZ3MiOiJ7XCIyNzc2OTgzNzBcIjp0cnVlLFwiNDA1MDQ4MjE1MFwiOntcIjM0MjYyNTMxMTdcIjp7XCIyNTU2Njg4MDRcIjp7XCIyNzc2OTgzNzBcIjp7XCIyMDkwMTU1OTI2XCI6e1wiMFwiOntcIjIwOTAxNTU5MjZcIjpbe1wiMTc3NjcwXCI6MS4wLFwiMTc3NjcxXCI6MC45OTQxMTc2MTc2MDcxMTY3LFwiMTc3Njc2XCI6MC43MjgwMTA1OTQ4NDQ4MTgxLFwiMTc3Njg3XCI6MC42MjU3MDkyOTUyNzI4MjcxfV19fSxcIjIwOTA1MTUwMThcIjowfX0sXCIyNzc2OTgzNzBcIjp0cnVlfSxcIjQxNTkyNTA3MTFcIjp7XCIyNTU2Njg4MDRcIjp7XCIyNzc2OTgzNzBcIjp7XCIyMDkwMTU1OTI2XCI6e1wiMFwiOntcIjIwOTAxNTU5MjZcIjpbe1wiMTc3NjcwXCI6MS4wLFwiMTc3NjcxXCI6MC45OTQxMTc2MTc2MDcxMTY3LFwiMTc3Njc2XCI6MC43MjgwMTA1OTQ4NDQ4MTgxLFwiMTc3Njg3XCI6MC42MjU3MDkyOTUyNzI4MjcxfV19fSxcIjIwOTA1MTUwMThcIjowfX0sXCIyNzc2OTgzNzBcIjp0cnVlfX19IiwibWluX2RtZyI6IntcIjI3NzY5ODM3MFwiOmZhbHNlLFwiNDA1MDQ4MjE1MFwiOntcIjM4NDQ2ODk2OTFcIjp7XCIyNTU2Njg4MDRcIjp7XCIyNzc2OTgzNzBcIjp7XCIyMDkwMTU1OTI2XCI6e1wiMFwiOntcIjIwOTAxNTU5MjZcIjpbe1wiMTc3NjcwXCI6MS4wLFwiMTc3NjcxXCI6MS4wLFwiMTc3Njc2XCI6MS4wLFwiMTc3Njg3XCI6MS4wfV19fSxcIjIwOTA1MTUwMThcIjowfX19fX0iLCJub3RpZmljYXRpb25zIjoie1wiMjc3Njk4MzcwXCI6dHJ1ZSxcIjQwNTA0ODIxNTBcIjp7XCIyMTkyODU4NjJcIjp7XCIyNzc2OTgzNzBcIjp0cnVlfSxcIjM0MjYyNTMxMTdcIjp7XCIyNzc2OTgzNzBcIjpmYWxzZX19fSIsInRlcnJvcmlzdC9jcm91Y2gganVtcGluZy9kZWZlbnNpdmVfaGFuZGxlciI6IntcIjI3NzY5ODM3MFwiOnRydWUsXCI0MDUwNDgyMTUwXCI6e1wiMTM1ODU0NzE3NVwiOntcIjI3NzY5ODM3MFwiOjEyfSxcIjI5NzM4OTY4MDVcIjp7XCIyNzc2OTgzNzBcIjoxMn0sXCIzNzkxODg5OTgxXCI6e1wiMjc3Njk4MzcwXCI6MH19fSIsInRlcnJvcmlzdC9jcm91Y2gganVtcGluZy9qaXR0ZXIiOiJ7XCIyNzc2OTgzNzBcIjo3LFwiNDA1MDQ4MjE1MFwiOntcIjEyMzQwMDM3MjZcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjE0OTg2NDg0NDBcIjp7XCIyNzc2OTgzNzBcIjotMX0sXCIxNTQ0MDk0ODVcIjp7XCIyNzc2OTgzNzBcIjoxMH0sXCIxNTc0OTU0ODU3XCI6e1wiMjc3Njk4MzcwXCI6LTF9LFwiMTgwNzEzNDI4NlwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMjAyNDgwNjk1OVwiOntcIjI3NzY5ODM3MFwiOjR9LFwiMjM2NTc1ODA5MFwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMjgxNTYxMDE5MlwiOntcIjI3NzY5ODM3MFwiOi0yfSxcIjI5Mzg0NjU5MzNcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjMxNTY1NjEzMjNcIjp7XCIyNzc2OTgzNzBcIjozfSxcIjM5NDczNjQ1NTZcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjQ0MzIwMDQ5M1wiOntcIjI3NzY5ODM3MFwiOjF9LFwiNzg0MTUxNjI0XCI6e1wiMjc3Njk4MzcwXCI6LTF9fX0iLCJ0ZXJyb3Jpc3QvY3JvdWNoIGp1bXBpbmcveWF3X21vZGUiOiJ7XCIyNzc2OTgzNzBcIjoxLFwiNDA1MDQ4MjE1MFwiOntcIjEwNDk3MDg1NDdcIjp7XCIyNzc2OTgzNzBcIjoyfSxcIjEyMTU0MDM5NjlcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjEyMzQwMDM3MjZcIjp7XCIyNzc2OTgzNzBcIjoxNX0sXCIxMjU3NjQzNzc5XCI6e1wiMjc3Njk4MzcwXCI6MTB9LFwiMTQ5ODY0ODQ0MFwiOntcIjI3NzY5ODM3MFwiOjJ9LFwiMTU1OTEwNzIyN1wiOntcIjI3NzY5ODM3MFwiOjExfSxcIjE1NzQ5NTQ4NTdcIjp7XCIyNzc2OTgzNzBcIjoxNX0sXCIxNjg5MTM1NDQyXCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIyMDI0ODA2OTU5XCI6e1wiMjc3Njk4MzcwXCI6OH0sXCIyMjkyMTk3OTYwXCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIyMzY1NzU4MDkwXCI6e1wiMjc3Njk4MzcwXCI6MTB9LFwiMjU0MzAxMDI2OVwiOm51bGwsXCIyNjI3NjI1Mzc4XCI6e1wiMjc3Njk4MzcwXCI6LTIyfSxcIjI2NDQ2NzgyMTNcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjI3ODk0NDI1NzBcIjp7XCIyNzc2OTgzNzBcIjoyfSxcIjI4MTU2MTAxOTJcIjp7XCIyNzc2OTgzNzBcIjoxMH0sXCIyODE2OTA5NjI1XCI6e1wiMjc3Njk4MzcwXCI6NX0sXCIyODU2MjY1NTBcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjMwOTc5NTYxOThcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjMxNTY1NjEzMjNcIjp7XCIyNzc2OTgzNzBcIjo1fSxcIjMxNzQ0NTY4NTdcIjp7XCIyNzc2OTgzNzBcIjo0fSxcIjMzNDk2MjQzOTZcIjp7XCIyNzc2OTgzNzBcIjo4fSxcIjM3OTkyMjM4NDJcIjpudWxsLFwiMzk0NzM2NDU1NlwiOntcIjI3NzY5ODM3MFwiOjJ9LFwiMzk5MjYyMzMwNFwiOntcIjI3NzY5ODM3MFwiOjB9LFwiNDAxOTgxOTE0OVwiOntcIjI3NzY5ODM3MFwiOjE1fSxcIjQ0MzIwMDQ5M1wiOntcIjI3NzY5ODM3MFwiOjJ9LFwiNTQ5NjI0OTA5XCI6e1wiMjc3Njk4MzcwXCI6MTB9LFwiNzg0MTUxNjI0XCI6e1wiMjc3Njk4MzcwXCI6OH0sXCI4MTk1NTE2MzdcIjp7XCIyNzc2OTgzNzBcIjo0Nn19fSIsInRlcnJvcmlzdC9jcm91Y2ggbW92aW5nL2RlZmVuc2l2ZV9oYW5kbGVyIjoie1wiMjc3Njk4MzcwXCI6dHJ1ZSxcIjQwNTA0ODIxNTBcIjp7XCIxMzU4NTQ3MTc1XCI6e1wiMjc3Njk4MzcwXCI6MTJ9LFwiMjk3Mzg5NjgwNVwiOntcIjI3NzY5ODM3MFwiOjEyfSxcIjM3OTE4ODk5ODFcIjp7XCIyNzc2OTgzNzBcIjowfX19IiwidGVycm9yaXN0L2Nyb3VjaCBtb3Zpbmcvaml0dGVyIjoie1wiMjc3Njk4MzcwXCI6MyxcIjQwNTA0ODIxNTBcIjp7XCIxMDQwNjY4NTE4XCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIxNTQ0MDk0ODVcIjp7XCIyNzc2OTgzNzBcIjo0fSxcIjE4MDcxMzQyODZcIjp7XCIyNzc2OTgzNzBcIjozfSxcIjIzMDQ1NzgxNDNcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjIzNzY0NjkzNDZcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjI0NDgzNjA1NDlcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjI5Mzg0NjU5MzNcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjM3MTIyNzAxNzRcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjM3ODQxNjEzNzdcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjM4NTYwNTI1ODBcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjg3MDYxMDA2MlwiOntcIjI3NzY5ODM3MFwiOjB9LFwiODk2ODg2MTEyXCI6e1wiMjc3Njk4MzcwXCI6MH0sXCI5Njg3NzczMTVcIjp7XCIyNzc2OTgzNzBcIjowfX19IiwidGVycm9yaXN0L2Nyb3VjaCBtb3ZpbmcveWF3X21vZGUiOiJ7XCIyNzc2OTgzNzBcIjoxLFwiNDA1MDQ4MjE1MFwiOntcIjEwNDA2Njg1MThcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjEyMTU0MDM5NjlcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjE0ODQ4MDE3ODRcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjE1NTkxMDcyMjdcIjp7XCIyNzc2OTgzNzBcIjo2fSxcIjE2ODkxMzU0NDJcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjE3OTA4MDAyODNcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjIyOTIxOTc5NjBcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjIzMDQ1NzgxNDNcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjIzNzY0NjkzNDZcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjI0MzI2NjM5NVwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMjQ0ODM2MDU0OVwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMjU0MzAxMDI2OVwiOm51bGwsXCIyNjI3NjI1Mzc4XCI6e1wiMjc3Njk4MzcwXCI6LTIyfSxcIjI2NDQ2NzgyMTNcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjI4NTYyNjU1MFwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMjg4MjgxNjA1XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIzMDk3OTU2MTk4XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIzMTc0NDU2ODU3XCI6e1wiMjc3Njk4MzcwXCI6Mn0sXCIzMzQxNzEzNTEyXCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIzNzEyMjcwMTc0XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIzNzg0MTYxMzc3XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIzNzk5MjIzODQyXCI6bnVsbCxcIjM4NTYwNTI1ODBcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjM5OTI2MjMzMDRcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjU0OTYyNDkwOVwiOntcIjI3NzY5ODM3MFwiOjR9LFwiODE5NTUxNjM3XCI6e1wiMjc3Njk4MzcwXCI6MzV9LFwiODcwNjEwMDYyXCI6e1wiMjc3Njk4MzcwXCI6MX0sXCI4OTY4ODYxMTJcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjk2ODc3NzMxNVwiOntcIjI3NzY5ODM3MFwiOjF9LFwiOTg3ODA3MDk1XCI6e1wiMjc3Njk4MzcwXCI6MX19fSIsInRlcnJvcmlzdC9jcm91Y2hpbmcvZGVmZW5zaXZlX2hhbmRsZXIiOiJ7XCIyNzc2OTgzNzBcIjp0cnVlLFwiNDA1MDQ4MjE1MFwiOntcIjEzNTg1NDcxNzVcIjp7XCIyNzc2OTgzNzBcIjoxMn0sXCIyOTczODk2ODA1XCI6e1wiMjc3Njk4MzcwXCI6MTJ9LFwiMzc5MTg4OTk4MVwiOntcIjI3NzY5ODM3MFwiOjB9fX0iLCJ0ZXJyb3Jpc3QvY3JvdWNoaW5nL2ppdHRlciI6IntcIjI3NzY5ODM3MFwiOjQsXCI0MDUwNDgyMTUwXCI6e1wiMTU0NDA5NDg1XCI6e1wiMjc3Njk4MzcwXCI6M30sXCIxODA3MTM0Mjg2XCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIxODA4NzI1NTIzXCI6e1wiMjc3Njk4MzcwXCI6NH0sXCIxOTU3MjE0NjUyXCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIyMDI0Mjc3NjQ4XCI6e1wiMjc3Njk4MzcwXCI6M30sXCIyMjM5ODI5NzczXCI6e1wiMjc3Njk4MzcwXCI6Mn0sXCIyOTM4NDY1OTMzXCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIzMTY4NTMwNTgwXCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIzMzg0MDgyNzA1XCI6e1wiMjc3Njk4MzcwXCI6Nn0sXCIzNTk5NjM0ODMwXCI6e1wiMjc3Njk4MzcwXCI6MH0sXCI0NDg5MjA0NjZcIjp7XCIyNzc2OTgzNzBcIjoxM30sXCI2NjQ0NzI1OTFcIjp7XCIyNzc2OTgzNzBcIjoxM30sXCI4ODAwMjQ3MTZcIjp7XCIyNzc2OTgzNzBcIjo3fX19IiwidGVycm9yaXN0L2Nyb3VjaGluZy95YXdfbW9kZSI6IntcIjI3NzY5ODM3MFwiOjEsXCI0MDUwNDgyMTUwXCI6e1wiMTIxNTQwMzk2OVwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMTU1OTEwNzIyN1wiOntcIjI3NzY5ODM3MFwiOjEyfSxcIjE2ODkxMzU0NDJcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjE4MDg3MjU1MjNcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjE5NTcyMTQ2NTJcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjIwMjQyNzc2NDhcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjIyMzk4Mjk3NzNcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjIyOTIxOTc5NjBcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjI0OTk1NDA2MTZcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjI1NDMwMTAyNjlcIjpudWxsLFwiMjYyNzYyNTM3OFwiOntcIjI3NzY5ODM3MFwiOi0yOH0sXCIyNjQ0Njc4MjEzXCI6e1wiMjc3Njk4MzcwXCI6MTB9LFwiMjg1NjI2NTUwXCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIzMDk3OTU2MTk4XCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIzMTAwMTY4MTkwXCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIzMTY4NTMwNTgwXCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIzMTc0NDU2ODU3XCI6e1wiMjc3Njk4MzcwXCI6NH0sXCIzMzI3MDMwMzIyXCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIzMzM3MDY0MjM0XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIzMzg0MDgyNzA1XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIzNTk5NjM0ODMwXCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIzNzY3NDE2OTA2XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIzNzk5MjIzODQyXCI6bnVsbCxcIjM5OTI2MjMzMDRcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjQ0ODkyMDQ2NlwiOntcIjI3NzY5ODM3MFwiOjF9LFwiNTQ5NjI0OTA5XCI6e1wiMjc3Njk4MzcwXCI6NH0sXCI2NjQ0NzI1OTFcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjczMDc3MTg0XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCI4MTk1NTE2MzdcIjp7XCIyNzc2OTgzNzBcIjozOH0sXCI4ODAwMjQ3MTZcIjp7XCIyNzc2OTgzNzBcIjoxfX19IiwidGVycm9yaXN0L2p1bXBpbmcvZGVmZW5zaXZlX2hhbmRsZXIiOiJ7XCIyNzc2OTgzNzBcIjp0cnVlLFwiNDA1MDQ4MjE1MFwiOntcIjEzNTg1NDcxNzVcIjp7XCIyNzc2OTgzNzBcIjoxMn0sXCIyOTczODk2ODA1XCI6e1wiMjc3Njk4MzcwXCI6MTJ9LFwiMzc5MTg4OTk4MVwiOntcIjI3NzY5ODM3MFwiOjB9fX0iLCJ0ZXJyb3Jpc3QvanVtcGluZy9qaXR0ZXIiOiJ7XCIyNzc2OTgzNzBcIjowLFwiNDA1MDQ4MjE1MFwiOntcIjEwODYyNTU3NTVcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjE1NDQwOTQ4NVwiOntcIjI3NzY5ODM3MFwiOjR9LFwiMTc5MTM3MDk0OFwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMTgwNzEzNDI4NlwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMjEwMjc0NTQ3OVwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMjQxNDEyMDAxMFwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMjkzODQ2NTkzM1wiOntcIjI3NzY5ODM3MFwiOjB9LFwiMzExNzUyOTA3NlwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMzQzMDYwOTczNFwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMzc0MTk4NDI2NVwiOntcIjI3NzY5ODM3MFwiOjB9LFwiNDA1MzM1ODc5NlwiOntcIjI3NzY5ODM3MFwiOjB9LFwiNDYzNTA2NjkzXCI6e1wiMjc3Njk4MzcwXCI6MH0sXCI3NzQ4ODEyMjRcIjp7XCIyNzc2OTgzNzBcIjowfX19IiwidGVycm9yaXN0L2p1bXBpbmcveWF3X21vZGUiOiJ7XCIyNzc2OTgzNzBcIjoxLFwiNDA1MDQ4MjE1MFwiOntcIjEwODYyNTU3NTVcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjEyMTU0MDM5NjlcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjEzODI0OTA5MTlcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjE1NTkxMDcyMjdcIjp7XCIyNzc2OTgzNzBcIjoxMn0sXCIxNjg5MTM1NDQyXCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIxNzkxMzcwOTQ4XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIxOTYyOTE1NTY5XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIyMTAyNzQ1NDc5XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIyMTY1MzU2NjA1XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIyMjkyMTk3OTYwXCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIyNDE0MTIwMDEwXCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIyNDk5OTAxNjBcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjI1NDMwMTAyNjlcIjpudWxsLFwiMjYyNzYyNTM3OFwiOntcIjI3NzY5ODM3MFwiOi0xNX0sXCIyNjQ0Njc4MjEzXCI6e1wiMjc3Njk4MzcwXCI6NX0sXCIyODU2MjY1NTBcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjMwOTc5NTYxOThcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjMxMTc1MjkwNzZcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjMxNzQ0NTY4NTdcIjp7XCIyNzc2OTgzNzBcIjo0fSxcIjMyMzIyMDY4NzlcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjM0MzA2MDk3MzRcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjM3NDE5ODQyNjVcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjM3OTkyMjM4NDJcIjpudWxsLFwiMzg3ODI1Njk2N1wiOntcIjI3NzY5ODM3MFwiOjF9LFwiMzk5MjYyMzMwNFwiOntcIjI3NzY5ODM3MFwiOjB9LFwiNDA1MzM1ODc5NlwiOntcIjI3NzY5ODM3MFwiOjF9LFwiNDYzNTA2NjkzXCI6e1wiMjc3Njk4MzcwXCI6MX0sXCI1NDk2MjQ5MDlcIjp7XCIyNzc2OTgzNzBcIjo0fSxcIjc3NDg4MTIyNFwiOntcIjI3NzY5ODM3MFwiOjF9LFwiODE5NTUxNjM3XCI6e1wiMjc3Njk4MzcwXCI6Mzl9fX0iLCJ0ZXJyb3Jpc3QvcnVubmluZy9kZWZlbnNpdmVfaGFuZGxlciI6IntcIjI3NzY5ODM3MFwiOmZhbHNlLFwiNDA1MDQ4MjE1MFwiOntcIjEzNTg1NDcxNzVcIjp7XCIyNzc2OTgzNzBcIjoxMn0sXCIyOTczODk2ODA1XCI6e1wiMjc3Njk4MzcwXCI6MTJ9LFwiMzc5MTg4OTk4MVwiOntcIjI3NzY5ODM3MFwiOjB9fX0iLCJ0ZXJyb3Jpc3QvcnVubmluZy9qaXR0ZXIiOiJ7XCIyNzc2OTgzNzBcIjowLFwiNDA1MDQ4MjE1MFwiOntcIjEwODkxNjgzOThcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjE0MDA1NDI5MjlcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjE1NDQwOTQ4NVwiOntcIjI3NzY5ODM3MFwiOjR9LFwiMTgwNzEzNDI4NlwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMjEwMzk1MTk5NVwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMjQxNzAzMjY1M1wiOntcIjI3NzY5ODM3MFwiOjB9LFwiMjcyODQwNzE4NFwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMjkzODQ2NTkzM1wiOntcIjI3NzY5ODM3MFwiOjB9LFwiMzAzOTc4MTcxNVwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMzc0NDg5NjkwOFwiOntcIjI3NzY5ODM3MFwiOjB9LFwiNDA1NjI3MTQzOVwiOntcIjI3NzY5ODM3MFwiOjB9LFwiNzI2Nzg2NzRcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjc3Nzc5Mzg2N1wiOntcIjI3NzY5ODM3MFwiOjB9fX0iLCJ0ZXJyb3Jpc3QvcnVubmluZy95YXdfbW9kZSI6IntcIjI3NzY5ODM3MFwiOjEsXCI0MDUwNDgyMTUwXCI6e1wiMTA4OTE2ODM5OFwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMTE1MTMyMjM5OVwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMTIxNTQwMzk2OVwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMTQwMDU0MjkyOVwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMTUzMTU3OTYxN1wiOntcIjI3NzY5ODM3MFwiOjF9LFwiMTU1OTEwNzIyN1wiOntcIjI3NzY5ODM3MFwiOjEyfSxcIjE2MzQ4NTE0MDhcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjE2ODkxMzU0NDJcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjIxMDM5NTE5OTVcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjIyODA4Njk0MTlcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjIyOTIxOTc5NjBcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjI0MTcwMzI2NTNcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjI1NDMwMTAyNjlcIjpudWxsLFwiMjYyNzYyNTM3OFwiOntcIjI3NzY5ODM3MFwiOi0yOX0sXCIyNjQ0Njc4MjEzXCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIyNzI4NDA3MTg0XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIyODU2MjY1NTBcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjMwMzk3ODE3MTVcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjMwOTc5NTYxOThcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjMxNzQ0NTY4NTdcIjp7XCIyNzc2OTgzNzBcIjo0fSxcIjMyNDA4MDg2OTVcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjM3NDQ4OTY5MDhcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjM3OTkyMjM4NDJcIjpudWxsLFwiMzk5MjYyMzMwNFwiOntcIjI3NzY5ODM3MFwiOjB9LFwiNDAxNDQ1MjI1OVwiOntcIjI3NzY5ODM3MFwiOjF9LFwiNDA1NjI3MTQzOVwiOntcIjI3NzY5ODM3MFwiOjF9LFwiNTQ5NjI0OTA5XCI6e1wiMjc3Njk4MzcwXCI6NH0sXCI3MjY3ODY3NFwiOntcIjI3NzY5ODM3MFwiOjF9LFwiNzc3NzkzODY3XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCI4MTk1NTE2MzdcIjp7XCIyNzc2OTgzNzBcIjozNX19fSIsInRlcnJvcmlzdC9zdGFuZGluZy9kZWZlbnNpdmVfaGFuZGxlciI6IntcIjI3NzY5ODM3MFwiOmZhbHNlLFwiNDA1MDQ4MjE1MFwiOntcIjEzNTg1NDcxNzVcIjp7XCIyNzc2OTgzNzBcIjoxMn0sXCIyOTczODk2ODA1XCI6e1wiMjc3Njk4MzcwXCI6MTJ9LFwiMzc5MTg4OTk4MVwiOntcIjI3NzY5ODM3MFwiOjB9fX0iLCJ0ZXJyb3Jpc3Qvc3RhbmRpbmcvaml0dGVyIjoie1wiMjc3Njk4MzcwXCI6NCxcIjQwNTA0ODIxNTBcIjp7XCIxNTEyOTI0OTY5XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIxNTQ0MDk0ODVcIjp7XCIyNzc2OTgzNzBcIjo5fSxcIjE1NjcxOTQ5NDhcIjp7XCIyNzc2OTgzNzBcIjotMX0sXCIxODA3MTM0Mjg2XCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIyMzgyNzcyNDI0XCI6e1wiMjc3Njk4MzcwXCI6LTF9LFwiMjQzNzA0MjQwM1wiOntcIjI3NzY5ODM3MFwiOjB9LFwiMjkzODQ2NTkzM1wiOntcIjI3NzY5ODM3MFwiOjF9LFwiMzI1MjYxOTg3OVwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMzMwNjg4OTg1OFwiOntcIjI3NzY5ODM3MFwiOi0xfSxcIjQxMjA0MzUxMjJcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjQxMjI0NjczMzRcIjp7XCIyNzc2OTgzNzBcIjozfSxcIjY0MzA3NzUxNFwiOntcIjI3NzY5ODM3MFwiOjJ9LFwiNjk3MzQ3NDkzXCI6e1wiMjc3Njk4MzcwXCI6LTJ9fX0iLCJ0ZXJyb3Jpc3Qvc3RhbmRpbmcveWF3X21vZGUiOiJ7XCIyNzc2OTgzNzBcIjoxLFwiNDA1MDQ4MjE1MFwiOntcIjEwMjAxMjczMzhcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjEyMTU0MDM5NjlcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjE0MzgyNjI2MDhcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjE1MTI5MjQ5NjlcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjE1NTkxMDcyMjdcIjp7XCIyNzc2OTgzNzBcIjoxMn0sXCIxNTY3MTk0OTQ4XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIxNjg5MTM1NDQyXCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIyMjkyMTk3OTYwXCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIyMzgyNzcyNDI0XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIyNDM3MDQyNDAzXCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIyNDk4MzMwMDEwXCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIyNTQzMDEwMjY5XCI6bnVsbCxcIjI2Mjc2MjUzNzhcIjp7XCIyNzc2OTgzNzBcIjotMjV9LFwiMjY0NDY3ODIxM1wiOntcIjI3NzY5ODM3MFwiOjF9LFwiMjg1NjI2NTUwXCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIyODkzNTI0MzcxXCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIzMDk3OTU2MTk4XCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIzMTc0NDU2ODU3XCI6e1wiMjc3Njk4MzcwXCI6NH0sXCIzMjUyNjE5ODc5XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIzMzA2ODg5ODU4XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIzNTI2OTUzNjI2XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIzNzgxNTUxMzQwXCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIzNzk5MjIzODQyXCI6bnVsbCxcIjM5OTI2MjMzMDRcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjQxMjA0MzUxMjJcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjQxMjI0NjczMzRcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjU0OTYyNDkwOVwiOntcIjI3NzY5ODM3MFwiOjR9LFwiNjQzMDc3NTE0XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCI2OTczNDc0OTNcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjgxOTU1MTYzN1wiOntcIjI3NzY5ODM3MFwiOjQ1fX19IiwidGVycm9yaXN0L3dhbGtpbmcvZGVmZW5zaXZlX2hhbmRsZXIiOiJ7XCIyNzc2OTgzNzBcIjpmYWxzZSxcIjQwNTA0ODIxNTBcIjp7XCIxMzU4NTQ3MTc1XCI6e1wiMjc3Njk4MzcwXCI6MTJ9LFwiMjk3Mzg5NjgwNVwiOntcIjI3NzY5ODM3MFwiOjEyfSxcIjM3OTE4ODk5ODFcIjp7XCIyNzc2OTgzNzBcIjowfX19IiwidGVycm9yaXN0L3dhbGtpbmcvaml0dGVyIjoie1wiMjc3Njk4MzcwXCI6MCxcIjQwNTA0ODIxNTBcIjp7XCIxMTYyMTgzMzg5XCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIxNTQ0MDk0ODVcIjp7XCIyNzc2OTgzNzBcIjo0fSxcIjE4MDcxMzQyODZcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjE4NjU1OTI0NTVcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjIxNzg2NzMxMTNcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjI0OTAwNDc2NDRcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjI4MDE0MjIxNzVcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjI5Mzg0NjU5MzNcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjM1MDY1MzczNjhcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjM4MTc5MTE4OTlcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjQxMjkyODY0MzBcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjUzOTQzNDMyN1wiOntcIjI3NzY5ODM3MFwiOjB9LFwiODUwODA4ODU4XCI6e1wiMjc3Njk4MzcwXCI6MH19fSIsInRlcnJvcmlzdC93YWxraW5nL3lhd19tb2RlIjoie1wiMjc3Njk4MzcwXCI6MCxcIjQwNTA0ODIxNTBcIjp7XCIxMTM0MjE5MDJcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjExNjIxODMzODlcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjEyMTU0MDM5NjlcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjE1NTkxMDcyMjdcIjp7XCIyNzc2OTgzNzBcIjoxMn0sXCIxNjg5MTM1NDQyXCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIxNzk2MjAxMzQ4XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIxODY1NTkyNDU1XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIyMTc4NjczMTEzXCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIyMjkyMTk3OTYwXCI6e1wiMjc3Njk4MzcwXCI6MH0sXCIyNDkwMDQ3NjQ0XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIyNTQzMDEwMjY5XCI6bnVsbCxcIjI2Mjc2MjUzNzhcIjp7XCIyNzc2OTgzNzBcIjowfSxcIjI2NDQ2NzgyMTNcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjI4MDE0MjIxNzVcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjI4NTYyNjU1MFwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMzA5Nzk1NjE5OFwiOntcIjI3NzY5ODM3MFwiOjB9LFwiMzE3NDQ1Njg1N1wiOntcIjI3NzY5ODM3MFwiOjR9LFwiMzQzNzQxNjYwMFwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMzUwNjUzNzM2OFwiOntcIjI3NzY5ODM3MFwiOjF9LFwiMzc5OTIyMzg0MlwiOm51bGwsXCIzODE3OTExODk5XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCIzOTkyNjIzMzA0XCI6e1wiMjc3Njk4MzcwXCI6MH0sXCI0MDU5MTEyOTI2XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCI0MTI5Mjg2NDMwXCI6e1wiMjc3Njk4MzcwXCI6MX0sXCI0MTc1ODI3MjQ2XCI6e1wiMjc3Njk4MzcwXCI6MX0sXCI1Mzk0MzQzMjdcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjU0OTYyNDkwOVwiOntcIjI3NzY5ODM3MFwiOjR9LFwiODE5NTUxNjM3XCI6e1wiMjc3Njk4MzcwXCI6MH0sXCI4NTA4MDg4NThcIjp7XCIyNzc2OTgzNzBcIjoxfSxcIjg2MzU2NDA2MVwiOntcIjI3NzY5ODM3MFwiOjF9fX0iLCJ2aWV3bW9kZWwiOiJ7XCIyNzc2OTgzNzBcIjp0cnVlLFwiNDA1MDQ4MjE1MFwiOntcIjE5NTY0MjQ5MzRcIjp7XCIyNzc2OTgzNzBcIjoxMH0sXCIxOTU2NDI0OTM1XCI6e1wiMjc3Njk4MzcwXCI6MTB9LFwiMTk1NjQyNDkzNlwiOntcIjI3NzY5ODM3MFwiOjEwfSxcIjIyMTkzMTQ4MTZcIjp7XCIyNzc2OTgzNzBcIjo1NTB9fX0ifSwiX193bSI6eyJjMSI6Wzg3LjAsNjIuMCwyNTIuMCwyNTUuMF0sImMyIjpbMjQwLjAsMTY4LjAsMTY4LjAsMjU1LjBdLCJjMyI6WzE4Ny4wLDE5My4wLDEwNC4wLDI1NS4wXSwiYzQiOlsyNTMuMCw5My4wLDIwMS4wLDI1NS4wXSwiYzUiOlsyMjMuMCw4Ni4wLDg2LjAsMjU1LjBdLCJlbmNvZGVkIjpmYWxzZSwiZm9udCI6Mi4wLCJncmFkaWVudCI6IjUtY29sb3IiLCJwb3NfeCI6MTI1OS4wLCJwb3NfeSI6ODg2LjAsInNwZWVkIjoxMC4wLCJ0ZXh0Ijoi0K3Qu9GMINCd0LXQs9GAINCh0LjQvdC6INCc0L7QvdC+0L/QvtC70LjRgiDQpdC+0YXQvtC7INGD0LHQuNC50YbQsCJ9LCJhZGRvbnMiOlsifiJdLCJhaXJsYWciOmZhbHNlLCJhbmltX2ZhbGwiOjEuMCwiYW5pbV9sZWFuIjoxMDAuMCwiYW5pbV9zbGlkZSI6NC4wLCJhc3BlY3RfcmF0aW8iOnRydWUsImF1dG9fdGVsZXBvcnQiOmZhbHNlLCJjZmdfbGlzdCI6My4wLCJjZmdfbmFtZSI6Imhhd2l6YXNkYXMiLCJjb3VudGVyLXRlcnJvcmlzdCI6eyJjcm91Y2gganVtcGluZyI6eyJhbnRpYnJ1dGUiOmZhbHNlLCJib2R5X3lhdyI6Im5vcm1hbCIsImJvZHlfeWF3X21vZGUiOiJTdGF0aWMiLCJib2R5X3lhd19tb2RlX3JhbmRvbTEiOjEuMCwiYm9keV95YXdfbW9kZV90aWNrcyI6MS4wLCJjdXN0b21fZGVsYXkxIjo4LjAsImN1c3RvbV9kZWxheTIiOjE1LjAsImN1c3RvbV9kZWxheTMiOjEwLjAsImN1c3RvbV9kZWxheTQiOjUuMCwiY3VzdG9tX2RlbGF5NSI6Mi4wLCJjdXN0b21fZGVsYXk2IjoyLjAsImRlZmVuc2l2ZV9oYW5kbGVyIjp0cnVlLCJkZWxheV9yYW5kb21fdHlwZSI6Im5vcm1hbCIsImRlbGF5X3R5cGUiOiJyYW5kb20iLCJkZWxheV93YXlzX3NsaWRlcnMiOjEwLjAsImppdHRlciI6ImJ1cmdlciIsImxpbWl0Ijo2MC4wLCJub3JtYWxfZml4ZWQiOjEuMCwibm9ybWFsX21heCI6MTEuMCwibm9ybWFsX21pbiI6NC4wLCJyYW5kb21pemVfbGltaXRfdmFsdWUiOjYwLjAsInJhbmRvbWl6ZV9saW1pdF92YWx1ZTIiOjYwLjAsInJhbmRvbWl6ZXIiOjAuMCwic2hvd19kZWxheXMiOjEuMCwid2F5c19qaXR0ZXIxIjo4LjAsIndheXNfaml0dGVyMTAiOjIuMCwid2F5c19qaXR0ZXIyIjoxNS4wLCJ3YXlzX2ppdHRlcjMiOjEwLjAsIndheXNfaml0dGVyNCI6NS4wLCJ3YXlzX2ppdHRlcjUiOjIuMCwid2F5c19qaXR0ZXI2IjoyLjAsIndheXNfaml0dGVyNyI6MTUuMCwid2F5c19qaXR0ZXI4Ijo4LjAsIndheXNfaml0dGVyOSI6MTAuMCwieWF3X2Jhc2UiOiJhdCB0YXJnZXQiLCJ5YXdfbGVmdCI6LTIyLjAsInlhd19tb2RlIjoxLjAsInlhd19yaWdodCI6NDYuMCwieWF3X3ZhbHVlIjowLjAsIn5kZWZlbnNpdmVfaGFuZGxlciI6eyJtYXhfY2hva2UiOjEyLjAsIm1ldGhvZCI6Im5ldmVybG9zZSIsIm1pbl9jaG9rZSI6MTIuMH0sIn5qaXR0ZXIiOnsiaml0dGVyX3ZhbHVlIjowLjAsImppdHRlcl92YWx1ZV90eXBlIjoid2F5cyIsImppdHRlcl93YXlzX3NsaWRlcnMiOjEwLjAsIndheXNfaml0dGVyMSI6LTEuMCwid2F5c19qaXR0ZXIxMCI6LTEuMCwid2F5c19qaXR0ZXIyIjotMS4wLCJ3YXlzX2ppdHRlcjMiOjAuMCwid2F5c19qaXR0ZXI0IjozLjAsIndheXNfaml0dGVyNSI6MC4wLCJ3YXlzX2ppdHRlcjYiOjEuMCwid2F5c19qaXR0ZXI3IjowLjAsIndheXNfaml0dGVyOCI6NC4wLCJ3YXlzX2ppdHRlcjkiOi0yLjB9fSwiY3JvdWNoIG1vdmluZyI6eyJhbnRpYnJ1dGUiOmZhbHNlLCJib2R5X3lhdyI6Im5vcm1hbCIsImJvZHlfeWF3X21vZGUiOiJUaWNrcyIsImJvZHlfeWF3X21vZGVfcmFuZG9tMSI6MS4wLCJib2R5X3lhd19tb2RlX3RpY2tzIjo4LjAsImN1c3RvbV9kZWxheTEiOjEuMCwiY3VzdG9tX2RlbGF5MiI6MS4wLCJjdXN0b21fZGVsYXkzIjoxLjAsImN1c3RvbV9kZWxheTQiOjEuMCwiY3VzdG9tX2RlbGF5NSI6MS4wLCJjdXN0b21fZGVsYXk2IjoxLjAsImRlZmVuc2l2ZV9oYW5kbGVyIjp0cnVlLCJkZWxheV9yYW5kb21fdHlwZSI6Im5vcm1hbCIsImRlbGF5X3R5cGUiOiJyYW5kb20iLCJkZWxheV93YXlzX3NsaWRlcnMiOjQuMCwiaml0dGVyIjoicmFuZG9tIiwibGltaXQiOjYwLjAsIm5vcm1hbF9maXhlZCI6MS4wLCJub3JtYWxfbWF4Ijo2LjAsIm5vcm1hbF9taW4iOjIuMCwicmFuZG9taXplX2xpbWl0X3ZhbHVlIjo2MC4wLCJyYW5kb21pemVfbGltaXRfdmFsdWUyIjo2MC4wLCJyYW5kb21pemVyIjowLjAsInNob3dfZGVsYXlzIjoxLjAsIndheXNfaml0dGVyMSI6MS4wLCJ3YXlzX2ppdHRlcjEwIjoxLjAsIndheXNfaml0dGVyMiI6MS4wLCJ3YXlzX2ppdHRlcjMiOjEuMCwid2F5c19qaXR0ZXI0IjoxLjAsIndheXNfaml0dGVyNSI6MS4wLCJ3YXlzX2ppdHRlcjYiOjEuMCwid2F5c19qaXR0ZXI3IjoxLjAsIndheXNfaml0dGVyOCI6MS4wLCJ3YXlzX2ppdHRlcjkiOjEuMCwieWF3X2Jhc2UiOiJhdCB0YXJnZXQiLCJ5YXdfbGVmdCI6LTIyLjAsInlhd19tb2RlIjoxLjAsInlhd19yaWdodCI6MzUuMCwieWF3X3ZhbHVlIjowLjAsIn5kZWZlbnNpdmVfaGFuZGxlciI6eyJtYXhfY2hva2UiOjEyLjAsIm1ldGhvZCI6Im5ldmVybG9zZSIsIm1pbl9jaG9rZSI6MTIuMH0sIn5qaXR0ZXIiOnsiaml0dGVyX3ZhbHVlIjozLjAsImppdHRlcl92YWx1ZV90eXBlIjoibm9ybWFsIiwiaml0dGVyX3dheXNfc2xpZGVycyI6NC4wLCJ3YXlzX2ppdHRlcjEiOjAuMCwid2F5c19qaXR0ZXIxMCI6MC4wLCJ3YXlzX2ppdHRlcjIiOjAuMCwid2F5c19qaXR0ZXIzIjowLjAsIndheXNfaml0dGVyNCI6MC4wLCJ3YXlzX2ppdHRlcjUiOjAuMCwid2F5c19qaXR0ZXI2IjowLjAsIndheXNfaml0dGVyNyI6MC4wLCJ3YXlzX2ppdHRlcjgiOjAuMCwid2F5c19qaXR0ZXI5IjowLjB9fSwiY3JvdWNoaW5nIjp7ImFudGlicnV0ZSI6ZmFsc2UsImJvZHlfeWF3Ijoibm9ybWFsIiwiYm9keV95YXdfbW9kZSI6IlRpY2tzIiwiYm9keV95YXdfbW9kZV9yYW5kb20xIjoxLjAsImJvZHlfeWF3X21vZGVfdGlja3MiOjEwLjAsImN1c3RvbV9kZWxheTEiOjEuMCwiY3VzdG9tX2RlbGF5MiI6MS4wLCJjdXN0b21fZGVsYXkzIjoxLjAsImN1c3RvbV9kZWxheTQiOjEuMCwiY3VzdG9tX2RlbGF5NSI6MS4wLCJjdXN0b21fZGVsYXk2IjoxLjAsImRlZmVuc2l2ZV9oYW5kbGVyIjp0cnVlLCJkZWxheV9yYW5kb21fdHlwZSI6Im5vcm1hbCIsImRlbGF5X3R5cGUiOiJmaXhlZCIsImRlbGF5X3dheXNfc2xpZGVycyI6NC4wLCJqaXR0ZXIiOiJzcGluIiwibGltaXQiOjYwLjAsIm5vcm1hbF9maXhlZCI6MTAuMCwibm9ybWFsX21heCI6MTIuMCwibm9ybWFsX21pbiI6NC4wLCJyYW5kb21pemVfbGltaXRfdmFsdWUiOjYwLjAsInJhbmRvbWl6ZV9saW1pdF92YWx1ZTIiOjYwLjAsInJhbmRvbWl6ZXIiOjEuMCwic2hvd19kZWxheXMiOjAuMCwid2F5c19qaXR0ZXIxIjoxLjAsIndheXNfaml0dGVyMTAiOjEuMCwid2F5c19qaXR0ZXIyIjoxLjAsIndheXNfaml0dGVyMyI6MS4wLCJ3YXlzX2ppdHRlcjQiOjEuMCwid2F5c19qaXR0ZXI1IjoxLjAsIndheXNfaml0dGVyNiI6MS4wLCJ3YXlzX2ppdHRlcjciOjEuMCwid2F5c19qaXR0ZXI4IjoxLjAsIndheXNfaml0dGVyOSI6MS4wLCJ5YXdfYmFzZSI6ImF0IHRhcmdldCIsInlhd19sZWZ0IjotMjguMCwieWF3X21vZGUiOjEuMCwieWF3X3JpZ2h0IjozOC4wLCJ5YXdfdmFsdWUiOjAuMCwifmRlZmVuc2l2ZV9oYW5kbGVyIjp7Im1heF9jaG9rZSI6MTIuMCwibWV0aG9kIjoibmV2ZXJsb3NlIiwibWluX2Nob2tlIjoxMi4wfSwifmppdHRlciI6eyJqaXR0ZXJfdmFsdWUiOjAuMCwiaml0dGVyX3ZhbHVlX3R5cGUiOiJ3YXlzIiwiaml0dGVyX3dheXNfc2xpZGVycyI6My4wLCJ3YXlzX2ppdHRlcjEiOjcuMCwid2F5c19qaXR0ZXIxMCI6MC4wLCJ3YXlzX2ppdHRlcjIiOjIuMCwid2F5c19qaXR0ZXIzIjowLjAsIndheXNfaml0dGVyNCI6MTMuMCwid2F5c19qaXR0ZXI1IjozLjAsIndheXNfaml0dGVyNiI6Ni4wLCJ3YXlzX2ppdHRlcjciOjEzLjAsIndheXNfaml0dGVyOCI6NC4wLCJ3YXlzX2ppdHRlcjkiOjAuMH19LCJqdW1waW5nIjp7ImFudGlicnV0ZSI6ZmFsc2UsImJvZHlfeWF3Ijoibm9ybWFsIiwiYm9keV95YXdfbW9kZSI6IlN0YXRpYyIsImJvZHlfeWF3X21vZGVfcmFuZG9tMSI6MS4wLCJib2R5X3lhd19tb2RlX3RpY2tzIjoxLjAsImN1c3RvbV9kZWxheTEiOjEuMCwiY3VzdG9tX2RlbGF5MiI6MS4wLCJjdXN0b21fZGVsYXkzIjoxLjAsImN1c3RvbV9kZWxheTQiOjEuMCwiY3VzdG9tX2RlbGF5NSI6MS4wLCJjdXN0b21fZGVsYXk2IjoxLjAsImRlZmVuc2l2ZV9oYW5kbGVyIjp0cnVlLCJkZWxheV9yYW5kb21fdHlwZSI6Im5vcm1hbCIsImRlbGF5X3R5cGUiOiJmaXhlZCIsImRlbGF5X3dheXNfc2xpZGVycyI6NC4wLCJqaXR0ZXIiOiJvZmYiLCJsaW1pdCI6NjAuMCwibm9ybWFsX2ZpeGVkIjo1LjAsIm5vcm1hbF9tYXgiOjEyLjAsIm5vcm1hbF9taW4iOjQuMCwicmFuZG9taXplX2xpbWl0X3ZhbHVlIjo2MC4wLCJyYW5kb21pemVfbGltaXRfdmFsdWUyIjo2MC4wLCJyYW5kb21pemVyIjowLjAsInNob3dfZGVsYXlzIjoxLjAsIndheXNfaml0dGVyMSI6MS4wLCJ3YXlzX2ppdHRlcjEwIjoxLjAsIndheXNfaml0dGVyMiI6MS4wLCJ3YXlzX2ppdHRlcjMiOjEuMCwid2F5c19qaXR0ZXI0IjoxLjAsIndheXNfaml0dGVyNSI6MS4wLCJ3YXlzX2ppdHRlcjYiOjEuMCwid2F5c19qaXR0ZXI3IjoxLjAsIndheXNfaml0dGVyOCI6MS4wLCJ3YXlzX2ppdHRlcjkiOjEuMCwieWF3X2Jhc2UiOiJhdCB0YXJnZXQiLCJ5YXdfbGVmdCI6LTE1LjAsInlhd19tb2RlIjoxLjAsInlhd19yaWdodCI6MzkuMCwieWF3X3ZhbHVlIjowLjAsIn5kZWZlbnNpdmVfaGFuZGxlciI6eyJtYXhfY2hva2UiOjEyLjAsIm1ldGhvZCI6Im5ldmVybG9zZSIsIm1pbl9jaG9rZSI6MTIuMH0sIn5qaXR0ZXIiOnsiaml0dGVyX3ZhbHVlIjowLjAsImppdHRlcl92YWx1ZV90eXBlIjoibm9ybWFsIiwiaml0dGVyX3dheXNfc2xpZGVycyI6NC4wLCJ3YXlzX2ppdHRlcjEiOjAuMCwid2F5c19qaXR0ZXIxMCI6MC4wLCJ3YXlzX2ppdHRlcjIiOjAuMCwid2F5c19qaXR0ZXIzIjowLjAsIndheXNfaml0dGVyNCI6MC4wLCJ3YXlzX2ppdHRlcjUiOjAuMCwid2F5c19qaXR0ZXI2IjowLjAsIndheXNfaml0dGVyNyI6MC4wLCJ3YXlzX2ppdHRlcjgiOjAuMCwid2F5c19qaXR0ZXI5IjowLjB9fSwicnVubmluZyI6eyJhbnRpYnJ1dGUiOnRydWUsImJvZHlfeWF3Ijoibm9ybWFsIiwiYm9keV95YXdfbW9kZSI6IlN0YXRpYyIsImJvZHlfeWF3X21vZGVfcmFuZG9tMSI6MS4wLCJib2R5X3lhd19tb2RlX3RpY2tzIjoxLjAsImN1c3RvbV9kZWxheTEiOjEuMCwiY3VzdG9tX2RlbGF5MiI6MS4wLCJjdXN0b21fZGVsYXkzIjoxLjAsImN1c3RvbV9kZWxheTQiOjEuMCwiY3VzdG9tX2RlbGF5NSI6MS4wLCJjdXN0b21fZGVsYXk2IjoxLjAsImRlZmVuc2l2ZV9oYW5kbGVyIjpmYWxzZSwiZGVsYXlfcmFuZG9tX3R5cGUiOiJub3JtYWwiLCJkZWxheV90eXBlIjoiZml4ZWQiLCJkZWxheV93YXlzX3NsaWRlcnMiOjQuMCwiaml0dGVyIjoib2ZmIiwibGltaXQiOjYwLjAsIm5vcm1hbF9maXhlZCI6MS4wLCJub3JtYWxfbWF4IjoxMi4wLCJub3JtYWxfbWluIjo0LjAsInJhbmRvbWl6ZV9saW1pdF92YWx1ZSI6NjAuMCwicmFuZG9taXplX2xpbWl0X3ZhbHVlMiI6NjAuMCwicmFuZG9taXplciI6MC4wLCJzaG93X2RlbGF5cyI6MC4wLCJ3YXlzX2ppdHRlcjEiOjEuMCwid2F5c19qaXR0ZXIxMCI6MS4wLCJ3YXlzX2ppdHRlcjIiOjEuMCwid2F5c19qaXR0ZXIzIjoxLjAsIndheXNfaml0dGVyNCI6MS4wLCJ3YXlzX2ppdHRlcjUiOjEuMCwid2F5c19qaXR0ZXI2IjoxLjAsIndheXNfaml0dGVyNyI6MS4wLCJ3YXlzX2ppdHRlcjgiOjEuMCwid2F5c19qaXR0ZXI5IjoxLjAsInlhd19iYXNlIjoiYXQgdGFyZ2V0IiwieWF3X2xlZnQiOi0yOS4wLCJ5YXdfbW9kZSI6MS4wLCJ5YXdfcmlnaHQiOjM1LjAsInlhd192YWx1ZSI6MC4wLCJ+ZGVmZW5zaXZlX2hhbmRsZXIiOnsibWF4X2Nob2tlIjoxMi4wLCJtZXRob2QiOiJuZXZlcmxvc2UiLCJtaW5fY2hva2UiOjEyLjB9LCJ+aml0dGVyIjp7ImppdHRlcl92YWx1ZSI6MC4wLCJqaXR0ZXJfdmFsdWVfdHlwZSI6Im5vcm1hbCIsImppdHRlcl93YXlzX3NsaWRlcnMiOjQuMCwid2F5c19qaXR0ZXIxIjowLjAsIndheXNfaml0dGVyMTAiOjAuMCwid2F5c19qaXR0ZXIyIjowLjAsIndheXNfaml0dGVyMyI6MC4wLCJ3YXlzX2ppdHRlcjQiOjAuMCwid2F5c19qaXR0ZXI1IjowLjAsIndheXNfaml0dGVyNiI6MC4wLCJ3YXlzX2ppdHRlcjciOjAuMCwid2F5c19qaXR0ZXI4IjowLjAsIndheXNfaml0dGVyOSI6MC4wfX0sInN0YW5kaW5nIjp7ImFudGlicnV0ZSI6ZmFsc2UsImJvZHlfeWF3Ijoibm9ybWFsIiwiYm9keV95YXdfbW9kZSI6IlN0YXRpYyIsImJvZHlfeWF3X21vZGVfcmFuZG9tMSI6MS4wLCJib2R5X3lhd19tb2RlX3RpY2tzIjoxLjAsImN1c3RvbV9kZWxheTEiOjEuMCwiY3VzdG9tX2RlbGF5MiI6MS4wLCJjdXN0b21fZGVsYXkzIjoxLjAsImN1c3RvbV9kZWxheTQiOjEuMCwiY3VzdG9tX2RlbGF5NSI6MS4wLCJjdXN0b21fZGVsYXk2IjoxLjAsImRlZmVuc2l2ZV9oYW5kbGVyIjpmYWxzZSwiZGVsYXlfcmFuZG9tX3R5cGUiOiJub3JtYWwiLCJkZWxheV90eXBlIjoiZml4ZWQiLCJkZWxheV93YXlzX3NsaWRlcnMiOjQuMCwiaml0dGVyIjoib2ZmIiwibGltaXQiOjYwLjAsIm5vcm1hbF9maXhlZCI6MS4wLCJub3JtYWxfbWF4IjoxMS4wLCJub3JtYWxfbWluIjo0LjAsInJhbmRvbWl6ZV9saW1pdF92YWx1ZSI6NjAuMCwicmFuZG9taXplX2xpbWl0X3ZhbHVlMiI6NjAuMCwicmFuZG9taXplciI6MC4wLCJzaG93X2RlbGF5cyI6MC4wLCJ3YXlzX2ppdHRlcjEiOjEuMCwid2F5c19qaXR0ZXIxMCI6MS4wLCJ3YXlzX2ppdHRlcjIiOjEuMCwid2F5c19qaXR0ZXIzIjoxLjAsIndheXNfaml0dGVyNCI6MS4wLCJ3YXlzX2ppdHRlcjUiOjEuMCwid2F5c19qaXR0ZXI2IjoxLjAsIndheXNfaml0dGVyNyI6MS4wLCJ3YXlzX2ppdHRlcjgiOjEuMCwid2F5c19qaXR0ZXI5IjoxLjAsInlhd19iYXNlIjoiYXQgdGFyZ2V0IiwieWF3X2xlZnQiOi0yMC4wLCJ5YXdfbW9kZSI6MS4wLCJ5YXdfcmlnaHQiOjUwLjAsInlhd192YWx1ZSI6MC4wLCJ+ZGVmZW5zaXZlX2hhbmRsZXIiOnsibWF4X2Nob2tlIjoxMi4wLCJtZXRob2QiOiJuZXZlcmxvc2UiLCJtaW5fY2hva2UiOjEyLjB9LCJ+aml0dGVyIjp7ImppdHRlcl92YWx1ZSI6MC4wLCJqaXR0ZXJfdmFsdWVfdHlwZSI6IndheXMiLCJqaXR0ZXJfd2F5c19zbGlkZXJzIjo5LjAsIndheXNfaml0dGVyMSI6LTEuMCwid2F5c19qaXR0ZXIxMCI6MC4wLCJ3YXlzX2ppdHRlcjIiOjAuMCwid2F5c19qaXR0ZXIzIjotMS4wLCJ3YXlzX2ppdHRlcjQiOi0yLjAsIndheXNfaml0dGVyNSI6My4wLCJ3YXlzX2ppdHRlcjYiOjAuMCwid2F5c19qaXR0ZXI3IjotMS4wLCJ3YXlzX2ppdHRlcjgiOjEuMCwid2F5c19qaXR0ZXI5IjoyLjB9fSwid2Fsa2luZyI6eyJhbnRpYnJ1dGUiOmZhbHNlLCJib2R5X3lhdyI6Im9mZiIsImJvZHlfeWF3X21vZGUiOiJTdGF0aWMiLCJib2R5X3lhd19tb2RlX3JhbmRvbTEiOjEuMCwiYm9keV95YXdfbW9kZV90aWNrcyI6MS4wLCJjdXN0b21fZGVsYXkxIjoxLjAsImN1c3RvbV9kZWxheTIiOjEuMCwiY3VzdG9tX2RlbGF5MyI6MS4wLCJjdXN0b21fZGVsYXk0IjoxLjAsImN1c3RvbV9kZWxheTUiOjEuMCwiY3VzdG9tX2RlbGF5NiI6MS4wLCJkZWZlbnNpdmVfaGFuZGxlciI6ZmFsc2UsImRlbGF5X3JhbmRvbV90eXBlIjoibm9ybWFsIiwiZGVsYXlfdHlwZSI6ImZpeGVkIiwiZGVsYXlfd2F5c19zbGlkZXJzIjo0LjAsImppdHRlciI6Im9mZiIsImxpbWl0Ijo2MC4wLCJub3JtYWxfZml4ZWQiOjEuMCwibm9ybWFsX21heCI6MTIuMCwibm9ybWFsX21pbiI6NC4wLCJyYW5kb21pemVfbGltaXRfdmFsdWUiOjYwLjAsInJhbmRvbWl6ZV9saW1pdF92YWx1ZTIiOjYwLjAsInJhbmRvbWl6ZXIiOjAuMCwic2hvd19kZWxheXMiOjAuMCwid2F5c19qaXR0ZXIxIjoxLjAsIndheXNfaml0dGVyMTAiOjEuMCwid2F5c19qaXR0ZXIyIjoxLjAsIndheXNfaml0dGVyMyI6MS4wLCJ3YXlzX2ppdHRlcjQiOjEuMCwid2F5c19qaXR0ZXI1IjoxLjAsIndheXNfaml0dGVyNiI6MS4wLCJ3YXlzX2ppdHRlcjciOjEuMCwid2F5c19qaXR0ZXI4IjoxLjAsIndheXNfaml0dGVyOSI6MS4wLCJ5YXdfYmFzZSI6ImF0IHRhcmdldCIsInlhd19sZWZ0IjowLjAsInlhd19tb2RlIjowLjAsInlhd19yaWdodCI6MC4wLCJ5YXdfdmFsdWUiOjAuMCwifmRlZmVuc2l2ZV9oYW5kbGVyIjp7Im1heF9jaG9rZSI6MTIuMCwibWV0aG9kIjoibmV2ZXJsb3NlIiwibWluX2Nob2tlIjoxMi4wfSwifmppdHRlciI6eyJqaXR0ZXJfdmFsdWUiOjAuMCwiaml0dGVyX3ZhbHVlX3R5cGUiOiJub3JtYWwiLCJqaXR0ZXJfd2F5c19zbGlkZXJzIjo0LjAsIndheXNfaml0dGVyMSI6MC4wLCJ3YXlzX2ppdHRlcjEwIjowLjAsIndheXNfaml0dGVyMiI6MC4wLCJ3YXlzX2ppdHRlcjMiOjAuMCwid2F5c19qaXR0ZXI0IjowLjAsIndheXNfaml0dGVyNSI6MC4wLCJ3YXlzX2ppdHRlcjYiOjAuMCwid2F5c19qaXR0ZXI3IjowLjAsIndheXNfaml0dGVyOCI6MC4wLCJ3YXlzX2ppdHRlcjkiOjAuMH19fSwiY3VzdG9tc2NvcGUiOnRydWUsImRvcm1hbnQiOnRydWUsImV4dGVuZGVkX3BpbmdfYW1vdW50IjowLjAsImZhc3RfbGFkZGVyIjp0cnVlLCJmb3JjZV9zaG9vdCI6ZmFsc2UsImZyZWVzdGFuZGluZyI6ZmFsc2UsImZyZWV6ZXRpbWVfZmFrZWR1Y2siOnRydWUsImludGVycG9sYXRpbmciOmZhbHNlLCJqaXR0ZXJfbGVncyI6ZmFsc2UsImppdHRlcl9sZWdzX29mZjEiOjAuMCwiaml0dGVyX2xlZ3Nfb2ZmMiI6MTAwLjAsImxlZ19mdWNrZXJfZHQiOmZhbHNlLCJsb2dzIjp0cnVlLCJtYW51YWwiOiJiYWNrd2FyZCIsIm1pbl9kbWciOmZhbHNlLCJub19mYWxsX2RhbWFnZSI6dHJ1ZSwibm90aWZpY2F0aW9ucyI6dHJ1ZSwidGVycm9yaXN0Ijp7ImNyb3VjaCBqdW1waW5nIjp7ImFudGlicnV0ZSI6ZmFsc2UsImJvZHlfeWF3Ijoibm9ybWFsIiwiYm9keV95YXdfbW9kZSI6IlN0YXRpYyIsImJvZHlfeWF3X21vZGVfcmFuZG9tMSI6MS4wLCJib2R5X3lhd19tb2RlX3RpY2tzIjoxLjAsImN1c3RvbV9kZWxheTEiOjguMCwiY3VzdG9tX2RlbGF5MiI6MTUuMCwiY3VzdG9tX2RlbGF5MyI6MTAuMCwiY3VzdG9tX2RlbGF5NCI6NS4wLCJjdXN0b21fZGVsYXk1IjoyLjAsImN1c3RvbV9kZWxheTYiOjIuMCwiZGVmZW5zaXZlX2hhbmRsZXIiOnRydWUsImRlbGF5X3JhbmRvbV90eXBlIjoibm9ybWFsIiwiZGVsYXlfdHlwZSI6InJhbmRvbSIsImRlbGF5X3dheXNfc2xpZGVycyI6MTAuMCwiaml0dGVyIjoiYnVyZ2VyIiwibGltaXQiOjYwLjAsIm5vcm1hbF9maXhlZCI6MS4wLCJub3JtYWxfbWF4IjoxMS4wLCJub3JtYWxfbWluIjo0LjAsInJhbmRvbWl6ZV9saW1pdF92YWx1ZSI6NjAuMCwicmFuZG9taXplX2xpbWl0X3ZhbHVlMiI6NjAuMCwicmFuZG9taXplciI6MC4wLCJzaG93X2RlbGF5cyI6MS4wLCJ3YXlzX2ppdHRlcjEiOjguMCwid2F5c19qaXR0ZXIxMCI6Mi4wLCJ3YXlzX2ppdHRlcjIiOjE1LjAsIndheXNfaml0dGVyMyI6MTAuMCwid2F5c19qaXR0ZXI0Ijo1LjAsIndheXNfaml0dGVyNSI6Mi4wLCJ3YXlzX2ppdHRlcjYiOjIuMCwid2F5c19qaXR0ZXI3IjoxNS4wLCJ3YXlzX2ppdHRlcjgiOjguMCwid2F5c19qaXR0ZXI5IjoxMC4wLCJ5YXdfYmFzZSI6ImF0IHRhcmdldCIsInlhd19sZWZ0IjotMjIuMCwieWF3X21vZGUiOjEuMCwieWF3X3JpZ2h0Ijo0Ni4wLCJ5YXdfdmFsdWUiOjAuMCwifmRlZmVuc2l2ZV9oYW5kbGVyIjp7Im1heF9jaG9rZSI6MTIuMCwibWV0aG9kIjoibmV2ZXJsb3NlIiwibWluX2Nob2tlIjoxMi4wfSwifmppdHRlciI6eyJqaXR0ZXJfdmFsdWUiOjAuMCwiaml0dGVyX3ZhbHVlX3R5cGUiOiJ3YXlzIiwiaml0dGVyX3dheXNfc2xpZGVycyI6MTAuMCwid2F5c19qaXR0ZXIxIjotMS4wLCJ3YXlzX2ppdHRlcjEwIjotMS4wLCJ3YXlzX2ppdHRlcjIiOi0xLjAsIndheXNfaml0dGVyMyI6MC4wLCJ3YXlzX2ppdHRlcjQiOjMuMCwid2F5c19qaXR0ZXI1IjowLjAsIndheXNfaml0dGVyNiI6MS4wLCJ3YXlzX2ppdHRlcjciOjAuMCwid2F5c19qaXR0ZXI4Ijo0LjAsIndheXNfaml0dGVyOSI6LTIuMH19LCJjcm91Y2ggbW92aW5nIjp7ImFudGlicnV0ZSI6ZmFsc2UsImJvZHlfeWF3Ijoibm9ybWFsIiwiYm9keV95YXdfbW9kZSI6IlRpY2tzIiwiYm9keV95YXdfbW9kZV9yYW5kb20xIjoxLjAsImJvZHlfeWF3X21vZGVfdGlja3MiOjguMCwiY3VzdG9tX2RlbGF5MSI6MS4wLCJjdXN0b21fZGVsYXkyIjoxLjAsImN1c3RvbV9kZWxheTMiOjEuMCwiY3VzdG9tX2RlbGF5NCI6MS4wLCJjdXN0b21fZGVsYXk1IjoxLjAsImN1c3RvbV9kZWxheTYiOjEuMCwiZGVmZW5zaXZlX2hhbmRsZXIiOnRydWUsImRlbGF5X3JhbmRvbV90eXBlIjoibm9ybWFsIiwiZGVsYXlfdHlwZSI6InJhbmRvbSIsImRlbGF5X3dheXNfc2xpZGVycyI6NC4wLCJqaXR0ZXIiOiJyYW5kb20iLCJsaW1pdCI6NjAuMCwibm9ybWFsX2ZpeGVkIjoxLjAsIm5vcm1hbF9tYXgiOjYuMCwibm9ybWFsX21pbiI6Mi4wLCJyYW5kb21pemVfbGltaXRfdmFsdWUiOjYwLjAsInJhbmRvbWl6ZV9saW1pdF92YWx1ZTIiOjYwLjAsInJhbmRvbWl6ZXIiOjAuMCwic2hvd19kZWxheXMiOjEuMCwid2F5c19qaXR0ZXIxIjoxLjAsIndheXNfaml0dGVyMTAiOjEuMCwid2F5c19qaXR0ZXIyIjoxLjAsIndheXNfaml0dGVyMyI6MS4wLCJ3YXlzX2ppdHRlcjQiOjEuMCwid2F5c19qaXR0ZXI1IjoxLjAsIndheXNfaml0dGVyNiI6MS4wLCJ3YXlzX2ppdHRlcjciOjEuMCwid2F5c19qaXR0ZXI4IjoxLjAsIndheXNfaml0dGVyOSI6MS4wLCJ5YXdfYmFzZSI6ImF0IHRhcmdldCIsInlhd19sZWZ0IjotMjIuMCwieWF3X21vZGUiOjEuMCwieWF3X3JpZ2h0IjozNS4wLCJ5YXdfdmFsdWUiOjAuMCwifmRlZmVuc2l2ZV9oYW5kbGVyIjp7Im1heF9jaG9rZSI6MTIuMCwibWV0aG9kIjoibmV2ZXJsb3NlIiwibWluX2Nob2tlIjoxMi4wfSwifmppdHRlciI6eyJqaXR0ZXJfdmFsdWUiOjMuMCwiaml0dGVyX3ZhbHVlX3R5cGUiOiJub3JtYWwiLCJqaXR0ZXJfd2F5c19zbGlkZXJzIjo0LjAsIndheXNfaml0dGVyMSI6MC4wLCJ3YXlzX2ppdHRlcjEwIjowLjAsIndheXNfaml0dGVyMiI6MC4wLCJ3YXlzX2ppdHRlcjMiOjAuMCwid2F5c19qaXR0ZXI0IjowLjAsIndheXNfaml0dGVyNSI6MC4wLCJ3YXlzX2ppdHRlcjYiOjAuMCwid2F5c19qaXR0ZXI3IjowLjAsIndheXNfaml0dGVyOCI6MC4wLCJ3YXlzX2ppdHRlcjkiOjAuMH19LCJjcm91Y2hpbmciOnsiYW50aWJydXRlIjpmYWxzZSwiYm9keV95YXciOiJub3JtYWwiLCJib2R5X3lhd19tb2RlIjoiVGlja3MiLCJib2R5X3lhd19tb2RlX3JhbmRvbTEiOjEuMCwiYm9keV95YXdfbW9kZV90aWNrcyI6MTAuMCwiY3VzdG9tX2RlbGF5MSI6MS4wLCJjdXN0b21fZGVsYXkyIjoxLjAsImN1c3RvbV9kZWxheTMiOjEuMCwiY3VzdG9tX2RlbGF5NCI6MS4wLCJjdXN0b21fZGVsYXk1IjoxLjAsImN1c3RvbV9kZWxheTYiOjEuMCwiZGVmZW5zaXZlX2hhbmRsZXIiOnRydWUsImRlbGF5X3JhbmRvbV90eXBlIjoibm9ybWFsIiwiZGVsYXlfdHlwZSI6ImZpeGVkIiwiZGVsYXlfd2F5c19zbGlkZXJzIjo0LjAsImppdHRlciI6InNwaW4iLCJsaW1pdCI6NjAuMCwibm9ybWFsX2ZpeGVkIjoxMC4wLCJub3JtYWxfbWF4IjoxMi4wLCJub3JtYWxfbWluIjo0LjAsInJhbmRvbWl6ZV9saW1pdF92YWx1ZSI6NjAuMCwicmFuZG9taXplX2xpbWl0X3ZhbHVlMiI6NjAuMCwicmFuZG9taXplciI6MS4wLCJzaG93X2RlbGF5cyI6MC4wLCJ3YXlzX2ppdHRlcjEiOjEuMCwid2F5c19qaXR0ZXIxMCI6MS4wLCJ3YXlzX2ppdHRlcjIiOjEuMCwid2F5c19qaXR0ZXIzIjoxLjAsIndheXNfaml0dGVyNCI6MS4wLCJ3YXlzX2ppdHRlcjUiOjEuMCwid2F5c19qaXR0ZXI2IjoxLjAsIndheXNfaml0dGVyNyI6MS4wLCJ3YXlzX2ppdHRlcjgiOjEuMCwid2F5c19qaXR0ZXI5IjoxLjAsInlhd19iYXNlIjoiYXQgdGFyZ2V0IiwieWF3X2xlZnQiOi0yOC4wLCJ5YXdfbW9kZSI6MS4wLCJ5YXdfcmlnaHQiOjM4LjAsInlhd192YWx1ZSI6MC4wLCJ+ZGVmZW5zaXZlX2hhbmRsZXIiOnsibWF4X2Nob2tlIjoxMi4wLCJtZXRob2QiOiJuZXZlcmxvc2UiLCJtaW5fY2hva2UiOjEyLjB9LCJ+aml0dGVyIjp7ImppdHRlcl92YWx1ZSI6MC4wLCJqaXR0ZXJfdmFsdWVfdHlwZSI6IndheXMiLCJqaXR0ZXJfd2F5c19zbGlkZXJzIjozLjAsIndheXNfaml0dGVyMSI6Ny4wLCJ3YXlzX2ppdHRlcjEwIjowLjAsIndheXNfaml0dGVyMiI6Mi4wLCJ3YXlzX2ppdHRlcjMiOjAuMCwid2F5c19qaXR0ZXI0IjoxMy4wLCJ3YXlzX2ppdHRlcjUiOjMuMCwid2F5c19qaXR0ZXI2Ijo2LjAsIndheXNfaml0dGVyNyI6MTMuMCwid2F5c19qaXR0ZXI4Ijo0LjAsIndheXNfaml0dGVyOSI6MC4wfX0sImp1bXBpbmciOnsiYW50aWJydXRlIjpmYWxzZSwiYm9keV95YXciOiJub3JtYWwiLCJib2R5X3lhd19tb2RlIjoiU3RhdGljIiwiYm9keV95YXdfbW9kZV9yYW5kb20xIjoxLjAsImJvZHlfeWF3X21vZGVfdGlja3MiOjEuMCwiY3VzdG9tX2RlbGF5MSI6MS4wLCJjdXN0b21fZGVsYXkyIjoxLjAsImN1c3RvbV9kZWxheTMiOjEuMCwiY3VzdG9tX2RlbGF5NCI6MS4wLCJjdXN0b21fZGVsYXk1IjoxLjAsImN1c3RvbV9kZWxheTYiOjEuMCwiZGVmZW5zaXZlX2hhbmRsZXIiOnRydWUsImRlbGF5X3JhbmRvbV90eXBlIjoibm9ybWFsIiwiZGVsYXlfdHlwZSI6ImZpeGVkIiwiZGVsYXlfd2F5c19zbGlkZXJzIjo0LjAsImppdHRlciI6Im9mZiIsImxpbWl0Ijo2MC4wLCJub3JtYWxfZml4ZWQiOjUuMCwibm9ybWFsX21heCI6MTIuMCwibm9ybWFsX21pbiI6NC4wLCJyYW5kb21pemVfbGltaXRfdmFsdWUiOjYwLjAsInJhbmRvbWl6ZV9saW1pdF92YWx1ZTIiOjYwLjAsInJhbmRvbWl6ZXIiOjAuMCwic2hvd19kZWxheXMiOjEuMCwid2F5c19qaXR0ZXIxIjoxLjAsIndheXNfaml0dGVyMTAiOjEuMCwid2F5c19qaXR0ZXIyIjoxLjAsIndheXNfaml0dGVyMyI6MS4wLCJ3YXlzX2ppdHRlcjQiOjEuMCwid2F5c19qaXR0ZXI1IjoxLjAsIndheXNfaml0dGVyNiI6MS4wLCJ3YXlzX2ppdHRlcjciOjEuMCwid2F5c19qaXR0ZXI4IjoxLjAsIndheXNfaml0dGVyOSI6MS4wLCJ5YXdfYmFzZSI6ImF0IHRhcmdldCIsInlhd19sZWZ0IjotMTUuMCwieWF3X21vZGUiOjEuMCwieWF3X3JpZ2h0IjozOS4wLCJ5YXdfdmFsdWUiOjAuMCwifmRlZmVuc2l2ZV9oYW5kbGVyIjp7Im1heF9jaG9rZSI6MTIuMCwibWV0aG9kIjoibmV2ZXJsb3NlIiwibWluX2Nob2tlIjoxMi4wfSwifmppdHRlciI6eyJqaXR0ZXJfdmFsdWUiOjAuMCwiaml0dGVyX3ZhbHVlX3R5cGUiOiJub3JtYWwiLCJqaXR0ZXJfd2F5c19zbGlkZXJzIjo0LjAsIndheXNfaml0dGVyMSI6MC4wLCJ3YXlzX2ppdHRlcjEwIjowLjAsIndheXNfaml0dGVyMiI6MC4wLCJ3YXlzX2ppdHRlcjMiOjAuMCwid2F5c19qaXR0ZXI0IjowLjAsIndheXNfaml0dGVyNSI6MC4wLCJ3YXlzX2ppdHRlcjYiOjAuMCwid2F5c19qaXR0ZXI3IjowLjAsIndheXNfaml0dGVyOCI6MC4wLCJ3YXlzX2ppdHRlcjkiOjAuMH19LCJydW5uaW5nIjp7ImFudGlicnV0ZSI6ZmFsc2UsImJvZHlfeWF3Ijoibm9ybWFsIiwiYm9keV95YXdfbW9kZSI6IlN0YXRpYyIsImJvZHlfeWF3X21vZGVfcmFuZG9tMSI6MS4wLCJib2R5X3lhd19tb2RlX3RpY2tzIjoxLjAsImN1c3RvbV9kZWxheTEiOjEuMCwiY3VzdG9tX2RlbGF5MiI6MS4wLCJjdXN0b21fZGVsYXkzIjoxLjAsImN1c3RvbV9kZWxheTQiOjEuMCwiY3VzdG9tX2RlbGF5NSI6MS4wLCJjdXN0b21fZGVsYXk2IjoxLjAsImRlZmVuc2l2ZV9oYW5kbGVyIjpmYWxzZSwiZGVsYXlfcmFuZG9tX3R5cGUiOiJub3JtYWwiLCJkZWxheV90eXBlIjoiZml4ZWQiLCJkZWxheV93YXlzX3NsaWRlcnMiOjQuMCwiaml0dGVyIjoib2ZmIiwibGltaXQiOjYwLjAsIm5vcm1hbF9maXhlZCI6MS4wLCJub3JtYWxfbWF4IjoxMi4wLCJub3JtYWxfbWluIjo0LjAsInJhbmRvbWl6ZV9saW1pdF92YWx1ZSI6NjAuMCwicmFuZG9taXplX2xpbWl0X3ZhbHVlMiI6NjAuMCwicmFuZG9taXplciI6MC4wLCJzaG93X2RlbGF5cyI6MC4wLCJ3YXlzX2ppdHRlcjEiOjEuMCwid2F5c19qaXR0ZXIxMCI6MS4wLCJ3YXlzX2ppdHRlcjIiOjEuMCwid2F5c19qaXR0ZXIzIjoxLjAsIndheXNfaml0dGVyNCI6MS4wLCJ3YXlzX2ppdHRlcjUiOjEuMCwid2F5c19qaXR0ZXI2IjoxLjAsIndheXNfaml0dGVyNyI6MS4wLCJ3YXlzX2ppdHRlcjgiOjEuMCwid2F5c19qaXR0ZXI5IjoxLjAsInlhd19iYXNlIjoiYXQgdGFyZ2V0IiwieWF3X2xlZnQiOi0yOS4wLCJ5YXdfbW9kZSI6MS4wLCJ5YXdfcmlnaHQiOjM1LjAsInlhd192YWx1ZSI6MC4wLCJ+ZGVmZW5zaXZlX2hhbmRsZXIiOnsibWF4X2Nob2tlIjoxMi4wLCJtZXRob2QiOiJuZXZlcmxvc2UiLCJtaW5fY2hva2UiOjEyLjB9LCJ+aml0dGVyIjp7ImppdHRlcl92YWx1ZSI6MC4wLCJqaXR0ZXJfdmFsdWVfdHlwZSI6Im5vcm1hbCIsImppdHRlcl93YXlzX3NsaWRlcnMiOjQuMCwid2F5c19qaXR0ZXIxIjowLjAsIndheXNfaml0dGVyMTAiOjAuMCwid2F5c19qaXR0ZXIyIjowLjAsIndheXNfaml0dGVyMyI6MC4wLCJ3YXlzX2ppdHRlcjQiOjAuMCwid2F5c19qaXR0ZXI1IjowLjAsIndheXNfaml0dGVyNiI6MC4wLCJ3YXlzX2ppdHRlcjciOjAuMCwid2F5c19qaXR0ZXI4IjowLjAsIndheXNfaml0dGVyOSI6MC4wfX0sInN0YW5kaW5nIjp7ImFudGlicnV0ZSI6ZmFsc2UsImJvZHlfeWF3Ijoibm9ybWFsIiwiYm9keV95YXdfbW9kZSI6IlN0YXRpYyIsImJvZHlfeWF3X21vZGVfcmFuZG9tMSI6MS4wLCJib2R5X3lhd19tb2RlX3RpY2tzIjoxLjAsImN1c3RvbV9kZWxheTEiOjEuMCwiY3VzdG9tX2RlbGF5MiI6MS4wLCJjdXN0b21fZGVsYXkzIjoxLjAsImN1c3RvbV9kZWxheTQiOjEuMCwiY3VzdG9tX2RlbGF5NSI6MS4wLCJjdXN0b21fZGVsYXk2IjoxLjAsImRlZmVuc2l2ZV9oYW5kbGVyIjpmYWxzZSwiZGVsYXlfcmFuZG9tX3R5cGUiOiJub3JtYWwiLCJkZWxheV90eXBlIjoiZml4ZWQiLCJkZWxheV93YXlzX3NsaWRlcnMiOjQuMCwiaml0dGVyIjoic3BpbiIsImxpbWl0Ijo2MC4wLCJub3JtYWxfZml4ZWQiOjEuMCwibm9ybWFsX21heCI6MTIuMCwibm9ybWFsX21pbiI6NC4wLCJyYW5kb21pemVfbGltaXRfdmFsdWUiOjYwLjAsInJhbmRvbWl6ZV9saW1pdF92YWx1ZTIiOjYwLjAsInJhbmRvbWl6ZXIiOjAuMCwic2hvd19kZWxheXMiOjAuMCwid2F5c19qaXR0ZXIxIjoxLjAsIndheXNfaml0dGVyMTAiOjEuMCwid2F5c19qaXR0ZXIyIjoxLjAsIndheXNfaml0dGVyMyI6MS4wLCJ3YXlzX2ppdHRlcjQiOjEuMCwid2F5c19qaXR0ZXI1IjoxLjAsIndheXNfaml0dGVyNiI6MS4wLCJ3YXlzX2ppdHRlcjciOjEuMCwid2F5c19qaXR0ZXI4IjoxLjAsIndheXNfaml0dGVyOSI6MS4wLCJ5YXdfYmFzZSI6ImF0IHRhcmdldCIsInlhd19sZWZ0IjotMjUuMCwieWF3X21vZGUiOjEuMCwieWF3X3JpZ2h0Ijo0NS4wLCJ5YXdfdmFsdWUiOjAuMCwifmRlZmVuc2l2ZV9oYW5kbGVyIjp7Im1heF9jaG9rZSI6MTIuMCwibWV0aG9kIjoibmV2ZXJsb3NlIiwibWluX2Nob2tlIjoxMi4wfSwifmppdHRlciI6eyJqaXR0ZXJfdmFsdWUiOjAuMCwiaml0dGVyX3ZhbHVlX3R5cGUiOiJ3YXlzIiwiaml0dGVyX3dheXNfc2xpZGVycyI6OS4wLCJ3YXlzX2ppdHRlcjEiOi0xLjAsIndheXNfaml0dGVyMTAiOjAuMCwid2F5c19qaXR0ZXIyIjowLjAsIndheXNfaml0dGVyMyI6LTEuMCwid2F5c19qaXR0ZXI0IjotMi4wLCJ3YXlzX2ppdHRlcjUiOjMuMCwid2F5c19qaXR0ZXI2IjowLjAsIndheXNfaml0dGVyNyI6LTEuMCwid2F5c19qaXR0ZXI4IjoxLjAsIndheXNfaml0dGVyOSI6Mi4wfX0sIndhbGtpbmciOnsiYW50aWJydXRlIjpmYWxzZSwiYm9keV95YXciOiJvZmYiLCJib2R5X3lhd19tb2RlIjoiU3RhdGljIiwiYm9keV95YXdfbW9kZV9yYW5kb20xIjoxLjAsImJvZHlfeWF3X21vZGVfdGlja3MiOjEuMCwiY3VzdG9tX2RlbGF5MSI6MS4wLCJjdXN0b21fZGVsYXkyIjoxLjAsImN1c3RvbV9kZWxheTMiOjEuMCwiY3VzdG9tX2RlbGF5NCI6MS4wLCJjdXN0b21fZGVsYXk1IjoxLjAsImN1c3RvbV9kZWxheTYiOjEuMCwiZGVmZW5zaXZlX2hhbmRsZXIiOmZhbHNlLCJkZWxheV9yYW5kb21fdHlwZSI6Im5vcm1hbCIsImRlbGF5X3R5cGUiOiJmaXhlZCIsImRlbGF5X3dheXNfc2xpZGVycyI6NC4wLCJqaXR0ZXIiOiJvZmYiLCJsaW1pdCI6NjAuMCwibm9ybWFsX2ZpeGVkIjoxLjAsIm5vcm1hbF9tYXgiOjEyLjAsIm5vcm1hbF9taW4iOjQuMCwicmFuZG9taXplX2xpbWl0X3ZhbHVlIjo2MC4wLCJyYW5kb21pemVfbGltaXRfdmFsdWUyIjo2MC4wLCJyYW5kb21pemVyIjowLjAsInNob3dfZGVsYXlzIjowLjAsIndheXNfaml0dGVyMSI6MS4wLCJ3YXlzX2ppdHRlcjEwIjoxLjAsIndheXNfaml0dGVyMiI6MS4wLCJ3YXlzX2ppdHRlcjMiOjEuMCwid2F5c19qaXR0ZXI0IjoxLjAsIndheXNfaml0dGVyNSI6MS4wLCJ3YXlzX2ppdHRlcjYiOjEuMCwid2F5c19qaXR0ZXI3IjoxLjAsIndheXNfaml0dGVyOCI6MS4wLCJ3YXlzX2ppdHRlcjkiOjEuMCwieWF3X2Jhc2UiOiJhdCB0YXJnZXQiLCJ5YXdfbGVmdCI6MC4wLCJ5YXdfbW9kZSI6MC4wLCJ5YXdfcmlnaHQiOjAuMCwieWF3X3ZhbHVlIjowLjAsIn5kZWZlbnNpdmVfaGFuZGxlciI6eyJtYXhfY2hva2UiOjEyLjAsIm1ldGhvZCI6Im5ldmVybG9zZSIsIm1pbl9jaG9rZSI6MTIuMH0sIn5qaXR0ZXIiOnsiaml0dGVyX3ZhbHVlIjowLjAsImppdHRlcl92YWx1ZV90eXBlIjoibm9ybWFsIiwiaml0dGVyX3dheXNfc2xpZGVycyI6NC4wLCJ3YXlzX2ppdHRlcjEiOjAuMCwid2F5c19qaXR0ZXIxMCI6MC4wLCJ3YXlzX2ppdHRlcjIiOjAuMCwid2F5c19qaXR0ZXIzIjowLjAsIndheXNfaml0dGVyNCI6MC4wLCJ3YXlzX2ppdHRlcjUiOjAuMCwid2F5c19qaXR0ZXI2IjowLjAsIndheXNfaml0dGVyNyI6MC4wLCJ3YXlzX2ppdHRlcjgiOjAuMCwid2F5c19qaXR0ZXI5IjowLjB9fX0sInVubG9ja19mYWtlZHVja19zcGVlZCI6dHJ1ZSwidmlld21vZGVsIjp0cnVlLCJ+YXNwZWN0X3JhdGlvIjp7ImFtb3VudCI6MTIyLjB9LCJ+Y3VzdG9tc2NvcGUiOnsiZ2FwIjoxMC4wLCJsaW5lIjozMy4wLCJyb3RhdGUiOmZhbHNlLCJzdHlsZSI6Im9sZCJ9LCJ+ZG9ybWFudCI6eyJsb2dzIjp0cnVlLCJtaW5kbWciOjUuMH0sIn5mYXN0X2xhZGRlciI6eyJkdWNrX29wdGlvbiI6dHJ1ZX0sIn5mb3JjZV9zaG9vdCI6eyJtaW5faGMiOjEwLjB9LCJ+ZnJlZXN0YW5kaW5nIjp7ImRpc2FibGVycyI6WyJ+Il19LCJ+bG9ncyI6eyIqaGl0bG9ncyI6IiM5RkI5RkRGRiIsIipwdXJjaGFzZSI6IiM5RkI5RkRGRiIsImhpdGxvZ3MiOnRydWUsInB1cmNoYXNlIjp0cnVlfSwifm5vdGlmaWNhdGlvbnMiOnsiYW50aWJydXRlIjp0cnVlLCJoaXRsb2dzIjpmYWxzZX0sIn52aWV3bW9kZWwiOnsiZm92Ijo1NTAuMCwieCI6MTAuMCwieSI6MTAuMCwieiI6MTAuMH19",
}
T_.fn_28.default_configs = T_.tbl_15
T_.fn_28.display_name_map = {}
T_.tbl_15 = { watermark_label = true }
T_.fn_28._skip_keys = T_.tbl_15
T_.fn_28._filtered_menu = function(arg1)
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    local tbl = {}
    for key, value in pairs(arg1.menu_items) do
        if not arg1._skip_keys[key] then
            tbl[key] = value
        end
    end
    return tbl
end
T_.fn_28._write = function(arg1, arg2)
    if type(arg2) == "table" then
        return files.write("gingerslop_cfgs4587648.txt", json.stringify(arg2))
    else
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        return false
    end
end
T_.fn_28._read = function(arg1)
    local read_result = files.read("gingerslop_cfgs4587648.txt")
    local parse_result = {}
    if type(read_result) == "string" and read_result ~= "" then
        local ok, decoded = pcall(json.parse, read_result)
        if ok and type(decoded) == "table" then
            parse_result = decoded
        end
    end
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    return parse_result
end
T_.fn_28._encode = function(arg1, arg2)
    return base64_codec.encode(json.stringify(arg2))
end
T_.fn_28._decode = function(arg1, arg2)
    return json.parse(base64_codec.decode(arg2))
end
T_.fn_28._element_path = function(arg1, arg2)
    local tbl = {}
    for i = 1, #arg2 do
        tbl[i] = tostring(arg2[i])
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    end
    return T_.concat(tbl, "/")
end
T_.fn_28._export_has_bind = function(arg1, arg2, arg3)
    if pcall(function()
        return arg2:key()
    end) then
        local pcall_result, pcall_result_2 = pcall(function()
            return arg2:key()
        end)
        if not pcall_result or type(pcall_result_2) ~= "number" or pcall_result_2 == 0 then
        else
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            return true
        end
    end
    local pcall_result_3, pcall_result_4 = pcall(json.parse, arg3)
    if not pcall_result_3 or type(pcall_result_4) ~= "table" then
        return false
    else
        local exit_4 = false
        for key, value in pairs(pcall_result_4) do
            if type(value) == "table" then
                exit_4 = true
                break
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            end
        end
        if exit_4 then
            return true
        else
            return false
        end
    end
end
T_.fn_28._collect_keybinds = function(arg1)
    local tbl = {}
    pui_compat.traverse(arg1:_filtered_menu(), function(arg1_2, arg2)
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        if type(arg1_2) == "table" and arg1_2.__name == "pui::element" then
            local pcall_result, pcall_result_2 = pcall(function()
                return arg1_2:export()
            end)
            if not (not pcall_result or type(pcall_result_2) ~= "string" or not arg1:_export_has_bind(arg1_2, pcall_result_2)) then
                tbl[arg1:_element_path(arg2)] = pcall_result_2
            end
        end
    end)
    return tbl
end
T_.fn_28._apply_keybinds = function(arg1, arg2)
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    if type(arg2) == "table" then
        pui_compat.traverse(arg1:_filtered_menu(), function(arg1_2, arg2_2)
            if type(arg1_2) == "table" and arg1_2.__name == "pui::element" then
                local item = arg2[arg1:_element_path(arg2_2)]
                if type(item) == "string" then
                    pcall(function()
                        arg1_2:import(item)
                    end)
                end
            end
        end)
    end
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
end
T_.fn_27 = {
    "watermark_color",
    "watermark_color2",
    "watermark_color3",
    "watermark_color4",
    "watermark_color5",
}
T_.fn_28._wm_colors = T_.fn_27
T_.fn_28._collect_watermark = function(arg1)
    local watermark_label = arg1.menu_items.watermark_label
    if not watermark_label then
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        return nil
    else
        local tbl = {}
        local fn = function(arg1, arg2)
            local v
            local pcall_result, pcall_result_2 = pcall(arg2)
            if not (not pcall_result or pcall_result_2 == v) then
                tbl[arg1] = pcall_result_2
            end
        end
        local v = fn
        fn("text", function()
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            local watermark_text = watermark_label.watermark_text
            return watermark_text:get()
        end)
        fn("gradient", function()
            local watermark_gradient = watermark_label.watermark_gradient
            return watermark_gradient:get()
        end)
        fn("encoded", function()
            local watermark_encoded = watermark_label.watermark_encoded
            return watermark_encoded:get()
        end)
        fn("speed", function()
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            local watermark_speed = watermark_label.watermark_speed
            return watermark_speed:get()
        end)
        fn("font", function()
            local watermark_font = watermark_label.watermark_font
            return watermark_font:get()
        end)
        fn("pos_x", function()
            local pos_x = watermark_label.pos_x
            return pos_x:get()
        end)
        fn("pos_y", function()
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            local pos_y = watermark_label.pos_y
            return pos_y:get()
        end)
        local len = #arg1._wm_colors
        for i = 1, len do
            v("c" .. i, function()
                local item = watermark_label[arg1._wm_colors[i]]
                local get_color_result = item:get_color()
                local tbl = {}
                local g = get_color_result.g
                local b = get_color_result.b
                local a = get_color_result.a
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                tbl[1] = get_color_result.r
                tbl[2] = g
                tbl[3] = b
                tbl[4] = a
                return tbl
            end)
        end
        return tbl
    end
end
T_.fn_28._apply_watermark = function(arg1, arg2)
    if type(arg2) == "table" then
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        local watermark_label = arg1.menu_items.watermark_label
        if not watermark_label then
        else
            local fn = function(arg1, arg2_2)
                local v
                if arg2[arg1] ~= v then
                    pcall(arg2_2, arg2[arg1])
                end
            end
            fn("text", function(arg1)
                local watermark_text = watermark_label.watermark_text
                watermark_text:set(arg1)
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            end)
            fn("gradient", function(arg1)
                local watermark_gradient = watermark_label.watermark_gradient
                watermark_gradient:set(arg1)
            end)
            fn("encoded", function(arg1)
                local watermark_encoded = watermark_label.watermark_encoded
                watermark_encoded:set(arg1)
            end)
            fn("speed", function(arg1)
                local watermark_speed = watermark_label.watermark_speed
                watermark_speed:set(arg1)
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            end)
            fn("font", function(arg1)
                local watermark_font = watermark_label.watermark_font
                watermark_font:set(arg1)
            end)
            fn("pos_x", function(arg1)
                local pos_x = watermark_label.pos_x
                pos_x:set(arg1)
            end)
            fn("pos_y", function(arg1)
                local pos_y = watermark_label.pos_y
                pos_y:set(arg1)
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            end)
            local len = #arg1._wm_colors
            for i = 1, len do
                local item = arg2["c" .. i]
                local item_2 = watermark_label[arg1._wm_colors[i]]
                if type(item) == "table" and #item == 4 and item_2 and item_2.color then
                    pcall(function()
                        local color_ = item_2.color
                        color_:set(color(item[1], item[2], item[3], item[4]))
                    end)
                end
            end
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        end
    end
end
T_.fn_28.initialize = function(arg1)
    arg1.storage = arg1:_read()
    arg1:_refresh_ui()
    return arg1
end
T_.fn_28._refresh_ui = function(arg1)
    local v
    local tbl = {}
    arg1.display_name_map = {}
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    local item = ui.get_style()["Link Active"]
    local to_hex_result = item:to_hex()
    for key, value in pairs(arg1.default_configs) do
        local text = "\7" .. to_hex_result .. "\226\128\162  \7DEFAULT" .. key
        table.insert(tbl, text)
        arg1.display_name_map[text] = key
    end
    if next(arg1.storage) ~= v then
        table.insert(tbl, "\7" .. to_hex_result .. "---------------------")
    end
    for key_2, value_2 in pairs(arg1.storage) do
        table.insert(tbl, key_2)
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        arg1.display_name_map[key_2] = key_2
    end
    local cfg_list = arg1.menu_items.cfg_list
    cfg_list:update(tbl)
    arg1:_write(arg1.storage)
    arg1:select_current()
end
T_.fn_28.select_current = function(arg1)
    local cfg_list_result = arg1.menu_items.cfg_list()
    local n = 1
    local exit_5 = false
    for key, value in pairs(arg1.default_configs) do
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        if cfg_list_result == n or cfg_list_result == 0 then
            exit_5 = true
            break
        else
            n = n + 1
        end
    end
    if exit_5 then
        return arg1.menu_items.cfg_name(key)
    else
        local v
        if next(arg1.storage) ~= v then
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            if cfg_list_result ~= n then
                n = n + 1
            else
                return nil
            end
        end
        local exit_6 = false
        for key_2, value_2 in pairs(arg1.storage) do
            if cfg_list_result ~= n then
                n = n + 1
            else
                exit_6 = true
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                break
            end
        end
        if exit_6 then
            return arg1.menu_items.cfg_name(key_2)
        end
    end
end
T_.fn_28.export = function(arg1, arg2)
    local text = "export_" .. arg2
    if not arg1[text] then
        return nil, "invalid export type"
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    else
        local pcall_result, pcall_result_2 = pcall(arg1[text], arg1)
        if not pcall_result then
            print("[gingerslop] export error:", pcall_result_2)
            return nil
        else
            return "{gingerslop:" .. arg2 .. "}:" .. pcall_result_2
        end
    end
end
T_.fn_28.export_config = function(arg1)
    local v
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    local setup_result = pui_compat.setup(arg1:_filtered_menu(), true)
    local save_result = setup_result:save()
    local _collect_keybinds_result = arg1:_collect_keybinds()
    if next(_collect_keybinds_result) ~= v then
        save_result.__kb = _collect_keybinds_result
    end
    local _collect_watermark_result = arg1:_collect_watermark()
    if not (not _collect_watermark_result or next(_collect_watermark_result) == v) then
        save_result.__wm = _collect_watermark_result
    end
    return arg1:_encode(save_result)
end
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
T_.fn_28.import = function(arg1, arg2, arg3)
    if type(arg2) == "string" then
        if arg2:match("^%{gingerslop:([^}]+)%}:") == arg3 then
            local gsub_result = arg2:gsub("^%{gingerslop:" .. arg3 .. "%}:", "")
            local text = "import_" .. arg3
            local v = text
            if not arg1[text] then
                return error("no handler for " .. arg3)
            else
                local pcall_result, pcall_result_2 = pcall(arg1[v], arg1, gsub_result)
                if not pcall_result then
                    print("[gingerslop] import error:", pcall_result_2)
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    error("not valid gingerslop data (parse)")
                end
                return true
            end
        else
            return error("not valid gingerslop data (tag)")
        end
    else
        return error("not valid gingerslop data (type)")
    end
end
T_.fn_28.import_config = function(arg1, arg2)
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    local v
    local _decode_result = arg1:_decode(arg2)
    local __kb = _decode_result.__kb
    local __wm = _decode_result.__wm
    _decode_result.__hk = v
    _decode_result.__wm = v
    _decode_result.__kb = v
    local setup_result = pui_compat.setup(arg1:_filtered_menu(), true)
    setup_result:load(_decode_result)
    arg1:_apply_keybinds(__kb)
    arg1:_apply_watermark(__wm)
    if not (not arg1.watermark or not arg1.watermark.setup) then
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        pcall(function()
            local watermark = arg1.watermark
            watermark:setup()
        end)
    end
end
T_.fn_28.save = function(arg1)
    local cfg_name_result = tostring(arg1.menu_items.cfg_name() or "")
    if not cfg_name_result:match("%w") then
        return print("[gingerslop] invalid config name")
    else
        if not arg1.default_configs[cfg_name_result] then
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            local export_result, export_result_2 = arg1:export("config")
            if not export_result then
                return print("[gingerslop] save failed:", export_result_2)
            else
                arg1.storage[cfg_name_result] = export_result
                arg1:_refresh_ui()
                return true
            end
        else
            return print("[gingerslop] cannot overwrite default config")
        end
    end
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
end
T_.fn_28.load = function(arg1)
    local cfg_name_result = tostring(arg1.menu_items.cfg_name() or "")
    local item = arg1.storage[cfg_name_result]
    if not item then
        item = arg1.default_configs[cfg_name_result]
    end
    if not item then
        return print("[gingerslop] config not found:", cfg_name_result)
    else
        return arg1:import(item, "config")
    end
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
end
T_.fn_28.delete = function(arg1)
    local cfg_name_result = tostring(arg1.menu_items.cfg_name() or "")
    if not arg1.default_configs[cfg_name_result] then
        if not arg1.storage[cfg_name_result] then
            return print("[gingerslop] config not found:", cfg_name_result)
        else
            local v
            arg1.storage[cfg_name_result] = v
            arg1:_refresh_ui()
            return true
        end
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    else
        return print("[gingerslop] cannot delete default")
    end
end
T_.fn_27 = T_.tbl_14(T_.fn_28)
T_.fn_28 = T_.fn_27:struct("notify")
T_.fn_27 = {
    queue = {},
    push = function(arg1, arg2, arg3)
        if 5 <= #arg1.queue then
            table.remove(arg1.queue, 1)
        end
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        local insert_2 = table.insert
        local queue = arg1.queue
        local tbl = {
            text = arg2,
            start_time = globals.realtime,
            expire_time = globals.realtime + 5,
            color_type = arg3,
        }
        insert_2(queue, tbl)
    end,
    _first_color = function(arg1, arg2)
        local match_result = arg2:match("\7([A-Fa-f0-9]+)")
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        if not match_result then
            match_result = "FFFFFF"
        end
        return match_result
    end,
    _anim = function(arg1, arg2, arg3, arg4, arg5)
        local n = 255
        local n_2 = 1
        if arg2 < arg4 then
            local num = arg2 / arg4
            local num_2 = 1 - (1 - num) * (1 - num)
            n = floor(255 * num_2)
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            n_2 = num_2
        else
            if arg3 < arg5 then
                local num_3 = arg3 / arg5
                local num_4 = num_3 * num_3
                n = floor(255 * num_4)
                n_2 = num_4
            end
        end
        return n, n_2
    end,
    render = function(arg1)
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        if not globals.is_in_game or #arg1.queue == 0 then
        else
            local realtime = globals.realtime
            local screen_size_result = render.screen_size()
            local num = screen_size_result.x / 2
            local num_2 = screen_size_result.y / 1.2 - #arg1.queue * 10
            local n = -1
            local n_2 = 1
            local num_3 = #arg1.queue - (-1)
            while true do
                local v
                num_3 = num_3 + n
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                if n <= 0 then
                    if num_3 >= n_2 then
                        v = num_3
                    else
                        break
                    end
                else
                    if num_3 <= n_2 then
                        v = num_3
                    else
                        break
                    end
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                end
                if arg1.queue[v].expire_time < realtime then
                    table.remove(arg1.queue, v)
                end
            end
            for key, value in ipairs(arg1.queue) do
                local num_4 = realtime - value.start_time
                local _anim_result, _anim_result_2 = arg1:_anim(num_4, value.expire_time - realtime, 0.5, 1)
                local num_5 = _anim_result * 0.00392156862745098
                local text = value.text
                local _ = render.measure_text(1, "c", text).x
                local num_6 = num_2 + (key - 1) * 34
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                local n_3 = 0
                if num_4 < 0.5 then
                    n_3 = (1 - (1 - (1 - num_4 / 0.5) ^ 2)) * 10
                end
                local num_7 = num_6 + n_3
                local num_8 = render.measure_text(1, "d", ui.get_icon("stars") .. " " .. text) + vector(28, 10)
                local num_9 = vector(num, num_7) - vector(num_8.x / 2, 0)
                local num_10 = num_8.x * _anim_result_2 / 2
                local num_11 = num_9.y + num_8.y
                vector(num - num_10, num_9.y)
                vector(num + num_10, num_11)
                min(16, max(0, num_10 - 2))
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                render.push_clip_rect(vector(num - num_10 - 60, num_7 - 60), vector(num + num_10 + 60, num_7 + num_8.y + 60), true)
                local cond = value.color_type == "purple"
                if cond then
                    cond = "9d8ad1ff"
                end
                if not cond then
                    cond = "d65151ff"
                end
                local shadow = render.shadow
                local num_12 = num_9 + vector(11, 3)
                local num_13 = num_9 - vector(6, 3) + num_8
                local color_result = color(cond)
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                shadow(num_12, num_13, color_result:alpha_modulate(250 * num_5), 30, 0, 35)
                render.rect(num_9 + vector(9, 1), num_9 - vector(1, -1) + num_8, color(30, 26, 33, 255 * num_5), 10)
                local color_result_2 = color(arg1:_first_color(text))
                local alpha_modulate_result = color_result_2:alpha_modulate(255 * num_5)
                render.text(1, num_9 + vector(22, 6), alpha_modulate_result, "d", "\7" .. cond .. ui.get_icon("stars"))
                local text_2 = render.text
                local num_14 = num_9 + vector(30, 6)
                local color_result_3 = color()
                text_2(1, num_14, color_result_3:alpha_modulate(255 * num_5), "d", text)
                render.pop_clip_rect()
            end
        end
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    end,
}
assert_result = T_.fn_28(T_.fn_27)
T_.fn_27 = assert_result:struct("hud_log")
T_.fn_28 = {
    queue = {},
    font = assert_result,
    icon = assert_result,
    icons = {},
    _dbg = function(arg1, arg2) end,
    _icon = function(arg1, arg2)
        local v
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        arg1:_dbg("_icon: enter name=%s", tostring(arg2))
        local item = arg1.icons[arg2]
        if item == v then
            local pcall_result, pcall_result_2 = pcall(ui.get_icon, arg2)
            if not pcall_result then
                arg1:_dbg("_icon: ui.get_icon('%s') FAILED: %s", tostring(arg2), tostring(pcall_result_2))
            else
                arg1:_dbg("_icon: ui.get_icon('%s') ok -> %s", tostring(arg2), tostring(pcall_result_2))
            end
            local text = pcall_result
            if pcall_result then
                text = pcall_result_2
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            end
            if text then
                text = pcall_result_2
            end
            if not text then
                text = ""
            end
            arg1.icons[arg2] = text
            arg1:_dbg("_icon: cached name=%s resolved=%s", tostring(arg2), tostring(text))
            return text
        else
            arg1:_dbg("_icon: cache hit name=%s", tostring(arg2))
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            return item
        end
    end,
    _init = function(arg1)
        local v
        arg1:_dbg("_init: enter font=%s icon=%s", tostring(arg1.font), tostring(arg1.icon))
        if arg1.font == v then
            local pcall_result, pcall_result_2 = pcall(render.load_font, "Verdana", 11, "a")
            if not pcall_result then
                arg1:_dbg("_init: load_font FAILED: %s — falling back to 1", tostring(pcall_result_2))
            else
                arg1:_dbg("_init: load_font ok -> %s", tostring(pcall_result_2))
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            end
            local n = pcall_result
            if pcall_result then
                n = pcall_result_2
            end
            if not n then
                n = 1
            end
            arg1.font = n
            arg1:_dbg("_init: font set to %s", tostring(arg1.font))
        end
        if arg1.icon == v then
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            arg1:_dbg("_init: building default crosshair icon")
            arg1.icon = arg1:_icon("crosshairs-simple")
            arg1:_dbg("_init: default icon set to %s", tostring(arg1.icon))
        end
        arg1:_dbg("_init: done")
    end,
    push = function(arg1, arg2, arg3, arg4, arg5, arg6, arg7)
        arg1:_dbg("push: enter text=%s incoming=%s accent=%s sub=%s sub_accent=%s icon=%s", tostring(arg2), tostring(arg3), tostring(arg4), tostring(arg5), tostring(arg6), tostring(arg7))
        if type(arg2) ~= "string" then
            arg1:_dbg("push: REJECTED — text is %s, not string", type(arg2))
        else
            if 6 <= #arg1.queue then
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                arg1:_dbg("push: queue full (%d >= %d) — evicting oldest", #arg1.queue, 6)
                table.remove(arg1.queue, 1)
            end
            local tbl = { text = arg2 }
            local flag = arg3
            if arg3 then
                flag = true
            end
            if not flag then
                flag = false
            end
            tbl.incoming = flag
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            local str_d65151ff = arg4
            if not arg4 then
                str_d65151ff = arg3
                if arg3 then
                    str_d65151ff = "d65151ff"
                end
                if not str_d65151ff then
                    str_d65151ff = "9d8ad1ff"
                end
            end
            tbl.accent = str_d65151ff
            tbl.sub = arg5
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            local v = arg6
            if not arg6 then
                v = arg4
            end
            tbl.sub_accent = v
            tbl.icon = arg7
            tbl.start_time = globals.realtime
            tbl.expire_time = globals.realtime + 5
            table.insert(arg1.queue, tbl)
            local v_2 = arg1
            local _dbg = arg1._dbg
            local s = "push: queued — size=%d accent=%s start=%.2f expire=%.2f icon=%s text=%q"
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            local len = #arg1.queue
            local tostring_result = tostring(tbl.accent)
            local start_time = tbl.start_time
            local expire_time = tbl.expire_time
            local tostring_ = tostring
            local s_2 = arg7
            if not arg7 then
                s_2 = "crosshairs-simple"
            end
            _dbg(v_2, s, len, tostring_result, start_time, expire_time, tostring_(s_2), arg2)
        end
    end,
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    _progress = function(arg1, arg2, arg3, arg4, arg5)
        local n = 1
        if arg2 >= arg4 then
            if arg3 < arg5 then
                n = max(0, arg3 / arg5)
            end
        else
            n = arg2 / arg4
        end
        local num = n * n * (3 - 2 * n)
        arg1:_dbg("_progress: alive=%.3f left=%.3f appear=%.3f disappear=%.3f -> p=%.3f out=%.3f", arg2, arg3, arg4, arg5, n, num)
        return num
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    end,
    _draw_entry = function(arg1, arg2, arg3, arg4, arg5)
        arg1:_dbg("_draw_entry: enter y=%.1f now=%.2f font=%s text=%q", arg3, arg4, tostring(arg5), tostring(arg2.text))
        local num = arg4 - arg2.start_time
        local num_2 = arg2.expire_time - arg4
        local icon = arg2.icon
        if icon then
            icon = arg1:_icon(arg2.icon)
        end
        if not icon then
            icon = arg1.icon
        end
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        arg1:_dbg("_draw_entry: alive=%.3f left=%.3f icon=%s", num, num_2, tostring(icon))
        local _progress_result = arg1:_progress(num, num_2, 0.225, 0.225)
        local v = _progress_result
        local num_3 = 14 - (1 - _progress_result) * 14
        arg1:_dbg("_draw_entry: t=%.3f a=%.3f x=%.1f", _progress_result, _progress_result, num_3)
        local x = render.measure_text(arg5, nil, icon).x
        local x_2 = render.measure_text(arg5, nil, arg2.text).x
        local num_4 = num_3 + 8 + 2 + 6
        local num_5 = num_4 + x + 6
        arg1:_dbg("_draw_entry: icon_w=%.1f text_w=%.1f icon_x=%.1f text_x=%.1f", x, x_2, num_4, num_5)
        local sub = arg2.sub
        local num_6 = num_4 + 2
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        local num_7 = sub
        if sub then
            num_7 = render.measure_text(arg5, nil, sub).x + 12
        end
        if not num_7 then
            num_7 = 0
        end
        local n = sub
        if sub then
            n = 16
        end
        if not n then
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            n = 0
        end
        arg1:_dbg("_draw_entry: sub=%s sub_x=%.1f sub_w=%.1f sub_h=%.1f", tostring(sub), num_6, num_7, n)
        local num_8 = max(num_5 + x_2, num_6 + num_7) + 8
        local num_9 = num_8 - num_3
        local num_10 = 20 + n
        arg1:_dbg("_draw_entry: right=%.1f total_w=%.1f box_h=%.1f", num_8, num_9, num_10)
        arg1:_dbg("_draw_entry: render.blur box=(%.1f,%.1f)-(%.1f,%.1f)", num_3, arg3, num_3 + num_9, arg3 + num_10)
        render.blur(vector(num_3, arg3), vector(num_3 + num_9, arg3 + num_10), 0.8, v / 1.5, 6)
        local cond = type(arg2.accent) == "userdata"
        if cond then
            cond = arg2.accent
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        end
        if not cond then
            cond = color(arg2.accent)
        end
        local num_11 = num_3 + 8
        local num_12 = num_3 + 8 + 2
        local num_13 = arg3 + 4
        local num_14 = arg3 + num_10 - 4
        local num_15 = (num_13 + num_14) * 0.5
        local alpha_modulate_result = cond:alpha_modulate(100 * v)
        local alpha_modulate_result_2 = cond:alpha_modulate(0)
        arg1:_dbg("_draw_entry: accent=%s bar=(%.1f..%.1f) top=%.1f mid=%.1f bot=%.1f", tostring(arg2.accent), num_11, num_12, num_13, num_15, num_14)
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        arg1:_dbg("_draw_entry: render.gradient (upper bar)")
        render.gradient(vector(num_11, num_13), vector(num_12, num_15), alpha_modulate_result_2, alpha_modulate_result_2, alpha_modulate_result, alpha_modulate_result)
        arg1:_dbg("_draw_entry: render.gradient (lower bar)")
        render.gradient(vector(num_11, num_15), vector(num_12, num_14), alpha_modulate_result, alpha_modulate_result, alpha_modulate_result_2, alpha_modulate_result_2)
        arg1:_dbg("_draw_entry: render.text icon at (%.1f,%.1f)", num_4, arg3 + 4)
        render.text(arg5, vector(num_4, arg3 + 4), cond:alpha_modulate(255 * v), nil, icon)
        arg1:_dbg("_draw_entry: render.text body at (%.1f,%.1f)", num_5, arg3 + 4)
        render.text(arg5, vector(num_5, arg3 + 4), color(236, 236, 242, 255 * v), nil, arg2.text)
        if sub then
            local color_ = color
            local sub_accent = arg2.sub_accent
            if not sub_accent then
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                sub_accent = arg2.accent
            end
            local result = color_(sub_accent)
            local num_16 = arg3 + 22 - 4
            local v_2 = arg1
            local _dbg = arg1._dbg
            local s = "_draw_entry: render.text sub-line at (%.1f,%.1f) sub_accent=%s"
            local v_3 = num_6
            local v_4 = num_16
            local tostring_ = tostring
            local sub_accent_2 = arg2.sub_accent
            if not sub_accent_2 then
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                sub_accent_2 = arg2.accent
            end
            _dbg(v_2, s, v_3, v_4, tostring_(sub_accent_2))
            render.text(arg5, vector(num_6, num_16), result:alpha_modulate(255 * v), nil, "↳")
            render.text(arg5, vector(num_6 + 11, num_16), color(205, 205, 212, 255 * v), nil, sub)
        end
        arg1:_dbg("_draw_entry: done -> consumed=%.1f", num_10 + 2)
        return num_10 + 2
    end,
    render = function(arg1)
        arg1:_dbg("render: enter in_game=%s queue=%d", tostring(globals.is_in_game), #arg1.queue)
        if globals.is_in_game then
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            if #arg1.queue == 0 then
                arg1:_dbg("render: empty queue — skip")
            else
                if pcall(arg1._init, arg1) then
                    local realtime = globals.realtime
                    arg1:_dbg("render: now=%.2f font=%s", realtime, tostring(1))
                    local n = 0
                    local n_2 = -1
                    local n_3 = 1
                    local num = #arg1.queue - (-1)
                    while true do
                        local v
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        num = num + n_2
                        if n_2 > 0 then
                            if num > n_3 then
                                break
                            else
                                v = num
                            end
                        else
                            if num < n_3 then
                                break
                            else
                                v = num
                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                            end
                        end
                        if arg1.queue[v].expire_time < realtime then
                            table.remove(arg1.queue, v)
                            n = n + 1
                        end
                    end
                    if 0 < n then
                        arg1:_dbg("render: pruned %d expired line(s), queue=%d", n, #arg1.queue)
                    end
                    local n_4 = 14
                    for key, value in ipairs(arg1.queue) do
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        arg1:_dbg("render: drawing entry %d/%d at y=%.1f", key, #arg1.queue, n_4)
                        local pcall_result, pcall_result_2 = pcall(arg1._draw_entry, arg1, value, n_4, realtime, 1)
                        if not pcall_result then
                            arg1:_dbg("render: entry %d FAILED: %s", key, tostring(pcall_result_2))
                            n_4 = n_4 + 22 + 2
                        else
                            arg1:_dbg("render: entry %d ok, consumed=%s", key, tostring(pcall_result_2))
                            local n_5 = pcall_result_2
                            if not pcall_result_2 then
                                n_5 = 24
                            end
                            n_4 = n_4 + n_5
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        end
                    end
                    arg1:_dbg("render: done, final y_cursor=%.1f", n_4)
                else
                    arg1:_dbg("render: init FAILED — font/icon not ready, skipping frame")
                end
            end
        else
            arg1:_dbg("render: not in game — skip")
        end
    end,
}
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
insert = T_.fn_27(T_.fn_28)
T_.fn_27 = insert:struct("gradient_text")
T_.fn_28 = {
    build = function(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11)
        local s = ""
        local num = globals.realtime * arg11 % 2 - 1
        local result, result_2 = T_.fn_35(arg2)
        for i = 1, result_2 do
            local num_2 = arg3
            local num_3 = arg4
            local num_4 = arg5
            local num_5 = arg6
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            local num_6 = (i - 1) / result_2 - num
            if not (0 > num_6 or num_6 > 1.4) then
                if 0.7 < num_6 then
                    num_6 = 1.4 - num_6
                end
                local num_7 = num_6 / 0.8
                num_2 = num_2 + (arg7 - arg3) * num_7
                num_3 = num_3 + (arg8 - arg4) * num_7
                num_4 = num_4 + (arg9 - arg5) * num_7
                num_5 = num_5 + (arg10 - arg6) * num_7
            end
            local color_result = color(num_2, num_3, num_4, num_5)
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            s = s .. "\7" .. color_result:to_hex() .. result[i]
        end
        return s
    end,
}
insert = T_.fn_27(T_.fn_28)
T_.fn_27 = insert:struct("player_state")
T_.fn_28 = {
    get_move_state = function(arg1, arg2)
        local get_local_player_result = entity.get_local_player()
        local m_vecVelocity = get_local_player_result.m_vecVelocity
        local length2d_result = m_vecVelocity:length2d()
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        if not fn_36(get_local_player_result) and not arg2 then
            local result = T_.fn_37(get_local_player_result)
            if not result then
                local fd = tbl_19.rage.fd
                result = fd:get()
            end
            if 3 < length2d_result and result then
                return "crouch moving"
            else
                local slowwalk = tbl_19.aa.slowwalk
                if not slowwalk:get() then
                    if not result then
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        local cond = length2d_result > 1.5
                        if cond then
                            cond = "running"
                        end
                        if not cond then
                            cond = "standing"
                        end
                        return cond
                    else
                        return "crouching"
                    end
                else
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    return "walking"
                end
            end
        else
            local result_2 = T_.fn_37(get_local_player_result)
            if result_2 then
                result_2 = "crouch jumping"
            end
            if not result_2 then
                result_2 = "jumping"
            end
            return result_2
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        end
    end,
    get_team = function(arg1)
        local cond = entity.get_local_player().m_iTeamNum == 2
        if cond then
            cond = "terrorist"
        end
        if not cond then
            cond = "counter-terrorist"
        end
        return cond
    end,
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
}
insert = T_.fn_27(T_.fn_28)
T_.fn_27 = insert:struct("antiaim")
T_.fn_28 = {}
insert = {
    side = 0,
    switch_delay = 0,
    skitter_side = 0,
    skitter_switch_delay = 0,
    last_rand = 0,
    round_ended = false,
    in_air = false,
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    counter4 = 4,
    counter2 = 0,
    burger_switch = 0,
    burger_counter = 0,
    yaw_cycle = {},
    yaw_hold_ticks = 0,
    current_slider = 1,
    auto_teleport_delay = -100,
    current_yaw = "",
    last_cheat = "neverlose",
    last_threat = assert_result,
    teleported = -100,
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
}
T_.tbl_14 = { "random", "spin", "3-way", "5-way", "center" }
insert.jitters = T_.tbl_14
insert.burger_current_jitter = "3-way"
T_.tbl_14 = { 3, 6, 10, 5, 12 }
insert.burger_value = T_.tbl_14
insert.burger_body_switch = false
insert.tp = 1
T_.tbl_14 = {
    bruted_last_time = 0,
    stage = 0,
    jitteralgo = 0,
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    should_swap = {},
    time = {},
    fakelimit = {},
    delay = {},
}
insert.ab = T_.tbl_14
T_.fn_28.s = insert
T_.fn_28.run = function(arg1, arg2)
    arg1:_apply(arg2)
end
T_.fn_28._release_teleport_key = function(arg1, arg2)
    arg1.s[arg2] = false
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
end
T_.fn_28._airlag = function(arg1, cmd)
    local me = entity.get_local_player()
    if not me or not me:is_alive() or not globals.is_in_game then
        arg1.s.airlag_held = false
        return
    end
    if band(tonumber(me.m_fFlags) or 1, 1) ~= 0 then
        arg1.s.airlag_held = false
        return
    end
    local choked = tonumber(cmd.choked_commands) or tonumber(globals.choked_commands) or 0
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    if choked < 4 then
        cmd.send_packet = false
        arg1.s.airlag_held = true
    else
        cmd.no_choke = true
        arg1.s.airlag_held = false
        local dt = tbl_19.rage.dt
        local exploit = rage.exploit
        if dt and dt:get() and exploit and type(exploit.get) == "function" and type(exploit.force_teleport) == "function" then
            local ok, charge = pcall(exploit.get, exploit)
            if ok and type(charge) == "number" and charge >= 0.99 then
                local tick = tonumber(globals.tickcount) or 0
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                if tick - (arg1.s.teleported or -100) >= 8 then
                    pcall(exploit.force_teleport, exploit)
                    arg1.s.teleported = tick
                end
            end
        end
    end
end
T_.fn_28._auto_teleport = function(arg1, cmd)
    local me = entity.get_local_player()
    if not me or not me:is_alive() or not globals.is_in_game then return end
    local threat = entity.get_threat(true)
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    if not threat or threat == 0 then return end
    local dt = tbl_19.rage.dt
    local exploit = rage.exploit
    if not dt or not dt:get() or not exploit or type(exploit.get) ~= "function" or type(exploit.force_teleport) ~= "function" then return end
    local tick = tonumber(globals.tickcount) or 0
    if tick - (arg1.s.auto_teleport_delay or -100) < 14 then return end
    local ok, charge = pcall(exploit.get, exploit)
    if ok and type(charge) == "number" and charge >= 0.99 then
        local fired = pcall(exploit.force_teleport, exploit)
        if fired then arg1.s.auto_teleport_delay = tick end
    end
end
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
T_.fn_28._apply = function(arg1, arg2)
    local v_3
    local menu_items = arg1.menu_items
    local get_local_player_result = entity.get_local_player()
    local cond = get_local_player_result ~= v_3
    if cond then
        cond = get_local_player_result:is_alive()
    end
    if cond then
        cond = globals.is_in_game
    end
    if not cond then
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        arg1:_release_teleport_key("airlag_held")
    else
        local airlag = menu_items.airlag
        if not airlag:get() then
            arg1:_release_teleport_key("airlag_held")
        end
    end
    if not cond then
        arg1:_release_teleport_key("auto_teleport_held")
    else
        local auto_teleport = menu_items.auto_teleport
        if not auto_teleport:get() then
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            arg1:_release_teleport_key("auto_teleport_held")
        end
    end
    if not cond then
    else
        local s = arg1.s
        s.in_air = band(tonumber(get_local_player_result.m_fFlags) or 1, 1) == 0
        local airlag_2 = menu_items.airlag
        if airlag_2:get() then
            arg1:_airlag(arg2)
        end
        local auto_teleport_2 = menu_items.auto_teleport
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        if auto_teleport_2:get() then
            arg1:_auto_teleport(arg2)
        end
        local player_state = arg1.player_state
        local get_move_state_result = player_state:get_move_state(s.in_air)
        local player_state_2 = arg1.player_state
        local item = menu_items[player_state_2:get_team()][get_move_state_result]
        if not arg1:_special_modes(item) then
            local hs, dt
            if not entity.get_game_rules().m_bFreezePeriod then
                hs = tbl_19.rage.hs
                hs:override()
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                dt = tbl_19.rage.dt
                dt:override()
            else
                local fd = tbl_19.rage.fd
                if not fd:get() then
                    hs = tbl_19.rage.hs
                    hs:override()
                    dt = tbl_19.rage.dt
                    dt:override()
                else
                    local freezetime_fakeduck = menu_items.freezetime_fakeduck
                    if not freezetime_fakeduck:get() then
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        hs = tbl_19.rage.hs
                        hs:override()
                        dt = tbl_19.rage.dt
                        dt:override()
                    else
                        local dt_2 = tbl_19.rage.dt
                        local v = dt_2
                        local override = dt_2.override
                        local dt_3 = tbl_19.rage.dt
                        local get_result = dt_3:get()
                        if get_result then
                            get_result = false
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        end
                        if not get_result then
                            get_result = nil
                        end
                        override(v, get_result)
                        local hs_2 = tbl_19.rage.hs
                        local v_2 = hs_2
                        local override_2 = hs_2.override
                        local hs_3 = tbl_19.rage.hs
                        local get_result_2 = hs_3:get()
                        if get_result_2 then
                            get_result_2 = false
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        end
                        if not get_result_2 then
                            get_result_2 = nil
                        end
                        override_2(v_2, get_result_2)
                        arg2.send_packet = false
                        arg2.in_duck = globals.choked_commands >= 7
                    end
                end
            end
            arg1:_handle_side(arg2, item)
            local _calc_offsets_result = arg1:_calc_offsets(item, arg2)
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            local freestanding = menu_items.freestanding
            if not freestanding:get() then
                local antiaim = rage.antiaim
                antiaim:inverter(s.side == 0)
            end
            local yaw_offset = tbl_19.aa.yaw_offset
            yaw_offset:override(_calc_offsets_result)
            local limit = item.limit
            if limit:get() == 61 then
                local randomize_limit_value = item.randomize_limit_value
                local get_result_3 = randomize_limit_value:get()
                local randomize_limit_value2 = item.randomize_limit_value2
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                local get_result_4 = randomize_limit_value2:get()
                local left_fake = tbl_19.aa.left_fake
                left_fake:override(utils.random_int(get_result_3, get_result_4))
                local right_fake = tbl_19.aa.right_fake
                right_fake:override(utils.random_int(get_result_3, get_result_4))
            else
                local limit_2 = item.limit
                local get_result_5 = limit_2:get()
                local left_fake_2 = tbl_19.aa.left_fake
                left_fake_2:override(get_result_5)
                local right_fake_2 = tbl_19.aa.right_fake
                right_fake_2:override(get_result_5)
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            end
            local body_opt = tbl_19.aa.body_opt
            body_opt:override("Jitter")
            arg1:_apply_body_yaw(arg2, item)
            arg1:_apply_defensive(arg2, item)
            local enable = tbl_19.aa.enable
            enable:override(true)
            local pitch = tbl_19.aa.pitch
            pitch:override("down")
            local yaw_target = tbl_19.aa.yaw_target
            yaw_target:override("At Target")
            local yaw = tbl_19.aa.yaw
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            yaw:override("Backward")
            arg1:_safe_head()
            arg1:_anti_backstab()
            arg1:_manual_aa()
            arg1:_freestanding()
        end
    end
end
T_.fn_28._apply_body_yaw = function(arg1, arg2, arg3)
    local body_yaw = arg3.body_yaw
    body_yaw:get()
    local body_yaw_mode = arg3.body_yaw_mode
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    local get_result = body_yaw_mode:get()
    if get_result == "Static" then
        local body_yaw_2 = tbl_19.aa.body_yaw
        body_yaw_2:override(true)
    else
        if get_result == "Ticks" then
            local body_yaw_3 = tbl_19.aa.body_yaw
            local body_yaw_mode_ticks = arg3.body_yaw_mode_ticks
            body_yaw_3:override(globals.tickcount % body_yaw_mode_ticks:get() > 1)
        else
            if get_result == "Random" then
                local body_yaw_4 = tbl_19.aa.body_yaw
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                local override = body_yaw_4.override
                local body_yaw_mode_random1 = arg3.body_yaw_mode_random1
                local random_int_result = utils.random_int(0, body_yaw_mode_random1:get())
                local body_yaw_mode_random1_2 = arg3.body_yaw_mode_random1
                override(body_yaw_4, random_int_result == body_yaw_mode_random1_2:get())
            end
        end
    end
end
T_.fn_28._apply_defensive = function(arg1, arg2, arg3)
    local defensive_handler = arg3.defensive_handler
    if not defensive_handler:get() then
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    else
        local get_local_player_result = entity.get_local_player()
        local get_player_weapon_result = get_local_player_result:get_player_weapon()
        if not get_player_weapon_result then
        else
            local method = arg3.defensive_handler.method
            local get_result = method:get()
            local result = T_.fn_38(get_player_weapon_result, get_local_player_result)
            if not result then
                result = get_local_player_result.m_flNextAttack > globals.curtime
            end
            if result then
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                result = not T_.fn_39(get_player_weapon_result)
            end
            if get_result == "neverlose" then
                local dtlag = tbl_19.rage.dtlag
                local v = dtlag
                local override = dtlag.override
                local s = result
                if result then
                    s = "always on"
                end
                if not s then
                    s = "disabled"
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                end
                override(v, s)
                local quick_peek = tbl_19.aa.quick_peek
                if quick_peek:get() then
                    local dtlag_2 = tbl_19.rage.dtlag
                    dtlag_2:override("on peek")
                end
            else
                local dtlag_3 = tbl_19.rage.dtlag
                dtlag_3:override("on peek")
                if not result then
                    arg2.force_defensive = false
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                else
                    local min_choke = arg3.defensive_handler.min_choke
                    local get_result_2 = min_choke:get()
                    local max_choke = arg3.defensive_handler.max_choke
                    arg2.force_defensive = arg2.command_number % random(get_result_2, max_choke:get()) == 0
                end
            end
        end
    end
end
T_.fn_28._handle_side = function(arg1, arg2, arg3)
    if arg2.choked_commands == 0 then
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        local s = arg1.s
        s.switch_delay = s.switch_delay + 1
        local delay_type = arg3.delay_type
        local get_result = delay_type:get()
        if get_result == "fixed" then
            local normal_fixed = arg3.normal_fixed
            if normal_fixed:get() <= s.switch_delay then
                s.switch_delay = 0
                s.side = 1 - s.side
            end
        else
            if get_result == "random" then
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                local delay_random_type = arg3.delay_random_type
                if delay_random_type:get() == "normal" then
                    local switch_delay = s.switch_delay
                    local random_int = utils.random_int
                    local normal_min = arg3.normal_min
                    local get_result_2 = normal_min:get()
                    local normal_max = arg3.normal_max
                    if random_int(get_result_2, normal_max:get()) <= switch_delay then
                        s.switch_delay = 0
                        s.side = 1 - s.side
                    end
                else
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    local switch_delay_2 = s.switch_delay
                    local delay_ways_sliders = arg3.delay_ways_sliders
                    local item = arg3["ways_jitter" .. random(1, delay_ways_sliders:get())]
                    if item:get() <= switch_delay_2 then
                        s.switch_delay = 0
                        s.side = 1 - s.side
                    end
                end
            else
                if get_result == "custom" then
                    local max_2 = max
                    local item_2 = arg3["custom_delay" .. s.current_slider]
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    local get_result_3 = item_2 and item_2:get() or 1
                    if not get_result_3 then
                        get_result_3 = 1
                    end
                    if max_2(get_result_3, 1) <= s.switch_delay then
                        s.current_slider = s.current_slider + 1
                        s.switch_delay = 0
                        s.side = 1 - s.side
                    end
                end
            end
        end
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        if 6 < s.current_slider then
            s.current_slider = 1
        end
    end
end
T_.fn_28._calc_offsets = function(arg1, arg2, arg3)
    local s = arg1.s
    local jitter = arg2 and arg2.jitter
    if not jitter then
        return 0
    end
    if globals.choked_commands == 0 then
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        s.counter2 = s.counter2 + 1
    end
    local n = 0
    local get_result = jitter:get()
    local jitter_value = jitter.jitter_value
    local get_result_2 = jitter_value and jitter_value:get() or 0
    local jitter_value_type = jitter.jitter_value_type
    if jitter_value_type and jitter_value_type:get() == "ways" then
        local jitter_ways_sliders = jitter.jitter_ways_sliders
        local ways = jitter_ways_sliders and jitter_ways_sliders:get() or 2
        local item = jitter["ways_jitter" .. random(1, math.max(1, ways))]
        get_result_2 = item and item:get() or get_result_2
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    end
    get_result_2 = tonumber(get_result_2) or 0
    if get_result == "offset" then
        local yaw_modifier = tbl_19.aa.yaw_modifier
        yaw_modifier:override("off")
        local yaw_mod_amt = tbl_19.aa.yaw_mod_amt
        yaw_mod_amt:override(0)
        local cond = s.side == 1
        if cond then
            cond = get_result_2
        end
        if not cond then
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            cond = 0
        end
        n = cond
    else
        if get_result == "center" then
            local yaw_modifier_2 = tbl_19.aa.yaw_modifier
            yaw_modifier_2:override("off")
            local yaw_mod_amt_2 = tbl_19.aa.yaw_mod_amt
            yaw_mod_amt_2:override(0)
            local num = get_result_2 / 2
            local cond_2 = s.side == 1
            if cond_2 then
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                cond_2 = num
            end
            if not cond_2 then
                cond_2 = -num
            end
            n = cond_2
        else
            if get_result == "random" then
                local yaw_modifier_3 = tbl_19.aa.yaw_modifier
                yaw_modifier_3:override("off")
                local yaw_mod_amt_3 = tbl_19.aa.yaw_mod_amt
                yaw_mod_amt_3:override(0)
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                local range = math.abs(tonumber(get_result_2) or 0)
                local num_2 = random(0, range) - range / 1.5
                n = num_2
                s.last_rand = num_2
            else
                if get_result == "spin" then
                    local yaw_modifier_4 = tbl_19.aa.yaw_modifier
                    yaw_modifier_4:override("Spin")
                    local yaw_mod_amt_4 = tbl_19.aa.yaw_mod_amt
                    yaw_mod_amt_4:override(get_result_2)
                else
                    if get_result == "3-way" then
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        local yaw_modifier_5 = tbl_19.aa.yaw_modifier
                        yaw_modifier_5:override("3-way")
                        local yaw_mod_amt_5 = tbl_19.aa.yaw_mod_amt
                        yaw_mod_amt_5:override(get_result_2)
                    else
                        if get_result == "5-way" then
                            local yaw_modifier_6 = tbl_19.aa.yaw_modifier
                            yaw_modifier_6:override("5-way")
                            local yaw_mod_amt_6 = tbl_19.aa.yaw_mod_amt
                            yaw_mod_amt_6:override(get_result_2)
                        else
                            if get_result == "burger" then
                                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                arg1:_burger_normal(arg2, s, jitter)
                            end
                        end
                    end
                end
            end
        end
    end
    local random_int = utils.random_int
    local randomizer = arg2.randomizer
    local num_3 = -randomizer:get()
    local randomizer_2 = arg2.randomizer
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    local result = random_int(num_3, randomizer_2:get())
    if 4.5 < abs(s.ab.bruted_last_time - globals.curtime) then
        s.ab.jitteralgo = 0
    else
        local antibrute = arg2.antibrute
        if not antibrute:get() then
            s.ab.jitteralgo = 0
        end
    end
    local cond_3 = s.side == 0
    if cond_3 then
        cond_3 = arg2.yaw_left:get() + result
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    end
    if not cond_3 then
        cond_3 = arg2.yaw_right:get() - result
    end
    local yaw_mode = arg2.yaw_mode
    if yaw_mode:get() == 0 then
        cond_3 = arg2.yaw_value:get() + result
    end
    local num_4 = n + cond_3
    local antibrute_2 = arg2.antibrute
    local get_result_3 = antibrute_2:get()
    if get_result_3 then
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        get_result_3 = s.ab.jitteralgo
    end
    if not get_result_3 then
        get_result_3 = 0
    end
    local num_5 = num_4 + get_result_3
    if arg3.choked_commands == 0 then
        s.skitter_switch_delay = s.skitter_switch_delay + 1
        if random(1, 8) <= s.skitter_switch_delay then
            s.skitter_switch_delay = 0
            local cond_4 = s.skitter_side == 1
            if cond_4 then
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                cond_4 = 0
            end
            if not cond_4 then
                cond_4 = 1
            end
            s.skitter_side = cond_4
        end
    end
    if globals.choked_commands == 0 then
        s.counter4 = s.counter4 + 1
        s.exploitswitch2 = not s.exploitswitch2
    end
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    return num_5
end
T_.fn_28._burger_normal = function(arg1, arg2, arg3, arg4)
    local choked_commands = globals.choked_commands
    if choked_commands == 0 then
        arg3.burger_counter = arg3.burger_counter + 1
    end
    local jitter_value = arg4 and arg4.jitter_value
    local get_result = jitter_value and jitter_value:get() or 0
    local jitter_value_type = arg4 and arg4.jitter_value_type
    if jitter_value_type and jitter_value_type:get() == "ways" then
        local jitter_ways_sliders = arg4.jitter_ways_sliders
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        local ways = jitter_ways_sliders and jitter_ways_sliders:get() or 2
        local item = arg4["ways_jitter" .. random(1, math.max(1, ways))]
        get_result = item and item:get() or get_result
    end
    get_result = tonumber(get_result) or 0
    local ab = arg3.ab
    if abs(ab.bruted_last_time - globals.curtime) < 2 then
        local cond = ab.stage % 2 == 0
        if cond then
            cond = 1
        end
        if not cond then
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            cond = -1
        end
        local yaw_modifier = tbl_19.aa.yaw_modifier
        yaw_modifier:override("5-way")
        local yaw_mod_amt = tbl_19.aa.yaw_mod_amt
        yaw_mod_amt:override(get_result * cond)
    else
        local get_local_player_result = entity.get_local_player()
        if not (not get_local_player_result or not get_local_player_result:is_alive()) then
            local v_2
            local cond_2 = band(get_local_player_result.m_fFlags, 4) == 4
            local m_flSimulationTime = get_local_player_result.m_flSimulationTime
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            if arg3._b_prev_duck == v_2 then
                arg3._b_prev_duck = cond_2
                arg3._b_sim_time = m_flSimulationTime
                arg3._b_change_st = v_2
            end
            if arg3._b_prev_duck ~= cond_2 then
                local _b_sim_time = arg3._b_sim_time
                if not _b_sim_time then
                    _b_sim_time = 0
                end
                if _b_sim_time < m_flSimulationTime then
                    arg3._b_change_st = m_flSimulationTime
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                end
            end
            arg3._b_prev_duck = cond_2
            arg3._b_sim_time = m_flSimulationTime
        end
        local is_alive_result = get_local_player_result
        if get_local_player_result then
            is_alive_result = get_local_player_result:is_alive()
        end
        if is_alive_result then
            is_alive_result = get_local_player_result.m_flSimulationTime
        end
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        if not is_alive_result then
            is_alive_result = globals.curtime
        end
        if not arg3._b_change_st or is_alive_result - arg3._b_change_st >= 0.25 then
            local tbl = { 7, 11, 5 }
            if not arg3.bp_tick then
                arg3.bp_tick = 0
                arg3.bp_phase = 1
                arg3.bp_len = tbl[1]
            end
            if choked_commands == 0 then
                arg3.bp_tick = arg3.bp_tick + 1
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                if arg3.bp_len <= arg3.bp_tick then
                    arg3.bp_tick = 0
                    arg3.bp_phase = arg3.bp_phase % 3 + 1
                    arg3.bp_len = tbl[arg3.bp_phase]
                    if arg3.bp_phase == 3 then
                        if not arg3.yaw_cycle or #arg3.yaw_cycle == 0 then
                            local tbl_2 = {}
                            local len = #T_.string_result
                            for i = 1, len do
                                tbl_2[i] = T_.string_result[i]
                            end
                            T_.fn_40(tbl_2)
                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                            arg3.yaw_cycle = tbl_2
                        end
                        arg3.current_yaw = table.remove(arg3.yaw_cycle, 1)
                        if #arg3.yaw_cycle == 0 then
                            local tbl_3 = {}
                            local len_2 = #T_.string_result
                            for i_2 = 1, len_2 do
                                tbl_3[i_2] = T_.string_result[i_2]
                            end
                            T_.fn_40(tbl_3)
                            arg3.yaw_cycle = tbl_3
                        end
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    end
                end
            end
            local tbl_4 = { 1, 0.85, 0.7 }
            local item_2 = tbl_4[arg3.burger_counter % 3 + 1]
            local bp_phase = arg3.bp_phase
            if bp_phase == 1 then
                local yaw_modifier_2 = tbl_19.aa.yaw_modifier
                yaw_modifier_2:override("3-way")
                local yaw_mod_amt_2 = tbl_19.aa.yaw_mod_amt
                yaw_mod_amt_2:override(-(get_result * item_2))
            else
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                if bp_phase == 2 then
                    local yaw_modifier_3 = tbl_19.aa.yaw_modifier
                    local v = yaw_modifier_3
                    local override = yaw_modifier_3.override
                    local cond_3 = arg3.burger_counter % 3 == 0
                    if cond_3 then
                        cond_3 = "5-way"
                    end
                    if not cond_3 then
                        cond_3 = "3-way"
                    end
                    override(v, cond_3)
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    local yaw_mod_amt_3 = tbl_19.aa.yaw_mod_amt
                    yaw_mod_amt_3:override(get_result * item_2)
                else
                    local current_yaw = arg3.current_yaw
                    if not current_yaw then
                        current_yaw = "spin"
                    end
                    local lower_result = current_yaw:lower()
                    local cond_4 = arg3.burger_counter % 2 == 0
                    if cond_4 then
                        cond_4 = 1
                    end
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    if not cond_4 then
                    end
                    local yaw_modifier_4 = tbl_19.aa.yaw_modifier
                    yaw_modifier_4:override(lower_result)
                    local yaw_mod_amt_4 = tbl_19.aa.yaw_mod_amt
                    yaw_mod_amt_4:override(get_result)
                end
            end
        else
            local yaw_modifier_5 = tbl_19.aa.yaw_modifier
            yaw_modifier_5:override("spin")
            local yaw_mod_amt_5 = tbl_19.aa.yaw_mod_amt
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            yaw_mod_amt_5:override(get_result * 2)
        end
    end
end
T_.fn_28._special_modes = function(arg1, arg2)
    local get_game_rules_result = entity.get_game_rules()
    local addons = arg1.menu_items.addons
    local get_result = addons:get()
    local fn = function(arg1)
        local num = globals.tickcount * arg1 % 360
        local pitch = tbl_19.aa.pitch
        pitch:override("Disabled")
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        local yaw_offset = tbl_19.aa.yaw_offset
        yaw_offset:override(num)
        local left_fake = tbl_19.aa.left_fake
        left_fake:override(0)
        local right_fake = tbl_19.aa.right_fake
        right_fake:override(0)
        local body_yaw = tbl_19.aa.body_yaw
        body_yaw:override(false)
        local inverter = tbl_19.aa.inverter
        inverter:override(false)
        local hidden = tbl_19.aa.hidden
        hidden:override(false)
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        local yaw_modifier = tbl_19.aa.yaw_modifier
        yaw_modifier:override("Offset")
        local yaw_mod_amt = tbl_19.aa.yaw_mod_amt
        yaw_mod_amt:override(0)
    end
    if not fn_34(get_result, "warmup aa") or not get_game_rules_result or not get_game_rules_result.m_bWarmupPeriod then
        if not arg1.s.round_ended or entity.get_threat(true) or not fn_34(get_result, "round end aa") or get_game_rules_result.m_bWarmupPeriod then
            return false
        else
            fn(32)
            return true
        end
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    else
        fn(4)
        return true
    end
end
T_.fn_28._manual_aa = function(arg1)
    local manual = arg1.menu_items.manual
    local item = T_.tbl_24[manual:get()]
    if item then
        local yaw_offset = tbl_19.aa.yaw_offset
        yaw_offset:override(item)
        local freestanding = tbl_19.aa.freestanding
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        freestanding:override(false)
        local yaw_target = tbl_19.aa.yaw_target
        yaw_target:override("Local view")
    end
end
T_.fn_28._freestanding = function(arg1)
    local freestanding_2
    local menu_items = arg1.menu_items
    local player_state = arg1.player_state
    local get_move_state_result = player_state:get_move_state(arg1.s.in_air)
    local freestanding = menu_items.freestanding
    if not freestanding:get() then
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        freestanding_2 = tbl_19.aa.freestanding
        freestanding_2:override(false)
    else
        local disablers = menu_items.freestanding.disablers
        if not fn_34(disablers:get(), get_move_state_result) then
            local manual = menu_items.manual
            if manual:get() == "backward" then
                local freestanding_3 = tbl_19.aa.freestanding
                freestanding_3:override(true)
                local yaw_offset = tbl_19.aa.yaw_offset
                yaw_offset:override(5)
                local yaw_modifier = tbl_19.aa.yaw_modifier
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                yaw_modifier:override("Offset")
                local yaw_mod_amt = tbl_19.aa.yaw_mod_amt
                yaw_mod_amt:override(0)
                local left_fake = tbl_19.aa.left_fake
                left_fake:override(60)
                local right_fake = tbl_19.aa.right_fake
                right_fake:override(60)
                local inverter = tbl_19.aa.inverter
                inverter:override(false)
                local body_opt = tbl_19.aa.body_opt
                body_opt:override("Jitter")
                local hidden = tbl_19.aa.hidden
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                hidden:override(false)
            else
                freestanding_2 = tbl_19.aa.freestanding
                freestanding_2:override(false)
            end
        else
            freestanding_2 = tbl_19.aa.freestanding
            freestanding_2:override(false)
        end
    end
end
T_.fn_28._safe_head = function(arg1)
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    local get_local_player_result = entity.get_local_player()
    local get_player_weapon_result = get_local_player_result:get_player_weapon()
    if not get_player_weapon_result then
    else
        local get_classname_result = get_player_weapon_result:get_classname()
        local addons = arg1.menu_items.addons
        if not (not fn_34(addons:get(), "safe head") or not (get_classname_result == "CKnife" or get_classname_result == "CWeaponTaser") or not arg1.s.in_air) then
            local yaw_offset = tbl_19.aa.yaw_offset
            yaw_offset:override(0)
            local yaw_modifier = tbl_19.aa.yaw_modifier
            yaw_modifier:override("Offset")
            local yaw_mod_amt = tbl_19.aa.yaw_mod_amt
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            yaw_mod_amt:override(0)
            local left_fake = tbl_19.aa.left_fake
            left_fake:override(0)
            local right_fake = tbl_19.aa.right_fake
            right_fake:override(0)
            local inverter = tbl_19.aa.inverter
            inverter:override(true)
            local hidden = tbl_19.aa.hidden
            hidden:override(false)
        end
    end
end
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
T_.fn_28._anti_backstab = function(arg1)
    local addons = arg1.menu_items.addons
    if not fn_34(addons:get(), "anti backstab") then
        local avoid_backstab = tbl_19.aa.avoid_backstab
        avoid_backstab:override(false)
    else
        local avoid_backstab_2 = tbl_19.aa.avoid_backstab
        avoid_backstab_2:override(true)
    end
end
T_.fn_28.on_bullet_impact = function(arg1, arg2)
    if not globals.is_connected then
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    else
        local get_local_player_result = entity.get_local_player()
        if not get_local_player_result or not get_local_player_result:is_alive() then
        else
            if not arg2 or not arg2.userid then
            else
                local get_result = entity.get(arg2.userid, true)
                if not get_result or not get_result:is_alive() or not get_result:is_enemy() then
                else
                    if not get_result:is_dormant() then
                        local s = arg1.s
                        if abs(s.ab.bruted_last_time - globals.curtime) > 0.25 then
                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                            local simulate_movement_result = get_local_player_result:simulate_movement()
                            simulate_movement_result:think(1)
                            local get_eye_position_result = get_result:get_eye_position()
                            local origin = simulate_movement_result.origin
                            local closest_ray_point_result = origin:closest_ray_point(get_eye_position_result, vector(arg2.x, arg2.y, arg2.z))
                            local dist_result = closest_ray_point_result:dist(simulate_movement_result.origin)
                            if 45 < dist_result then
                            else
                                local ab = s.ab
                                local cond = s.ab.stage >= 11
                                if cond then
                                    cond = 0
                                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                end
                                if not cond then
                                    cond = s.ab.stage + 1
                                end
                                ab.stage = cond
                                s.ab.bruted_last_time = globals.curtime
                                s.ab.time[get_result] = globals.curtime + 5
                                local ab_2 = s.ab
                                local num = s.ab.stage * 2
                                local cond_2 = get_local_player_result.m_flPoseParameter[11] * 120 - 60 > 0
                                if cond_2 then
                                    cond_2 = -1
                                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                end
                                if not cond_2 then
                                    cond_2 = 1
                                end
                                ab_2.jitteralgo = num * cond_2
                                s.ab.delay[get_result] = random(-1, 2)
                                s.ab.fakelimit[get_result] = random(40, 60)
                                s.ab.should_swap[get_result] = true
                                local antibrute = arg1.menu_items.notifications.antibrute
                                if antibrute:get() then
                                    local notify = arg1.notify
                                    notify:push("  Anti-Bruteforce updated by ['\7" .. "9d8ad1ff" .. get_result:get_name() .. "\7" .. "abababff" .. "'s] shot [\7" .. "9d8ad1ff" .. s.ab.jitteralgo .. "\7" .. "abababff" .. "\194\176;\7" .. "9d8ad1ff" .. floor(dist_result) .. "\7abababff]", "purple")
                                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end
T_.fn_28.reset_ab = function(arg1)
    local ab = arg1.s.ab
    ab.bruted_last_time = 0
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    ab.time = {}
    ab.jitteralgo = 0
    ab.delay = {}
    ab.fakelimit = {}
    ab.should_swap = {}
end
insert = T_.fn_27(T_.fn_28)
T_.fn_27 = insert:struct("dormant_aimbot")
T_.fn_28 = {}
insert = { should_stop = false }
T_.fn_28.s = insert
insert = { attack_inaccuracy = 0.01, on_ground = 1 }
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
remove = { [0] = true, [9] = true }
insert.unsupported_weapon_types = remove
remove = {}
local dormant_stomach = { hitbox = "Stomach", offset = vector(0, 0, 40), scale = 5 }
T_.tbl_14 = { hitbox = "Chest", offset = vector(0, 0, 50), scale = 6 }
T_.tbl_15 = { hitbox = "Head", offset = vector(0, 0, 58), scale = 3 }
T_.tbl_16 = { hitbox = "Legs", offset = vector(0, 0, 20), scale = 4 }
remove[1] = dormant_stomach
remove[2] = T_.tbl_14
remove[3] = T_.tbl_15
remove[4] = T_.tbl_16
insert.point_templates = remove
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
T_.fn_28.constants = insert
T_.fn_28.get_menu_number = function(arg1, arg2, arg3)
    local v_2
    if arg2 ~= v_2 then
        local get_override_result = arg2:get_override()
        if get_override_result == v_2 then
            get_override_result = arg2:get()
        end
        local tonumber_result = tonumber(get_override_result)
        local v = tonumber_result
        if tonumber_result ~= v_2 then
            return v
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        else
            return arg3
        end
    else
        return arg3
    end
end
T_.fn_28.has_hitbox_selection = function(arg1, arg2, arg3)
    local v
    if arg2 ~= v then
        local exit_7 = false
        for i = 1, #arg2 do
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            if arg2[i] ~= arg3 then
            else
                exit_7 = true
                break
            end
        end
        if exit_7 then
            return true
        else
            return false
        end
    else
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        return false
    end
end
T_.fn_28.is_supported_weapon = function(arg1, arg2, arg3)
    local v
    if arg2 == v or not arg2:is_weapon() or arg3 == v then
        return false
    else
        if not arg1.constants.unsupported_weapon_types[arg3.weapon_type] then
            if arg2:get_weapon_reload() == -1 then
                if arg2.m_iClip1 == v or arg2.m_iClip1 > 0 then
                    return true
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                else
                    return false
                end
            else
                return false
            end
        else
            return false
        end
    end
end
T_.fn_28.can_fire = function(arg1, arg2, arg3)
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    local curtime = globals.curtime
    local m_flNextAttack = arg2.m_flNextAttack
    if not m_flNextAttack then
        m_flNextAttack = 0
    end
    local m_flNextPrimaryAttack = arg3.m_flNextPrimaryAttack
    if not m_flNextPrimaryAttack then
        m_flNextPrimaryAttack = 0
    end
    if curtime < m_flNextAttack then
        return false
    else
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        if curtime < m_flNextPrimaryAttack then
            return false
        else
            return true
        end
    end
end
T_.fn_28.get_min_damage = function(arg1, arg2)
    local max_result = math.max(0, arg1:get_menu_number(tbl_19.rage.min_dmg, 0))
    if 100 < max_result then
        local m_iHealth = arg2.m_iHealth
        if not m_iHealth then
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            m_iHealth = 100
        end
        max_result = m_iHealth + max_result - 100
    end
    if max_result < 1 then
        return 1
    else
        return max_result
    end
end
T_.fn_28.get_point_scale = function(arg1, arg2)
    local point_scale = arg1.menu_items.dormant.point_scale
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    local get_result = point_scale:get()
    if get_result == 0 then
        return arg2.scale
    else
        return arg2.scale * get_result * 0.01
    end
end
T_.fn_28.build_points = function(arg1, arg2, arg3, arg4)
    local to_result = arg2:to(arg3)
    local rad_result = math.rad(to_result:angles().y + 90)
    local num = vector(math.cos(rad_result), math.sin(rad_result), 0) * arg4
    local tbl = {}
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    local tbl_2 = { text = "Middle", vec = arg3 }
    local tbl_3 = { text = "Left", vec = arg3 + num }
    local tbl_4 = { text = "Right", vec = arg3 - num }
    tbl[1] = tbl_2
    tbl[2] = tbl_3
    tbl[3] = tbl_4
    return tbl
end
T_.fn_28.trace_point = function(arg1, arg2, arg3, arg4, arg5)
    local v
    local trace_bullet_result, trace_bullet_result_2 = utils.trace_bullet(arg2, arg3, arg4, function(arg1)
        return arg1 == arg5
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    end)
    if trace_bullet_result_2 ~= v then
        local entity = trace_bullet_result_2.entity
        if entity ~= v then
            if not entity:is_player() or entity:is_enemy() then
            else
                return 0, trace_bullet_result_2
            end
        else
            return 0, trace_bullet_result_2
        end
    end
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    return trace_bullet_result, trace_bullet_result_2
end
T_.fn_28.limit_movement = function(arg1, arg2, arg3)
    local sqrt_result = math.sqrt(arg2.forwardmove * arg2.forwardmove + arg2.sidemove * arg2.sidemove)
    if arg3 <= 0 or sqrt_result <= 0 then
    else
        if arg2.in_duck == 1 then
            arg3 = arg3 * 2.94117647
        end
        if sqrt_result > arg3 then
            local num = arg3 / sqrt_result
            arg2.forwardmove = arg2.forwardmove * num
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            arg2.sidemove = arg2.sidemove * num
        end
    end
end
T_.fn_28.find_candidate = function(arg1, arg2, arg3)
    local v_2
    local hitbox = arg1.menu_items.dormant.hitbox
    local get_result = hitbox:get()
    local accuracy = arg1.menu_items.dormant.accuracy
    local get_result_2 = accuracy:get()
    local cond = get_result ~= v_2
    if cond then
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        cond = #get_result
    end
    if not cond then
        cond = 0
    end
    local v = nil
    entity.get_players(true, true, function(arg1_2)
        local v_2
        if v == v_2 then
            if arg1_2 == v_2 or not arg1_2:is_alive() or not arg1_2:is_dormant() then
            else
                if not arg1_2:is_visible() then
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    if arg1_2:get_network_state() == 5 then
                    else
                        local get_bbox_result = arg1_2:get_bbox()
                        if get_bbox_result ~= v_2 then
                            local alpha = get_bbox_result.alpha
                            if not alpha then
                                alpha = 0
                            end
                            local num = math.floor(alpha * 100) + 5
                            if alpha == 0 or num <= get_result_2 then
                            else
                                local get_origin_result = arg1_2:get_origin()
                                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                if get_origin_result ~= v_2 then
                                    local item_2
                                    local get_min_damage_result = arg1:get_min_damage(arg1_2)
                                    local len = #arg1.constants.point_templates
                                    local exit_8 = false
                                    for i = 1, len do
                                        local item = arg1.constants.point_templates[i]
                                        if cond == 0 or arg1:has_hitbox_selection(get_result, item.hitbox) then
                                            local build_points_result = arg1:build_points(arg3, get_origin_result + item.offset, arg1:get_point_scale(item))
                                            local exit_9 = false
                                            for i_2 = 1, #build_points_result do
                                                item_2 = build_points_result[i_2]
                                                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                                local trace_point_result = arg1:trace_point(arg2, arg3, item_2.vec, arg1_2)
                                                if trace_point_result == 0 or get_min_damage_result >= trace_point_result then
                                                else
                                                    exit_9 = true
                                                    break
                                                end
                                            end
                                            if exit_9 then
                                                exit_8 = true
                                                break
                                            else
                                            end
                                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                        end
                                    end
                                    if exit_8 then
                                        local tbl = { point = item_2.vec, target = arg1_2 }
                                        v = tbl
                                    end
                                end
                            end
                        end
                    end
                end
            end
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        end
    end)
    return v
end
T_.fn_28.process = function(arg1, arg2)
    local dormant = arg1.menu_items.dormant
    if not dormant:get() then
    else
        local v
        local get_local_player_result = entity.get_local_player()
        if get_local_player_result ~= v and get_local_player_result:is_alive() then
            local get_player_weapon_result = get_local_player_result:get_player_weapon()
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            if get_player_weapon_result == v then
            else
                local get_weapon_info_result = get_player_weapon_result:get_weapon_info()
                if not arg1:is_supported_weapon(get_player_weapon_result, get_weapon_info_result) then
                else
                    if arg1:can_fire(get_local_player_result, get_player_weapon_result) then
                        local band = bit.band
                        local m_fFlags = get_local_player_result.m_fFlags
                        if not m_fFlags then
                            m_fFlags = 0
                        end
                        local cond = band(m_fFlags, arg1.constants.on_ground) ~= 0
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        if (arg2.in_jump == 1 or arg2.in_jump == true) and not cond then
                        else
                            local get_eye_position_result = get_local_player_result:get_eye_position()
                            if get_eye_position_result ~= v then
                                local find_candidate_result = arg1:find_candidate(get_local_player_result, get_eye_position_result)
                                if find_candidate_result == v then
                                else
                                    local m_bIsScoped = get_local_player_result.m_bIsScoped
                                    if not m_bIsScoped then
                                        m_bIsScoped = get_local_player_result.m_bResumeZoom
                                    end
                                    local max_player_speed_alt = m_bIsScoped
                                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                    if m_bIsScoped then
                                        max_player_speed_alt = get_weapon_info_result.max_player_speed_alt
                                    end
                                    if not max_player_speed_alt then
                                        max_player_speed_alt = get_weapon_info_result.max_player_speed
                                    end
                                    if max_player_speed_alt ~= v then
                                        arg1:limit_movement(arg2, max_player_speed_alt * 0.33)
                                    end
                                    if not m_bIsScoped and get_weapon_info_result.weapon_type == 5 and cond then
                                        arg2.in_attack2 = true
                                    end
                                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                    if arg1.constants.attack_inaccuracy > get_player_weapon_result:get_inaccuracy() then
                                        local to_result = get_eye_position_result:to(find_candidate_result.point)
                                        local angles_result = to_result:angles()
                                        arg2.view_angles.x = angles_result.x
                                        arg2.view_angles.y = angles_result.y
                                        arg2.in_attack = true
                                        local logs = arg1.menu_items.dormant.logs
                                        if logs:get() then
                                            local hud_log = arg1.hud_log
                                            local target = find_candidate_result.target
                                            hud_log:push("\7add1e6ff[Dormant]\7" .. "abababff" .. " Fired at \0079994ffff" .. target:get_name(), false, "add1e6ff")
                                        end
                                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end
insert = T_.fn_27(T_.fn_28)
T_.fn_27 = insert:struct("hitlogs")
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
T_.fn_28 = {
    _fmt_hit = function(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
        return "  Hit \0079994ffff" .. arg2:get_name() .. "\7" .. "abababff" .. " in the \0079994ffff" .. arg3 .. "\7" .. "abababff" .. " for \0079994ffff" .. arg4 .. "\7" .. "abababff" .. "(" .. format("%.f", arg5) .. ") damage" .. " (hp: \0079994ffff" .. arg6 .. "\7" .. "abababff" .. ")" .. " (bt: \0079994ffff" .. arg7 .. "\7abababff)", "purple"
    end,
    _fmt_miss = function(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
        return "  Missed \7ff9494ff" .. arg2:get_name() .. "\7" .. "abababff" .. " in the \7ff9494ff" .. arg3 .. "\7" .. "abababff" .. " due to \7ff9494ff" .. arg4 .. "\7" .. "abababff" .. " (hc: \7ff9494ff" .. format("%.f", arg5) .. "\7" .. "abababff" .. ")" .. " (dmg: \7ff9494ff" .. format("%.f", arg6) .. "\7abababff)", "red"
    end,
    on_aim_ack = function(arg1, arg2)
        local get_result = entity.get(arg2.target)
        if not get_result then
        else
            local v
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            local spread = arg2.spread
            if not spread then
                spread = 0
            end
            local hitlogs = arg1.menu_items.logs.hitlogs
            local get_color_result = hitlogs:get_color()
            local to_hex_result = get_color_result:to_hex()
            if arg2.state ~= v then
                local item = T_.tbl_18[arg2.wanted_hitgroup]
                if not item then
                    item = "body"
                end
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                local _fmt_miss_result = arg1:_fmt_miss(get_result, item, arg2.state, arg2.hitchance, arg2.wanted_damage, arg2.backtrack, spread)
                local hitlogs_2 = arg1.menu_items.notifications.hitlogs
                if hitlogs_2:get() then
                    local notify = arg1.notify
                    notify:push(_fmt_miss_result)
                end
                local hitlogs_3 = arg1.menu_items.logs.hitlogs
                if hitlogs_3:get() then
                    local get_name_result = get_result:get_name()
                    local tostring_result = tostring(arg2.state)
                    local format_2 = format
                    local s = "%.f"
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    local hitchance = arg2.hitchance
                    if not hitchance then
                        hitchance = 0
                    end
                    local text = "\7" .. "abababff" .. "Missed \7" .. "f26b7aff" .. get_name_result .. "\7" .. "abababff" .. " in the \7" .. "f26b7aff" .. item .. "\7" .. "abababff" .. " due to \7" .. "f26b7aff" .. tostring_result .. "\7" .. "abababff" .. " (hc: \7" .. "f26b7aff" .. format_2(s, hitchance) .. "%\7abababff)"
                    local hud_log = arg1.hud_log
                    hud_log:push(text, false, "f26b7aff")
                    print_raw(format("Missed \7d65151ff%s\7abababff's \7d65151ff%s\7abababff due to \7d65151ff%s\7abababff (hc: %.f) (dmg: %.f) (bt: %.f) (spread:\7d65151ff %.2f\194\176\7abababff)", get_result:get_name(), item, arg2.state, arg2.hitchance, arg2.wanted_damage, arg2.backtrack, spread))
                end
            else
                local item_2 = T_.tbl_18[arg2.hitgroup]
                local _fmt_hit_result = arg1:_fmt_hit(get_result, item_2, arg2.damage, arg2.wanted_damage, get_result.m_iHealth, arg2.backtrack, spread)
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                local hitlogs_4 = arg1.menu_items.logs.hitlogs
                if hitlogs_4:get() then
                    local wanted_damage = arg2.wanted_damage
                    if wanted_damage then
                        wanted_damage = arg2.damage
                    end
                    if wanted_damage then
                        wanted_damage = arg2.wanted_damage - arg2.damage >= 1
                    end
                    print_raw(format("Hit \7" .. to_hex_result .. "%s\7" .. "abababff" .. "'s \7" .. to_hex_result .. "%s\7" .. "abababff" .. " for \7" .. to_hex_result .. "%d\7" .. "abababff" .. "(%.f) dmg (hp: %d) (bt:\7" .. to_hex_result .. " %s\7" .. "abababff" .. ") (spread:\7" .. to_hex_result .. " %.2f\194\176\7abababff)", get_result:get_name(), item_2, arg2.damage, arg2.wanted_damage, get_result.m_iHealth, arg2.backtrack, spread))
                    local m_iHealth = get_result.m_iHealth
                    local get_name_result_2 = get_result:get_name()
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    local str_body = item_2
                    if not item_2 then
                        str_body = "body"
                    end
                    local text_2 = "\7" .. "abababff" .. "Hit \7" .. to_hex_result .. get_name_result_2 .. "\7" .. "abababff" .. " in the \7" .. to_hex_result .. str_body .. "\7" .. "abababff" .. " for \7" .. to_hex_result .. arg2.damage .. "\7" .. "abababff" .. " damage (\7" .. to_hex_result .. m_iHealth .. "\7abababff health left)"
                    if not wanted_damage then
                        local hud_log_2 = arg1.hud_log
                        hud_log_2:push(text_2, false, to_hex_result)
                    else
                        local format_3 = format
                        local s_2 = "%.f"
                        local wanted_damage_2 = arg2.wanted_damage
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        if not wanted_damage_2 then
                            wanted_damage_2 = 0
                        end
                        local result = format_3(s_2, wanted_damage_2)
                        local format_4 = format
                        local s_3 = "%.f"
                        local hitchance_2 = arg2.hitchance
                        if not hitchance_2 then
                            hitchance_2 = 0
                        end
                        local text_3 = "\7" .. "f26b7aff" .. "Mismatched " .. "\7" .. "abababff" .. "(damage: \7" .. "f26b7aff" .. result .. "\7" .. "abababff" .. ", hitchance: \7" .. "f26b7aff" .. format_4(s_3, hitchance_2) .. "%\7abababff)"
                        local hud_log_3 = arg1.hud_log
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        hud_log_3:push(text_2, false, to_hex_result, text_3, "f26b7aff")
                        local print_raw_ = print_raw
                        local format_5 = format
                        local s_4 = "\7f26b7affMismatched\7abababff (damage:\7f26b7aff %.f\7abababff, hitchance:\7f26b7aff %.f%%\7abababff)"
                        local wanted_damage_3 = arg2.wanted_damage
                        if not wanted_damage_3 then
                            wanted_damage_3 = 0
                        end
                        local hitchance_3 = arg2.hitchance
                        if not hitchance_3 then
                            hitchance_3 = 0
                        end
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        print_raw_(format_5(s_4, wanted_damage_3, hitchance_3))
                    end
                end
                local hitlogs_5 = arg1.menu_items.notifications.hitlogs
                if hitlogs_5:get() then
                    local notify_2 = arg1.notify
                    notify_2:push(_fmt_hit_result, "purple")
                end
            end
        end
    end,
    on_player_hurt = function(arg1, arg2)
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        local hitlogs = arg1.menu_items.logs.hitlogs
        if not hitlogs:get() then
        else
            local get_local_player_result = entity.get_local_player()
            if not get_local_player_result then
            else
                local get_result = entity.get(arg2.userid, true)
                local get_result_2 = entity.get(arg2.attacker, true)
                if not get_result then
                else
                    if not T_.tbl_18[arg2.hitgroup] then
                    end
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    local dmg_health = arg2.dmg_health
                    local health = arg2.health
                    local hitlogs_2 = arg1.menu_items.logs.hitlogs
                    local get_color_result = hitlogs_2:get_color()
                    local to_hex_result = get_color_result:to_hex()
                    if not (get_result_2 ~= get_local_player_result or get_result == get_local_player_result) then
                        if arg2.weapon == "hegrenade" then
                            local text = "Naded \7" .. to_hex_result .. "%s\7" .. "abababff" .. " (hp:\7" .. to_hex_result .. "%d\7" .. "abababff" .. ") for \7" .. to_hex_result .. "%s"
                            local hud_log = arg1.hud_log
                            hud_log:push(text:format(get_result:get_name(), health, dmg_health), false, to_hex_result)
                            print_raw(text:format(get_result:get_name(), health, dmg_health), "check")
                        else
                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                            if arg2.weapon == "inferno" then
                                local text_2 = "Burned \7" .. to_hex_result .. "%s\7" .. "abababff" .. " (hp:\7" .. to_hex_result .. "%d\7" .. "abababff" .. ") for \7" .. to_hex_result .. "%s"
                                local hud_log_2 = arg1.hud_log
                                hud_log_2:push(text_2:format(get_result:get_name(), health, dmg_health), false, to_hex_result)
                                print_raw(text_2:format(get_result:get_name(), health, dmg_health), "check")
                            end
                        end
                    end
                end
            end
        end
    end,
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    on_item_purchase = function(arg1, arg2)
        local get_result = entity.get(arg2.userid, true)
        if not get_result or not get_result:is_enemy() then
        else
            local get_name_result = get_result:get_name()
            local cond = arg2.weapon == "weapon_unknown"
            if cond then
                cond = "weapon_revolver"
            end
            if not cond then
                cond = arg2.weapon
            end
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            local purchase = arg1.menu_items.logs.purchase
            local get_color_result = purchase:get_color()
            local to_hex_result = get_color_result:to_hex()
            local purchase_2 = arg1.menu_items.logs.purchase
            if purchase_2:get() then
                local hud_log = arg1.hud_log
                local text = "\7" .. to_hex_result .. "%s\7" .. "abababff" .. " bought \7" .. to_hex_result .. "%s"
                hud_log:push(text:format(get_name_result, cond), false, to_hex_result, nil, nil, "cart-shopping")
                local text_2 = "\7" .. "abababff" .. "\7" .. to_hex_result .. " \7" .. to_hex_result .. "%s\7" .. "abababff" .. " bought \7" .. to_hex_result .. "%s"
                print_raw(text_2:format(get_name_result, cond))
            end
        end
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    end,
}
insert = T_.fn_27(T_.fn_28)
T_.fn_27 = insert:struct("visual")
T_.fn_28 = {
    scope_alpha = 0,
    update_cvars = function(arg1)
        local menu_items = arg1.menu_items
        local sv_competitive_minspec = cvar.sv_competitive_minspec
        sv_competitive_minspec:int(0)
        local viewmodel = menu_items.viewmodel
        if viewmodel:get() then
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            local viewmodel_fov = cvar.viewmodel_fov
            local fov = menu_items.viewmodel.fov
            viewmodel_fov:float(fov:get() * 0.1)
            local viewmodel_offset_x = cvar.viewmodel_offset_x
            local x = menu_items.viewmodel.x
            viewmodel_offset_x:float(x:get() * 0.1)
            local viewmodel_offset_y = cvar.viewmodel_offset_y
            local y = menu_items.viewmodel.y
            viewmodel_offset_y:float(y:get() * 0.1)
            local viewmodel_offset_z = cvar.viewmodel_offset_z
            local z = menu_items.viewmodel.z
            viewmodel_offset_z:float(z:get() * 0.1)
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        end
        local aspect_ratio = menu_items.aspect_ratio
        if aspect_ratio:get() then
            local r_aspectratio = cvar.r_aspectratio
            local amount = menu_items.aspect_ratio.amount
            r_aspectratio:float(amount:get() * 0.01)
        end
    end,
    render_damage_indicator = function(arg1)
        local get_local_player_result = entity.get_local_player()
        if not get_local_player_result or not get_local_player_result:is_alive() then
        else
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            local min_dmg = arg1.menu_items.min_dmg
            if not min_dmg:get() then
            else
                local font_ = font
                local cond = font == "Small"
                if cond then
                    cond = 2
                end
                if not cond then
                    cond = font_ == "Bold"
                    if cond then
                        cond = 4
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    end
                end
                if not cond then
                end
                local screen_size_result = render.screen_size()
                local min_dmg_2 = tbl_19.rage.min_dmg
                local tostring_result = tostring(min_dmg_2:get())
                local text = render.text
                local vector_result = vector(screen_size_result.x / 2 + 20, screen_size_result.y * 0.45)
                local color = arg1.menu_items.min_dmg.color
                text(2, vector_result, color:get_color(), "cs", tostring_result)
            end
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        end
    end,
    render_scope = function(arg1)
        local menu_items = arg1.menu_items
        local customscope = menu_items.customscope
        if customscope:get() then
            local get_local_player_result = entity.get_local_player()
            if not get_local_player_result or not get_local_player_result:is_alive() then
                arg1.scope_alpha = 0
            else
                local cond = get_local_player_result.m_bIsScoped == true
                local scope_alpha = arg1.scope_alpha
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                local n = cond
                if cond then
                    n = 1
                end
                if not n then
                    n = 0
                end
                local clamp_result = math.clamp(scope_alpha + (n - arg1.scope_alpha) * 0.025, 0, 1)
                local n_2 = clamp_result
                if clamp_result <= 0.001 then
                    n_2 = 0
                end
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                arg1.scope_alpha = n_2
                if n_2 == 0 then
                else
                    local screen_size_result = render.screen_size()
                    if not screen_size_result then
                    else
                        local result = floor(screen_size_result.x * 0.5 + 0.5)
                        local result_2 = floor(screen_size_result.y * 0.5 + 0.5)
                        local gap = menu_items.customscope.gap
                        local get_result = gap:get()
                        local rotate = menu_items.customscope.rotate
                        local get_result_2 = rotate:get()
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        if get_result_2 then
                            get_result = max(get_result, 20)
                        end
                        local result_3 = floor(get_result * screen_size_result.y / 1080)
                        local line = menu_items.customscope.line
                        local result_4 = floor(line:get() * 5 * screen_size_result.y / 1080)
                        if result_4 < result_3 + 1 then
                            result_4 = result_3 + 1
                        end
                        local fn = function(arg1)
                            local clamp_result = math.clamp(arg1, 0, 1)
                            return clamp_result * clamp_result * (3 - clamp_result * 2)
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        end
                        local fn_2 = function(arg1, arg2)
                            local result = floor(arg1 * arg2 + 0.5)
                            local cond = result < 0
                            if cond then
                                cond = 0
                            end
                            if not cond then
                                cond = result
                            end
                            return cond
                        end
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        local v = fn_2
                        local result_5 = fn(math.clamp(n_2 * 1.12, 0, 1))
                        local result_6 = fn(math.clamp((n_2 - 0.14) / 0.86, 0, 1))
                        local result_7 = max(result_5, result_6)
                        local result_8 = fn_2(result_3, 0.1 + result_5 * 0.9)
                        local result_9 = fn_2(result_4, 0.1 + result_5 * 0.9)
                        if result_9 < result_8 + 1 then
                            result_9 = result_8 + 1
                        end
                        local result_10 = v(result_3, 0.1 + result_6 * 0.9)
                        local result_11 = v(result_4, 0.1 + result_6 * 0.9)
                        if result_11 < result_10 + 1 then
                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                            result_11 = result_10 + 1
                        end
                        local start_fade = menu_items.customscope.start_fade
                        local clamp_result_2 = math.clamp(start_fade:get() * 0.02, 0, 1)
                        local color = menu_items.customscope.color
                        local get_color_result = color:get_color()
                        local clone_result = get_color_result:clone()
                        clone_result.a = clone_result.a * result_7
                        local clone_result_2 = get_color_result:clone()
                        clone_result_2.a = 0
                        if get_result_2 then
                            render.push_rotation(45, screen_size_result / 2 + 1)
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        end
                        local num = result_9 - result_8
                        if 0 < num then
                            local num_2 = result_2 - result_8 + 1 - num * clamp_result_2 * 0.5
                            render.gradient(vector(result, result_2 - result_9 + 1), vector(result + 1, num_2), clone_result_2, clone_result_2, clone_result, clone_result)
                            render.gradient(vector(result, num_2), vector(result + 1, result_2 - result_8 + 1), clone_result, clone_result, clone_result_2, clone_result_2)
                            local num_3 = result_2 + result_8 + num * clamp_result_2 * 0.5
                            render.gradient(vector(result, result_2 + result_8), vector(result + 1, num_3), clone_result_2, clone_result_2, clone_result, clone_result)
                            render.gradient(vector(result, num_3), vector(result + 1, result_2 + result_9), clone_result, clone_result, clone_result_2, clone_result_2)
                        end
                        local num_4 = result_11 - result_10
                        if 0 < num_4 then
                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                            local num_5 = result - result_10 + 1 - num_4 * clamp_result_2 * 0.5
                            render.gradient(vector(result - result_11 + 1, result_2), vector(num_5, result_2 + 1), clone_result_2, clone_result, clone_result_2, clone_result)
                            render.gradient(vector(num_5, result_2), vector(result - result_10 + 1, result_2 + 1), clone_result, clone_result_2, clone_result, clone_result_2)
                            local num_6 = result + result_10 + num_4 * clamp_result_2 * 0.5
                            render.gradient(vector(result + result_10, result_2), vector(num_6, result_2 + 1), clone_result_2, clone_result, clone_result_2, clone_result)
                            render.gradient(vector(num_6, result_2), vector(result + result_11, result_2 + 1), clone_result, clone_result_2, clone_result, clone_result_2)
                        end
                        if get_result_2 then
                            render.pop_rotation()
                        end
                    end
                end
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            end
        else
            arg1.scope_alpha = 0
        end
    end,
}
insert = T_.fn_27(T_.fn_28)
T_.fn_27 = insert:struct("defensive")
T_.fn_28 = {
    max_tickbase = 0,
    ticks_left = 0,
    on_createmove = function(arg1, arg2)
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        local player = entity.get_local_player()
        if not player or not player:is_alive() then return end
        local m_nTickBase = player.m_nTickBase
        if type(m_nTickBase) ~= "number" then return end
        if 64 < abs(m_nTickBase - arg1.max_tickbase) then
            arg1.max_tickbase = 0
        end
        if arg1.max_tickbase < m_nTickBase then
            arg1.max_tickbase = m_nTickBase
            arg1.ticks_left = 0
        else
            if m_nTickBase < arg1.max_tickbase then
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                arg1.ticks_left = T_.fn_33(arg1.max_tickbase - m_nTickBase - 1, 0, 14)
            end
        end
    end,
}
insert = T_.fn_27(T_.fn_28)
T_.fn_27 = insert:struct("advanced_legs")
T_.fn_28 = {
    has_hist = false,
    has_bones = false,
    frame_ready = false,
    att_count = 0,
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    cj_end = 0,
    cj_duck_was = false,
    cj_active = false,
    leg_on = false,
}
insert = { ents = {}, n = 0, owner = 0, active = 0 }
T_.fn_28.wep_cache = insert
T_.fn_28.setup = function(arg1)
    if not arg1.menu_items or not arg1.menu_items.jitter_legs then
    else
        local fn = function(arg1_2)
            arg1:on_createmove(arg1_2)
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        end
        local fn_2 = function()
            arg1:on_post_anim()
        end
        local fn_3 = function()
            arg1:on_pre_render()
        end
        local fn_4 = function()
            arg1:reset_state()
        end
        local jitter_legs = arg1.menu_items.jitter_legs
        jitter_legs:set_callback(function(arg1_2)
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            if not arg1_2:get() then
                local createmove = events.createmove
                createmove:unset(fn)
                local post_update_clientside_animation = events.post_update_clientside_animation
                post_update_clientside_animation:unset(fn_2)
                local pre_render = events.pre_render
                pre_render:unset(fn_3)
                local shutdown = events.shutdown
                shutdown:unset(fn_4)
                arg1:reset_state()
            else
                local createmove_2 = events.createmove
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                createmove_2:set(fn)
                local post_update_clientside_animation_2 = events.post_update_clientside_animation
                post_update_clientside_animation_2:set(fn_2)
                local pre_render_2 = events.pre_render
                pre_render_2:set(fn_3)
                local shutdown_2 = events.shutdown
                shutdown_2:set(fn_4)
            end
        end, true)
    end
end
T_.fn_28.check_state = function(arg1)
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    local v
    local get_local_player_result = entity.get_local_player()
    if get_local_player_result == v or not get_local_player_result:is_alive() then
        arg1:reset_state()
        return nil
    else
        return get_local_player_result
    end
end
T_.fn_28.set_leg = function(arg1, arg2)
    local v
    if tbl_19.aa.legs ~= v then
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        if arg2 ~= v then
            if not arg1.leg_on or arg1.last_leg_val ~= arg2 then
                arg1.leg_on = pcall(tbl_19.aa.legs.override, tbl_19.aa.legs, arg2)
                arg1.last_leg_val = arg2
            end
        else
            if arg1.leg_on then
                pcall(tbl_19.aa.legs.override, tbl_19.aa.legs)
                arg1.leg_on = false
            end
        end
    end
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
end
T_.fn_28.clear_cj = function(arg1)
    if arg1.cj_active then
        arg1:set_leg(nil)
        arg1.cj_active = false
    end
    arg1.cj_duck_was = false
    arg1.cj_end = 0
end
T_.fn_28.reset_state = function(arg1)
    arg1.has_hist = false
    arg1.has_bones = false
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    arg1.frame_ready = false
    arg1.att_count = 0
    arg1:clear_cj()
    arg1:set_leg(nil)
    local tbl = { ents = {}, n = 0, owner = 0, active = 0 }
    arg1.wep_cache = tbl
end
T_.fn_28.ent_ptr = function(arg1, arg2)
    return cast("uintptr_t", arg2[0])
end
T_.fn_28.get_attachments = function(arg1, arg2)
    local result = cast("utlvec_t*", arg2 + tbl_11.ATTACHMENTS)
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    local size = result.size
    if size <= 0 or 128 < size then
        return nil, 0
    else
        if result.alloc < size or 256 < result.alloc then
            return nil, 0
        else
            local v
            local mem = result.mem
            if mem == v or mem == T_.fn_26.NULL or mem ~= result.elems then
                return nil, 0
            else
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                return cast("attach_t*", mem), size
            end
        end
    end
end
T_.fn_28.inval_ent = function(arg1, arg2)
    local v
    if arg2 ~= v then
        local ent_ptr_result = arg1:ent_ptr(arg2)
        if ent_ptr_result == 0 then
        else
            if not result_12 then
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                local result = cast("int*", ent_ptr_result + tbl_11.EFLAGS)
                result[0] = bor(result[0], T_.lshift_result)
            else
                pcall(result_12, cast("void*", ent_ptr_result), 8)
            end
        end
    end
end
T_.fn_28.rebuild_attachment_data = function(arg1, arg2)
    local v
    if T_.result_11 == v or T_.num_5 == v then
        return false
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    else
        local item = cast("void**", arg2 + T_.num_5)[0]
        if item == v or item == T_.fn_26.NULL then
            return false
        else
            pcall(T_.result_11, cast("void*", arg2), item)
            return true
        end
    end
end
T_.fn_28.exploit_active = function(arg1)
    local v
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    if rage == v or rage.exploit == v then
        return false
    else
        local pcall_result, pcall_result_2 = pcall(rage.exploit.get, rage.exploit)
        local cond = pcall_result
        if pcall_result then
            cond = type(pcall_result_2) == "number"
        end
        if cond then
            cond = pcall_result_2 > 0
        end
        return cond
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    end
end
T_.fn_28.apply_ground_legs = function(arg1, arg2, arg3)
    if not arg3 then
        arg1:set_leg(nil)
    else
        local jitter_legs_off1 = arg1.menu_items.jitter_legs_off1
        if not jitter_legs_off1:get() then
        end
        local jitter_legs_off2 = arg1.menu_items.jitter_legs_off2
        if not jitter_legs_off2:get() then
        end
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        arg2.m_flPoseParameter[utils.random_float(0, 1)] = utils.random_float(0, 3)
        arg1:set_leg("Sliding")
    end
end
T_.fn_28.apply_crouch_jitter = function(arg1, arg2, arg3)
    if not arg3 then
        arg1:clear_cj()
    else
        local m_fFlags = arg2.m_fFlags
        if type(m_fFlags) == "number" and band(m_fFlags, 1) ~= 0 then
            local tickcount = globals.tickcount
            if arg1.cj_end < tickcount then
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                if arg1.cj_active then
                    arg1:set_leg(nil)
                    arg1.cj_active = false
                end
            else
                arg1:set_leg("Sliding")
                arg1.cj_active = true
                local m_flPoseParameter = arg2.m_flPoseParameter
                local cond = tickcount % 4 > 1
                if cond then
                    cond = 0
                end
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                if not cond then
                    cond = 1
                end
                m_flPoseParameter[1] = cond
            end
        else
            if arg1.cj_active then
                arg1:set_leg(nil)
                arg1.cj_active = false
            end
        end
    end
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
end
T_.fn_28.apply_pose = function(arg1, arg2, arg3)
    local m_fFlags = arg2.m_fFlags
    if type(m_fFlags) == "number" and band(m_fFlags, 1) ~= 0 then
        arg1:apply_ground_legs(arg2, arg3)
    end
    arg1:apply_crouch_jitter(arg2, arg3)
end
T_.fn_28.on_pre_render = function(arg1)
    if not arg1:check_state() then
    else
        arg1.frame_ready = true
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    end
end
T_.fn_28.is_valid_ent = function(arg1, arg2)
    local v
    if arg2 ~= v then
        local pcall_result, pcall_result_2 = pcall(arg1.ent_ptr, arg1, arg2)
        local cond = pcall_result
        if pcall_result then
            cond = pcall_result_2 ~= v
        end
        if cond then
            cond = pcall_result_2 ~= 0
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        end
        return cond
    else
        return false
    end
end
T_.fn_28.refresh_wep_cache = function(arg1, arg2)
    arg1.wep_cache.n = 0
    arg1.wep_cache.owner = arg2:get_index()
    local get_player_weapon_result = arg2:get_player_weapon(true)
    if type(get_player_weapon_result) == "table" then
        for key, value in ipairs(get_player_weapon_result) do
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            if not (not value or not arg1:is_valid_ent(value)) then
                local get_weapon_info_result = value:get_weapon_info()
                if not (not get_weapon_info_result or get_weapon_info_result.weapon_type == 9) then
                    arg1.wep_cache.n = arg1.wep_cache.n + 1
                    arg1.wep_cache.ents[arg1.wep_cache.n] = value
                    pcall(function()
                        local tonumber_result = tonumber(value.m_hWeaponWorldModel)
                        if not tonumber_result then
                            tonumber_result = 0
                        end
                        if tonumber_result ~= 0 then
                            local get_result = entity.get(band(tonumber_result, 2047))
                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                            if not (not get_result or not arg1:is_valid_ent(get_result)) then
                                arg1.wep_cache.n = arg1.wep_cache.n + 1
                                arg1.wep_cache.ents[arg1.wep_cache.n] = get_result
                            end
                        end
                    end)
                end
            end
        end
    end
end
T_.fn_28.mark_dirty = function(arg1, arg2)
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    if not arg1:is_valid_ent(arg2) then
    else
        local pcall_result, pcall_result_2 = pcall(arg1.ent_ptr, arg1, arg2)
        if not pcall_result or pcall_result_2 == 0 then
        else
            local result = cast("int*", pcall_result_2 + tbl_11.EFLAGS)
            result[0] = bor(result[0], T_.lshift_result)
        end
    end
end
T_.fn_28.inval_local_player = function(arg1, arg2)
    local ent_ptr_result = arg1:ent_ptr(arg2)
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    if ent_ptr_result == 0 then
    else
        if not result_12 then
            arg1:mark_dirty(arg2)
        else
            pcall(result_12, cast("void*", ent_ptr_result), 8)
        end
    end
end
T_.fn_28.inval_weapons = function(arg1, arg2)
    if arg1.wep_cache.owner ~= arg2:get_index() then
        arg1:refresh_wep_cache(arg2)
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    end
    local flag = false
    local n = arg1.wep_cache.n
    for i = 1, n do
        local item = arg1.wep_cache.ents[i]
        if not arg1:is_valid_ent(item) then
            flag = true
        else
            arg1:inval_ent(item)
        end
    end
    if flag then
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        arg1.wep_cache.owner = 0
    end
end
T_.fn_28.on_createmove = function(arg1, arg2)
    local check_state_result = arg1:check_state()
    if check_state_result then
        local jitter_legs = arg1.menu_items.jitter_legs
        local get_result = jitter_legs:get()
        if get_result then
            get_result = not arg2.in_jump
        end
        if get_result then
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            local exploit = rage.exploit
            get_result = exploit:get() < 1
        end
        if get_result then
            if arg1:exploit_active() then
                arg1:apply_pose(check_state_result, get_result)
            else
                local choked_commands = arg2.choked_commands
                if not choked_commands then
                    choked_commands = globals.choked_commands
                end
                if not choked_commands then
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    choked_commands = 0
                end
                local get_player_weapon_result = check_state_result:get_player_weapon()
                local get_index_result = get_player_weapon_result
                if get_player_weapon_result then
                    get_index_result = get_player_weapon_result:get_index()
                end
                if not get_index_result then
                    get_index_result = 0
                end
                if get_index_result ~= arg1.wep_cache.active then
                    arg1.wep_cache.active = get_index_result
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    arg1.wep_cache.owner = 0
                end
                local m_bDucking = check_state_result.m_bDucking
                if not m_bDucking then
                    m_bDucking = check_state_result.m_bDucked
                end
                if not m_bDucking then
                    m_bDucking = type(check_state_result.m_flDuckAmount) == "number"
                    if m_bDucking then
                        m_bDucking = check_state_result.m_flDuckAmount > 0.35
                    end
                end
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                if not m_bDucking then
                    m_bDucking = arg2.in_duck == true
                end
                if not m_bDucking then
                    m_bDucking = type(arg2.in_duck) == "number"
                    if m_bDucking then
                        m_bDucking = arg2.in_duck ~= 0
                    end
                end
                if not m_bDucking then
                    m_bDucking = type(arg2.buttons) == "number"
                    if m_bDucking then
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        m_bDucking = band(arg2.buttons, 4) ~= 0
                    end
                end
                if m_bDucking and not arg1.cj_duck_was then
                    arg1.cj_end = globals.tickcount + max(1, 14 - choked_commands)
                end
                arg1.cj_duck_was = m_bDucking
                if not arg1.frame_ready or not T_.fn_30() then
                    arg1:apply_pose(check_state_result, get_result)
                    arg1:reset_state()
                else
                    local ent_ptr_result = arg1:ent_ptr(check_state_result)
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    local result = cast("void*", ent_ptr_result)
                    local item = cast("uintptr_t*", ent_ptr_result + tbl_11.ANIM_LAYERS)[0]
                    local item_2 = cast("uintptr_t*", ent_ptr_result + tbl_11.ANIM_STATE)[0]
                    if ent_ptr_result == 0 or item == 0 or item_2 == 0 then
                        arg1:apply_pose(check_state_result, get_result)
                        arg1:reset_state()
                    else
                        local v_3
                        local result_2 = cast("void*", item)
                        local result_3 = cast("float*", ent_ptr_result + tbl_11.RENDER_ANGLES)
                        local result_4 = cast("float*", ent_ptr_result + tbl_11.POSE_PARAMS)
                        local result_5 = cast("float*", item_2 + tbl_11.AIM_ANGLES)
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        local result_6 = cast("float*", item_2 + tbl_11.FEET_YAW)
                        local result_7 = cast("int*", ent_ptr_result + tbl_11.EFFECTS)
                        local max_2 = max
                        local n = choked_commands
                        if not choked_commands then
                            n = 0
                        end
                        if max_2(n, 0) == 0 then
                            local result_11 = result_8(result)
                            if result_11 ~= v_3 and result_11 ~= T_.fn_26.NULL then
                                T_.copy(v_38.abs, result_11, 12)
                            end
                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                            T_.copy(v_38.layers, result_2, 728)
                            T_.copy(v_38.pose, result_4, 96)
                            T_.copy(v_38.aim, result_5, 8)
                            T_.copy(v_38.feet, result_6, 4)
                            arg1.has_hist = true
                        end
                        if arg1.has_hist then
                            local result_12 = result_8(result)
                            if result_12 == v_3 or result_12 == T_.fn_26.NULL then
                                arg1:apply_pose(check_state_result, get_result)
                            else
                                T_.copy(T_.result_13.abs, result_12, 12)
                                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                T_.copy(T_.result_13.render, result_3, 8)
                                T_.copy(T_.result_13.layers, result_2, 728)
                                T_.copy(T_.result_13.pose, result_4, 96)
                                T_.copy(T_.result_13.feet, result_6, 4)
                                T_.new_result_3[1] = v_38.feet[0]
                                pcall(result_9, result, T_.new_result_3)
                                result_3[1] = v_38.aim[0]
                                T_.copy(result_2, v_38.layers, 728)
                                T_.copy(result_4, v_38.pose, 96)
                                T_.copy(result_6, v_38.feet, 4)
                                arg1:apply_pose(check_state_result, get_result)
                                local item_3 = result_7[0]
                                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                result_7[0] = bor(item_3, 8)
                                local m_flSimulationTime = check_state_result.m_flSimulationTime
                                local flag = false
                                if type(m_flSimulationTime) == "number" then
                                    local pcall_result, pcall_result_2 = pcall(result_10, cast("void*", ent_ptr_result + 4), T_.new_result_4, 128, 524032, m_flSimulationTime)
                                    local cond = pcall_result
                                    if pcall_result then
                                        cond = pcall_result_2 == true
                                    end
                                    flag = cond
                                end
                                result_7[0] = item_3
                                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                arg1.has_bones = flag
                                pcall(result_9, result, T_.result_13.abs)
                                T_.copy(result_3, T_.result_13.render, 8)
                                T_.copy(result_2, T_.result_13.layers, 728)
                                T_.copy(result_4, T_.result_13.pose, 96)
                                T_.copy(result_6, T_.result_13.feet, 4)
                                arg1.att_count = 0
                                if arg1.has_bones then
                                    local get_origin_result = check_state_result:get_origin()
                                    local n_2 = 1
                                    local num = min(128, cast("int*", ent_ptr_result + tbl_11.BONE_COUNT)[0]) - 1
                                    local num_2 = 0 - 1
                                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                    while true do
                                        local v
                                        num_2 = num_2 + n_2
                                        if n_2 > 0 then
                                            if num_2 <= num then
                                                v = num_2
                                            else
                                                break
                                            end
                                        else
                                            if num_2 >= num then
                                                v = num_2
                                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                            else
                                                break
                                            end
                                        end
                                        local m = T_.new_result_4[v].m
                                        m[0][3] = m[0][3] - get_origin_result.x
                                        m[1][3] = m[1][3] - get_origin_result.y
                                        m[2][3] = m[2][3] - get_origin_result.z
                                    end
                                    local get_attachments_result, get_attachments_result_2 = arg1:get_attachments(ent_ptr_result)
                                    if get_attachments_result and 0 < get_attachments_result_2 then
                                        arg1.att_count = get_attachments_result_2
                                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                        local n_3 = 1
                                        local num_3 = get_attachments_result_2 - 1
                                        local num_4 = 0 - 1
                                        while true do
                                            local v_2
                                            num_4 = num_4 + n_3
                                            if n_3 > 0 then
                                                if num_4 <= num_3 then
                                                    v_2 = num_4
                                                else
                                                    break
                                                end
                                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                            else
                                                if num_4 >= num_3 then
                                                    v_2 = num_4
                                                else
                                                    break
                                                end
                                            end
                                            T_.copy(T_.new_result_5[v_2].to_world, get_attachments_result[v_2].to_world, T_.sizeof_result)
                                            T_.copy(T_.new_result_5[v_2].ang, get_attachments_result[v_2].ang, T_.sizeof_result_2)
                                            T_.copy(T_.new_result_5[v_2].vel, get_attachments_result[v_2].vel, T_.sizeof_result_2)
                                        end
                                    end
                                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                end
                                arg1:apply_pose(check_state_result, get_result)
                            end
                        else
                            arg1:apply_pose(check_state_result, get_result)
                        end
                    end
                end
            end
        else
            if arg1.frame_ready or arg1.cj_active or arg1.leg_on then
                arg1:reset_state()
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            end
        end
    end
end
T_.fn_28.on_post_anim = function(arg1)
    local check_state_result = arg1:check_state()
    if check_state_result then
        local jitter_legs = arg1.menu_items.jitter_legs
        local get_result = jitter_legs:get()
        if get_result then
            if not arg1:exploit_active() then
                local ent_ptr_result = arg1:ent_ptr(check_state_result)
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                if ent_ptr_result ~= 0 then
                    local v_3
                    local item = cast("mat34_t**", ent_ptr_result + tbl_11.BONE_CACHE)[0]
                    if item == v_3 or item == T_.fn_26.NULL then
                    else
                        local result = min(128, cast("int*", ent_ptr_result + tbl_11.BONE_COUNT)[0])
                        if result > 0 and T_.fn_30() then
                            arg1:apply_crouch_jitter(check_state_result, get_result)
                            local choked_commands = globals.choked_commands
                            if type(choked_commands) == "number" and choked_commands ~= 0 then
                                if arg1.frame_ready and arg1.has_hist and arg1.has_bones then
                                    local get_origin_result = check_state_result:get_origin()
                                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                    T_.copy(item, T_.new_result_4, result * 48)
                                    local n = 1
                                    local num = result - 1
                                    local num_2 = 0 - 1
                                    while true do
                                        local v
                                        num_2 = num_2 + n
                                        if n > 0 then
                                            if num_2 <= num then
                                                v = num_2
                                            else
                                                break
                                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                            end
                                        else
                                            if num_2 >= num then
                                                v = num_2
                                            else
                                                break
                                            end
                                        end
                                        local m = item[v].m
                                        m[0][3] = m[0][3] + get_origin_result.x
                                        m[1][3] = m[1][3] + get_origin_result.y
                                        m[2][3] = m[2][3] + get_origin_result.z
                                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                    end
                                    if not (arg1:rebuild_attachment_data(ent_ptr_result) or 0 >= arg1.att_count) then
                                        local get_attachments_result, get_attachments_result_2 = arg1:get_attachments(ent_ptr_result)
                                        if not (not get_attachments_result or 0 >= get_attachments_result_2) then
                                            local n_2 = 1
                                            local num_3 = min(arg1.att_count, get_attachments_result_2) - 1
                                            local num_4 = 0 - 1
                                            while true do
                                                local v_2
                                                num_4 = num_4 + n_2
                                                if n_2 > 0 then
                                                    if num_4 <= num_3 then
                                                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                                        v_2 = num_4
                                                    else
                                                        break
                                                    end
                                                else
                                                    if num_4 >= num_3 then
                                                        v_2 = num_4
                                                    else
                                                        break
                                                    end
                                                end
                                                T_.copy(get_attachments_result[v_2].to_world, T_.new_result_5[v_2].to_world, T_.sizeof_result)
                                                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                                T_.copy(get_attachments_result[v_2].ang, T_.new_result_5[v_2].ang, T_.sizeof_result_2)
                                                T_.copy(get_attachments_result[v_2].vel, T_.new_result_5[v_2].vel, T_.sizeof_result_2)
                                            end
                                        end
                                    end
                                    arg1:inval_weapons(check_state_result)
                                end
                            end
                        end
                    end
                else
                    arg1:reset_state()
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                end
            else
                arg1:apply_pose(check_state_result, get_result)
            end
        else
            if not (not arg1.frame_ready and not arg1.cj_active and not arg1.leg_on) then
                arg1:reset_state()
            end
        end
    end
end
T_.fn_26 = T_.fn_27(T_.fn_28)
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
T_.fn_27 = T_.fn_26:struct("animations")
T_.fn_26 = {
    smooth_pose = {},
    smooth_layers = {},
    on_post_anim = function(self)
        local me = entity.get_local_player()
        if not me or not me:is_alive() or not self.menu_items then return end
        local settings = self.menu_items
        local poses = me.m_flPoseParameter
        if poses then
            local fall = settings.anim_fall
            local slide = settings.anim_slide
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            if fall then
                pcall(function() poses[6] = (tonumber(fall:get()) or 50) / 100 end)
            end
            if slide then
                pcall(function() poses[0] = (tonumber(slide:get()) or 50) / 100 end)
            end
            local interpolate = settings.interpolating
            if interpolate and interpolate:get() then
                local weight = math.min(1, math.max(0, (tonumber(globals.frametime) or 0.015) * 12))
                for i = 0, 12 do
                    pcall(function()
                        local current = poses[i]
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        if type(current) == "number" then
                            self.smooth_pose[i] = self.smooth_pose[i] and (self.smooth_pose[i] + (current - self.smooth_pose[i]) * weight) or current
                            poses[i] = self.smooth_pose[i]
                        end
                    end)
                end
            end
        end
        local lean = settings.anim_lean
        if lean and type(me.get_anim_overlay) == "function" then
            local value = math.min(1, math.max(0, (tonumber(lean:get()) or 0) / 100))
            pcall(function()
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                local overlay = me:get_anim_overlay(12)
                if overlay then overlay.weight = value end
            end)
        end
    end,
}
T_.fn_28 = T_.fn_27(T_.fn_26)
T_.fn_26 = T_.fn_28:struct("movement")
T_.fn_27 = {
    fall_state = false,
    ladder_status = false,
    left_ladder = true,
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    ladder_ticks = 0,
    ladder_ticks2 = 0,
    debug_lines = {},
    post_exit_shift_ticks = 0,
    post_exit_jump_suppress_ticks = 0,
    post_exit_stop_ticks = 0,
    pre_exit_brake_expire_command_number = 0,
    shift_hold_armed = false,
    shift_hold_exit_tick = 0,
    shift_hold_predict_ticks = 0,
    shift_hold_expire_command_number = 0,
    ladder_lowest_origin_z = assert_result,
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    previously_climbing = false,
    locked_pitch = assert_result,
    locked_yaw = assert_result,
    setup = function(arg1)
        local fn = function(arg1_2)
            arg1:unlock_fakeduck_speed(arg1_2)
        end
        local unlock_fakeduck_speed = arg1.menu_items.unlock_fakeduck_speed
        unlock_fakeduck_speed:set_callback(function(arg1)
            if not arg1:get() then
                local createmove_run = events.createmove_run
                createmove_run:unset(fn)
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            else
                local createmove_run_2 = events.createmove_run
                createmove_run_2:set(fn)
            end
        end, true)
    end,
    _trace_fall = function(arg1, arg2, arg3)
        local get_origin_result = arg2:get_origin()
        local x = get_origin_result.x
        local y = get_origin_result.y
        local z = get_origin_result.z
        local num = T_.num_6 / 8 + 0
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        local num_2 = T_.num_6 + 0
        local num_3 = 0 - num
        local exit_10 = false
        while true do
            local v
            num_3 = num_3 + num
            if num > 0 then
                if num_3 <= num_2 then
                    v = num_3
                else
                    exit_10 = true
                    break
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                end
            else
                if num_3 >= num_2 then
                    v = num_3
                else
                    exit_10 = true
                    break
                end
            end
            local num_4 = x + T_.cos(v) * 10
            local num_5 = y + sin(v) * 10
            if utils.trace_line(vector(num_4, num_5, z), vector(num_4, num_5, z - arg3), arg2).fraction == 1 then
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            else
                break
            end
        end
        if exit_10 then
            return false
        else
            return true
        end
    end,
    unlock_fakeduck_speed = function(arg1, arg2)
        local fd = tbl_19.rage.fd
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        if fd:get() == false then
        else
            local v
            local get_local_player_result = entity.get_local_player()
            if get_local_player_result ~= v then
                local vector_result = vector(arg2.forwardmove, arg2.sidemove)
                vector_result:normalize()
                if 10 < abs(get_local_player_result.m_vecVelocity.y) then
                    arg2.forwardmove = vector_result.x * 150
                    arg2.sidemove = vector_result.y * 150
                end
            end
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        end
    end,
    on_no_fall_damage = function(arg1, arg2)
        local get_local_player_result = entity.get_local_player()
        if get_local_player_result then
            local no_fall_damage = arg1.menu_items.no_fall_damage
            if not no_fall_damage:get() then
            else
                if -500 > get_local_player_result.m_vecVelocity.z then
                    if arg1:_trace_fall(get_local_player_result, 15) then
                        arg1.fall_state = false
                    else
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        if arg1:_trace_fall(get_local_player_result, 75) then
                            arg1.fall_state = true
                        end
                    end
                    arg2.in_duck = arg1.fall_state
                else
                    arg1.fall_state = false
                end
            end
        end
    end,
    on_createmove_run = function(arg1, arg2)
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        local duck_option = arg1.menu_items.fast_ladder.duck_option
        if duck_option:get() then
            local v
            local get_local_player_result = entity.get_local_player()
            if get_local_player_result and get_local_player_result:is_alive() then
                local cond = get_local_player_result.m_MoveType == 9
                if not (not arg1.previously_climbing or cond) then
                    local shift_hold_armed = arg1.shift_hold_armed
                    local cond_2 = arg2
                    if arg2 then
                        cond_2 = type(arg2.command_number) == "number"
                    end
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    if cond_2 then
                        cond_2 = arg2.command_number
                    end
                    if not cond_2 then
                        cond_2 = 0
                    end
                    local m_vecVelocity = get_local_player_result.m_vecVelocity
                    local cond_3 = m_vecVelocity
                    if m_vecVelocity then
                        cond_3 = type(m_vecVelocity.z) == "number"
                    end
                    if cond_3 then
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        cond_3 = m_vecVelocity.z
                    end
                    if not cond_3 then
                        cond_3 = 0
                    end
                    local get_origin_result = get_local_player_result:get_origin()
                    local cond_4 = get_origin_result
                    if get_origin_result then
                        cond_4 = type(get_origin_result.z) == "number"
                    end
                    if cond_4 then
                        cond_4 = get_origin_result.z
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    end
                    if not cond_4 then
                        cond_4 = nil
                    end
                    local n = 0
                    if not (type(cond_4) ~= "number" or type(arg1.ladder_lowest_origin_z) ~= "number") then
                        n = cond_4 - arg1.ladder_lowest_origin_z
                    end
                    local cond_5 = type(cond_4) == "number"
                    if cond_5 then
                        cond_5 = type(arg1.ladder_lowest_origin_z) == "number"
                    end
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    if cond_5 then
                        cond_5 = n >= 24
                    end
                    if cond_5 then
                        cond_5 = abs(cond_3) <= 45
                    end
                    if not (cond_2 == 0 or arg1.shift_hold_expire_command_number == 0) then
                        shift_hold_armed = cond_2 <= arg1.shift_hold_expire_command_number
                    end
                    if not (not shift_hold_armed or not cond_5) then
                        local pcall_result = pcall(rage.exploit.get, rage.exploit)
                        if pcall_result then
                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                            local exploit = rage.exploit
                            pcall_result = exploit:get() > 0
                        end
                        local tickinterval = globals.tickinterval
                        if type(tickinterval) ~= "number" or 0 >= tickinterval then
                            arg1.post_exit_shift_ticks = 3
                        else
                            local result = floor(0.1 / tickinterval + 0.5)
                            if not pcall_result then
                                result = result + math.clamp(arg1.shift_hold_predict_ticks - 3, 1, 8)
                            end
                            arg1.post_exit_shift_ticks = math.clamp(result, 1, 32)
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        end
                        arg1.post_exit_jump_suppress_ticks = 2
                        if not pcall_result then
                            arg1.post_exit_stop_ticks = 2
                        end
                    end
                end
                arg1.previously_climbing = cond
                if not cond then
                    arg1.shift_hold_armed = false
                    arg1.shift_hold_exit_tick = 0
                    arg1.shift_hold_predict_ticks = 0
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    arg1.shift_hold_expire_command_number = 0
                    arg1.ladder_lowest_origin_z = v
                    arg1.pre_exit_brake_expire_command_number = 0
                end
            else
                arg1.post_exit_shift_ticks = 0
                arg1.post_exit_jump_suppress_ticks = 0
                arg1.post_exit_stop_ticks = 0
                arg1.pre_exit_brake_expire_command_number = 0
                arg1.shift_hold_armed = false
                arg1.shift_hold_exit_tick = 0
                arg1.shift_hold_predict_ticks = 0
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                arg1.shift_hold_expire_command_number = 0
                arg1.ladder_lowest_origin_z = v
                arg1.previously_climbing = false
                arg1.locked_pitch = v
                arg1.locked_yaw = v
            end
        else
            arg1.previously_climbing = false
        end
    end,
    on_fast_ladder = function(arg1, arg2)
        local v_4
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        local get_local_player_result = entity.get_local_player()
        if not get_local_player_result or not get_local_player_result:is_alive() then
            arg1.post_exit_shift_ticks = 0
            arg1.post_exit_jump_suppress_ticks = 0
            arg1.post_exit_stop_ticks = 0
            arg1.pre_exit_brake_expire_command_number = 0
            arg1.shift_hold_armed = false
            arg1.shift_hold_exit_tick = 0
            arg1.shift_hold_predict_ticks = 0
            arg1.shift_hold_expire_command_number = 0
            arg1.ladder_lowest_origin_z = v_4
            arg1.previously_climbing = false
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            arg1.locked_pitch = v_4
            arg1.locked_yaw = v_4
        else
            local fast_ladder = arg1.menu_items.fast_ladder
            if not fast_ladder:get() then
                arg1.post_exit_shift_ticks = 0
                arg1.post_exit_jump_suppress_ticks = 0
                arg1.post_exit_stop_ticks = 0
                arg1.pre_exit_brake_expire_command_number = 0
                arg1.shift_hold_armed = false
                arg1.shift_hold_exit_tick = 0
                arg1.shift_hold_predict_ticks = 0
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                arg1.shift_hold_expire_command_number = 0
                arg1.ladder_lowest_origin_z = v_4
                arg1.previously_climbing = false
                arg1.locked_pitch = v_4
                arg1.locked_yaw = v_4
            else
                local duck_option = arg1.menu_items.fast_ladder.duck_option
                local get_result = duck_option:get()
                if get_local_player_result.m_MoveType == 9 then
                    arg1.post_exit_shift_ticks = 0
                    arg1.post_exit_jump_suppress_ticks = 0
                    arg1.post_exit_stop_ticks = 0
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    local get_origin_result = get_local_player_result:get_origin()
                    if not (not get_origin_result or type(get_origin_result.z) ~= "number" or not (not arg1.ladder_lowest_origin_z or get_origin_result.z < arg1.ladder_lowest_origin_z)) then
                        arg1.ladder_lowest_origin_z = get_origin_result.z
                    end
                    local cond = arg2
                    if arg2 then
                        cond = type(arg2.command_number) == "number"
                    end
                    if cond then
                        cond = arg2.command_number
                    end
                    if not cond then
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        cond = 0
                    end
                    local m_vecVelocity = get_local_player_result.m_vecVelocity
                    local pcall_result = pcall(rage.exploit.get, rage.exploit)
                    if pcall_result then
                        local exploit = rage.exploit
                        pcall_result = exploit:get() > 0
                    end
                    if not get_result then
                        arg1.shift_hold_armed = false
                        arg1.shift_hold_exit_tick = 0
                        arg1.shift_hold_predict_ticks = 0
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        arg1.shift_hold_expire_command_number = 0
                        arg1.pre_exit_brake_expire_command_number = 0
                    else
                        local flag = false
                        local n = 0
                        local n_2 = 0
                        local cond_2 = cond ~= 0
                        if cond_2 then
                            cond_2 = arg1.shift_hold_expire_command_number ~= 0
                        end
                        if cond_2 then
                            cond_2 = cond <= arg1.shift_hold_expire_command_number
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        end
                        local cond_3 = cond ~= 0
                        if cond_3 then
                            cond_3 = arg1.pre_exit_brake_expire_command_number ~= 0
                        end
                        if cond_3 then
                            cond_3 = cond <= arg1.pre_exit_brake_expire_command_number
                        end
                        local cond_4 = m_vecVelocity
                        if m_vecVelocity then
                            cond_4 = type(m_vecVelocity.z) == "number"
                        end
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        if cond_4 then
                            cond_4 = m_vecVelocity.z
                        end
                        if not cond_4 then
                            cond_4 = 0
                        end
                        if 15 < cond_4 then
                            local clamp = math.clamp
                            local cond_5 = arg2
                            if arg2 then
                                cond_5 = type(arg2.choked_commands) == "number"
                            end
                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                            if cond_5 then
                                cond_5 = arg2.choked_commands
                            end
                            if not cond_5 then
                                cond_5 = 0
                            end
                            local result = clamp(cond_5, 0, 62)
                            local result_2 = m_vecVelocity
                            if m_vecVelocity then
                                result_2 = T_.sqrt(m_vecVelocity:lengthsqr())
                            end
                            if not result_2 then
                                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                result_2 = 0
                            end
                            local n_3 = 4
                            if not pcall_result then
                                n_3 = n_3 + math.clamp(result, 0, 6) + math.clamp(floor(result_2 / 120), 0, 4)
                            end
                            n = math.clamp(n_3, 1, 14)
                            local m_vecLadderNormal = get_local_player_result.m_vecLadderNormal
                            if not (not m_vecLadderNormal or 0 >= m_vecLadderNormal:lengthsqr() or not get_origin_result or type(get_origin_result.z) ~= "number") then
                                local m_vecMins = get_local_player_result.m_vecMins
                                local m_vecMaxs = get_local_player_result.m_vecMaxs
                                local fn = function(arg1)
                                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                    local m_vecMins_2 = m_vecMins
                                    if m_vecMins then
                                        m_vecMins_2 = m_vecMaxs
                                    end
                                    if m_vecMins_2 then
                                        m_vecMins_2 = utils.trace_hull(arg1, arg1 - m_vecLadderNormal * 2, m_vecMins, m_vecMaxs, get_local_player_result, 33570827)
                                    end
                                    local cond = m_vecMins_2
                                    if m_vecMins_2 then
                                        cond = type(m_vecMins_2.contents) == "number"
                                    end
                                    if cond then
                                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                        cond = band(m_vecMins_2.contents, 536870912) ~= 0
                                    end
                                    return cond
                                end
                                local v = fn
                                if fn(get_origin_result) then
                                    local v_3
                                    local tickinterval = globals.tickinterval
                                    if type(tickinterval) ~= "number" or tickinterval <= 0 then
                                        tickinterval = 0.015625
                                    end
                                    local n_4 = 1
                                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                    local v_2 = n
                                    local num = 1 - 1
                                    local exit_11 = false
                                    while true do
                                        num = num + n_4
                                        if n_4 > 0 then
                                            if num <= v_2 then
                                                v_3 = num
                                            else
                                                break
                                            end
                                        else
                                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                            if num >= v_2 then
                                                v_3 = num
                                            else
                                                break
                                            end
                                        end
                                        local num_2 = get_origin_result + m_vecVelocity * (tickinterval * v_3)
                                        if type(num_2.z) ~= "number" or get_origin_result.z + 1.5 > num_2.z or v(num_2) then
                                        else
                                            exit_11 = true
                                            break
                                        end
                                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                    end
                                    if exit_11 then
                                        flag = true
                                        n_2 = v_3
                                        n = v_3
                                    end
                                else
                                    flag = true
                                    n_2 = 1
                                end
                            end
                        end
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        if not flag then
                            if not cond_2 and not cond_3 then
                                arg1.shift_hold_exit_tick = 0
                                arg1.shift_hold_armed = false
                                arg1.shift_hold_predict_ticks = 0
                                arg1.shift_hold_expire_command_number = 0
                                arg1.pre_exit_brake_expire_command_number = 0
                            else
                                arg1.shift_hold_armed = true
                                arg1.shift_hold_exit_tick = 0
                            end
                        else
                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                            arg1.shift_hold_armed = true
                            arg1.shift_hold_exit_tick = n_2
                            arg1.shift_hold_predict_ticks = n
                            if 0 < n_2 and n_2 <= 2 then
                                arg1.pre_exit_brake_expire_command_number = max(arg1.pre_exit_brake_expire_command_number, cond + max(n + 14, 4))
                            end
                            if cond == 0 then
                                arg1.shift_hold_expire_command_number = 0
                            else
                                arg1.shift_hold_expire_command_number = max(arg1.shift_hold_expire_command_number, cond + n + 2)
                            end
                        end
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    end
                    local cond_6 = cond ~= 0
                    if cond_6 then
                        cond_6 = arg1.pre_exit_brake_expire_command_number ~= 0
                    end
                    if cond_6 then
                        cond_6 = cond <= arg1.pre_exit_brake_expire_command_number
                    end
                    if not cond_6 and cond ~= 0 then
                        arg1.pre_exit_brake_expire_command_number = 0
                    end
                    local cond_7 = cond_6
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    if not cond_6 then
                        cond_7 = arg1.shift_hold_exit_tick > 0
                        if cond_7 then
                            cond_7 = arg1.shift_hold_exit_tick <= 1
                        end
                    end
                    local get_player_weapon_result = get_local_player_result:get_player_weapon()
                    if get_player_weapon_result and (not get_player_weapon_result.m_fThrowTime or get_player_weapon_result.m_fThrowTime == 0 or not get_player_weapon_result:get_weapon_info() or get_player_weapon_result:get_weapon_info().weapon_type ~= 9) then
                        if cond_7 then
                            arg2.in_speed = 1
                        end
                        if arg2.view_angles then
                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                            arg2.view_angles.y = floor(arg2.view_angles.y + 0.5)
                        end
                        local m_vecLadderNormal_2 = get_local_player_result.m_vecLadderNormal
                        if not m_vecLadderNormal_2 or m_vecLadderNormal_2:lengthsqr() == 0 then
                        else
                            local camera_angles_result = render.camera_angles()
                            if camera_angles_result then
                                local angles_result = m_vecLadderNormal_2:angles()
                                local normalize_yaw_result = math.normalize_yaw(angles_result.y - camera_angles_result.y + 180)
                                local clamp_result = math.clamp(angles_result.x - camera_angles_result.x, -89, 89)
                                local result_3 = abs(normalize_yaw_result)
                                local n_5 = -90
                                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                local cond_8 = arg2.in_back == 1
                                if not cond_8 then
                                    cond_8 = arg2.in_back == true
                                end
                                local cond_9 = arg2.in_forward == 1
                                if not cond_9 then
                                    cond_9 = arg2.in_forward == true
                                end
                                local cond_10 = arg2.in_moveleft == 1
                                if not cond_10 then
                                    cond_10 = arg2.in_moveleft == true
                                end
                                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                local cond_11 = arg2.in_moveright == 1
                                if not cond_11 then
                                    cond_11 = arg2.in_moveright == true
                                end
                                local cond_12 = type(arg2.forwardmove) == "number"
                                if cond_12 then
                                    cond_12 = arg2.forwardmove ~= 0
                                end
                                if cond_12 then
                                    cond_12 = arg2.forwardmove
                                end
                                if not cond_12 then
                                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                    cond_12 = cond_9
                                    if cond_9 then
                                        cond_12 = not cond_8
                                    end
                                    if cond_12 then
                                        cond_12 = 1
                                    end
                                    if not cond_12 then
                                        cond_12 = cond_8
                                        if cond_8 then
                                            cond_12 = not cond_9
                                        end
                                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                        if cond_12 then
                                            cond_12 = -1
                                        end
                                        if not cond_12 then
                                            cond_12 = 0
                                        end
                                    end
                                end
                                local cond_13 = type(arg2.sidemove) == "number"
                                if cond_13 then
                                    cond_13 = arg2.sidemove ~= 0
                                end
                                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                if cond_13 then
                                    cond_13 = arg2.sidemove
                                end
                                if not cond_13 then
                                    cond_13 = cond_11
                                    if cond_11 then
                                        cond_13 = not cond_10
                                    end
                                    if cond_13 then
                                        cond_13 = 1
                                    end
                                    if not cond_13 then
                                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                        cond_13 = cond_10
                                        if cond_10 then
                                            cond_13 = not cond_11
                                        end
                                        if cond_13 then
                                            cond_13 = -1
                                        end
                                        if not cond_13 then
                                            cond_13 = 0
                                        end
                                    end
                                end
                                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                if cond_12 == 0 and cond_13 == 0 then
                                else
                                    if 70 >= result_3 or result_3 >= 135 then
                                        if cond_13 == 0 and cond_12 ~= 0 then
                                            local cond_14 = cond_12 > 0
                                            if normalize_yaw_result <= 0 then
                                                n_5 = 90
                                            end
                                            if -45 <= clamp_result then
                                                cond_14 = not cond_14
                                            end
                                            local n_6 = cond_14
                                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                            if cond_14 then
                                                n_6 = 0
                                            end
                                            if not n_6 then
                                                n_6 = 1
                                            end
                                            arg2.in_back = n_6
                                            local n_7 = cond_14
                                            if cond_14 then
                                                n_7 = 1
                                            end
                                            if not n_7 then
                                                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                                n_7 = 0
                                            end
                                            arg2.in_forward = n_7
                                            if normalize_yaw_result <= 0 then
                                                cond_14 = not cond_14
                                            end
                                            local n_8 = cond_14
                                            if cond_14 then
                                                n_8 = 1
                                            end
                                            if not n_8 then
                                                n_8 = 0
                                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                            end
                                            arg2.in_moveleft = n_8
                                            local n_9 = cond_14
                                            if cond_14 then
                                                n_9 = 0
                                            end
                                            if not n_9 then
                                                n_9 = 1
                                            end
                                            arg2.in_moveright = n_9
                                            arg2.view_angles.x = 89
                                            arg2.view_angles.y = math.normalize_yaw(angles_result.y + n_5)
                                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                            arg1.locked_pitch = 89
                                            arg1.locked_yaw = arg2.view_angles.y
                                        end
                                    else
                                        if cond_12 == 0 and cond_13 ~= 0 then
                                            local cond_15 = cond_13 > 0
                                            if normalize_yaw_result <= 0 then
                                                n_5 = 90
                                            end
                                            if 0 < normalize_yaw_result then
                                                cond_15 = not cond_15
                                            end
                                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                            local n_10 = cond_15
                                            if cond_15 then
                                                n_10 = 1
                                            end
                                            if not n_10 then
                                                n_10 = 0
                                            end
                                            arg2.in_back = n_10
                                            local n_11 = cond_15
                                            if cond_15 then
                                                n_11 = 0
                                            end
                                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                            if not n_11 then
                                                n_11 = 1
                                            end
                                            arg2.in_forward = n_11
                                            if 0 < normalize_yaw_result then
                                                cond_15 = not cond_15
                                            end
                                            local n_12 = cond_15
                                            if cond_15 then
                                                n_12 = 1
                                            end
                                            if not n_12 then
                                                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                                n_12 = 0
                                            end
                                            arg2.in_moveleft = n_12
                                            local n_13 = cond_15
                                            if cond_15 then
                                                n_13 = 0
                                            end
                                            if not n_13 then
                                                n_13 = 1
                                            end
                                            arg2.in_moveright = n_13
                                            arg2.view_angles.x = 89
                                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                            arg2.view_angles.y = math.normalize_yaw(angles_result.y + n_5)
                                            arg1.locked_pitch = 89
                                            arg1.locked_yaw = arg2.view_angles.y
                                        end
                                    end
                                end
                            end
                        end
                    else
                        if cond_7 then
                            arg2.in_speed = 1
                        end
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    end
                else
                    if not get_result then
                        arg1.post_exit_shift_ticks = 0
                        arg1.post_exit_jump_suppress_ticks = 0
                        arg1.post_exit_stop_ticks = 0
                        arg1.locked_pitch = v_4
                        arg1.locked_yaw = v_4
                    else
                        if 0 < arg1.post_exit_shift_ticks then
                            arg1.post_exit_shift_ticks = arg1.post_exit_shift_ticks - 1
                            arg2.in_speed = 1
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        end
                        if 0 < arg1.post_exit_jump_suppress_ticks then
                            arg1.post_exit_jump_suppress_ticks = arg1.post_exit_jump_suppress_ticks - 1
                            arg2.in_jump = 0
                            arg2.upmove = 0
                        end
                        if 0 < arg1.post_exit_stop_ticks then
                            arg1.post_exit_stop_ticks = arg1.post_exit_stop_ticks - 1
                            arg2.forwardmove = 0
                            arg2.sidemove = 0
                            arg2.in_forward = 0
                            arg2.in_back = 0
                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                            arg2.in_moveleft = 0
                            arg2.in_moveright = 0
                        end
                        if arg1.post_exit_shift_ticks <= 0 then
                            arg1.locked_pitch = v_4
                            arg1.locked_yaw = v_4
                        end
                    end
                    arg1.pre_exit_brake_expire_command_number = 0
                end
            end
        end
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    end,
}
T_.fn_28 = T_.fn_26(T_.fn_27)
T_.fn_26 = T_.fn_28:struct("ragebot")
T_.fn_27 = {
    fs_air_post_shot = false,
    _fs_air_apply_autostop = false,
    setup = function(arg1)
        if not arg1.menu_items or not arg1.menu_items.force_shoot then
        else
            local fn = function(arg1_2)
                arg1:on_createmove(arg1_2)
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            end
            local fn_2 = function(arg1_2)
                local get_local_player_result = entity.get_local_player()
                if not (not get_local_player_result or not get_local_player_result:is_alive() or not fn_36(get_local_player_result)) then
                    arg1.fs_air_post_shot = true
                end
            end
            local force_shoot = arg1.menu_items.force_shoot
            force_shoot:set_callback(function(arg1)
                if not arg1:get() then
                    local createmove = events.createmove
                    createmove:unset(fn)
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    local aim_fire = events.aim_fire
                    aim_fire:unset(fn_2)
                else
                    local createmove_2 = events.createmove
                    createmove_2:set(fn)
                    local aim_fire_2 = events.aim_fire
                    aim_fire_2:set(fn_2)
                end
            end, true)
        end
    end,
    air_autostop_target_spd = 2,
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    air_autostop_vel_eps = 1,
    air_autostop_brake_mul = 2.45,
    air_inacc_slop = 5,
    air_autostop_residual_dead = 0.22,
    _calculate_inaccuracy = function(arg1, arg2, arg3, arg4, arg5)
        local cond = type(arg5) == "number"
        if cond then
            cond = arg5
        end
        if not cond then
            local m_vecVelocity = arg4.m_vecVelocity
            cond = m_vecVelocity:length()
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        end
        local cond_2 = band(arg4.m_fFlags, 4) == 4
        local result = floor(min(arg3.max_player_speed, arg3.max_player_speed_alt))
        local result_2 = floor(arg2:get_inaccuracy() * 100)
        local result_3 = floor(min(arg3.inaccuracy_stand, arg3.inaccuracy_stand_alt) * 100)
        local result_4 = floor(min(arg3.inaccuracy_crouch, arg3.inaccuracy_crouch_alt) * 100)
        local result_5 = floor(min(arg3.inaccuracy_move, arg3.inaccuracy_move_alt) * 100)
        local v = cond_2
        if cond_2 then
            v = result_4
        end
        if not v then
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            v = result_3
        end
        return result_2, v + (result_5 - v) / result * min(cond, result / 2)
    end,
    _calculate_inaccuracy_air = function(arg1, arg2, arg3, arg4, arg5)
        local result = floor(arg2:get_inaccuracy() * 100)
        local inaccuracy_jump = arg3.inaccuracy_jump
        if not inaccuracy_jump then
            inaccuracy_jump = arg3.inaccuracy_stand
        end
        if not inaccuracy_jump then
            inaccuracy_jump = 0
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        end
        local inaccuracy_jump_alt = arg3.inaccuracy_jump_alt
        if not inaccuracy_jump_alt then
            inaccuracy_jump_alt = inaccuracy_jump
        end
        return result, floor(min(inaccuracy_jump, inaccuracy_jump_alt) * 100)
    end,
    _air_threat_hittable = function(arg1, arg2, arg3, arg4)
        if not utils.trace_bullet then
            return true
        else
            local ipairs_ = ipairs
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            local tbl = { 0, 2, 3 }
            local exit_12 = false
            for key, value in ipairs_(tbl) do
                local get_hitbox_position_result = arg4:get_hitbox_position(value)
                if not get_hitbox_position_result then
                else
                    local pcall_result, pcall_result_2 = pcall(utils.trace_bullet, arg2, arg3, get_hitbox_position_result)
                    if not pcall_result or type(pcall_result_2) ~= "number" or 5 >= pcall_result_2 then
                    else
                        exit_12 = true
                        break
                    end
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                end
            end
            if exit_12 then
                return true
            else
                return false
            end
        end
    end,
    _weapon_max_speed = function(arg1, arg2, arg3)
        local n = 250
        if arg3 then
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            local max_2 = max
            local n_2 = 1
            local min = math.min
            local max_player_speed = arg3.max_player_speed
            if not max_player_speed then
                max_player_speed = 250
            end
            local max_player_speed_alt = arg3.max_player_speed_alt
            if not max_player_speed_alt then
                max_player_speed_alt = arg3.max_player_speed
            end
            if not max_player_speed_alt then
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                max_player_speed_alt = 250
            end
            n = max_2(n_2, min(max_player_speed, max_player_speed_alt))
        end
        if arg2 then
            local pcall_result, pcall_result_2 = pcall(function()
                return arg2:get_max_speed()
            end)
            if not (not pcall_result or type(pcall_result_2) ~= "number" or 1 >= pcall_result_2) then
                n = pcall_result_2
            end
        end
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        return n
    end,
    _air_autostop = function(arg1, arg2, arg3, arg4, arg5)
        local m_vecVelocity = arg3.m_vecVelocity
        if not m_vecVelocity then
            return nil, nil
        else
            local x = m_vecVelocity.x
            local y = m_vecVelocity.y
            if type(x) == "number" and type(y) == "number" then
                local num = x * x + y * y
                local air_autostop_residual_dead = arg1.air_autostop_residual_dead
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                if num < air_autostop_residual_dead * air_autostop_residual_dead then
                    return 0, 0
                else
                    local result = T_.sqrt(num)
                    local camera_angles_result = render.camera_angles()
                    local y_2 = camera_angles_result
                    if camera_angles_result then
                        y_2 = camera_angles_result.y
                    end
                    if not y_2 then
                        y_2 = arg2.view_angles
                        if y_2 then
                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                            y_2 = arg2.view_angles.y
                        end
                        if not y_2 then
                            y_2 = 0
                        end
                    end
                    local result_2 = T_.rad(math.normalize_yaw(y_2))
                    local result_3 = T_.cos(result_2)
                    local result_4 = sin(result_2)
                    local num_2 = -x / result
                    local num_3 = -y / result
                    local n = 450
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    if result < 10 then
                        n = result * 3.5
                    end
                    if not arg4 or not arg4:is_weapon() or not (arg4:get_weapon_index() == 40 or arg4:get_weapon_index() == 9) or not arg3.m_bIsScoped then
                        if result < 1 then
                            n = 0
                        end
                    else
                        if result < 2 then
                            n = 0
                        end
                    end
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    local num_4 = num_2 * n
                    local num_5 = num_3 * n
                    return num_4 * result_3 + num_5 * result_4, num_4 * result_4 - num_5 * result_3
                end
            else
                return nil, nil
            end
        end
    end,
    on_createmove = function(arg1, arg2)
        arg1._fs_air_apply_autostop = false
        local menu_items = arg1.menu_items
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        if not menu_items and ctx.menu then
            menu_items = ctx.menu.menu_items
        end
        if menu_items and menu_items.force_shoot then
            local force_shoot = menu_items.force_shoot
            if force_shoot:get() then
                local get_local_player_result = entity.get_local_player()
                if not get_local_player_result then
                    return
                else
                    local get_player_weapon_result = get_local_player_result:get_player_weapon()
                    if not get_player_weapon_result then
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        return
                    else
                        local result = T_.require_result_5(get_player_weapon_result)
                        if result then
                            local safe_points = tbl_19.rage.safe_points
                            safe_points:override("Default")
                            local delay_shot = tbl_19.rage.delay_shot
                            delay_shot:override(false)
                            local ensure_safety = tbl_19.rage.ensure_safety
                            ensure_safety:override({})
                            if not (not get_local_player_result or not get_local_player_result:is_alive() or fn_36(get_local_player_result) or arg2.in_jump) then
                                arg1.fs_air_post_shot = false
                                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                pcall(function()
                                    local get_name_result = get_player_weapon_result:get_name()
                                    local s = "SSG-08"
                                    if get_name_result ~= "AWP" then
                                        if get_name_result == "Desert Eagle" or get_name_result == "R8 Revolver" then
                                            s = "Heavy Pistols"
                                        else
                                            if get_name_result == "G3SG1" or get_name_result == "SCAR-20" then
                                                s = "Auto Snipers"
                                            end
                                        end
                                    else
                                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                        s = "AWP"
                                    end
                                    local find_result = ui.find("Aimbot", "Ragebot", "Accuracy", s, "Auto Stop", "Options")
                                    if find_result then
                                        find_result:override()
                                    end
                                end)
                            end
                            if not fn_36(get_local_player_result) and not arg2.in_jump then
                                local _calculate_inaccuracy_result, _calculate_inaccuracy_result_2 = arg1:_calculate_inaccuracy(get_player_weapon_result, result, get_local_player_result, arg1:_weapon_max_speed(get_player_weapon_result, result) / 3)
                                if _calculate_inaccuracy_result - _calculate_inaccuracy_result_2 > 1 then
                                    local hit_chance = tbl_19.rage.hit_chance
                                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                    hit_chance:override(nil)
                                    local dt_hit_chance = tbl_19.rage.dt_hit_chance
                                    dt_hit_chance:override(nil)
                                else
                                    local hit_chance_2 = tbl_19.rage.hit_chance
                                    local min_hc = arg1.menu_items.force_shoot.min_hc
                                    hit_chance_2:override(min_hc:get())
                                    local dt_hit_chance_2 = tbl_19.rage.dt_hit_chance
                                    dt_hit_chance_2:override(0)
                                end
                                return
                            else
                                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                local air_autostop_target_spd = arg1.air_autostop_target_spd
                                local get_threat_result = entity.get_threat()
                                pcall(function()
                                    local get_name_result = get_player_weapon_result:get_name()
                                    local s = "SSG-08"
                                    if get_name_result ~= "AWP" then
                                        if get_name_result == "Desert Eagle" or get_name_result == "R8 Revolver" then
                                            s = "Heavy Pistols"
                                        else
                                            if get_name_result == "G3SG1" or get_name_result == "SCAR-20" then
                                                s = "Auto Snipers"
                                            end
                                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                        end
                                    else
                                        s = "AWP"
                                    end
                                    local find_result = ui.find("Aimbot", "Ragebot", "Accuracy", s, "Auto Stop", "Options")
                                    if find_result then
                                        local override = find_result.override
                                        local tbl = { "In Air", "Between Shots" }
                                        override(find_result, tbl)
                                    end
                                end)
                                if not get_threat_result or not get_threat_result:is_alive() or not get_threat_result:is_enemy() or get_threat_result:is_dormant() then
                                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                    local hit_chance_3 = tbl_19.rage.hit_chance
                                    hit_chance_3:override(nil)
                                    local dt_hit_chance_3 = tbl_19.rage.dt_hit_chance
                                    dt_hit_chance_3:override(nil)
                                    return
                                else
                                    if T_.fn_38(get_player_weapon_result, get_local_player_result) then
                                        if arg1:_air_threat_hittable(get_local_player_result, get_local_player_result:get_eye_position(), get_threat_result) then
                                            local z = get_local_player_result.m_vecVelocity.z
                                            if type(z) == "number" and 85 < abs(z) then
                                                local hit_chance_4 = tbl_19.rage.hit_chance
                                                hit_chance_4:override(nil)
                                                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                                local dt_hit_chance_4 = tbl_19.rage.dt_hit_chance
                                                dt_hit_chance_4:override(nil)
                                                return
                                            else
                                                local result_3
                                                local m_vecVelocity = get_local_player_result.m_vecVelocity
                                                m_vecVelocity:length2d()
                                                local _calculate_inaccuracy_air_result, _calculate_inaccuracy_air_result_2 = arg1:_calculate_inaccuracy_air(get_player_weapon_result, result, get_local_player_result, air_autostop_target_spd)
                                                local result_2 = max(0, _calculate_inaccuracy_air_result - _calculate_inaccuracy_air_result_2)
                                                if not get_player_weapon_result or not get_player_weapon_result:is_weapon() or get_player_weapon_result:get_weapon_index() ~= 40 and get_player_weapon_result:get_weapon_index() ~= 9 or not get_local_player_result.m_bIsScoped then
                                                    result_3 = floor(math.clamp(result_2 * 1.5, 0, 25))
                                                else
                                                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                                    result_3 = floor(math.clamp(result_2 * 4.5, 0, 35))
                                                end
                                                local hit_chance_5 = tbl_19.rage.hit_chance
                                                hit_chance_5:override(result_3)
                                                local dt_hit_chance_5 = tbl_19.rage.dt_hit_chance
                                                dt_hit_chance_5:override(result_3)
                                                return
                                            end
                                        else
                                            local hit_chance_6 = tbl_19.rage.hit_chance
                                            hit_chance_6:override(nil)
                                            local dt_hit_chance_6 = tbl_19.rage.dt_hit_chance
                                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                            dt_hit_chance_6:override(nil)
                                            return
                                        end
                                    else
                                        local hit_chance_7 = tbl_19.rage.hit_chance
                                        hit_chance_7:override(nil)
                                        local dt_hit_chance_7 = tbl_19.rage.dt_hit_chance
                                        dt_hit_chance_7:override(nil)
                                        return
                                    end
                                end
                            end
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        else
                            return
                        end
                    end
                end
            end
        end
        arg1.fs_air_post_shot = false
    end,
    on_render = function(arg1)
        local menu_items = arg1.menu_items
        if not (menu_items or not ctx.menu) then
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            menu_items = ctx.menu.menu_items
        end
        if menu_items and menu_items.force_shoot then
            local force_shoot = menu_items.force_shoot
            if force_shoot:get() then
                local get_local_player_result = entity.get_local_player()
                if not get_local_player_result then
                else
                    local get_player_weapon_result = get_local_player_result:get_player_weapon()
                    if not get_player_weapon_result then
                    else
                        local screen_size_result = render.screen_size()
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        local result = max(0, min(100, floor(get_player_weapon_result:get_inaccuracy() * 100)))
                        local result_2 = min(result / 35, 1)
                        local color_result = color(floor(255 * result_2), floor(155 * (1 - result_2)), 0, 255)
                        local result_3 = format("FORCE SHOOT [%d%%]", result)
                        render.text(2, vector(screen_size_result.x / 2, screen_size_result.y * 0.35), color_result, "c", result_3)
                    end
                end
            end
        end
    end,
}
T_.fn_28 = T_.fn_26(T_.fn_27)
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
T_.fn_26 = T_.fn_28:struct("watermark")
T_.fn_27 = {
    pos = assert_result,
    size = vector(),
    alpha = 0,
    padding = vector(4, 4),
    dragging = false,
    drag_offset = vector(),
    snap_thresh = 30,
    m_pos = vector(),
    m_pos_prev = vector(),
    m_down = false,
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    m_clicked = false,
    m_dur = -1,
    setup = function(arg1)
        local watermark_label = arg1.menu_items.watermark_label
        render.screen_size()
        local measure_text = render.measure_text
        local watermark_font = watermark_label.watermark_font
        local get_result = watermark_font:get()
        local watermark_text = watermark_label.watermark_text
        arg1.size = measure_text(get_result, nil, watermark_text:get()) + arg1.padding * 2
        local pos_x = watermark_label.pos_x
        local get_result_2 = pos_x:get()
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        local pos_y = watermark_label.pos_y
        arg1.pos = vector(get_result_2, pos_y:get())
        local watermark_text_2 = watermark_label.watermark_text
        if watermark_text_2:get() == "" then
            local watermark_text_3 = watermark_label.watermark_text
            watermark_text_3:set("gingerslop")
        end
    end,
    _snap_positions = function(arg1, arg2)
        local tbl = {
            center = vector(arg2.x / 2, arg2.y * 0.98),
            left = vector(10 + arg1.size.x / 2, arg2.y / 2),
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            right = vector(arg2.x - 10 - arg1.size.x / 2, arg2.y / 2),
        }
        return tbl
    end,
    _update_mouse = function(arg1)
        local frametime = globals.frametime
        local get_mouse_position_result = ui.get_mouse_position()
        local is_button_down_result = common.is_button_down(1)
        arg1.m_pos_prev = arg1.m_pos
        arg1.m_pos = get_mouse_position_result
        local cond = is_button_down_result
        if is_button_down_result then
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            cond = arg1.m_dur < 0
        end
        arg1.m_clicked = cond
        local cond_2 = is_button_down_result
        if is_button_down_result then
            cond_2 = arg1.m_dur < 0
            if cond_2 then
                cond_2 = 0
            end
            if not cond_2 then
                cond_2 = arg1.m_dur + frametime
            end
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        end
        if not cond_2 then
            cond_2 = -1
        end
        arg1.m_dur = cond_2
        arg1.m_down = is_button_down_result
    end,
    _update_drag = function(arg1)
        if ui.get_alpha() > 0 then
            arg1:_update_mouse()
            local watermark_label = arg1.menu_items.watermark_label
            local screen_size_result = render.screen_size()
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            local measure_text = render.measure_text
            local watermark_font = watermark_label.watermark_font
            local get_result = watermark_font:get()
            local watermark_text = watermark_label.watermark_text
            arg1.size = measure_text(get_result, nil, watermark_text:get()) + arg1.padding * 2
            local num = arg1.size.x / 2
            local num_2 = arg1.size.y / 2
            local cond = arg1.m_pos.x >= arg1.pos.x - num
            if cond then
                cond = arg1.m_pos.x <= arg1.pos.x + num
            end
            if cond then
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                cond = arg1.m_pos.y >= arg1.pos.y - num_2
            end
            if cond then
                cond = arg1.m_pos.y <= arg1.pos.y + num_2
            end
            if not (not arg1.m_clicked or not cond) then
                arg1.dragging = true
                arg1.drag_offset = arg1.m_pos - arg1.pos
            end
            if not (not arg1.m_down or not arg1.dragging) then
                arg1.pos = arg1.m_pos - arg1.drag_offset
                local _snap_positions_result = arg1:_snap_positions(screen_size_result)
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                local v = nil
                local snap_thresh = arg1.snap_thresh
                for key, value in pairs(_snap_positions_result) do
                    local num_3 = arg1.pos - value
                    local length_result = num_3:length()
                    if length_result < snap_thresh then
                        snap_thresh = length_result
                        v = value
                    end
                end
                if not v then
                    arg1.pos.x = T_.fn_33(arg1.pos.x, num, screen_size_result.x - num)
                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                    arg1.pos.y = T_.fn_33(arg1.pos.y, num_2, screen_size_result.y - num_2)
                else
                    arg1.pos = v
                end
                local pos_x = watermark_label.pos_x
                pos_x:set(arg1.pos.x)
                local pos_y = watermark_label.pos_y
                pos_y:set(arg1.pos.y)
            end
            if not arg1.m_down then
                arg1.dragging = false
            end
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        end
    end,
    render = function(arg1)
        if 0 < ui.get_alpha() then
            pcall(arg1._update_drag, arg1)
        end
        local cond = ui.get_alpha() > 0
        if cond then
            cond = arg1.dragging
            if cond then
                cond = 0.5
            end
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            if not cond then
                cond = 1
            end
        end
        if not cond then
            cond = 1
        end
        arg1.alpha = T_.fn_32(arg1.alpha, cond, 0.05)
        local watermark_label = arg1.menu_items.watermark_label
        if not watermark_label then
        else
            local pcall_result, pcall_result_2 = pcall(function()
                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                local watermark_text = watermark_label.watermark_text
                return watermark_text:get()
            end)
            if pcall_result then
                local result = pcall_result_2
                local pcall_result_3, pcall_result_4 = pcall(function()
                    local watermark_font = watermark_label.watermark_font
                    return watermark_font:get()
                end)
                if pcall_result_3 then
                    local v = pcall_result_4
                    local pcall_result_5, pcall_result_6 = pcall(function()
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        local watermark_speed = watermark_label.watermark_speed
                        return watermark_speed:get() / 10
                    end)
                    if pcall_result_5 then
                        local v_2 = pcall_result_6
                        local pcall_result_7, pcall_result_8 = pcall(function()
                            local watermark_encoded = watermark_label.watermark_encoded
                            return watermark_encoded:get()
                        end)
                        local v_3 = pcall_result_7
                        if pcall_result_7 then
                            v_3 = pcall_result_8
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        end
                        if v_3 then
                            local v_4 = result
                            local tbl = {}
                            local num = globals.realtime * v_2
                            local tbl_2 = { "!", "@", "#", "$", "%", "^", "&", "+", "=", "?", "<", ">", ":", "~" }
                            if num % 3 >= 1 then
                                tbl[#tbl + 1] = v_4
                            else
                                local num_2 = sin(num * (math.pi / 1)) * 0.5 + 0.5
                                local v_5 = v_4
                                local gmatch = v_4.gmatch
                                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                for key, value in gmatch(v_5, ".[\128-\191]*") do
                                    if not key:match("%a") then
                                        tbl[#tbl + 1] = key
                                    else
                                        if random() >= 0.8 then
                                            tbl[#tbl + 1] = key
                                        else
                                            if random() < num_2 then
                                                tbl[#tbl + 1] = tbl_2[random(#tbl_2)]
                                            else
                                                tbl[#tbl + 1] = key
                                            end
                                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                        end
                                    end
                                end
                            end
                            result = T_.concat(tbl)
                        end
                        local pcall_result_9, pcall_result_10 = pcall(render.measure_text, v, nil, result)
                        if not pcall_result_9 then
                        else
                            arg1.size = pcall_result_10 + arg1.padding * 2
                            local pcall_result_11, pcall_result_12 = pcall(function()
                                local watermark_color = watermark_label.watermark_color
                                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                return watermark_color:get_color()
                            end)
                            if not pcall_result_11 or not pcall_result_12 then
                            else
                                local v_6 = pcall_result_12
                                local pcall_result_13, pcall_result_14 = pcall(function()
                                    local watermark_gradient = watermark_label.watermark_gradient
                                    return watermark_gradient:get()
                                end)
                                if not pcall_result_13 then
                                else
                                    local v_7 = pcall_result_14
                                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                    local s = ""
                                    if pcall_result_14 ~= "Rainbow" then
                                        if v_7 ~= "5-color" then
                                            local watermark_color2 = watermark_label.watermark_color2
                                            local second_color = watermark_color2:get_color()
                                            local pcall_result_15, pcall_result_16 = pcall(arg1.gradient_text.build, arg1.gradient_text, result, v_6.r, v_6.g, v_6.b, v_6.a, second_color.r, second_color.g, second_color.b, second_color.a, max(1, v_2))
                                            if pcall_result_15 then
                                                s = pcall_result_16
                                            end
                                        else
                                            local tbl_3 = {}
                                            local watermark_color2 = watermark_label.watermark_color2
                                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                            local get_color_result = watermark_color2:get_color()
                                            local watermark_color3 = watermark_label.watermark_color3
                                            local get_color_result_2 = watermark_color3:get_color()
                                            local watermark_color4 = watermark_label.watermark_color4
                                            local get_color_result_3 = watermark_color4:get_color()
                                            local watermark_color5 = watermark_label.watermark_color5
                                            local get_color_result_4 = watermark_color5:get_color()
                                            tbl_3[1] = v_6
                                            tbl_3[2] = get_color_result
                                            tbl_3[3] = get_color_result_2
                                            tbl_3[4] = get_color_result_3
                                            tbl_3[5] = get_color_result_4
                                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                            tbl_3[6] = v_6
                                            local result_2, result_3 = T_.fn_35(result)
                                            local num_3 = globals.realtime * v_2
                                            local n = 1
                                            local v_8 = result_3
                                            local num_4 = 1 - 1
                                            while true do
                                                local v_9
                                                num_4 = num_4 + n
                                                if n <= 0 then
                                                    if num_4 >= v_8 then
                                                        v_9 = num_4
                                                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                                    else
                                                        break
                                                    end
                                                else
                                                    if num_4 <= v_8 then
                                                        v_9 = num_4
                                                    else
                                                        break
                                                    end
                                                end
                                                local num_5 = (num_3 + v_9 / result_3) % 1
                                                local num_6 = floor(num_5 * 5) + 1
                                                -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                                local num_7 = num_5 * 5 % 1
                                                local item = tbl_3[num_6]
                                                local item_2 = tbl_3[num_6 + 1]
                                                local color_result = color(floor(item.r + (item_2.r - item.r) * num_7), floor(item.g + (item_2.g - item.g) * num_7), floor(item.b + (item_2.b - item.b) * num_7), floor(item.a + (item_2.a - item.a) * num_7))
                                                s = s .. "\7" .. color_result:to_hex() .. result_2[v_9]
                                            end
                                        end
                                    else
                                        local result_4, result_5 = T_.fn_35(result)
                                        local num_8 = globals.realtime * v_2
                                        local n_2 = 1
                                        local v_10 = result_5
                                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                        local num_9 = 1 - 1
                                        while true do
                                            local v_11
                                            num_9 = num_9 + n_2
                                            if n_2 <= 0 then
                                                if num_9 >= v_10 then
                                                    v_11 = num_9
                                                else
                                                    break
                                                end
                                            else
                                                if num_9 <= v_10 then
                                                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                                    v_11 = num_9
                                                else
                                                    break
                                                end
                                            end
                                            local num_10 = (num_8 + v_11 / result_5) % 1
                                            local n_3 = nil
                                            local n_4 = nil
                                            local n_5 = nil
                                            local result_6 = floor(num_10 * 6)
                                            local num_11 = num_10 * 6 - result_6
                                            local num_12 = 1 - num_11
                                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                            local v_12 = num_11
                                            local num_13 = result_6 % 6
                                            if num_13 == 0 then
                                                n_5 = 0
                                                n_4 = v_12
                                                n_3 = 1
                                            else
                                                if num_13 ~= 1 then
                                                    if num_13 ~= 2 then
                                                        if num_13 ~= 3 then
                                                            if num_13 ~= 4 then
                                                                if num_13 == 5 then
                                                                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                                                    n_5 = num_12
                                                                    n_4 = 0
                                                                    n_3 = 1
                                                                end
                                                            else
                                                                n_5 = 1
                                                                n_4 = 0
                                                                n_3 = v_12
                                                            end
                                                        else
                                                            n_5 = 1
                                                            n_4 = num_12
                                                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                                            n_3 = 0
                                                        end
                                                    else
                                                        n_5 = v_12
                                                        n_4 = 1
                                                        n_3 = 0
                                                    end
                                                else
                                                    n_5 = 0
                                                    n_4 = 1
                                                    n_3 = num_12
                                                end
                                            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                            end
                                            local color_result_2 = color(floor(n_3 * 255), floor(n_4 * 255), floor(n_5 * 255), v_6.a)
                                            s = s .. "\7" .. color_result_2:to_hex() .. result_4[v_11]
                                        end
                                    end
                                    pcall(render.text, v, arg1.pos, color(255, 255, 255, floor(255 * arg1.alpha)), "c", s)
                                    local num_14 = arg1.size.x / 2
                                    local num_15 = arg1.size.y / 2
                                    if arg1.dragging or 0 < ui.get_alpha() then
                                        pcall(render.rect_outline, arg1.pos - vector(num_14, num_15), arg1.pos + vector(num_14, num_15), color(200, 200, 200, floor(100 * arg1.alpha)), 1, 4)
                                    end
                                    if arg1.dragging then
                                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                        local _snap_positions_result = arg1:_snap_positions(render.screen_size())
                                        for key_2, value_2 in pairs(_snap_positions_result) do
                                            local num_16 = arg1.pos - value_2
                                            local cond_2 = num_16:length() < arg1.snap_thresh
                                            if cond_2 then
                                                cond_2 = color(100, 255, 100, 150)
                                            end
                                            if not cond_2 then
                                                cond_2 = color(200, 200, 200, 50)
                                            end
                                            pcall(render.rect_outline, value_2 - vector(num_14, num_15), value_2 + vector(num_14, num_15), cond_2, 1, 4)
                                        end
                                    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end,
}
T_.fn_28 = T_.fn_26(T_.fn_27)
T_.fn_26 = T_.fn_28:struct("misc")
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
T_.fn_27 = {
    fake_latency = function(arg1, arg2)
        local get_local_player_result = entity.get_local_player()
        local sv_maxunlag = cvar.sv_maxunlag
        local ping = tbl_19.rage.ping
        local extended_ping_amount = arg1.menu_items.extended_ping_amount
        local get_result = extended_ping_amount:get()
        if 100 >= get_result then
            ping:override(get_result)
            sv_maxunlag:float(0.2, true)
        else
            local v
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            if get_local_player_result ~= v then
                ping:override(get_result)
                sv_maxunlag:float(0.4, true)
            end
        end
    end,
}
T_.fn_28 = T_.fn_26(T_.fn_27)
T_.fn_26 = T_.fn_28.menu
T_.fn_26:build()
if not (not T_.fn_28.ragebot or not T_.fn_28.menu or not T_.fn_28.menu.menu_items) then
    T_.fn_28.ragebot.menu_items = T_.fn_28.menu.menu_items
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
end
T_.fn_26 = T_.fn_28.config
T_.fn_26:initialize()
T_.fn_26 = T_.fn_28.watermark
T_.fn_26:setup()
T_.fn_26 = T_.fn_28.movement
T_.fn_26:setup()
T_.fn_26 = T_.fn_28.ragebot
T_.fn_26:setup()
T_.fn_26 = T_.fn_28.advanced_legs
T_.fn_26 = T_.fn_28.notify
T_.fn_26:push("\7" .. "abababff" .. "  Welcome ['\7" .. "9d8ad1ff" .. common.get_username() .. "\7abababff'] build \0079d8ad1fftest", "purple")
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
local feature_errors = {}
local function run_feature(name, receiver, method, ...)
    if not receiver or type(receiver[method]) ~= "function" then return end
    local ok, err = pcall(receiver[method], receiver, ...)
    if not ok and not feature_errors[name] then
        feature_errors[name] = true
        print("gingerslop " .. name .. ": " .. tostring(err))
    end
end
T_.fn_26 = events.level_init
T_.fn_26:set(function()
    T_.fn_28.antiaim.s.round_ended = false
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    local antiaim = T_.fn_28.antiaim
    antiaim:reset_ab()
end)
T_.fn_26 = events.bullet_impact
T_.fn_26:set(function(arg1)
    local antiaim = T_.fn_28.antiaim
        run_feature("antiaim.impact", antiaim, "on_bullet_impact", arg1)
end)
T_.fn_26 = events.item_purchase
T_.fn_26:set(function(arg1)
    local hitlogs = T_.fn_28.hitlogs
        run_feature("hitlogs.purchase", hitlogs, "on_item_purchase", arg1)
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
end)
T_.fn_26 = events.player_hurt
T_.fn_26:set(function(arg1)
    local hitlogs = T_.fn_28.hitlogs
        run_feature("hitlogs.hurt", hitlogs, "on_player_hurt", arg1)
end)
T_.fn_26 = events.createmove
T_.fn_26:set(function(arg1)
    local dtlag = tbl_19.rage.dtlag
    dtlag:override()
    local fd = tbl_19.rage.fd
    fd:override()
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    local fl_limit = tbl_19.rage.fl_limit
    fl_limit:override()
    local teleport = tbl_19.rage.teleport
    teleport:override()
    local hit_chance = tbl_19.rage.hit_chance
    hit_chance:override()
    local dt_hit_chance = tbl_19.rage.dt_hit_chance
    dt_hit_chance:override()
    local safe_points = tbl_19.rage.safe_points
    safe_points:override()
    local delay_shot = tbl_19.rage.delay_shot
    delay_shot:override()
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    local ensure_safety = tbl_19.rage.ensure_safety
    ensure_safety:override()
    local air_strafe = tbl_19.rage.air_strafe
    air_strafe:override()
    local strafe_assist = tbl_19.rage.strafe_assist
    strafe_assist:override()
    local slowwalk = tbl_19.aa.slowwalk
    slowwalk:override()
    pcall(function()
        local get_local_player_result = entity.get_local_player()
        if get_local_player_result then
            local get_player_weapon_result = get_local_player_result:get_player_weapon()
            -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
            if not get_player_weapon_result then
            else
                if T_.require_result_5(get_player_weapon_result) then
                    local get_name_result = get_player_weapon_result:get_name()
                    local s = "SSG-08"
                    if get_name_result ~= "AWP" then
                        if get_name_result == "Desert Eagle" or get_name_result == "R8 Revolver" then
                            s = "Heavy Pistols"
                        else
                            if get_name_result == "G3SG1" or get_name_result == "SCAR-20" then
                                s = "Auto Snipers"
                            end
                        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
                        end
                    else
                        s = "AWP"
                    end
                    local find_result = ui.find("Aimbot", "Ragebot", "Accuracy", s, "Auto Stop", "Options")
                    if find_result then
                        find_result:override()
                    end
                end
            end
        end
    end)
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    local defensive = T_.fn_28.defensive
    run_feature("defensive", defensive, "on_createmove", arg1)
    local antiaim = T_.fn_28.antiaim
    run_feature("antiaim", antiaim, "run", arg1)
    local lean_item = T_.fn_28.menu.menu_items.anim_lean
    if lean_item and arg1.view_angles then
        local lean = tonumber(lean_item:get()) or 0
        if lean > 0 then
            arg1.view_angles.z = math.min(40, math.max(0, lean * 0.4))
        end
    end
    local dormant_aimbot = T_.fn_28.dormant_aimbot
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    run_feature("dormant_aimbot", dormant_aimbot, "process", arg1)
    local misc = T_.fn_28.misc
    run_feature("misc", misc, "fake_latency", arg1)
    local movement = T_.fn_28.movement
    run_feature("movement", movement, "on_no_fall_damage", arg1)
    local movement_2 = T_.fn_28.movement
    run_feature("movement_2", movement_2, "on_fast_ladder", arg1)
end)
T_.fn_26 = events.createmove_run
T_.fn_26:set(function(arg1)
    local get_local_player_result = entity.get_local_player()
    if not get_local_player_result or not get_local_player_result:is_alive() then
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        T_.fn_28.movement.ladder_status = false
    else
        local movement = T_.fn_28.movement
        local cond = get_local_player_result.m_MoveType == 9
        if cond then
            cond = common.is_button_down(87)
        end
        movement.ladder_status = cond
        local movement_2 = T_.fn_28.movement
        run_feature("movement.run", movement_2, "on_createmove_run", arg1)
    end
end)

-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
local safe_leg_active = false
T_.fn_26 = events.createmove
T_.fn_26:set(function(cmd)
    local legs = tbl_19.aa.legs
    local menu = T_.fn_28.menu.menu_items
    local jitter = menu and menu.jitter_legs
    if not legs or not jitter then return end
    local enabled = jitter:get() == true
    if enabled then
        local tick = tonumber(cmd.command_number) or tonumber(globals.tickcount) or 0
        pcall(legs.override, legs, tick % 8 < 4 and "Sliding" or "Walking")
    elseif safe_leg_active then
        -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
        pcall(legs.override, legs)
    end
    safe_leg_active = enabled
end)
T_.fn_26 = events.post_update_clientside_animation
T_.fn_26:set(function(ctx)
    local me = entity.get_local_player()
    if not me or not me:is_alive() then return end
    if ctx and ctx ~= me and (not ctx.player or ctx.player ~= me) then return end
    local animations = T_.fn_28.animations
    if animations and type(animations.on_post_anim) == "function" then
        pcall(animations.on_post_anim, animations)
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    end
end)
T_.fn_26 = events.pre_render
T_.fn_26:set(function() end)
T_.fn_26 = events.shutdown
T_.fn_26:set(function()
    if safe_leg_active and tbl_19.aa.legs then
        pcall(tbl_19.aa.legs.override, tbl_19.aa.legs)
    end
end)
T_.fn_26 = events.render
T_.fn_26:set(function()
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    local visual = T_.fn_28.visual
        run_feature("visual.cvars", visual, "update_cvars")
    local visual_2 = T_.fn_28.visual
        run_feature("visual.scope", visual_2, "render_scope")
    local ragebot = T_.fn_28.ragebot
        run_feature("ragebot.render", ragebot, "on_render")
    local visual_3 = T_.fn_28.visual
        run_feature("visual.damage", visual_3, "render_damage_indicator")
    local notify = T_.fn_28.notify
        run_feature("notify", notify, "render")
    local hud_log = T_.fn_28.hud_log
        run_feature("hud_log", hud_log, "render")
    -- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
    local watermark = T_.fn_28.watermark
        run_feature("watermark", watermark, "render")
end)
T_.fn_26 = events.aim_ack
T_.fn_26:set(function(arg1)
    local hitlogs = T_.fn_28.hitlogs
        run_feature("hitlogs.aim", hitlogs, "on_aim_ack", arg1)
end)
T_.fn_26 = events.round_start
T_.fn_26:set(function()
    T_.fn_28.antiaim.s.round_ended = false
end)
-- skadooshed by Pompieru cuz no one likes gingerslop [MEOW >.< MEOW U.W......U]
T_.fn_26 = events.round_end
T_.fn_26:set(function()
    T_.fn_28.antiaim.s.round_ended = true
end)
