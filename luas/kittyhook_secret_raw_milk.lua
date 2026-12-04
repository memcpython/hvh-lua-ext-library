-- pescobar lua owner was drinking raw milk and had this vision of fully deobfuscating kittyhook

local __KITTYHOOK_OFFLINE_VERSION = "1.0-direct"
_G.__KITTYHOOK_OFFLINE = true
_G.__KITTYHOOK_OFFLINE_VERSION = __KITTYHOOK_OFFLINE_VERSION
_G.__KITTYHOOK_NETWORK_QUARANTINE = true

if rawget(_G, "_SCRIPT_NAME") == nil then
    _G._SCRIPT_NAME = "Kittyhook_Secret_OFFLINE.lua"
end

local function __kitty_noop(...) return nil end
local function __kitty_false(...) return false end
local function __kitty_zero(...) return 0 end
local function __kitty_empty_table(...) return {} end
local function __kitty_pick(container, key, fallback)
    local value = type(container) == "table" and container[key] or nil
    if type(value) == "function" then return value end
    return fallback or __kitty_noop
end
local __kitty_unpack = unpack or (type(table) == "table" and table.unpack)
local function __kitty_pack(...)
    return {n = select("#", ...), ...}
end
local function __kitty_log(message, is_error)
    message = tostring(message)
    if type(client) == "table" then
        if is_error and type(client.error_log) == "function" then
            pcall(client.error_log, message)
            return
        end
        if type(client.color_log) == "function" then
            pcall(client.color_log, is_error and 255 or 105, is_error and 100 or 220, is_error and 100 or 140, message)
            return
        end
        if type(client.log) == "function" then
            pcall(client.log, message)
            return
        end
    end
    if type(print) == "function" then pcall(print, message) end
end

-- Fail-local networking contracts.  Callbacks are completed immediately with
-- an offline response so callers cannot hang waiting for a request that will
-- never leave the process.
local __kitty_offline_response = {
    status = 0,
    status_code = 0,
    body = "",
    headers = {},
    timed_out = false,
    error = "offline quarantine"
}
local __kitty_request_handle = {
    cancel = function() return true end,
    abort = function() return true end,
    is_done = function() return true end
}
local function __kitty_last_callback(...)
    for index = select("#", ...), 1, -1 do
        local value = select(index, ...)
        if type(value) == "function" then return value end
    end
end
local function __kitty_http_call(...)
    local callback = __kitty_last_callback(...)
    if callback then pcall(callback, false, __kitty_offline_response) end
    return __kitty_request_handle
end
local __kitty_http = {}
for _, name in ipairs({
    "get", "post", "put", "delete", "patch", "head", "options",
    "request", "send", "fetch", "download"
}) do
    __kitty_http[name] = __kitty_http_call
end
setmetatable(__kitty_http, {__index = function() return __kitty_http_call end})

local function __kitty_offline_call(...) return false, "offline quarantine" end
local __kitty_socket = {
    send = __kitty_offline_call,
    write = __kitty_offline_call,
    close = function() return true end,
    disconnect = function() return true end,
    is_open = function() return false end,
    connected = function() return false end
}
setmetatable(__kitty_socket, {__index = function() return __kitty_offline_call end})
local function __kitty_socket_open(...)
    local callback = __kitty_last_callback(...)
    if callback then pcall(callback, false, "offline quarantine") end
    return __kitty_socket
end
local __kitty_websockets = {
    connect = __kitty_socket_open,
    open = __kitty_socket_open,
    new = function() return __kitty_socket end
}
setmetatable(__kitty_websockets, {
    __index = function() return __kitty_offline_call end,
    __call = function() return __kitty_socket end
})
local __kitty_webhook_object = {
    send = __kitty_offline_call,
    execute = __kitty_offline_call,
    post = __kitty_offline_call
}
setmetatable(__kitty_webhook_object, {__index = function() return __kitty_offline_call end})
local __kitty_webhooks = {
    new = function() return __kitty_webhook_object end,
    create = function() return __kitty_webhook_object end,
    send = __kitty_offline_call
}
setmetatable(__kitty_webhooks, {
    __index = function() return __kitty_offline_call end,
    __call = function() return __kitty_webhook_object end
})

local __kitty_original_require = require
local __kitty_blocked_modules = {
    ["gamesense/http"] = __kitty_http,
    ["http"] = __kitty_http,
    ["socket.http"] = __kitty_http,
    ["ssl.https"] = __kitty_http,
    ["https"] = __kitty_http,
    ["gamesense/websocket"] = __kitty_websockets,
    ["gamesense/websockets"] = __kitty_websockets,
    ["websocket"] = __kitty_websockets,
    ["websockets"] = __kitty_websockets,
    ["gamesense/discord_webhooks"] = __kitty_webhooks
}
local function __kitty_require(name, ...)
    local key = tostring(name)
    local direct = __kitty_blocked_modules[key]
    if direct ~= nil then return direct end
    local lower = string.lower(key)
    if string.find(lower, "websocket", 1, true) or string.find(lower, "socket.http", 1, true) then
        return __kitty_websockets
    end
    if string.find(lower, "discord_webhook", 1, true) then return __kitty_webhooks end
    if lower == "http" or string.find(lower, "/http", 1, true) or string.find(lower, "https", 1, true) then
        return __kitty_http
    end
    return __kitty_original_require(name, ...)
end

-- Runtime callback isolation.  This preserves callback return values while
-- preventing one malformed host event from terminating the entire Lua state.
local __kitty_native_set_event_callback = __kitty_pick(client, "set_event_callback", nil)
local __kitty_native_unset_event_callback = __kitty_pick(client, "unset_event_callback", nil)
local __kitty_callback_wrappers = setmetatable({}, {__mode = "k"})
local __kitty_reported_errors = {}
local function __kitty_callback_error(context, failure)
    context = tostring(context or "callback")
    local key = context .. ":" .. tostring(failure)
    if __kitty_reported_errors[key] then return end
    __kitty_reported_errors[key] = true
    __kitty_log("[KITTYHOOK OFFLINE] runtime error [" .. context .. "]: " .. tostring(failure), true)
end
local function __kitty_set_event_callback(event_name, callback)
    if type(__kitty_native_set_event_callback) ~= "function" then return nil end
    if type(callback) ~= "function" then
        return __kitty_native_set_event_callback(event_name, callback)
    end
    local context = "event:" .. tostring(event_name)
    local wrapped = function(...)
        local arguments = __kitty_pack(...)
        local results = __kitty_pack(xpcall(function()
            return callback(__kitty_unpack(arguments, 1, arguments.n))
        end, function(err) return tostring(err) end))
        if not results[1] then
            __kitty_callback_error(context, results[2])
            return nil
        end
        return __kitty_unpack(results, 2, results.n)
    end
    __kitty_callback_wrappers[callback] = wrapped
    return __kitty_native_set_event_callback(event_name, wrapped)
end
local function __kitty_unset_event_callback(event_name, callback)
    if type(__kitty_native_unset_event_callback) ~= "function" then return nil end
    return __kitty_native_unset_event_callback(event_name, __kitty_callback_wrappers[callback] or callback)
end

local function __kitty_numeric(fn, fallback)
    fallback = tonumber(fallback) or 0
    if type(fn) ~= "function" then return function() return fallback end end
    return function(...)
        local ok, value = pcall(fn, ...)
        value = ok and tonumber(value) or nil
        if value == nil or value ~= value then return fallback end
        return value
    end
end
local function __kitty_numeric2(fn, first, second)
    first, second = tonumber(first) or 0, tonumber(second) or 0
    if type(fn) ~= "function" then return function() return first, second end end
    return function(...)
        local ok, a, b = pcall(fn, ...)
        if not ok then return first, second end
        return tonumber(a) or first, tonumber(b) or second
    end
end
local function __kitty_numeric3(fn, first, second, third)
    first, second, third = tonumber(first) or 0, tonumber(second) or 0, tonumber(third) or 0
    if type(fn) ~= "function" then return function() return first, second, third end end
    return function(...)
        local ok, a, b, c = pcall(fn, ...)
        if not ok then return first, second, third end
        return tonumber(a) or first, tonumber(b) or second, tonumber(c) or third
    end
end
local function __kitty_delay(seconds, callback, ...)
    local native = __kitty_pick(client, "delay_call", nil)
    if type(native) == "function" then return native(seconds, callback, ...) end
    if type(callback) == "function" then return callback(...) end
end
local function __kitty_set_cvar(name, value)
    local native = __kitty_pick(client, "set_cvar", nil)
    if type(native) == "function" then
        local ok, result = pcall(native, name, value)
        if ok then return result end
    end
    if type(cvar) == "table" then
        local object = cvar[tostring(name)]
        if object ~= nil then
            if type(object.set_int) == "function" then return object:set_int(tonumber(value) or 0) end
            if type(object.set_float) == "function" then return object:set_float(tonumber(value) or 0) end
            if type(object.set_string) == "function" then return object:set_string(tostring(value)) end
        end
    end
end
local function __kitty_get_prop(index, prop, ...)
    local native = __kitty_pick(entity, "get_prop", nil)
    if type(native) ~= "function" then return nil end
    local ok, a, b, c = pcall(native, index, prop, ...)
    if ok then return a, b, c end
    return nil
end
local function __kitty_bounding_box(index)
    local native = __kitty_pick(entity, "get_bounding_box", nil)
    if type(native) ~= "function" then return nil, nil, nil, nil, 0 end
    local ok, x1, y1, x2, y2, alpha = pcall(native, index)
    if not ok then return nil, nil, nil, nil, 0 end
    return x1, y1, x2, y2, tonumber(alpha) or 0
end
local function __kitty_esp_data(index)
    local native = __kitty_pick(entity, "get_esp_data", nil)
    if type(native) ~= "function" then return {flags = 0, alpha = 0} end
    local ok, result = pcall(native, index)
    if not ok or type(result) ~= "table" then return {flags = 0, alpha = 0} end
    if result.flags == nil then result.flags = 0 end
    if result.alpha == nil then result.alpha = 0 end
    return result
end
local function __kitty_player_name(index)
    local native = __kitty_pick(entity, "get_player_name", nil)
    if type(native) ~= "function" then return "unknown" end
    local ok, value = pcall(native, index)
    if not ok or type(value) ~= "string" or value == "" then return "unknown" end
    return value
end
local function __kitty_trace_bullet(...)
    local native = __kitty_pick(client, "trace_bullet", nil)
    if type(native) ~= "function" then return nil, 0 end
    local ok, entity_index, damage = pcall(native, ...)
    if not ok then return nil, 0 end
    return entity_index, tonumber(damage) or 0
end
local function __kitty_trace_line(...)
    local native = __kitty_pick(client, "trace_line", nil)
    if type(native) ~= "function" then return 1, nil end
    local ok, fraction, entity_index = pcall(native, ...)
    if not ok then return 1, nil end
    return tonumber(fraction) or 1, entity_index
end
local function __kitty_visible(...)
    local native = __kitty_pick(client, "visible", nil)
    if type(native) ~= "function" then return false end
    local ok, value = pcall(native, ...)
    return ok and value == true
end
local function __kitty_create_interface(...)
    local native = __kitty_pick(client, "create_interface", nil)
    if type(native) ~= "function" then return nil end
    local ok, value = pcall(native, ...)
    if not ok then return nil end
    return value
end
local function __kitty_set_clan_tag(value)
    local native = __kitty_pick(client, "set_clan_tag", nil)
    if type(native) ~= "function" then return false end
    local ok, result = pcall(native, tostring(value or ""))
    if not ok then return false end
    return result
end
local function __kitty_renderer(name, ...)
    local native = type(renderer) == "table" and renderer[name] or nil
    if type(native) ~= "function" then return nil end
    local ok, a, b, c = pcall(native, ...)
    if not ok then return nil end
    return a, b, c
end
local function __kitty_world_to_screen(...)
    local x, y = __kitty_renderer("world_to_screen", ...)
    if x == nil or y == nil then return nil end
    return tonumber(x), tonumber(y)
end
local function __kitty_measure_text(...)
    local width, height = __kitty_renderer("measure_text", ...)
    return tonumber(width) or 0, tonumber(height) or 0
end
local function __kitty_load_texture(name, ...)
    return __kitty_renderer(name, ...)
end
local function __kitty_plist_get(...)
    local native = type(plist) == "table" and plist.get or nil
    if type(native) == "function" then
        local ok, value = pcall(native, ...)
        if ok then return value end
    end
    return nil
end
local function __kitty_plist_set(...)
    local native = type(plist) == "table" and plist.set or nil
    if type(native) == "function" then return pcall(native, ...) end
end
local function __kitty_panorama_loadstring_offline(...)
    -- Remote/image-capable JavaScript generated by the original runtime is not
    -- compiled in the offline build.  Preserve the loader's callable contract.
    return function(...) return nil end
end
local function __kitty_panorama_open(...)
    local native = type(panorama) == "table" and panorama.open or nil
    if type(native) == "function" then
        local ok, value = pcall(native, ...)
        if ok and type(value) == "table" then return value end
    end
    local noapi = setmetatable({}, {__index = function() return __kitty_noop end})
    return setmetatable({GameStateAPI = noapi}, {__index = function() return noapi end})
end
local function __kitty_random(a, b)
    if a == nil then return math.random() end
    if b == nil then return math.random(tonumber(a) or 1) end
    a, b = tonumber(a) or 0, tonumber(b) or 1
    if a > b then a, b = b, a end
    return math.random(math.floor(a), math.floor(b))
end
local __kitty_atan2 = math.atan2 or function(y, x) return math.atan(y, x) end

local __kitty_initializing = true
local __kitty_native_find_signature = __kitty_pick(client, "find_signature", nil)
local function __kitty_find_signature_startup_only(...)
    if not __kitty_initializing or type(__kitty_native_find_signature) ~= "function" then return nil end
    local ok, value = pcall(__kitty_native_find_signature, ...)
    if not ok then return nil end
    return value
end


local __kitty_factory = function(i)
  local t = i[0]
  local api = {
    materialsystem_find_materials = t[7],
    globals_absoluteframetime = t[18],
    globals_chokedcommands = t[20],
    globals_tickcount = t[23],
    globals_curtime = t[26],
    globals_tickinterval = t[28],
    globals_realtime = t[30],
    globals_maxplayers = t[31],
    entity_get_local_player = t[32],
    entity_is_enemy = t[33],
    entity_get_bounding_box = t[34],
    entity_get_all = t[35],
    entity_set_prop = t[36],
    entity_get_player_weapon = t[37],
    entity_get_steam64 = t[38],
    entity_hitbox_position = t[39],
    entity_get_player_resource = t[40],
    entity_get_esp_data = t[41],
    entity_is_dormant = t[42],
    entity_get_player_name = t[43],
    entity_get_game_rules = t[44],
    entity_get_classname = t[45],
    entity_get_origin = t[46],
    entity_get_prop = t[47],
    entity_get_players = t[49],
    entity_is_alive = t[50],
    client_current_threat = t[52],
    client_userid_to_entindex = t[54],
    client_set_event_callback = t[56],
    client_screen_size = t[57],
    client_trace_bullet = t[58],
    client_timestamp = t[59],
    client_color_log = t[60],
    client_key_state = t[64],
    client_create_interface = t[65],
    client_random_int = t[66],
    client_latency = t[67],
    client_set_clan_tag = t[68],
    client_find_signature = t[69],
    client_log = t[70],
    client_fire_event = t[71],
    client_delay_call = t[72],
    client_trace_line = t[78],
    client_error_log = t[84],
    client_visible = t[85],
    client_exec = t[86],
    client_set_cvar = t[88],
    client_eye_position = t[91],
    client_update_player_list = t[92],
    client_camera_angles = t[93],
    client_unset_event_callback = t[95],
    client_system_time = t[96],
    ui_mouse_position = t[105],
    ui_is_menu_open = t[108],
    ui_menu_size = t[113],
    ui_menu_position = t[115],
    renderer_load_svg = t[125],
    renderer_world_to_screen = t[126],
    renderer_circle_outline = t[127],
    renderer_rectangle = t[128],
    renderer_gradient = t[129],
    renderer_circle = t[130],
    renderer_text = t[131],
    renderer_line = t[132],
    renderer_load_png = t[134],
    renderer_triangle = t[135],
    renderer_measure_text = t[136],
    renderer_load_rgba = t[137],
    renderer_indicator = t[138],
    renderer_texture = t[139],
    plist_get = t[140],
    plist_set = t[141],
    panorama_loadstring = t[142],
    panorama_open = t[143],
    math_ceil = t[144],
    math_cos = t[148],
    math_random = t[150],
    math_max = t[151],
    math_atan2 = t[152],
    math_floor = t[154],
    math_sqrt = t[155],
    math_deg = t[156],
    math_abs = t[161],
    math_min = t[162],
    math_sin = t[163],
    math_rad = t[171],
  }
  return function()
    local i = function(B, Z)
      local m, Q = pcall(__kitty_require, B)
      ;
      if m then
        return Q
      else
        return error(Z)
      end
      ;
    end
    ;
    local B = i("ffi", "~ Failed to require FFI, please make sure Allow unsafe scripts is enabled!")
    ;
    local Z = i("gamesense/pui", "~ Download pui library: https://gamesense.pub/forums/viewtopic.php?id=41761")
    ;
    local m = i("gamesense/http", "~ Download HTTP library: https://gamesense.pub/forums/viewtopic.php?id=21619")
    ;
    local Q = i("gamesense/base64", "~ Module base64 not found")
    ;
    local u = i("gamesense/clipboard", "~ Download clipboard library: https://gamesense.pub/forums/viewtopic.php?id=28678")
    ;
    local E = i("gamesense/entity", "~ Download entity library: https://gamesense.pub/forums/viewtopic.php?id=27529")
    ;
    local v = i("gamesense/csgo_weapons", "~ csgo_weapons libriary not found")
    ;
    local q = i("json", "~ Missing Json")
    ;
    i("gamesense/trace", "~ Missing trace_lib")
    ;
    local k = i("vector", "~ Missing Vector")
    ;
    local I = i("bit", "~ Missing Bit")
    ;
    i("gamesense/easing", "~ Missing Easing")
    ;
    local R = i("gamesense/images", "~ Missing Images")
    ;
    local n = i("gamesense/surface", "~ Missing Surface")
    ;
    local G = i("gamesense/chat", "~ Missing Chat")
    ;
    local F = i("gamesense/localize", "~ Missing localize")
    ;
    local y = i("gamesense/antiaim_funcs", "~ Missing antiaim_funcs")
    ;
    local i, T = (api.client_screen_size)()
    ;
    local M = (api.client_timestamp)()
    ;
    local w = {
    }
    ;
    function w.set_event_callback(o, Y, D)
      local f = (D and (api.client_set_event_callback)) or (api.client_unset_event_callback)
      ;
      f(o, Y)
      ;
    end
    ;
    local o = {
    }
    ;
    local Y = {
    }
    ;
    local D = {
    }
    ;
    local f = {
    }
    ;
    local H = {
      create = function(e, l, U, V, J, d, O, z, X, P, h, a)
        if not e[l] then
          e[l] = {
            x = 0,
            y = 0,
          }
          ;
        end
        ;
        local N, C = U.x, U.y
        ;
        local U, S = V.x, V.y
        ;
        local V = {
          (api.ui_mouse_position)(),
        }
        ;
        if D[l] == nil then
          D[l] = {
            x = N,
            y = C,
          }
          ;
        end
        ;
        local A = e:is_near_border_zone(l, V[1], V[2])
        ;
        local j = e:is_inside_border_zone(l, V[1], V[2])
        ;
        local x = {
          (api.ui_menu_position)(),
        }
        ;
        local p = {
          (api.ui_menu_size)(),
        }
        ;
        local W = (V[1] >= x[1]) and (V[1] <= (x[1] + p[1])) and (V[2] >= x[2]) and (V[2] <= (x[2] + p[2]))
        ;
        if W then
          for x in pairs(o) do
            o[x] = nil
            ;
          end
          ;
          for x in pairs(Y) do
            Y[x] = nil
            ;
          end
          ;
        end
        ;
        local x = (not W) and (V[1] >= N) and (V[1] <= (N + U)) and (V[2] >= C) and (V[2] <= (C + S))
        ;
        local p = false
        ;
        for s, c in pairs(o) do
          if (s ~= l) and (c == s) then
            p = true
            ;
            break
            ;
          end
          ;
        end
        ;
        local s = o[l] == l
        ;
        if x and (api.ui_is_menu_open)() and (not p) and (not W) then
          local p = not j
          ;
          if (api.client_key_state)(1) and (o[l] == nil) and p then
            o[l] = l
            ;
            e[l].start_mouse_x = V[1]
            ;
            e[l].start_mouse_y = V[2]
            ;
            e[l].start_x = (J and J:get()) or N
            ;
            e[l].start_y = (d and d:get()) or C
            ;
            e[l].start_w = (O and O:get()) or U
            ;
            e[l].start_h = (z and z:get()) or S
            ;
            e[l].is_snapped = false
            ;
          end
          ;
          if (api.client_key_state)(2) and (Y[l] == nil) and p then
            Y[l] = true
            ;
            if e[l].on_right_click then
              e[l].on_right_click()
              ;
            end
            ;
          end
          ;
        end
        ;
        if not (api.client_key_state)(1) then
          if o[l] == l then
            o[l] = nil
            ;
          end
          ;
        end
        ;
        if not (api.client_key_state)(2) then
          if Y[l] then
            Y[l] = nil
            ;
          end
          ;
        end
        ;
        if s and (api.ui_is_menu_open)() and (not W) then
          local N, C = (api.client_screen_size)()
          ;
          local p = e[l].start_x + (V[1] - e[l].start_mouse_x)
          ;
          local c = e[l].start_y + (V[2] - e[l].start_mouse_y)
          ;
          local V = e[l].start_w
          ;
          local L = e[l].start_h
          ;
          local K = ((X ~= nil) and X) or 0
          ;
          local X = ((P ~= nil) and P) or 0
          ;
          local P = ((h ~= nil) and h) or (N - U)
          ;
          local U = ((a ~= nil) and a) or (C - S)
          ;
          local h = e:is_inside_border_zone(l, p, c) or e:is_inside_border_zone(l, p + V, c) or e:is_inside_border_zone(l, p, c + L) or e:is_inside_border_zone(l, p + V, c + L)
          ;
          if not h then
            if J ~= nil then
              p = (api.math_max)(K, (api.math_min)(P, p))
              ;
              J:set(p)
              ;
            end
            ;
            if d ~= nil then
              c = (api.math_max)(X, (api.math_min)(U, c))
              ;
              d:set(c)
              ;
            end
            ;
            if (O ~= nil) and (V ~= nil) then
              O:set((api.math_max)(10, (api.math_min)(N, V)))
              ;
            end
            ;
            if (z ~= nil) and (L ~= nil) then
              z:set((api.math_max)(10, (api.math_min)(C, L)))
              ;
            end
            ;
          end
          ;
        end
        ;
        return {
          hovered = x,
          dragging = (s and (not W)),
          right_clicked = ((Y[l] == true) and (not W)),
          near_border = A,
          inside_border = j,
          snapped = (e[l].is_snapped or false),
          in_menu = W,
        }
      end,
      add_border_zone = function(e, e, l)
        if not f[e] then
          f[e] = {
          }
          ;
        end
        ;
        table.insert(f[e], {
          x = (l.x or 0),
          y = (l.y or 0),
          w = (l.w or 0),
          h = (l.h or 0),
          threshold = (l.threshold or 5),
          enabled = (l.enabled ~= false),
        })
        ;
      end,
      clear_border_zones = function(e, e)
        f[e] = nil
        ;
      end,
      is_near_border_zone = function(e, e, l, U)
        if not f[e] then
          return false
        end
        ;
        for V, V in ipairs(f[e]) do
          if V.enabled then
            local e = {
              x = (V.x - V.threshold),
              y = (V.y - V.threshold),
              w = (V.w + (V.threshold * 2)),
              h = (V.h + (V.threshold * 2)),
            }
            ;
            if (l >= e.x) and (l <= (e.x + e.w)) and (U >= e.y) and (U <= (e.y + e.h)) then
              return true
            end
            ;
          end
          ;
        end
        ;
        return false
      end,
      is_inside_border_zone = function(e, e, l, U)
        if not f[e] then
          return false
        end
        ;
        for V, V in ipairs(f[e]) do
          if V.enabled then
            if (l >= V.x) and (l <= (V.x + V.w)) and (U >= V.y) and (U <= (V.y + V.h)) then
              return true
            end
            ;
          end
          ;
        end
        ;
        return false
      end,
      render_border_zones = function(e, e)
        if not f[e] then
          return 
        end
        ;
        for l, U in ipairs(f[e]) do
          if U.enabled then
            (api.renderer_rectangle)(U.x, U.y, U.w, U.h, 255, 0, 0, 80)
            ;
            (api.renderer_rectangle)(U.x - U.threshold, U.y - U.threshold, U.w + (U.threshold * 2), U.h + (U.threshold * 2), 255, 255, 0, 30)
            ;
            (api.renderer_text)(U.x, U.y - 12, 255, 255, 255, 255, nil, 0, "border " .. l)
            ;
          end
          ;
        end
        ;
      end,
      set_right_click_callback = function(f, e, l)
        if not f[e] then
          f[e] = {
          }
          ;
        end
        ;
        f[e].on_right_click = l
        ;
      end,
      is_dragging = function(f, f)
        return o[f] == f
      end,
      is_right_clicked = function(f, f)
        return Y[f] == true
      end,
      reset_drag = function(f, f)
        o[f] = nil
        ;
      end,
      reset_button = function(o, o)
        Y[o] = nil
        ;
      end,
      get_position = function(o, o, Y, f)
        if Y and f then
          return {
            x = Y:get(),
            y = f:get(),
          }
        end
        ;
        return D[o] or {
          x = 0,
          y = 0,
        }
      end,
      get_size = function(o, o, o, Y)
        if o and Y then
          return {
            x = o:get(),
            y = Y:get(),
          }
        end
        ;
        return {
          x = 0,
          y = 0,
        }
      end,
    }
    ;
    local function o(Y, D)
      m.get(Y, function(m, Y)
        if (not m) or (Y.status ~= 200) then
          (api.client_error_log)(string.format("Could not retrieve asset '%s' from server. Error code: %d", D, Y.status))
          ;
          return 
        end
        ;
        writefile(D, Y.body)
        ;
      end)
      ;
    end
    ;
    local function m(Y, D, f)
      return ((D - Y) * f) + Y
    end
    ;
    local function Y(D, f, e)
      if f > D then
        return f
      elseif e < D then
        return e
      else
        return D
      end
      ;
    end
    ;
    local function D(f, e, l)
      l = l or 0.005
      ;
      l = Y((api.globals_absoluteframetime)() * l * 175, 0.01, 1)
      ;
      local U = m(f, e, l)
      ;
      if (e == 0) and (U < 0.01) and (U > -0.01) then
        U = 0
        ;
      elseif (e == 1) and (U < 1.01) and (U > 0.99) then
        U = 1
        ;
      end
      ;
      return U
    end
    ;
    local function m(f, e, l)
      return f + ((e - f) * l)
    end
    ;
    local function f(e, l, U, V, J, d)
      return (api.math_sqrt)(((V - e) ^ 2) + ((J - l) ^ 2) + ((d - U) ^ 2))
    end
    ;
    local function e(l, U)
      local V = k((api.entity_get_origin)(l))
      ;
      local l = k((api.client_camera_angles)())
      ;
      local J = (api.math_rad)(l.y)
      ;
      local l = k(-(api.math_cos)(J), -(api.math_sin)(J), 0)
      ;
      local J = k(V.x, V.y, V.z + 64)
      ;
      local V = k(J.x + (l.x * U), J.y + (l.y * U), J.z)
      ;
      local l = (api.client_trace_line)((api.entity_get_local_player)(), J.x, J.y, J.z, V.x, V.y, V.z, 1)
      ;
      local V = U
      ;
      local J = false
      ;
      if l < 1 then
        V = (l * U) - 20
        ;
        J = true
        ;
      end
      ;
      return (api.math_max)(V, 0), J
    end
    ;
    local l = {
      base_speed = 0.095,
      _list = {
      },
      _time = {
      },
    }
    ;
    function l.new(U, V, J, d)
      J = J or l.base_speed
      ;
      l._list[U] = l._list[U] or d or 0
      ;
      l._list[U] = D(l._list[U], V, J)
      ;
      l._time[U] = (api.globals_realtime)()
      ;
      return l._list[U]
    end
    ;
    local U = vtable_bind("client.dll", "VClientEntityList003", 3, "void*(__thiscall*)(void*, int)")
    ;
    local V = vtable_thunk(2, "void(__thiscall*)(void*, float)")
    ;
    local J = {
    }
    ;
    function J.RGBAtoHEX(d, O, z, X)
      d = (api.math_max)(0, (api.math_min)(255, d or 0))
      ;
      O = (api.math_max)(0, (api.math_min)(255, O or 0))
      ;
      z = (api.math_max)(0, (api.math_min)(255, z or 0))
      ;
      X = (api.math_max)(0, (api.math_min)(255, X or 255))
      ;
      return string.format("%02x%02x%02x%02x", d, O, z, X)
    end
    ;
    function J.gradient_text(d, O, z, X, P, h, a, N, C, S)
      if #O == 0 then
        return O
      end
      ;
      local A, j = {
      }, 1
      ;
      local x = a - z
      ;
      local a = N - X
      ;
      local N = C - P
      ;
      local C = S - h
      ;
      for S = 1, #O do
        local p = ((S - 1) / (#O - 1)) + d
        ;
        local d = (api.math_abs)((api.math_cos)(p))
        ;
        A[j] = "\007" .. J.RGBAtoHEX(z + (x * d), X + (a * d), P + (N * d), h + (C * d))
        ;
        A[j + 1] = O:sub(S, S)
        ;
        j = j + 2
        ;
      end
      ;
      return table.concat(A)
    end
    ;
    function J.multi_gradient_text(d, O, z, X, P)
      if #O == 0 then
        return O
      end
      ;
      if (not z) or (not X) or (not P) then
        return O
      end
      ;
      local h, a = {
      }, 1
      ;
      local N = #O
      ;
      for C = 1, N do
        local S = (C - 1) / (N - 1)
        ;
        local N = S + d
        ;
        local d = N - (api.math_floor)(N)
        ;
        local N, S, A, j = 255, 255, 255, 255
        ;
        if d < 0.33333333333333 then
          local x = d * 3
          ;
          N = z[1] + ((X[1] - z[1]) * x)
          ;
          S = z[2] + ((X[2] - z[2]) * x)
          ;
          A = z[3] + ((X[3] - z[3]) * x)
          ;
          j = z[4] + ((X[4] - z[4]) * x)
          ;
        elseif d < 0.66666666666667 then
          local x = (d - 0.33333333333333) * 3
          ;
          N = X[1] + ((P[1] - X[1]) * x)
          ;
          S = X[2] + ((P[2] - X[2]) * x)
          ;
          A = X[3] + ((P[3] - X[3]) * x)
          ;
          j = X[4] + ((P[4] - X[4]) * x)
          ;
        else
          local X = (d - 0.66666666666667) * 3
          ;
          N = P[1] + ((z[1] - P[1]) * X)
          ;
          S = P[2] + ((z[2] - P[2]) * X)
          ;
          A = P[3] + ((z[3] - P[3]) * X)
          ;
          j = P[4] + ((z[4] - P[4]) * X)
          ;
        end
        ;
        h[a] = "\007" .. J.RGBAtoHEX(N, S, A, j)
        ;
        h[a + 1] = O:sub(C, C)
        ;
        a = a + 2
        ;
      end
      ;
      return table.concat(h)
    end
    ;
    function J.lazy_lerp(d, O, z)
      d = tonumber(d) or 0
      ;
      O = tonumber(O) or 0
      ;
      z = (api.math_max)(0, (api.math_min)(1, tonumber(z) or 0))
      ;
      return d + ((O - d) * z * z * (3 - (2 * z)))
    end
    ;
    function J.lerp_color(d, O, z)
      local X, P, h, a = d[1] or 255, d[2] or 255, d[3] or 255, d[4] or 255
      ;
      local d, N, C, S = O[1] or 255, O[2] or 255, O[3] or 255, O[4] or 255
      ;
      return {
        J.lazy_lerp(X, d, z),
        J.lazy_lerp(P, N, z),
        J.lazy_lerp(h, C, z),
        J.lazy_lerp(a, S, z),
      }
    end
    ;
    function J.normalize_color(d)
      if type(d) ~= "table" then
        return {
          255,
          255,
          255,
          255,
        }
      end
      ;
      if type(d[1]) == "table" then
        d = d[1]
        ;
      end
      ;
      local O = (api.math_max)(0, (api.math_min)(255, tonumber(d[1]) or tonumber(d.r) or 255))
      ;
      local z = (api.math_max)(0, (api.math_min)(255, tonumber(d[2]) or tonumber(d.g) or 255))
      ;
      local X = (api.math_max)(0, (api.math_min)(255, tonumber(d[3]) or tonumber(d.b) or 255))
      ;
      local P = (api.math_max)(0, (api.math_min)(255, tonumber(d[4]) or tonumber(d.a) or 255))
      ;
      return {
        O,
        z,
        X,
        P,
      }
    end
    ;
    function J.get_color_str(d)
      d = J.normalize_color(d)
      ;
      return string.format("\007%02x%02x%02x%02x", d[1], d[2], d[3], d[4])
    end
    ;
    function J.get_gradient(d, O, z, X, P, h)
      local a = (api.globals_realtime)() * h * 2 * math.pi
      ;
      local h = ((api.math_sin)(a) + 1) / 2
      ;
      local a = (api.math_max)(0, (api.math_min)(1, h))
      ;
      local h = J.normalize_color(z)
      ;
      local z = J.normalize_color(X)
      ;
      local X = J.normalize_color(P)
      ;
      local P
      ;
      if O == "2x" then
        P = J.lerp_color(h, z, a)
        ;
      elseif O == "3x" then
        if a < 0.5 then
          P = J.lerp_color(h, z, a * 2)
          ;
        else
          P = J.lerp_color(z, X, (a - 0.5) * 2)
          ;
        end
        ;
      else
        P = h
        ;
      end
      ;
      if d and (d ~= "") then
        local O = J.get_color_str(P)
        ;
        return O .. d
      else
        return P
      end
      ;
    end
    ;
    function J.color(d, O, z, X, P, h, a, N)
      local C = d
      ;
      local d = J.normalize_color(X)
      ;
      if (C == "Skeet") or (C ~= "Custom") then
        return function(X)
          return "\011" .. (X or "")
        end
      elseif C == "Custom" then
        local X = O
        ;
        if X == "Default" then
          local O = J.get_color_str(d)
          ;
          return function(C)
            return O .. (C or "")
          end
        elseif X == "Gradient" then
          local O = z
          ;
          if (O == "2x") or (O == "3x") then
            return function(z)
              if (not z) or (z == "") then
                return z
              end
              ;
              local X = (api.globals_realtime)() * (N or 1)
              ;
              if O == "2x" then
                local O = J.normalize_color(P)
                ;
                local N = J.normalize_color(h)
                ;
                return J.gradient_text(X, z, O[1], O[2], O[3], O[4], N[1], N[2], N[3], N[4])
              else
                local O = J.normalize_color(P)
                ;
                local P = J.normalize_color(h)
                ;
                local h = J.normalize_color(a)
                ;
                return J.multi_gradient_text(X, z, O, P, h)
              end
              ;
            end
          else
            local O = J.get_color_str(d)
            ;
            return function(z)
              return O .. (z or "")
            end
          end
          ;
        else
          local O = J.get_color_str(d)
          ;
          return function(z)
            return O .. (z or "")
          end
        end
        ;
      end
      ;
      local O = J.get_color_str(d)
      ;
      return function(d)
        return O .. (d or "")
      end
    end
    ;
    local d = {
    }
    ;
    function d.rec(O, z, X, P, h, a)
      h = (api.math_min)(X / 2, P / 2, h)
      ;
      local N, C, S, A = unpack(a)
      ;
      (api.renderer_rectangle)(O, z + h, X, P - (h * 2), N, C, S, A)
      ;
      (api.renderer_rectangle)(O + h, z, X - (h * 2), h, N, C, S, A)
      ;
      (api.renderer_rectangle)(O + h, (z + P) - h, X - (h * 2), h, N, C, S, A)
      ;
      (api.renderer_circle)(O + h, z + h, N, C, S, A, h, 180, 0.25)
      ;
      (api.renderer_circle)((O - h) + X, z + h, N, C, S, A, h, 90, 0.25)
      ;
      (api.renderer_circle)((O - h) + X, (z - h) + P, N, C, S, A, h, 0, 0.25)
      ;
      (api.renderer_circle)(O + h, (z - h) + P, N, C, S, A, h, -90.0, 0.25)
      ;
    end
    ;
    function d.rec_outline(O, z, X, P, h, a, N)
      h = (api.math_min)(X / 2, P / 2, h)
      ;
      local C, S, A, j = unpack(N)
      ;
      if h == 1 then
        (api.renderer_rectangle)(O, z, X, a, C, S, A, j)
        ;
        (api.renderer_rectangle)(O, (z + P) - a, X, a, C, S, A, j)
        ;
      else
        (api.renderer_rectangle)(O + h, z, X - (h * 2), a, C, S, A, j)
        ;
        (api.renderer_rectangle)(O + h, (z + P) - a, X - (h * 2), a, C, S, A, j)
        ;
        (api.renderer_rectangle)(O, z + h, a, P - (h * 2), C, S, A, j)
        ;
        (api.renderer_rectangle)((O + X) - a, z + h, a, P - (h * 2), C, S, A, j)
        ;
        (api.renderer_circle_outline)(O + h, z + h, C, S, A, j, h, 180, 0.25, a)
        ;
        (api.renderer_circle_outline)(O + h, (z + P) - h, C, S, A, j, h, 90, 0.25, a)
        ;
        (api.renderer_circle_outline)((O + X) - h, z + h, C, S, A, j, h, -90.0, 0.25, a)
        ;
        (api.renderer_circle_outline)((O + X) - h, (z + P) - h, C, S, A, j, h, 0, 0.25, a)
        ;
      end
      ;
    end
    ;
    function d.glow_module(O, z, X, P, h, a, N, C)
      local S, A, j, x = unpack(N)
      ;
      if C then
        d.rec(O, z, X, P + 1, a, C)
        ;
      end
      ;
      for N = 0, h do
        if (x * ((N / h) ^ 1)) > 5 then
          local C = {
            S,
            A,
            j,
            (x * ((N / h) ^ 2)),
          }
          ;
          d.rec_outline(O + (((N - h) - 1) * 1), z + (((N - h) - 1) * 1), X - (((N - h) - 1) * 1 * 2), (P + 1) - (((N - h) - 1) * 1 * 2), a + (1 * ((h - N) + 1)), 1, C)
          ;
        end
        ;
      end
      ;
    end
    ;
    function d.create_blur_panel(O, z, X, P, h, a, N, C, S, A, j, x, p, W, s)
      local c
      ;
      if j and ((j == "2x") or (j == "3x")) then
        c = J.get_gradient("", j, x, p, W, s)
        ;
        N, C, S, A = c[1], c[2], c[3], c[4]
        ;
      end
      ;
      for A = 5, 1, -1.0 do
        local j = A * 0.6
        ;
        local x = (api.math_floor)((h * 0.15 * ((5 - A) + 1)) / 5)
        ;
        d.rec(O - j, z - j, X + (j * 2), P + (j * 2), a + j, {
          (N * 0.4),
          (C * 0.4),
          (S * 0.4),
          x,
        })
        ;
      end
      ;
      d.rec(O, z, X, P, a, {
        25,
        25,
        25,
        (api.math_floor)(h * 0.85),
      })
      ;
      local A = (api.math_floor)(P * 0.4)
      ;
      (api.renderer_gradient)(O + a, z + a, X - (a * 2), A, N * 0.7, C * 0.7, S * 0.7, (api.math_floor)(h * 0.2), N * 0.5, C * 0.5, S * 0.5, 0, false)
      ;
      local A = (api.math_floor)(h * 0.25)
      ;
      (api.renderer_rectangle)(O + a, z, X - (a * 2), 1, N, C, S, A)
      ;
      (api.renderer_rectangle)(O + a, (z + P) - 1, X - (a * 2), 1, N, C, S, A)
      ;
      (api.renderer_rectangle)(O, z + a, 1, P - (a * 2), N, C, S, A)
      ;
      (api.renderer_rectangle)((O + X) - 1, z + a, 1, P - (a * 2), N, C, S, A)
      ;
      (api.renderer_circle_outline)(O + a, z + a, N, C, S, A, a, 180, 0.25, 1)
      ;
      (api.renderer_circle_outline)((O + X) - a, z + a, N, C, S, A, a, 270, 0.25, 1)
      ;
      (api.renderer_circle_outline)(O + a, (z + P) - a, N, C, S, A, a, -270.0, 0.25, 1)
      ;
      (api.renderer_circle_outline)((O + X) - a, (z + P) - a, N, C, S, A, a, 0, 0.25, 1)
      ;
    end
    ;
    function d.rounded_rectangle(O, z, X, P, h, a, N, C, S)
      z = z + S
      ;
      local A = {
        {
          (O + S),
          z,
          180,
        },
        {
          ((O + X) - S),
          z,
          90,
        },
        {
          (O + S),
          ((z + P) - (S * 2)),
          270,
        },
        {
          ((O + X) - S),
          ((z + P) - (S * 2)),
          0,
        },
      }
      ;
      local j = {
        {
          (O + S),
          z,
          (X - (S * 2)),
          (P - (S * 2)),
        },
        {
          (O + S),
          (z - S),
          (X - (S * 2)),
          S,
        },
        {
          (O + S),
          ((z + P) - (S * 2)),
          (X - (S * 2)),
          S,
        },
        {
          O,
          z,
          S,
          (P - (S * 2)),
        },
        {
          ((O + X) - S),
          z,
          S,
          (P - (S * 2)),
        },
      }
      ;
      for O, O in next, A do
        (api.renderer_circle)(O[1], O[2], h, a, N, C, S, O[3], 0.25)
        ;
      end
      ;
      for O, O in next, j do
        (api.renderer_rectangle)(O[1], O[2], O[3], O[4], h, a, N, C)
        ;
      end
      ;
    end
    ;
    local O = {
    }
    ;
    do
      local z = false
      ;
      local X = {
      }
      ;
      pcall(B.cdef, "        int AddFontResourceExA(const char *name, unsigned long fl, void *pdv);\n    ")
      ;
      do
        local P, h = pcall(B.load, "gdi32")
        ;
        if P and (h ~= nil) then
          local P = {
            "Inter-Regular.otf",
            "C:\\Users\\mitya\\Downloads\\Inter-Regular.otf",
          }
          ;
          for a, a in ipairs(P) do
            pcall(function()
              h.AddFontResourceExA(a, 16, nil)
              ;
            end)
            ;
          end
          ;
        end
        ;
      end
      ;
      local function P(h, a, N, C)
        local S = (api.client_create_interface)(h, a)
        ;
        if S == nil then
          return nil
        end
        ;
        local h = B.cast(C, B.cast("void***", S)[0][N])
        ;
        return function(...)
          return h(S, ...)
        end
      end
      ;
      local h = {
        draw_set_color = P("vguimatsurface.dll", "VGUI_Surface031", 15, "void(__thiscall*)(void*, int, int, int, int)"),
        draw_filled_rect = P("vguimatsurface.dll", "VGUI_Surface031", 16, "void(__thiscall*)(void*, int, int, int, int)"),
        draw_outlined_rect = P("vguimatsurface.dll", "VGUI_Surface031", 18, "void(__thiscall*)(void*, int, int, int, int)"),
        set_text_font = P("vguimatsurface.dll", "VGUI_Surface031", 23, "void(__thiscall*)(void*, unsigned long)"),
        set_text_color = P("vguimatsurface.dll", "VGUI_Surface031", 25, "void(__thiscall*)(void*, int, int, int, int)"),
        set_text_pos = P("vguimatsurface.dll", "VGUI_Surface031", 26, "void(__thiscall*)(void*, int, int)"),
        print_text = P("vguimatsurface.dll", "VGUI_Surface031", 28, "void(__thiscall*)(void*, const wchar_t*, int, int)"),
        create_font = P("vguimatsurface.dll", "VGUI_Surface031", 71, "unsigned int(__thiscall*)(void*)"),
        set_font_glyph = P("vguimatsurface.dll", "VGUI_Surface031", 72, "void(__thiscall*)(void*, unsigned long, const char*, int, int, int, int, unsigned long, int, int)"),
        get_text_size = P("vguimatsurface.dll", "VGUI_Surface031", 79, "void(__thiscall*)(void*, unsigned long, const wchar_t*, int&, int&)"),
      }
      ;
      local a = P("localize.dll", "Localize_001", 15, "int(__thiscall*)(void*, const char*, wchar_t*, int)")
      ;
      local P = B.typeof("wchar_t[?]")
      ;
      local N = B.typeof("int[1]")
      ;
      local function C(S)
        S = tostring(S or "")
        ;
        local A = P(1024)
        ;
        if a ~= nil then
          a(S, A, 1024)
          ;
        end
        ;
        return A, S:len()
      end
      ;
      local P = {
      }
      ;
      local function S(A, j, x, p)
        if (n ~= nil) and (n.create_font ~= nil) then
          local W, s = pcall(n.create_font, A, j, x, p or {
            512,
          })
          ;
          if W and (s ~= nil) then
            return s
          end
          ;
        end
        ;
        if (h.create_font == nil) or (h.set_font_glyph == nil) then
          return nil
        end
        ;
        local W = 0
        ;
        if type(p) == "table" then
          for s = 1, #p do
            W = W + p[s]
            ;
          end
          ;
        else
          W = p or 0
          ;
        end
        ;
        local p = string.format("%s:%d:%d:%d", A, j, x, W)
        ;
        if P[p] == nil then
          P[p] = h.create_font()
          ;
          h.set_font_glyph(P[p], A, j, x, 0, 0, W, 0, 0)
          ;
        end
        ;
        return P[p]
      end
      ;
      X.small = S("Inter", 10, 400, {
        512,
      })
      ;
      X.regular = S("Inter", 12, 400, {
        512,
      })
      ;
      X.medium = S("Inter", 13, 400, {
        512,
      })
      ;
      X.large = S("Inter", 15, 400, {
        512,
      })
      ;
      X.display = S("Inter", 18, 400, {
        512,
      })
      ;
      X.logo = S("Inter", 16, 400, {
        512,
      })
      ;
      z = (X.regular ~= nil) and (((n ~= nil) and (n.draw_text ~= nil) and (n.get_text_size ~= nil)) or ((h.print_text ~= nil) and (h.get_text_size ~= nil) and (a ~= nil)))
      ;
      local P = {
        small = "-",
        regular = nil,
        medium = nil,
        large = nil,
        display = nil,
        logo = nil,
      }
      ;
      function O.measure(a, S)
        a = a or "regular"
        ;
        S = tostring(S or "")
        ;
        if z and (X[a] ~= nil) then
          if (n ~= nil) and (n.get_text_size ~= nil) then
            local A, j, x = pcall(n.get_text_size, X[a], S)
            ;
            if A then
              return tonumber(j) or 0, tonumber(x) or 0
            end
            ;
          end
          ;
          local A = C(S)
          ;
          local j, x = N(), N()
          ;
          h.get_text_size(X[a], A, j, x)
          ;
          return tonumber(j[0]) or 0, tonumber(x[0]) or 0
        end
        ;
        return (api.renderer_measure_text)(P[a], S)
      end
      ;
      function O.text(a, N, S, A, j, x, p, W)
        p = p or "regular"
        ;
        W = tostring(W or "")
        ;
        x = (api.math_floor)(Y(x or 255, 0, 255))
        ;
        if (x <= 0) or (W == "") then
          return 
        end
        ;
        if z and (X[p] ~= nil) then
          if (n ~= nil) and (n.draw_text ~= nil) then
            local z = pcall(n.draw_text, (api.math_floor)(a), (api.math_floor)(N), (api.math_floor)(S), (api.math_floor)(A), (api.math_floor)(j), x, X[p], W)
            ;
            if z then
              return 
            end
            ;
          end
          ;
          local n, z = C(W)
          ;
          h.set_text_pos((api.math_floor)(a), (api.math_floor)(N))
          ;
          h.set_text_font(X[p])
          ;
          h.set_text_color((api.math_floor)(S), (api.math_floor)(A), (api.math_floor)(j), x)
          ;
          h.print_text(n, z, 0)
          ;
        else
          (api.renderer_text)((api.math_floor)(a), (api.math_floor)(N), S, A, j, x, P[p], 0, W)
          ;
        end
        ;
      end
      ;
      local function n(z, X)
        return (api.math_floor)(Y(z or 255, 0, 255) * X)
      end
      ;
      local function z()
        return (h.draw_set_color ~= nil) and (h.draw_filled_rect ~= nil)
      end
      ;
      local function X(P, a, N, C, S, A, j, x)
        if not z() then
          return false
        end
        ;
        P, a, N, C = (api.math_floor)(P), (api.math_floor)(a), (api.math_floor)(N), (api.math_floor)(C)
        ;
        if (N <= 0) or (C <= 0) then
          return true
        end
        ;
        h.draw_set_color((api.math_floor)(S), (api.math_floor)(A), (api.math_floor)(j), (api.math_floor)(x))
        ;
        h.draw_filled_rect(P, a, P + N, a + C)
        ;
        return true
      end
      ;
      local function P(h, a, N, C, S, A)
        if not z() then
          return false
        end
        ;
        A = J.normalize_color(A or {
          17,
          17,
          17,
          255,
        })
        ;
        local j, x, p, W = A[1], A[2], A[3], (api.math_floor)(Y(A[4] or 255, 0, 255))
        ;
        h, a, N, C = (api.math_floor)(h), (api.math_floor)(a), (api.math_floor)(N), (api.math_floor)(C)
        ;
        if (W <= 0) or (N <= 0) or (C <= 0) then
          return true
        end
        ;
        S = (api.math_floor)(Y(S or 0, 0, (api.math_min)(N, C) / 2))
        ;
        if S <= 1 then
          return X(h, a, N, C, j, x, p, W)
        end
        ;
        X(h, a + S, N, C - (S * 2), j, x, p, W)
        ;
        for A = 0, S - 1 do
          local s = (S - A) - 0.5
          ;
          local c = (api.math_floor)(S - (api.math_sqrt)((api.math_max)(0, (S * S) - (s * s))))
          ;
          local S = N - (c * 2)
          ;
          if S > 0 then
            X(h + c, a + A, S, 1, j, x, p, W)
            ;
            X(h + c, ((a + C) - A) - 1, S, 1, j, x, p, W)
            ;
          end
          ;
        end
        ;
        return true
      end
      ;
      function O.rect(h, a, N, C, S, A, j, x)
        x = (api.math_floor)(Y(x or 255, 0, 255))
        ;
        if x <= 0 then
          return 
        end
        ;
        if not X(h, a, N, C, S, A, j, x) then
          (api.renderer_rectangle)((api.math_floor)(h), (api.math_floor)(a), (api.math_floor)(N), (api.math_floor)(C), S, A, j, x)
          ;
        end
        ;
      end
      ;
      function O.panel(h, a, N, C, S, A, j)
        A = (api.math_floor)(Y(A or 255, 0, 255))
        ;
        if A <= 0 then
          return 
        end
        ;
        j = j or 6
        ;
        S = J.normalize_color(S or {
          155,
          143,
          204,
          255,
        })
        ;
        local x, p, W = S[1], S[2], S[3]
        ;
        if z() then
          P(h - 1, a + 2, N + 2, C + 2, j + 1, {
            0,
            0,
            0,
            n(A, 0.34),
          })
          ;
          P(h, a, N, C, j, {
            0,
            0,
            0,
            n(A, 0.92),
          })
          ;
          P(h + 1, a + 1, N - 2, C - 2, (api.math_max)(1, j - 1), {
            80,
            84,
            92,
            n(A, 0.34),
          })
          ;
          P(h + 2, a + 2, N - 4, C - 4, (api.math_max)(1, j - 2), {
            17,
            17,
            17,
            n(A, 0.86),
          })
          ;
          if N > (j * 2) then
            X(h + j, (a + C) - 1, N - (j * 2), 1, x, p, W, n(A, 0.42))
            ;
          end
          ;
          return 
        end
        ;
        d.rec(h - 1, a + 2, N + 2, C + 2, j + 1, {
          0,
          0,
          0,
          n(A, 0.34),
        })
        ;
        d.rec(h, a, N, C, j, {
          17,
          17,
          17,
          n(A, 0.86),
        })
        ;
        if (N > (j * 2)) and (C > 2) then
          (api.renderer_gradient)(h + j, a + 1, N - (j * 2), (api.math_min)(C - 2, 18), 255, 255, 255, n(A, 0.035), 255, 255, 255, 0, false)
          ;
        end
        ;
        d.rec_outline(h, a, N, C, j, 1, {
          0,
          0,
          0,
          n(A, 0.92),
        })
        ;
        d.rec_outline(h + 1, a + 1, N - 2, C - 2, (api.math_max)(1, j - 1), 1, {
          80,
          84,
          92,
          n(A, 0.34),
        })
        ;
        if N > (j * 2) then
          local S = (api.math_floor)((N - (j * 2)) / 2)
          ;
          if S > 0 then
            (api.renderer_gradient)(h + j, (a + C) - 1, S, 1, 0, 0, 0, 0, x, p, W, n(A, 0.62), true)
            ;
            (api.renderer_gradient)(h + j + S, (a + C) - 1, S, 1, x, p, W, n(A, 0.62), 0, 0, 0, 0, true)
            ;
          end
          ;
        end
        ;
      end
      ;
      function O.progress(h, a, N, C, S, A, j)
        j = (api.math_floor)(Y(j or 255, 0, 255))
        ;
        if j <= 0 then
          return 
        end
        ;
        S = Y(S or 0, 0, 1)
        ;
        A = J.normalize_color(A or {
          155,
          143,
          204,
          255,
        })
        ;
        local x, p, W = A[1], A[2], A[3]
        ;
        local A = (api.math_max)(1, (api.math_floor)(C / 2))
        ;
        if z() then
          P(h, a, N, C, A, {
            22,
            24,
            29,
            n(j, 0.82),
          })
          ;
          P(h + 1, a + 1, N - 2, C - 2, (api.math_max)(1, A - 1), {
            12,
            14,
            18,
            n(j, 0.42),
          })
          ;
          local z = (api.math_floor)(N * S)
          ;
          if z > 0 then
            P(h, a, z, C, A, {
              x,
              p,
              W,
              n(j, 0.88),
            })
            ;
            X(h + 1, a, (api.math_max)(0, z - 2), 1, 255, 255, 255, n(j, 0.18))
            ;
          end
          ;
          return 
        end
        ;
        d.rec(h, a, N, C, A, {
          22,
          24,
          29,
          n(j, 0.82),
        })
        ;
        d.rec_outline(h, a, N, C, A, 1, {
          86,
          90,
          100,
          n(j, 0.2),
        })
        ;
        local z = (api.math_floor)(N * S)
        ;
        if z > 0 then
          if z <= C then
            (api.renderer_rectangle)(h, a, z, C, x, p, W, n(j, 0.9))
            ;
          else
            d.rec(h, a, z, C, A, {
              x,
              p,
              W,
              n(j, 0.88),
            })
            ;
            (api.renderer_rectangle)(h + 1, a, (api.math_max)(0, z - 2), 1, 255, 255, 255, n(j, 0.18))
            ;
          end
          ;
        end
        ;
      end
      ;
      function O.colored_width(n, z)
        local X = 0
        ;
        for P = 1, #n do
          local h = O.measure(z or n[P].style or "regular", n[P].text or "")
          ;
          X = X + h
          ;
        end
        ;
        return X
      end
      ;
      function O.colored_text(n, z, X, P, h)
        local a = n
        ;
        for n = 1, #X do
          local N = X[n]
          ;
          local n = N.color or {
            235,
            236,
            242,
            255,
          }
          ;
          local X = N.text or ""
          ;
          local C = N.style or h or "regular"
          ;
          O.text(a, z, n[1], n[2], n[3], P, C, X)
          ;
          local n = O.measure(C, X)
          ;
          a = a + n
          ;
        end
        ;
        return a
      end
      ;
    end
    ;
    local n = {
      rage_cb = {
        Z.reference("RAGE", "Aimbot", "Enabled"),
      },
      dt = {
        Z.reference("RAGE", "Aimbot", "Double tap"),
      },
      dt_fakelag = Z.reference("RAGE", "Aimbot", "Double tap fake lag limit"),
      forcebaim = Z.reference("RAGE", "Aimbot", "Force body aim"),
      safepoint = Z.reference("RAGE", "Aimbot", "Force safe point"),
      minimum_damage_override = {
        Z.reference("RAGE", "Aimbot", "Minimum damage override"),
      },
      minimum_damage = {
        Z.reference("RAGE", "Aimbot", "Minimum damage"),
      },
      hitchance = Z.reference("rage", "aimbot", "minimum hit chance"),
      multipoint = Z.reference("rage", "aimbot", "multi-point scale"),
      automatic_scope = Z.reference("RAGE", "Aimbot", "Automatic scope"),
      target_hitbox = Z.reference("RAGE", "Aimbot", "Target hitbox"),
      multi_point = Z.reference("RAGE", "Aimbot", "Multi-point"),
      unsafe_box = Z.reference("RAGE", "Aimbot", "Avoid unsafe hitboxes"),
      delay_shot = Z.reference("Rage", "Other", "Delay shot"),
      auto_scop = Z.reference("Rage", "Aimbot", "Automatic scope"),
      spread = Z.reference("Rage", "Other", "Log misses due to spread"),
      accuracy_boost = Z.reference("Rage", "Other", "Accuracy boost"),
      qs_ref = {
        Z.reference("RAGE", "Aimbot", "Quick stop"),
      },
      dt_qs_ref = {
        Z.reference("RAGE", "Aimbot", "Double tap quick stop"),
      },
      enabled = Z.reference("AA", "Anti-aimbot angles", "Enabled"),
      pitch = {
        Z.reference("AA", "Anti-aimbot angles", "Pitch"),
      },
      yaw = {
        Z.reference("AA", "Anti-aimbot angles", "Yaw"),
      },
      yawbase = Z.reference("AA", "Anti-aimbot angles", "Yaw base"),
      yawjitter = {
        Z.reference("AA", "Anti-aimbot angles", "Yaw jitter"),
      },
      bodyyaw = {
        Z.reference("AA", "Anti-aimbot angles", "Body yaw"),
      },
      fsbodyyaw = Z.reference("AA", "anti-aimbot angles", "Freestanding body yaw"),
      edgeyaw = Z.reference("AA", "Anti-aimbot angles", "Edge yaw"),
      freestand = {
        Z.reference("AA", "Anti-aimbot angles", "Freestanding"),
      },
      roll = {
        Z.reference("AA", "Anti-aimbot angles", "Roll"),
      },
      fakeenabled = {
        Z.reference("AA", "Fake lag", "Enabled"),
      },
      amount = {
        Z.reference("AA", "Fake lag", "Amount"),
      },
      variance = {
        Z.reference("AA", "Fake lag", "Variance"),
      },
      limit = {
        Z.reference("AA", "Fake lag", "Limit"),
      },
      other_slowmotion = {
        Z.reference("AA", "Other", "Slow motion"),
      },
      other_legmovement = {
        Z.reference("AA", "Other", "Leg movement"),
      },
      other_fkpeek = {
        Z.reference("AA", "Other", "Fake peek"),
      },
      os = {
        Z.reference("AA", "Other", "On shot anti-aim"),
      },
      clantag = Z.reference("Misc", "Miscellaneous", "Clan tag spammer"),
      fov = Z.reference("Misc", "Miscellaneous", "Override FOV"),
      zoom = Z.reference("Misc", "Miscellaneous", "Override zoom FOV"),
      ping = {
        Z.reference("Misc", "Miscellaneous", "Ping spike"),
      },
      edge_jump = {
        Z.reference("Misc", "Movement", "Jump at edge"),
      },
      autopeek = {
        Z.reference("RAGE", "Other", "Quick peek assist"),
      },
      quickpeek_mode = Z.reference("RAGE", "Other", "Quick peek assist mode"),
      fakeduck = Z.reference("RAGE", "Other", "Duck peek assist"),
      scope_overlay = Z.reference("VISUALS", "Effects", "Remove scope overlay"),
      third_person_alive = Z.reference("VISUALS", "Effects", "Force third person (alive)"),
      output = Z.reference("MISC", "Miscellaneous", "Draw console output"),
    }
    ;
    local z = {
    }
    ;
    function z.get_elapsed_time()
      local X = (api.client_timestamp)() - M
      ;
      local P = (api.math_floor)(X / 3600)
      ;
      local h = (api.math_floor)((X - (P * 3600)) / 60)
      ;
      local a = (api.math_floor)((X - (P * 3600)) - (h * 60))
      ;
      return string.format("%02d:%02d:%02d", P, h, a)
    end
    ;
    function z.fix()
      local X = (api.entity_get_local_player)()
      ;
      if not X then
        return 
      end
      ;
      local P = (api.entity_get_prop)(X, "m_nTickBase") - (api.globals_tickcount)()
      ;
      local h = n.dt[1]:get() and n.dt[1]:get_hotkey() and (not n.fakeduck:get())
      ;
      local a = n.os[1]:get() and n.os[1]:get_hotkey() and (not n.fakeduck:get())
      ;
      local N = (api.entity_get_prop)(X, "m_hActiveWeapon")
      ;
      if N == nil then
        return 
      end
      ;
      local X = (api.entity_get_prop)(N, "m_iItemDefinitionIndex")
      ;
      if (X == nil) or (X == 64) then
        return 
      end
      ;
      local C = (api.entity_get_prop)(N, "m_fLastShotTime")
      ;
      if C == nil then
        return 
      end
      ;
      local N = (X == 40) or (X == 9) or (X == 64) or (X == 27) or (X == 29) or (X == 35)
      ;
      local X = (N and 0) or 0.5
      ;
      local N = ((api.globals_curtime)() - C) <= X
      ;
      if (P > 0) and h then
        if N then
          n.rage_cb[1]:set_hotkey("Always on")
          ;
        else
          n.rage_cb[1]:set_hotkey("On hotkey")
          ;
        end
        ;
      elseif (P > 0) and a then
        if N then
          n.rage_cb[1]:set_hotkey("Always on")
          ;
        else
          n.rage_cb[1]:set_hotkey("On hotkey")
          ;
        end
        ;
      else
        n.rage_cb[1]:set_hotkey("Always on")
        ;
      end
      ;
    end
    ;
    function z.block(X)
      if (api.ui_is_menu_open)() then
        if (api.client_key_state)(1) or (api.client_key_state)(2) then
          X.in_attack = false
          ;
          X.in_attack2 = false
          ;
        end
        ;
      end
      ;
    end
    ;
    function z.doubletap_charged()
      if (not (n.dt[1]:get() and n.dt[1]:get_hotkey())) and (not n.fakeduck:get()) then
        return false
      end
      ;
      if (not (api.entity_is_alive)((api.entity_get_local_player)())) or ((api.entity_get_local_player)() == nil) then
        return 
      end
      ;
      local X = (api.entity_get_prop)((api.entity_get_local_player)(), "m_hActiveWeapon")
      ;
      if X == nil then
        return false
      end
      ;
      local P = (api.entity_get_prop)((api.entity_get_local_player)(), "m_flNextAttack") + 0.01
      ;
      local h = (api.entity_get_prop)(X, "m_flNextPrimaryAttack")
      ;
      if h == nil then
        return 
      end
      ;
      local X = h + 0.01
      ;
      if (P == nil) or (X == nil) then
        return false
      end
      ;
      return ((P - (api.globals_curtime)()) < 0) and ((X - (api.globals_curtime)()) < 0)
    end
    ;
    (api.client_set_event_callback)("setup_command", z.block)
    ;
    (api.client_set_event_callback)("setup_command", z.fix)
    ;
    local X = Z.group("aa", "anti-aimbot angles")
    ;
    local P = Z.group("aa", "fake lag")
    ;
    local h = Z.group("aa", "other")
    ;
    local a = {
      name = ((_USER_NAME and _USER_NAME) or "Admin"),
      build = ((_SCRIPT_NAME and _SCRIPT_NAME) or "Kittyhook Secret"),
    }
    ;
    local N = {
      "Global",
      "Standing",
      "Walking",
      "Running",
      "Aerobic",
      "Aerobic+",
      "Crouch",
      "Crouch+",
      "Freestanding",
      "Manuals",
    }
    ;
    local C = {
      "Pistol",
      "Deagle",
      "Revolver",
      "Scout",
      "Auto",
      "Awp",
    }
    ;
    local S = {
      "Pistol",
      "Deagle",
      "Revolver",
      "Scout",
      "Auto",
      "Awp",
    }
    ;
    local A = X:label("\011Configurations Settings")
    ;
    local j = X:multiselect("\ndwa", {
      "Information",
      "Ragebot",
      "Anti-Aim",
      "Visuals",
      "Miscellaneous",
    })
    ;
    local x = {
      label = X:label("Hitchance Settings"),
      wp = X:combobox("\n", S),
    }
    ;
    local p = {
    }
    ;
    for W = 1, #S do
      p[W] = {
        label_ovr_hit = X:label("Override Hitchance"),
        ovr_hit = X:slider("\n", 0, 100, 0, true, "%", 1, {
          [0] = "Off",
        }),
        hot = X:hotkey("\nadwwa", true),
        label_ovr_air_hit = X:label("Air Hitchance"),
        ovr_air_hit = X:slider("\n", 0, 100, 0, true, "%", 1, {
          [0] = "Off",
        }),
      }
      ;
    end
    ;
    local W = {
      label = X:label(" "),
      jumpstop_hotkey = X:hotkey(" ", true),
      jumpstop_distance = X:slider("\nadwadwa", 350, 1000, 350, true, "ft", 1, {
        [350] = "Always on",
      }),
      jumpstop_delay = X:checkbox("Delay Shot"),
    }
    ;
    local s = X:label(" ")
    ;
    local c = {
      lb_main = P:label("\011" .. a.build .. " \011/ " .. "\r" .. a.name),
      main = P:combobox("\nadawdwada", {
        "\238\132\143 Information",
        "\238\139\189 Ragebot",
        "\238\135\158 Anti-Aim",
        "\238\135\159 Visuals",
        "\238\135\129 Miscellaneous",
      }),
      information = {
        user = P:label("\011User: \r" .. a.name),
        build = P:label("\011Build: \r" .. a.build:gsub("Kittyhook", " ")),
        linessoc = P:label(" "),
        session = P:label("\011Session: "),
        time = P:label("Time: "),
        kills = P:label("Kills: "),
        deaths = P:label("Deaths: "),
        lb_color = h:label("\011Color Settings"),
        color = h:combobox("\nColor", {
          "Skeet",
          "Custom",
        }),
        color_type = h:combobox("\nColor Type", {
          "Default",
          "Gradient",
        }),
        color_gradient = h:combobox("\nColor Gradient", {
          "2x",
          "3x",
        }),
        color_speed = h:slider("\nColor Speed", 1, 5, 2, true, " ", 1),
        lb_default_color = h:label("\011Default Color"),
        default_color = h:color_picker("\nColor", 255, 255, 255),
        lb_color1 = h:label("\011First Color"),
        color1 = h:color_picker("\nColor", 255, 255, 255),
        lb_color2 = h:label("\011Second Color"),
        color2 = h:color_picker("\nColor", 255, 255, 255),
        lb_color3 = h:label("\011Third Color"),
        color3 = h:color_picker("\nColor", 255, 255, 255),
        list = X:listbox("Config", " ", false),
        name = X:textbox("\nConfig name", " ", false),
        button_load = X:button("\238\132\130 Load"),
        button_save = X:button("\238\132\133 Save"),
        button_save_check = X:button("Are you sure?"),
        button_import = X:button("\238\133\139 Import"),
        button_export = X:button("\238\132\188 Export"),
        button_create = X:button("\238\132\132 Create"),
        button_delete = X:button("\238\132\135 Delete"),
      },
      ragebot = {
        lb_ = P:label(" "),
        lb_auto_tp = P:label("\011Automatic Teleport Settings"),
        auto_tp_hot = P:hotkey("\nadwadwa", true),
        auto_tp_air_check = P:checkbox("In Air Only"),
        lb_auto_tp_opt = P:label("\011Options"),
        auto_tp_opt = P:multiselect("\nadwad", {
          "Break",
          "Ignore JumpScout",
        }),
        lb_auto_tp_wp = P:label("Weapons"),
        auto_tp_wp = P:multiselect("\nWeapons", {
          "Pistols",
          "Deagle",
          "Scout",
          "Awp",
          "Zeus",
          "Knife",
        }),
        auto_tp_delay = P:slider("Automatic Delay", 0, 16, 0, true, "t", 1, {
          [0] = "Default",
        }),
        lb15 = P:label(" "),
        lb_magic_key = P:label("\011Magic Key Settings"),
        magic_key = P:hotkey("\nadwadwa", true),
        magic_hitbox = P:multiselect("\nadwadwa", {
          "Head",
          "Chest",
          "Stomach",
          "Arms",
          "Legs",
          "Feet",
        }),
        lb_100 = P:label(" "),
        en_forceshot = P:checkbox("\ndawdwa"),
        en_forceshot_ht = P:hotkey("\nadwa", true),
        lb_forceshot = P:label("dwadwa "),
        force_shot_weapon = P:multiselect("\nadwdwa", {
          "Pistol",
          "Deagle",
          "Revolver",
          "Scout",
          "AWP",
          "Auto",
        }),
        hitchance_force_shot = P:slider("\nHitchance", -1.0, 100, -1.0, true, "%", 1, {
          [-1.0] = "Auto",
        }),
        lb_main = X:label("Rage Settings"),
        resolver = X:checkbox("Jitter Correction"),
        target = X:checkbox("Target"),
        hitrate = X:multiselect("Hitrate", {
          "Shot/Hit",
          "Percentage",
        }),
        lb99 = X:label(" "),
        lb_autostop = X:label(" "),
        autostop = X:combobox("\nadwa", {
          "Helper",
          "Off",
        }),
        lb54 = X:label(" "),
        lb_inter = X:label(" "),
        inter = X:slider("\nawdwad", -1.0, 16, -1.0, true, " ", 1, {
          [-1.0] = "Off",
          [0] = "Automatic",
        }),
        lb2 = X:label(" "),
        lb_auto = X:label("\011Auto OS Settings"),
        cond = X:multiselect("Condition", {
          "Standing",
          "Running",
          "Walking",
          "Aerobic",
          "Aerobic+",
          "Crouch",
          "Crouch+",
        }),
        weapon = X:multiselect("Weapons", {
          "Pistol",
          "Deagle",
          "Revolver",
          "Scout",
          "AWP",
          "Auto",
        }),
        lb4 = X:label(" "),
        lb_noscope = X:label("Noscope mode"),
        noscope_wp = X:multiselect("Weapons", {
          "Scout",
          "AWP",
          "Auto",
        }),
        noscope_dist = X:slider("\n", 5, 60, 15, true, "ft", 1, {
          [5] = "Minimal",
          [30] = "Medium",
          [60] = "Maximum",
        }),
        noscope_hit = X:slider("\n", 0, 100, 55, true, "%", 1, {
          [0] = "Off",
        }),
        lb3 = X:label(" "),
        ai = X:checkbox("\nAI Peek Settings"),
        ai_hotkey = X:hotkey("\nadwad", true),
        lb_ai = X:label("\011AI Peek Settings"),
        ai_visual = X:checkbox("Render Zone"),
        ai_risk_mode = X:combobox("Risk Mode", {
          "Aggressive",
          "Balanced",
          "Safe",
        }),
        ai_hit = X:slider("Override Hitchance", 0, 100, 0, true, "%", 1, {
          [0] = "Off",
        }),
        ai_dm = X:slider("Override Damage", 0, 126, 0, true, " ", 1, {
          [0] = "Off",
        }),
        ai_delay = X:slider("Delay", 0, 100, 0, true, " ", 0.01, {
          [0] = "Off",
        }),
        ai_hitbox = X:multiselect("Hitbox", {
          "Head",
          "Chest",
          "Stomach",
          "Arms",
          "Legs",
          "Feet",
        }),
        ai_weapon = X:multiselect("Weapons Selection", C),
        main_switch = h:checkbox("\nAimtools"),
        main_label = h:label("\011Aimtools"),
        esp_flags = h:checkbox("ESP Flags"),
        esp_font = h:combobox("\nadwadwa", {
          "Small",
          "Verdana",
          "Bold",
        }),
        esp_color = h:color_picker(" ", 255, 255, 255),
        lb1 = h:label(" "),
        main_combobox = h:combobox("Weapon", C),
      },
      antiaim = {
        selection = P:combobox("\ndwada", {
          "\238\138\175 Builder",
          "\238\134\139 Features",
          "\238\135\163 Other",
        }),
        lb_side = P:label(" "),
        side_switch = P:combobox("\ndwadwad", {
          "T",
          "CT",
        }),
        send_ct = P:button("Send CT"),
        send_t = P:button("Send T"),
        label = X:label("\011Anti-aim \rcondition"),
        condition = X:combobox("\nAnti-aim conditions", N),
        lb_flick_settings = h:label("\011Flick Settings"),
        fl_hot = h:hotkey("\nEnable Flick Shot", true),
        pitch_type_fl = h:combobox("Pitch", {
          "Off",
          "Static",
          "Jitter",
          "Spin",
          "Spin[MOD]",
          "Random",
          "Random Ticks",
        }),
        pitch_static_fl = h:slider("Angle", -89.0, 89, 0, true, "\194\176", 1),
        pitch_mode1_fl = h:slider("Angle 1", -89.0, 89, 0, true, "\194\176", 1),
        pitch_mode2_fl = h:slider("Angle 2", -89.0, 89, 0, true, "\194\176", 1),
        pitch_speed_fl = h:slider("Angle Speed", -50.0, 50, 20, true, " ", 0.1),
        pitch_jitter_speed_fl = h:slider("Speed Ticks", 2, 14, 2, true, "t", 1, {
          [2] = " ",
        }),
        pitch_slow_def_fl = h:slider("Speed", 0, 10, 0, true, " ", 0.1),
        lb_features = X:label("Features"),
        features = X:multiselect("\nFeatures", {
          "Safe head",
          "Warmup AA/No Enemies",
          "Avoid Backstab",
          "E-Bomb Fix",
        }),
        avoid = X:slider("\nadwa", 350, 1000, 350, true, "ft", 1, {
          [350] = "Default",
        }),
        label4 = X:label(" "),
        lb_safe = X:label("Safe head overrides"),
        safe = X:multiselect("\nSafe head overrides", {
          "Knife on Air + Duck",
          "Taser on Air + Duck",
          "High distance",
        }),
        label_high = X:label("High Distance Options"),
        high_distance_options = X:multiselect("\nadwad", {
          "Standing",
          "Running",
          "Walking",
          "Aerobic",
          "Aerobic+",
          "Crouch",
          "Crouch+",
          "Manuals",
          "Freestanding",
        }),
        label_high_ep1 = X:label(" "),
        lb_safe_head = X:label("Safe head options"),
        safe_head = X:combobox("\nSafe head options", {
          "Offensive",
          "Defensive",
        }),
        label_safe = X:label(" "),
        lb_yaw_direction = X:label("Yaw directions"),
        yaw_direction = X:multiselect("\nYaw directions", {
          "Edge Yaw",
          "Freestanding",
          "Manuals",
        }),
        label12 = X:label(" "),
        edge_yaw = X:hotkey("Edge Yaw", false),
        freestanding_hotkey = X:hotkey("Freestanding hotkey", false),
        label5 = X:label(" "),
        lb_freestanding_disablers = X:label("Freestanding disablers"),
        freestanding_disablers = X:multiselect("\nFreestanding disablers", {
          "Walking",
          "Crouching",
          "Aerobic",
          "Manuals",
        }),
        lb_manuals_disablers = X:label("Manuals disablers"),
        manuals_disablers = X:multiselect("\nManuals disablers", {
          "Walking",
          "Crouching",
          "Aerobic",
        }),
        manuals_left = X:hotkey("Manual Left"),
        manuals_right = X:hotkey("Manual Right"),
        manuals_forward = X:hotkey("Manual Forward"),
        manuals_reset = X:hotkey("Manual Reset"),
        lb12 = h:label(" "),
        fake_label = h:label("\011FakeLag options"),
        fakeenabled = h:checkbox("Enabled"),
        fake_amount = h:combobox("Amount", {
          "Dynamic",
          "Maximum",
          "Fluctuate",
        }),
        fake_variance = h:slider("Variance", 0, 100, 0, true, "%", 1),
        fake_limit = h:slider("Limit", 1, 15, 1, true, " ", 1),
      },
      visuals = {
        globalize_dpi = X:checkbox("\nGlobalize DPI"),
        dpilb = X:label("\011Globalize DPI"),
        lb_recent = X:label("\011Recent Color"),
        recent_color = X:color_picker("\nColor", 255, 255, 255),
        lb1 = X:label(" "),
        lb_main = X:label("\011Visuals Settings"),
        lb2 = X:label(" "),
        lb_selection = X:label("\011Selection"),
        menu_selection = X:combobox("\nadwadwa", {
          "Main",
          "Prefer gamesense indicator",
        }),
        lb_space = X:label(" "),
        lb_menu_bl1 = P:label(" "),
        panorama_lb = P:label(" "),
        panorama_box = P:multiselect("\nadwwa", {
          "Dashboard Icon",
          "Scoreboard Icon",
          "Disable blur",
        }),
        custom_ind_gs_label = X:label("\011Feature indicators"),
        custom_ind_gs = X:checkbox("Enable animations\nfeature"),
        custom_ind_gs_color = X:checkbox("Enable custom color"),
        custom_ind_gs_colorcp = X:color_picker("cgsc", 255, 255, 255),
        custom_ind_gs_icon = X:checkbox("Add feature icons"),
        custom_ind_gs_size = X:slider("Adding to y", 6, 12, 12),
        custom_ind_gs_rect1 = X:slider("Weight size", 0, 15, 0),
        custom_ind_gs_rect = X:slider("Height size", 0, 4, 0),
        custom_ind_gs_back = X:slider("Background alpha", 25, 155, 50),
        crosshair = X:checkbox("\nEnablecri"),
        crosshair_label = X:label("\011Crosshair indicator"),
        cr_color_type = X:combobox("\nColor Type", {
          "Default",
          "Gradient",
        }),
        cr_color_gradient = X:combobox("\nColor Gradient", {
          "2x",
          "3x",
        }),
        cr_color_speed = X:slider("\nColor Speed", 1, 5, 2, true, " ", 1),
        cr_lb_default_color = X:label("\011Default Color"),
        cr_default_color = X:color_picker("\nColor", 255, 255, 255),
        cr_lb_color1 = X:label("\011First Color"),
        cr_color1 = X:color_picker("\nColor", 255, 255, 255),
        cr_lb_color2 = X:label("\011Second Color"),
        cr_color2 = X:color_picker("\nColor", 255, 255, 255),
        cr_lb_color3 = X:label("\011Third Color"),
        cr_color3 = X:color_picker("\nColor", 255, 255, 255),
        lb3 = X:label(" "),
        crosshair_select = X:multiselect("Statements", {
          "Glow module",
          "Desync",
          "State",
          "Double tap",
          "Onshot anti-aim",
          "Body aim",
          "Safe point",
          "Duck peek assist",
          "Minimum damage override",
          "Freestanding",
        }),
        lb6 = X:label(" "),
        arrows = X:checkbox("\nEnablearrows"),
        arrows_label = X:label("\011Arrows"),
        arrows_color = X:color_picker("ac", 255, 255, 255),
        arrows_type = X:combobox("\nadwadw", {
          "Kittyhook",
          "V4",
        }),
        v4_mode = X:multiselect("\nV4 Mode", {
          "Arrows",
          "Desync",
        }),
        arrows_scope = X:multiselect("On scope", {
          "Alpha",
          "Level",
        }),
        lb4 = X:label(" "),
        damage_ind = X:checkbox("\nEnabledamageind"),
        damage_label = X:label("\011Damage indicator"),
        damage_color = X:color_picker("dc", 255, 255, 255),
        damage_anim = X:checkbox("Disable animation\ndamageind"),
        damage_select = X:combobox("Font", {
          "Small",
          "Verdana",
          "Bold",
        }),
        lb5 = X:label(" "),
        tracer_en = X:checkbox("\nawdwada"),
        tracer_lb = X:label(" "),
        lb999 = X:label(" "),
        lb_world_to_screen = X:label("World Screen"),
        kibit_marker = X:multiselect("\nadwad", {
          "Hit",
          "Miss",
        }),
        kibit_color = X:color_picker(" ", 83, 255, 248),
        kibit_color2 = X:color_picker(" ", 255, 0, 0),
        kibit_miss = X:checkbox("Miss reason"),
        lb_ui = h:label("\011Solus UI"),
        ui_main = h:multiselect("\ndwad", {
          "Watermark",
          "Keybinds",
          "Spectator",
          "Velocity",
          "Defensive",
        }),
        lb_water = h:label("\011Watermark Settings"),
        water_main = h:multiselect("\nWatermark Menu", {
          "Water",
          "Build",
          "Name",
          "Ping",
          "FPS",
          "Time",
        }),
        lb_hotkeys = h:label("Hotkeys"),
        hotkey_item = h:multiselect("\nHotkeys", {
          "Double tap",
          "On shot anti-aim",
          "Override damage",
          "Safe point",
          "Force baim",
          "Hitchance",
          "Automatic teleport",
          "Duck peek assist",
          "Jump scout",
          "Magic key",
          "AI Peek",
          "Edge yaw",
          "Freestanding",
          "Quick peek assist",
          "Ping spike",
          "Edge jump",
          "Slow motion",
        }),
        ui_color = h:combobox("\nadwadw", {
          "Once-color",
          "Multi-color",
        }),
        ui_lb_default_color = h:label("\011Default Color"),
        ui_default_color = h:color_picker("\nColor", 255, 255, 255),
        ui_lb_color1 = h:label("\011First Color"),
        ui_color1 = h:color_picker("\nColor", 255, 255, 255),
        ui_lb_color2 = h:label("\011Second Color"),
        ui_color2 = h:color_picker("\nColor", 255, 255, 255),
        ui_lb_color3 = h:label("\011Third Color"),
        ui_color3 = h:color_picker("\nColor", 255, 255, 255),
        ui_lb_color4 = h:label("\011Third Color"),
        ui_color4 = h:color_picker("\nColor", 255, 255, 255),
        ui_lb_color5 = h:label("\011Third Color"),
        ui_color5 = h:color_picker("\nColor", 255, 255, 255),
      },
      misc = {
        shared_lb = X:label(" "),
        bluetooth = X:checkbox("Shared Icons"),
        shared_lb2 = X:label(" "),
        menu = P:combobox("\nadwad", {
          "\238\134\166 Misc",
          "\238\134\167 Other",
        }),
        lb_misc = X:label("\011Misc Settings"),
        quickswitch = X:checkbox("Quickswitch"),
        r8_round = X:checkbox("R8 \007FFFFFF2F ~ First/Half Round"),
        fast_ladder = X:checkbox("Fast ladder"),
        filter_console = X:checkbox("Filter console"),
        drop_nades = X:checkbox("Drop Nades"),
        drop_hotkey = X:hotkey("Hot", true),
        drop_items = X:multiselect("\nadwad", {
          "Molotov",
          "HE Grenade",
          "Smoke",
        }),
        clantag = X:checkbox("Clantag"),
        chat_revealer = X:checkbox("Chat revealer"),
        chat_spammer = X:checkbox("Trash talking"),
        chat_spammer_type = X:multiselect("\nTalking type", {
          "Kill",
          "Death",
        }),
        lb3 = X:label(" "),
        lb_aimbot = X:label("\011Aimbot Logs"),
        output_log = X:combobox("\nOutput", {
          "Output",
          "Screen",
        }),
        aimbot_on = X:multiselect("\nLog when", {
          "Hit",
          "Miss",
          "Another",
        }),
        aimbot_on1 = X:multiselect("\nLog when", {
          "Hit",
          "Miss",
          "Another",
        }),
        aimbot_hit = X:color_picker("hit", 255, 255, 255),
        aimbot_miss = X:color_picker("miss", 255, 255, 255),
        prefix_screen = X:checkbox("Prefix"),
        output_output = X:checkbox("Output"),
        output_lb = X:label(" "),
        output_font = X:combobox("Font", {
          "Small",
          "Verdana",
          "Bold",
        }),
        output_anim = X:checkbox("Enable animations"),
        output_x = X:slider("Start x\noutput", 0, 10, 10),
        output_y = X:slider("Start y\noutput", 0, 10, 10),
        lb_anim = X:label(" "),
        lb_animbr = X:label("\011Animation Settings"),
        tab_anim = X:combobox("\nadwadwa", {
          "Animation breakers",
          "Animation addons",
        }),
        anim_walk = X:combobox("Walking", {
          "Off",
          "Static",
          "Jitter",
          "Advanced Jitter",
          "Moonwalk",
          "Random",
        }),
        jitter_value = X:slider("Walking value", 0, 100, 100, true, "%", 1, {
          [0] = "Disabled",
          [35] = "Small",
          [50] = "Medium",
          [75] = "High",
          [100] = "Force",
        }),
        jitter_speed = X:slider("Jitter Speed", 0, 100, 100, true, "%", 1, {
          [0] = "Disabled",
          [35] = "Slowest",
          [75] = "Fastest",
          [100] = "Force",
        }),
        anim_air = X:combobox("Air", {
          "Off",
          "Static",
          "Random",
          "Moonwalk",
        }),
        anim_elem_air = X:slider("Air value", 0, 100, 0, true, "%", 1, {
          [0] = "Disabled",
          [35] = "Small",
          [50] = "Medium",
          [75] = "High",
          [100] = "Force",
        }),
        m_elements = X:multiselect("Addons", {
          "Leg breaker",
          "Kangaroo",
          "Adjust body lean",
          "Reset pitch on land",
          "Earthquake",
        }),
        body_lean_value = X:slider("Body lean value", 0, 100, 0, true, "%", 0.01, {
          [0] = "Disabled",
          [35] = "Small",
          [50] = "Medium",
          [75] = "High",
          [100] = "Extreme",
        }),
        lb_earth = X:label("\011Earthquake Settings"),
        state = X:multiselect("Statement\nanimbr", {
          "While in air",
          "Adjust body lean",
        }),
        speedearth = X:slider("Speed\nanimbr", 2, 10, 10),
        lb_other = X:label("\011Other Settings"),
        aspect_ratio = X:checkbox("Force aspect ratio"),
        aspect_ratio_slider = X:slider("\nAmount", 60, 250, 178, true, " ", 0.01, {
          [125] = "5:4",
          [133] = "4:3",
          [150] = "3:2",
          [160] = "16:10",
          [178] = "16:9",
          [200] = "2:1",
        }),
        third_person = X:checkbox("Third person"),
        third_person_slider = X:slider("\nDistance", 0, 250, 100),
        third_person_magic = X:checkbox("Disable third person (wall threshold)"),
        lb = X:label(" "),
        lb_view = X:label("\011Viewmodel Settings"),
        zoom = X:checkbox("Second zoom FOV"),
        zoom_fov = X:slider("\nadwad", 5, 40, 10, true, " ", 1),
        zoom_anim = X:checkbox("Animate zoom FOV"),
        viewmodel = X:checkbox("Viewmodel"),
        opposite_hand = X:checkbox("Opposite knife hand"),
        remove_sleeves = X:checkbox("Remove Sleeves"),
        vS = X:slider("\nViewmodel FOV", 0, 170, 68, true, " ", 1),
        xS = X:slider("\nViewmodel X", -250.0, 250, 0, true, " ", 0.1),
        yS = X:slider("\nViewmodel Y", -250.0, 250, 0, true, " ", 0.1),
        zS = X:slider("\nViewmodel Z", -250.0, 250, 0, true, " ", 0.1),
        lb2 = X:label(" "),
        lb_scope = X:label("\011Scope Settings"),
        viewinsc = X:checkbox("Force weapon in scope"),
        scope_overlay = X:checkbox("Scope Overlay"),
        scope_mode_ovr = X:combobox("\nadwa", {
          "V1",
          "V2",
        }),
        scope_disablers = X:multiselect("Disabler", {
          "Left",
          "Right",
          "Bottom",
          "Top",
        }),
        scope_color = X:color_picker("so", 255, 255, 255),
        scope_size = X:slider("Size", 0, 500, 190),
        scope_gap = X:slider("Gap", 0, 500, 15),
        scope_thickness = X:slider("Thickness", 1, 20, 1, true, " ", 1, {
          [1] = "Default",
        }),
        scope_position = X:combobox("Position", {
          "Default",
          "Rotate",
        }),
        scope_animation = X:multiselect("Animations\nscoverl", {
          "Alpha",
          "Overlay",
        }),
        buybot = h:checkbox("\ndwadwa "),
        lb_buybot = h:label("\011BuyBot Settings"),
        buybot_primary = h:combobox("Primary weapon", {
          "-",
          "SCAR20/G3SG1",
          "SSG-08",
          "AWP",
        }),
        buybot_secondary = h:combobox("Secondary weapon", {
          "-",
          "P250",
          "Dual Berettas",
          "TEC-9/Five Seven",
          "Deagle/R8",
        }),
        buybot_utility = h:multiselect("Utility", {
          "Kevlar",
          "Kevlar/Helmet",
          "HE Grenade",
          "Smoke",
          "Molotov",
          "Defuse kit",
          "Zeus",
        }),
        game_check = h:checkbox("\ndfasdwadwa"),
        lb_game = h:label("\011Optimization game"),
        game_list = h:multiselect("\ndawad", {
          "Fix chams color",
          "Disable dynamic lighting",
          "Disable dynamic shadows",
          "Disable ragdolls",
          "Disable eye gloss",
          "Disable bloom",
          "Disable particles",
          "Reduce breakable objects",
        }),
      },
      drag = {
        watermark = {
          x = X:slider("\ndwadwa", 0, i, i, true, " ", 1),
          y = X:slider("\ndwadwa", 0, T - 20, 8, true, " ", 1),
        },
        output = {
          y = X:slider("\ndwadwa", 200, (T / 2) + 380, 717, true, " ", 1),
        },
        hotkey = {
          x = X:slider("\ndwadwa", 0, i, 428, true, " ", 1),
          y = X:slider("\ndwadwa", 0, T, 563, true, " ", 1),
        },
        spectator = {
          x = X:slider("\ndwadwa", 0, i, 1500, true, " ", 1),
          y = X:slider("\ndwadwa", 0, T, 563, true, " ", 1),
        },
        crosshair = {
          y = X:slider("\nPosition y", 0, (T / 3) - 100, 183, true, " ", 1),
        },
        damage = {
          x = X:slider("\nPosition x", 0, i, 960, true, " ", 1),
          y = X:slider("\nPosition y", 0, T, 527, true, " ", 1),
        },
        arrows = {
          x = X:slider("\nPosition x", 20, 100, 40, true, " ", 1),
        },
        feature_ind = {
          y = X:slider("\nPosition y", T / 4, T / 2, 0, true, " ", 1),
        },
        velocity = {
          x = X:slider("\nPosition x", 0, i, (i / 2) - 48, true, " ", 1),
          y = X:slider("\nPosition y", 0, T, 300, true, " ", 1),
        },
        defensive = {
          x = X:slider("\nPosition x", 0, i, (i / 2) - 48, true, " ", 1),
          y = X:slider("\nPosition y", 0, T, 400, true, " ", 1),
        },
        wt = {
          x = X:slider("\nPosition x", 0, i, 0, true, " ", 1),
          y = X:slider("\nPosition y", 0, T, T / 2, true, " ", 1),
          wt_type = X:combobox("Type", {
            "Default",
            "Encode",
          }),
        },
      },
    }
    ;
    local L = {
    }
    ;
    function L.hide_menu(K)
      n.enabled:set_visible(K)
      ;
      n.pitch[1]:set_visible(K)
      ;
      n.pitch[2]:set_visible(K)
      ;
      n.yawbase:set_visible(K)
      ;
      n.yaw[1]:set_visible(K)
      ;
      n.yaw[2]:set_visible(K)
      ;
      n.yawjitter[1]:set_visible(K)
      ;
      n.yawjitter[2]:set_visible(K)
      ;
      n.roll[1]:set_visible(K)
      ;
      n.bodyyaw[1]:set_visible(K)
      ;
      n.bodyyaw[2]:set_visible(K)
      ;
      n.freestand[1]:set_visible(K)
      ;
      n.edgeyaw:set_visible(K)
      ;
      n.fakeenabled[1]:set_visible(K)
      ;
      n.amount[1]:set_visible(K)
      ;
      n.variance[1]:set_visible(K)
      ;
      n.limit[1]:set_visible(K)
      ;
      n.fsbodyyaw:set_visible(K)
      ;
      n.output:set_enabled(K)
      ;
    end
    ;
    function L.oth(K)
      n.other_slowmotion[1]:set_visible(K)
      ;
      n.other_legmovement[1]:set_visible(K)
      ;
      n.os[1]:set_visible(K)
      ;
      n.other_fkpeek[1]:set_visible(K)
      ;
    end
    ;
    (api.client_set_event_callback)("paint_ui", function()
      L.hide_menu(false)
      ;
      if (c.main:get() == "\238\135\158 Anti-Aim") and (c.antiaim.selection:get() == "\238\135\163 Other") then
        L.oth(true)
        ;
      else
        L.oth(false)
        ;
      end
      ;
    end)
    ;
    (api.client_set_event_callback)("shutdown", function()
      L.hide_menu(true)
      ;
      n.spread:set_enabled(true)
      ;
      n.spread:override()
      ;
    end)
    ;
    local L = {
    }
    ;
    function L.globalize_dpi()
      if not c.visuals.globalize_dpi:get() then
        return ""
      end
      ;
      return "d"
    end
    ;
    function L.table_contains(K, tn)
      if type(K) ~= "table" then
        return false
      end
      ;
      for Bn = 1, #K do
        if K[Bn] == tn then
          return true, Bn
        end
        ;
      end
      ;
      return false
    end
    ;
    function L.get_weapon_type(K)
      if K == 40 then
        return "scout"
      end
      ;
      if (K == 38) or (K == 11) then
        return "auto"
      end
      ;
      if K == 9 then
        return "awp"
      end
      ;
      if (K == 2) or (K == 3) or (K == 4) or (K == 30) or (K == 32) or (K == 36) or (K == 61) or (K == 63) then
        return "pistol"
      end
      ;
      if K == 64 then
        return "revolver"
      end
      ;
      if K == 1 then
        return "deagle"
      end
      ;
      return nil
    end
    ;
    function L.in_game()
      local K = (api.entity_get_local_player)()
      ;
      local tn = (api.entity_get_prop)(K, "m_iTeamNum")
      ;
      if tn ~= nil then
        return true
      else
        return false
      end
      ;
    end
    ;
    local K = L.globalize_dpi()
    ;
    local tn = {
    }
    ;
    for Bn = 1, #C do
      tn[Bn] = {
        options = h:combobox("\nadwa", {
          "Aimbot",
          "B&S",
        }),
        hitscan_lb = h:label(" "),
        hitscan = h:combobox("\nadwad", {
          "Higher than you",
          "Lower than you",
          "Lethal",
          "After X Misses",
          "HP lower than X",
        }),
        hitscan_high = h:slider("\ndwadwa", 0, 4, 0, true, " ", 1, {
          [0] = "Off",
          [1] = "Low",
          [2] = "Medium",
          [3] = "High",
          [4] = "Maximum",
        }),
        hitscan_low = h:slider("\ndwadwa", 0, 4, 0, true, " ", 1, {
          [0] = "Off",
          [1] = "Low",
          [2] = "Medium",
          [3] = "High",
          [4] = "Maximum",
        }),
        hitscan_leth = h:slider("\ndwadwa", 0, 4, 0, true, " ", 1, {
          [0] = "Off",
          [1] = "Low",
          [2] = "Medium",
          [3] = "High",
          [4] = "Maximum",
        }),
        hitscan_after_mis = h:slider("\ndwadwa", 0, 4, 0, true, " ", 1, {
          [0] = "Off",
          [1] = "Low",
          [2] = "Medium",
          [3] = "High",
          [4] = "Maximum",
        }),
        hitscan_misses = h:slider("\n~ Misses", 0, 10, 2),
        hitscan_lower_than_X = h:slider("\ndwadwa", 0, 4, 0, true, " ", 1, {
          [0] = "Off",
          [1] = "Low",
          [2] = "Medium",
          [3] = "High",
          [4] = "Maximum",
        }),
        hitscan_hp = h:slider("\n~ HP", 0, 100, 80),
        delay_lb = h:label(" "),
        delay = h:combobox("\nadwad", {
          "Higher than you",
          "Lower than you",
          "Lethal",
          "After X Misses",
          "HP lower than X",
        }),
        delay_high = h:slider("\ndwadwa", 0, 1, 0, true, " ", 1, {
          [0] = "Off",
          [1] = "On",
        }),
        delay_low = h:slider("\ndwadwa", 0, 1, 0, true, " ", 1, {
          [0] = "Off",
          [1] = "On",
        }),
        delay_leth = h:slider("\ndwadwa", 0, 1, 0, true, " ", 1, {
          [0] = "Off",
          [1] = "On",
        }),
        delay_after_mis = h:slider("\ndwadwa", 0, 1, 0, true, " ", 1, {
          [0] = "Off",
          [1] = "On",
        }),
        delay_misses = h:slider("\n~ Misses", 0, 10, 2),
        delay_lower_than_X = h:slider("\ndwadwa", 0, 4, 0, true, " ", 1, {
          [0] = "Off",
          [1] = "On",
        }),
        delay_hp = h:slider("\n~ HP", 0, 100, 80),
        multi_lb = h:label(" "),
        multi = h:combobox("\nadwad", {
          "Higher than you",
          "Lower than you",
          "Lethal",
          "After X Misses",
          "HP lower than X",
        }),
        multi_high = h:slider("\nadwadwa", 23, 100, 23, true, "%", 1, {
          [23] = "Off",
          [24] = "Auto",
        }),
        multi_low = h:slider("\nadwadwa", 23, 100, 23, true, "%", 1, {
          [23] = "Off",
          [24] = "Auto",
        }),
        multi_lethal = h:slider("\nadwadwa", 23, 100, 23, true, "%", 1, {
          [23] = "Off",
          [24] = "Auto",
        }),
        multi_after_miss = h:slider("\nadwadwa", 23, 100, 23, true, "%", 1, {
          [23] = "Off",
          [24] = "Auto",
        }),
        multi_misses = h:slider("\n~ Misses", 0, 10, 2),
        multi_hp_than_x = h:slider("\nadwadwa", 23, 100, 23, true, "%", 1, {
          [23] = "Off",
          [24] = "Auto",
        }),
        multi_hp = h:slider("\n~ HP", 0, 100, 80),
        hitchance_lb = h:label(" "),
        hitchance = h:combobox("\nadwad", {
          "Higher than you",
          "Lower than you",
          "Lethal",
          "After X Misses",
          "HP lower than X",
        }),
        hitchance_high = h:slider("\nadwadwa", 0, 100, 0, true, "%", 1, {
          [0] = "Off",
        }),
        hitchance_low = h:slider("\nadwadwa", 0, 100, 0, true, "%", 1, {
          [0] = "Off",
        }),
        hitchance_lethal = h:slider("\nadwadwa", 0, 100, 0, true, "%", 1, {
          [0] = "Off",
        }),
        hitchance_after_miss = h:slider("\nadwadwa", 0, 100, 0, true, "%", 1, {
          [0] = "Off",
        }),
        hitchance_misses = h:slider("\n~ Misses", 0, 10, 2),
        hitchance_hp_than_x = h:slider("\nadwadwa", 0, 100, 0, true, "%", 1, {
          [0] = "Off",
        }),
        hitchance_hp = h:slider("\n~ HP", 0, 100, 80),
        body_prefer_lb = h:label("\011Prefer body aim on"),
        body_prefer = h:multiselect("\nPrefer body aim on", {
          "Higher than you",
          "Lower than you",
          "Lethal",
          "After X Misses",
          "HP lower than X",
        }),
        lb_bd_misses = h:label("~ Misses"),
        body_misses = h:slider("\n~ Misses", 0, 10, 2),
        lb_bd_hp = h:label("~ HP"),
        body_hp = h:slider("\n~ HP", 0, 100, 80),
        safe_prefer_lb = h:label("\011Force safe point on"),
        safe_prefer = h:multiselect("\nForce safe point on", {
          "Higher than you",
          "Lower than you",
          "Lethal",
          "After X Misses",
          "HP lower than X",
        }),
        lb_sf_misses = h:label("~ Misses"),
        safe_misses = h:slider("\n~ Misses", 0, 10, 2),
        lb_sf_hp = h:label("~ HP"),
        safe_hp = h:slider("\n~ HP", 0, 100, 80),
      }
      ;
    end
    ;
    local Bn = {
    }
    ;
    local Zn = {
      T = {
      },
      CT = {
      },
    }
    ;
    for bn, bn in ipairs({
      "T",
      "CT",
    }) do
      for mn = 1, #N do
        Zn[bn][mn] = {
          ofs_ways_1 = {
          },
          ofs_ways_2 = {
          },
          way_del = {
          },
          yaw_mode = {
          },
          delay_switch = {
          },
          adaptive_desync = {
          },
        }
        ;
      end
      ;
    end
    ;
    local function bn(mn, Qn)
      if type(mn) ~= "table" then
        return mn == Qn
      end
      ;
      for _n, _n in pairs(mn) do
        if _n == Qn then
          return true
        end
        ;
      end
      ;
      return false
    end
    ;
    local function mn(Qn, _n)
      if Zn[_n] and Zn[_n][Qn] then
        return Zn[_n][Qn]
      end
      ;
      return {
      }
    end
    ;
    for Qn = 1, #N do
      Zn.T[Qn] = {
      }
      ;
      Zn.CT[Qn] = {
      }
      ;
      Bn[Qn] = {
        lb1 = X:label(" "),
        enabled = X:checkbox("\nadwad"),
        state = X:label("\011" .. N[Qn]),
        label1 = X:label(" "),
        label2 = X:label("\rYaw \011Settings"),
        main = X:combobox("\ndwadwa", {
          "Yaw",
          "Defensive",
        }),
        lb_pizdec = P:label(" "),
        lb_brute = P:label("Antibrute Mode"),
        brute_mode = P:combobox("\nawdad", {
          "Disabled",
          "Adaptive",
          "Decrease",
          "Increase",
        }),
        delay_force = P:checkbox("Force Delay"),
        duration_brute = P:slider("Duration", 0, 100, 0, true, "s", 0.1, {
          [0] = "inf",
        }),
        label3 = X:label(" "),
        offset_lb = X:label(" "),
        offset = X:slider("\nOffset Amount", -180.0, 180, 0, true, "\194\176", 1),
        offset_lb1 = X:label(" "),
        ofs_lb_1 = X:label("Left Yaw"),
        ofs_tp_1 = X:combobox("\nawdwa", {
          "Default",
          "Way",
        }),
        ofs_ways_delay_1 = X:slider("\nDelay", 2, 16, 2, true, "t", 1, {
          [2] = " ",
        }),
        ofs_way_1 = X:slider("\nadwadwa", 2, 5, 2, true, "w", 1),
        ofs_ways_1 = {
          [1] = X:slider("\nFirst offset \n", -90.0, 90, 0, true, "\194\176"),
          [2] = X:slider("\nSecond offset \n", -90.0, 90, 0, true, "\194\176"),
          [3] = X:slider("\nThird offset \n", -90.0, 90, 0, true, "\194\176"),
          [4] = X:slider("\nFourth offset \n", -90.0, 90, 0, true, "\194\176"),
          [5] = X:slider("\nFifth offset \n", -90.0, 90, 0, true, "\194\176"),
        },
        ofs_1 = X:slider("\nOffset Amount 1", -90.0, 90, 0, true, "\194\176", 1),
        ofs_lb_2 = X:label("Right Yaw"),
        ofs_tp_2 = X:combobox("\nawdwa", {
          "Default",
          "Way",
        }),
        ofs_ways_delay_2 = X:slider("\nDelay", 2, 16, 2, true, "t", 1, {
          [2] = " ",
        }),
        ofs_way_2 = X:slider("\nadwadwa", 2, 5, 2, true, "w", 1),
        ofs_ways_2 = {
          [1] = X:slider("\nFirst offset \n", -90.0, 90, 0, true, "\194\176"),
          [2] = X:slider("\nSecond offset \n", -90.0, 90, 0, true, "\194\176"),
          [3] = X:slider("\nThird offset \n", -90.0, 90, 0, true, "\194\176"),
          [4] = X:slider("\nFourth offset \n", -90.0, 90, 0, true, "\194\176"),
          [5] = X:slider("\nFifth offset \n", -90.0, 90, 0, true, "\194\176"),
        },
        ofs_2 = X:slider("\nOffset Amount 2", -90.0, 90, 0, true, "\194\176", 1),
        label4 = X:label(" "),
        label5 = X:label("\rYaw \011Features"),
        yaw_mode = X:multiselect("\nawdwad", {
          "Jitter",
          "Spin",
          "Random",
        }),
        spna_switch = X:checkbox("\ndwadwadwa"),
        spna = X:slider("\nadwada", 0, 100, 0, true, "\194\176", 1),
        spna_speed = X:slider("\ndwdaw", 10, 50, 10, true, " ", 0.1),
        spna2 = X:slider("\nadwada", 0, 100, 0, true, "\194\176", 1),
        spna_speed2 = X:slider("\ndwdaw", 10, 50, 10, true, " ", 0.1),
        rana_switch = X:checkbox("\nadwadwaadw"),
        rana = X:slider("\nadwada", 0, 100, 0, true, "%", 1),
        rana2 = X:slider("\nadwada", 0, 100, 0, true, "%", 1),
        label7 = X:label(" "),
        label6 = X:label("\rJitter \011Mode"),
        yaw_jitter = X:combobox("\nYaw jitter", {
          "Off",
          "Center",
          "Offset",
          "Skitter",
          "X-Way",
          "Random",
        }),
        xway_slider = X:slider("\nadwadwa", 3, 10, 3, true, "w", 1),
        xway_jitter = X:slider("\ndwadwad", -90.0, 90, 0, true, "\194\176", 1),
        yawjitter = X:slider("\ndwadwad", -90.0, 90, 0, true, "\194\176", 1),
        label8 = X:label(" "),
        label9 = X:label("\011Body Yaw"),
        bodyyaw = X:combobox("\nBody yaw", {
          "Off",
          "Static",
          "Jitter",
          "Opposite",
        }),
        bd_type = X:combobox("\ndwadwa", {
          "Gamesense",
          "Advanced",
        }),
        body_type = X:combobox("\nType", {
          "Default",
          "Spin",
          "Fluctuate",
          "Random",
          "Dynamic",
        }),
        body_static = X:slider("\nadwad", -180.0, 180, 0, true, "\194\176", 1),
        body_left = X:slider("Left", -180.0, 180, 0, true, "\194\176", 1),
        body_right = X:slider("Right", -180.0, 180, 0, true, "\194\176", 1),
        label11 = h:label("\011Other Settings"),
        delay_method = h:combobox("Delay Method", {
          "Default",
          "Ways",
        }),
        delay_switch = h:multiselect("\nawdad", {
          "Disable on Fakelags",
          "Fluctuate",
          "Hold ticks",
        }),
        delay = h:slider("Delay", 1, 16, 1, true, "t", 1, {
          [1] = " ",
        }),
        random_delay = h:slider("Random Delay", 0, 22, 0, true, "t", 1, {
          [0] = " ",
        }),
        delay_fluc = h:slider("Fluctuate", 1, 12, 1, true, "", 1, {
          [1] = " ",
        }),
        hold_ticks = h:slider("Hold ticks", 0, 14, 0, true, "t", 1, {
          [0] = " ",
        }),
        ways = h:slider("Ways", 3, 10, 3, true, "w", 1),
        way_del = {
          [1] = h:slider("\nFirst offset \n", 1, 16, 1, true, "t", 1, {
            [1] = " ",
          }),
          [2] = h:slider("\nSecond offset \n", 1, 16, 1, true, "t", 1, {
            [1] = " ",
          }),
          [3] = h:slider("\nThird offset \n", 1, 16, 1, true, "t", 1, {
            [1] = " ",
          }),
          [4] = h:slider("\nFourth offset \n", 1, 16, 1, true, "t", 1, {
            [1] = " ",
          }),
          [5] = h:slider("\nFifth offset \n", 1, 16, 1, true, "t", 1, {
            [1] = " ",
          }),
          [6] = h:slider("\nFirst offset \n", 1, 16, 1, true, "t", 1, {
            [1] = " ",
          }),
          [7] = h:slider("\nSecond offset \n", 1, 16, 1, true, "t", 1, {
            [1] = " ",
          }),
          [8] = h:slider("\nThird offset \n", 1, 16, 1, true, "t", 1, {
            [1] = " ",
          }),
          [9] = h:slider("\nFourth offset \n", 1, 16, 1, true, "t", 1, {
            [1] = " ",
          }),
          [10] = h:slider("\nFifth offset \n", 1, 16, 1, true, "t", 1, {
            [1] = " ",
          }),
        },
        force_lc = X:checkbox("\007B6B665FFForce LC"),
        def_en = X:checkbox("Defensive"),
        pitch_type = X:combobox("Pitch", {
          "Off",
          "Static",
          "Jitter",
          "Spin",
          "Spin[MOD]",
          "Random",
          "Random Ticks",
        }),
        pitch_static = X:slider("Angle", -89.0, 89, 0, true, "\194\176", 1),
        pitch_mode1 = X:slider("Angle 1", -89.0, 89, 0, true, "\194\176", 1),
        pitch_mode2 = X:slider("Angle 2", -89.0, 89, 0, true, "\194\176", 1),
        pitch_speed = X:slider("Angle Speed", -50.0, 50, 20, true, " ", 0.1),
        pitch_jitter_speed = X:slider("Speed Ticks", 2, 14, 2, true, "t", 1, {
          [2] = " ",
        }),
        pitch_slow_def = X:slider("Speed", 0, 10, 0, true, " ", 0.1),
        yaw_def = X:combobox("Yaw", {
          "Off",
          "Static",
          "Static[FS]",
          "Jitter",
          "Jitter[L/R]",
          "Spin",
          "Random",
          "3-way",
          "5-way",
        }),
        yaw_amount = X:slider("Yaw amount", 0, 360, 0, true, "\194\176", 1),
        yaw_left = X:slider("Yaw left", -180.0, 180, 0, true, "\194\176", 1),
        yaw_right = X:slider("Yaw right", -180.0, 180, 0, true, "\194\176", 1),
        def_jitter_speed = X:slider("Speed Ticks", 2, 14, 2, true, "t", 1, {
          [2] = " ",
        }),
        def_spin_speed = X:slider("Yaw Speed", -50.0, 50, 20, true, " ", 0.1),
        adaptive_desync = X:multiselect("Yaw options", {
          "Adaptive Desync",
          "Delay Off",
        }),
      }
      ;
    end
    ;
    local X = 1
    ;
    local P = {
    }
    ;
    do
      function P.deep_copy(h)
        if type(h) ~= "table" then
          return h
        end
        ;
        local Qn = {
        }
        ;
        for _n, un in pairs(h) do
          Qn[P.deep_copy(_n)] = P.deep_copy(un)
          ;
        end
        ;
        return Qn
      end
      ;
      function P.save_to_custom(h)
        if not Zn[h] then
          Zn[h] = {
          }
          ;
        end
        ;
        for Qn = 1, #N do
          Zn[h][Qn] = Zn[h][Qn] or {
          }
          ;
          local _n = Zn[h][Qn]
          ;
          local h = Bn[Qn]
          ;
          _n.enabled = h.enabled:get()
          ;
          _n.main = h.main:get()
          ;
          _n.brute_mode = h.brute_mode:get()
          ;
          _n.delay_force = h.delay_force:get()
          ;
          _n.duration_brute = h.duration_brute:get()
          ;
          _n.ofs_tp_1 = h.ofs_tp_1:get()
          ;
          _n.offset = h.offset:get()
          ;
          _n.ofs_ways_delay_1 = h.ofs_ways_delay_1:get()
          ;
          _n.ofs_way_1 = h.ofs_way_1:get()
          ;
          _n.ofs_1 = h.ofs_1:get()
          ;
          _n.ofs_tp_2 = h.ofs_tp_2:get()
          ;
          _n.ofs_ways_delay_2 = h.ofs_ways_delay_2:get()
          ;
          _n.ofs_way_2 = h.ofs_way_2:get()
          ;
          _n.ofs_2 = h.ofs_2:get()
          ;
          _n.yaw_mode = h.yaw_mode:get()
          ;
          _n.spna_switch = h.spna_switch:get()
          ;
          _n.spna = h.spna:get()
          ;
          _n.spna_speed = h.spna_speed:get()
          ;
          _n.spna2 = h.spna2:get()
          ;
          _n.spna_speed2 = h.spna_speed2:get()
          ;
          _n.rana_switch = h.rana_switch:get()
          ;
          _n.rana = h.rana:get()
          ;
          _n.rana2 = h.rana2:get()
          ;
          _n.yaw_jitter = h.yaw_jitter:get()
          ;
          _n.xway_slider = h.xway_slider:get()
          ;
          _n.xway_jitter = h.xway_jitter:get()
          ;
          _n.yawjitter = h.yawjitter:get()
          ;
          _n.bd_type = h.bd_type:get()
          ;
          _n.bodyyaw = h.bodyyaw:get()
          ;
          _n.body_type = h.body_type:get()
          ;
          _n.body_static = h.body_static:get()
          ;
          _n.body_left = h.body_left:get()
          ;
          _n.body_right = h.body_right:get()
          ;
          _n.delay_method = h.delay_method:get()
          ;
          _n.delay_switch = h.delay_switch:get()
          ;
          _n.delay = h.delay:get()
          ;
          _n.random_delay = h.random_delay:get()
          ;
          _n.delay_fluc = h.delay_fluc:get()
          ;
          _n.hold_ticks = h.hold_ticks:get()
          ;
          _n.ways = h.ways:get()
          ;
          _n.force_lc = h.force_lc:get()
          ;
          _n.def_en = h.def_en:get()
          ;
          _n.pitch_type = h.pitch_type:get()
          ;
          _n.pitch_static = h.pitch_static:get()
          ;
          _n.pitch_mode1 = h.pitch_mode1:get()
          ;
          _n.pitch_mode2 = h.pitch_mode2:get()
          ;
          _n.pitch_speed = h.pitch_speed:get()
          ;
          _n.pitch_jitter_speed = h.pitch_jitter_speed:get()
          ;
          _n.pitch_slow_def = h.pitch_slow_def:get()
          ;
          _n.yaw_def = h.yaw_def:get()
          ;
          _n.yaw_amount = h.yaw_amount:get()
          ;
          _n.yaw_left = h.yaw_left:get()
          ;
          _n.yaw_right = h.yaw_right:get()
          ;
          _n.def_jitter_speed = h.def_jitter_speed:get()
          ;
          _n.def_spin_speed = h.def_spin_speed:get()
          ;
          _n.adaptive_desync = h.adaptive_desync:get()
          ;
          _n.ofs_ways_1 = _n.ofs_ways_1 or {
          }
          ;
          for Qn = 1, 5 do
            _n.ofs_ways_1[Qn] = h.ofs_ways_1[Qn]:get()
            ;
          end
          ;
          _n.ofs_ways_2 = _n.ofs_ways_2 or {
          }
          ;
          for Qn = 1, 5 do
            _n.ofs_ways_2[Qn] = h.ofs_ways_2[Qn]:get()
            ;
          end
          ;
          _n.way_del = _n.way_del or {
          }
          ;
          for Qn = 1, 10 do
            _n.way_del[Qn] = h.way_del[Qn]:get()
            ;
          end
          ;
        end
        ;
      end
      ;
      function P.copy_current_ui_preset(h, Qn)
        local _n = c.antiaim.condition:get()
        ;
        local un = nil
        ;
        for En, vn in ipairs(N) do
          if vn == _n then
            un = En
            ;
            break
            ;
          end
          ;
        end
        ;
        if not un then
          return 
        end
        ;
        P.save_to_custom(h)
        ;
        if Zn[h] and Zn[h][un] then
          Zn[Qn][un] = P.deep_copy(Zn[h][un])
          ;
        end
        ;
        local h = c.antiaim.side_switch:get()
        ;
        if h == Qn then
          P.load()
          ;
        end
        ;
      end
      ;
      c.antiaim.send_t:set_callback(function()
        P.copy_current_ui_preset("CT", "T")
        ;
      end)
      ;
      c.antiaim.send_ct:set_callback(function()
        P.copy_current_ui_preset("T", "CT")
        ;
      end)
      ;
      function P.save()
        local h = ((c.antiaim.side_switch:get() == "T") and "T") or "CT"
        ;
        for Qn = 1, #N do
          Zn[h][Qn] = Zn[h][Qn] or {
          }
          ;
          Zn[h][Qn].enabled = Bn[Qn].enabled:get()
          ;
          Zn[h][Qn].main = Bn[Qn].main:get()
          ;
          Zn[h][Qn].brute_mode = Bn[Qn].brute_mode:get()
          ;
          Zn[h][Qn].delay_force = Bn[Qn].delay_force:get()
          ;
          Zn[h][Qn].duration_brute = Bn[Qn].duration_brute:get()
          ;
          Zn[h][Qn].ofs_tp_1 = Bn[Qn].ofs_tp_1:get()
          ;
          Zn[h][Qn].offset = Bn[Qn].offset:get()
          ;
          Zn[h][Qn].ofs_ways_delay_1 = Bn[Qn].ofs_ways_delay_1:get()
          ;
          Zn[h][Qn].ofs_way_1 = Bn[Qn].ofs_way_1:get()
          ;
          Zn[h][Qn].ofs_ways_1 = Zn[h][Qn].ofs_ways_1 or {
          }
          ;
          for _n = 1, 5 do
            Zn[h][Qn].ofs_ways_1[_n] = Bn[Qn].ofs_ways_1[_n]:get()
            ;
          end
          ;
          Zn[h][Qn].ofs_1 = Bn[Qn].ofs_1:get()
          ;
          Zn[h][Qn].ofs_tp_2 = Bn[Qn].ofs_tp_2:get()
          ;
          Zn[h][Qn].ofs_ways_delay_2 = Bn[Qn].ofs_ways_delay_2:get()
          ;
          Zn[h][Qn].ofs_way_2 = Bn[Qn].ofs_way_2:get()
          ;
          Zn[h][Qn].ofs_ways_2 = Zn[h][Qn].ofs_ways_2 or {
          }
          ;
          for _n = 1, 5 do
            Zn[h][Qn].ofs_ways_2[_n] = Bn[Qn].ofs_ways_2[_n]:get()
            ;
          end
          ;
          Zn[h][Qn].ofs_2 = Bn[Qn].ofs_2:get()
          ;
          Zn[h][Qn].yaw_mode = Bn[Qn].yaw_mode:get()
          ;
          Zn[h][Qn].spna_switch = Bn[Qn].spna_switch:get()
          ;
          Zn[h][Qn].spna = Bn[Qn].spna:get()
          ;
          Zn[h][Qn].spna_speed = Bn[Qn].spna_speed:get()
          ;
          Zn[h][Qn].spna2 = Bn[Qn].spna2:get()
          ;
          Zn[h][Qn].spna_speed2 = Bn[Qn].spna_speed2:get()
          ;
          Zn[h][Qn].rana_switch = Bn[Qn].rana_switch:get()
          ;
          Zn[h][Qn].rana = Bn[Qn].rana:get()
          ;
          Zn[h][Qn].rana2 = Bn[Qn].rana2:get()
          ;
          Zn[h][Qn].yaw_jitter = Bn[Qn].yaw_jitter:get()
          ;
          Zn[h][Qn].xway_slider = Bn[Qn].xway_slider:get()
          ;
          Zn[h][Qn].xway_jitter = Bn[Qn].xway_jitter:get()
          ;
          Zn[h][Qn].yawjitter = Bn[Qn].yawjitter:get()
          ;
          Zn[h][Qn].bd_type = Bn[Qn].bd_type:get()
          ;
          Zn[h][Qn].bodyyaw = Bn[Qn].bodyyaw:get()
          ;
          Zn[h][Qn].body_type = Bn[Qn].body_type:get()
          ;
          Zn[h][Qn].body_static = Bn[Qn].body_static:get()
          ;
          Zn[h][Qn].body_left = Bn[Qn].body_left:get()
          ;
          Zn[h][Qn].body_right = Bn[Qn].body_right:get()
          ;
          Zn[h][Qn].delay_method = Bn[Qn].delay_method:get()
          ;
          Zn[h][Qn].delay_switch = Bn[Qn].delay_switch:get()
          ;
          Zn[h][Qn].delay = Bn[Qn].delay:get()
          ;
          Zn[h][Qn].random_delay = Bn[Qn].random_delay:get()
          ;
          Zn[h][Qn].delay_fluc = Bn[Qn].delay_fluc:get()
          ;
          Zn[h][Qn].hold_ticks = Bn[Qn].hold_ticks:get()
          ;
          Zn[h][Qn].ways = Bn[Qn].ways:get()
          ;
          Zn[h][Qn].way_del = Zn[h][Qn].way_del or {
          }
          ;
          for _n = 1, 10 do
            Zn[h][Qn].way_del[_n] = Bn[Qn].way_del[_n]:get()
            ;
          end
          ;
          Zn[h][Qn].force_lc = Bn[Qn].force_lc:get()
          ;
          Zn[h][Qn].def_en = Bn[Qn].def_en:get()
          ;
          Zn[h][Qn].pitch_type = Bn[Qn].pitch_type:get()
          ;
          Zn[h][Qn].pitch_static = Bn[Qn].pitch_static:get()
          ;
          Zn[h][Qn].pitch_mode1 = Bn[Qn].pitch_mode1:get()
          ;
          Zn[h][Qn].pitch_mode2 = Bn[Qn].pitch_mode2:get()
          ;
          Zn[h][Qn].pitch_speed = Bn[Qn].pitch_speed:get()
          ;
          Zn[h][Qn].pitch_jitter_speed = Bn[Qn].pitch_jitter_speed:get()
          ;
          Zn[h][Qn].pitch_slow_def = Bn[Qn].pitch_slow_def:get()
          ;
          Zn[h][Qn].yaw_def = Bn[Qn].yaw_def:get()
          ;
          Zn[h][Qn].yaw_amount = Bn[Qn].yaw_amount:get()
          ;
          Zn[h][Qn].yaw_left = Bn[Qn].yaw_left:get()
          ;
          Zn[h][Qn].yaw_right = Bn[Qn].yaw_right:get()
          ;
          Zn[h][Qn].def_jitter_speed = Bn[Qn].def_jitter_speed:get()
          ;
          Zn[h][Qn].def_spin_speed = Bn[Qn].def_spin_speed:get()
          ;
          Zn[h][Qn].adaptive_desync = Bn[Qn].adaptive_desync:get()
          ;
        end
        ;
      end
      ;
      function P.load()
        local h = c.antiaim.side_switch:get()
        ;
        if not Zn[h] then
          return 
        end
        ;
        for Qn = 1, #N do
          local _n = Zn[h][Qn]
          ;
          local h = Bn[Qn]
          ;
          pcall(function()
            h.enabled:set(((_n.enabled ~= nil) and _n.enabled) or false)
            ;
            h.main:set(_n.main or "Yaw")
            ;
            h.brute_mode:set(_n.brute_mode or "Disabled")
            ;
            h.delay_force:set(((_n.delay_force ~= nil) and _n.delay_force) or false)
            ;
            h.duration_brute:set(_n.duration_brute or 0)
            ;
            h.ofs_tp_1:set(_n.ofs_tp_1 or "Default")
            ;
            h.offset:set(_n.offset or 0)
            ;
            h.ofs_ways_delay_1:set(_n.ofs_ways_delay_1 or 2)
            ;
            h.ofs_way_1:set(_n.ofs_way_1 or 2)
            ;
            h.ofs_1:set(_n.ofs_1 or 0)
            ;
            h.ofs_tp_2:set(_n.ofs_tp_2 or "Default")
            ;
            h.ofs_ways_delay_2:set(_n.ofs_ways_delay_2 or 2)
            ;
            h.ofs_way_2:set(_n.ofs_way_2 or 2)
            ;
            h.ofs_2:set(_n.ofs_2 or 0)
            ;
            h.yaw_mode:set(_n.yaw_mode or {
            })
            ;
            h.spna_switch:set(((_n.spna_switch ~= nil) and _n.spna_switch) or false)
            ;
            h.spna:set(_n.spna or 0)
            ;
            h.spna_speed:set(_n.spna_speed or 10)
            ;
            h.spna2:set(_n.spna2 or 0)
            ;
            h.spna_speed2:set(_n.spna_speed2 or 10)
            ;
            h.rana_switch:set(((_n.rana_switch ~= nil) and _n.rana_switch) or false)
            ;
            h.rana:set(_n.rana or 0)
            ;
            h.rana2:set(_n.rana2 or 0)
            ;
            h.yaw_jitter:set(_n.yaw_jitter or "Off")
            ;
            h.xway_slider:set(_n.xway_slider or 3)
            ;
            h.xway_jitter:set(_n.xway_jitter or 0)
            ;
            h.yawjitter:set(_n.yawjitter or 0)
            ;
            h.bd_type:set(_n.bd_type or "Gamesense")
            ;
            h.bodyyaw:set(_n.bodyyaw or "Off")
            ;
            h.body_type:set(_n.body_type or "Default")
            ;
            h.body_static:set(_n.body_static or 0)
            ;
            h.body_left:set(_n.body_left or 0)
            ;
            h.body_right:set(_n.body_right or 0)
            ;
            h.delay_method:set(_n.delay_method or "Default")
            ;
            h.delay_switch:set(_n.delay_switch or {
            })
            ;
            h.delay:set(_n.delay or 1)
            ;
            h.random_delay:set(_n.random_delay or 0)
            ;
            h.delay_fluc:set(_n.delay_fluc or 1)
            ;
            h.hold_ticks:set(_n.hold_ticks or 0)
            ;
            h.ways:set(_n.ways or 3)
            ;
            h.force_lc:set(((_n.force_lc ~= nil) and _n.force_lc) or false)
            ;
            h.def_en:set(((_n.def_en ~= nil) and _n.def_en) or false)
            ;
            h.pitch_type:set(_n.pitch_type or "Off")
            ;
            h.pitch_static:set(_n.pitch_static or 0)
            ;
            h.pitch_mode1:set(_n.pitch_mode1 or 0)
            ;
            h.pitch_mode2:set(_n.pitch_mode2 or 0)
            ;
            h.pitch_speed:set(_n.pitch_speed or 20)
            ;
            h.pitch_jitter_speed:set(_n.pitch_jitter_speed or 2)
            ;
            h.pitch_slow_def:set(_n.pitch_slow_def or 0)
            ;
            h.yaw_def:set(_n.yaw_def or "Off")
            ;
            h.yaw_amount:set(_n.yaw_amount or 0)
            ;
            h.yaw_left:set(_n.yaw_left or 0)
            ;
            h.yaw_right:set(_n.yaw_right or 0)
            ;
            h.def_jitter_speed:set(_n.def_jitter_speed or 2)
            ;
            h.def_spin_speed:set(_n.def_spin_speed or 20)
            ;
            h.adaptive_desync:set(_n.adaptive_desync or {
            })
            ;
            if _n.ofs_ways_1 then
              for h = 1, 5 do
                Bn[Qn].ofs_ways_1[h]:set(_n.ofs_ways_1[h] or 0)
                ;
              end
              ;
            end
            ;
            if _n.ofs_ways_2 then
              for h = 1, 5 do
                Bn[Qn].ofs_ways_2[h]:set(_n.ofs_ways_2[h] or 0)
                ;
              end
              ;
            end
            ;
            if _n.way_del then
              for h = 1, 10 do
                Bn[Qn].way_del[h]:set(_n.way_del[h] or 1)
                ;
              end
              ;
            end
            ;
          end)
          ;
        end
        ;
      end
      ;
      local h = nil
      ;
      function P.on_paint_ui()
        local Qn = c.antiaim.side_switch:get()
        ;
        if Qn ~= h then
          P.load()
          ;
          h = Qn
          ;
        end
        ;
        P.save()
        ;
      end
      ;
      (api.client_set_event_callback)("paint_ui", P.on_paint_ui)
      ;
    end
    ;
    local h = {
    }
    ;
    function h.drag(Qn)
      c.drag.watermark.x:set_visible(Qn)
      ;
      c.drag.watermark.y:set_visible(Qn)
      ;
      c.drag.output.y:set_visible(Qn)
      ;
      c.drag.hotkey.x:set_visible(Qn)
      ;
      c.drag.hotkey.y:set_visible(Qn)
      ;
      c.drag.spectator.x:set_visible(Qn)
      ;
      c.drag.spectator.y:set_visible(Qn)
      ;
      c.drag.crosshair.y:set_visible(Qn)
      ;
      c.visuals.damage_select:set_visible(Qn)
      ;
      c.drag.damage.x:set_visible(Qn)
      ;
      c.drag.damage.y:set_visible(Qn)
      ;
      c.drag.arrows.x:set_visible(Qn)
      ;
      c.drag.feature_ind.y:set_visible(Qn)
      ;
      c.drag.velocity.x:set_visible(Qn)
      ;
      c.drag.velocity.y:set_visible(Qn)
      ;
      c.drag.defensive.x:set_visible(Qn)
      ;
      c.drag.defensive.y:set_visible(Qn)
      ;
      c.drag.wt.x:set_visible(Qn)
      ;
      c.drag.wt.y:set_visible(Qn)
      ;
      c.drag.wt.wt_type:set_visible(Qn)
      ;
    end
    ;
    function h.information(Qn)
      c.information.user:depend(Qn)
      ;
      c.information.build:depend(Qn)
      ;
      c.information.session:depend(Qn)
      ;
      c.information.time:depend(Qn)
      ;
      c.information.kills:depend(Qn)
      ;
      c.information.deaths:depend(Qn)
      ;
      c.information.linessoc:depend(Qn)
      ;
      c.information.lb_color:depend(Qn)
      ;
      c.information.color:depend(Qn)
      ;
      c.information.color_type:depend(Qn, {
        c.information.color,
        "Custom",
      })
      ;
      c.information.color_gradient:depend(Qn, {
        c.information.color,
        "Custom",
      }, {
        c.information.color_type,
        "Gradient",
      })
      ;
      c.information.color_speed:depend(Qn, {
        c.information.color,
        "Custom",
      }, {
        c.information.color_type,
        "Gradient",
      })
      ;
      c.information.lb_default_color:depend(Qn, {
        c.information.color,
        "Custom",
      }, {
        c.information.color_type,
        "Default",
      })
      ;
      c.information.default_color:depend(Qn, {
        c.information.color,
        "Custom",
      }, {
        c.information.color_type,
        "Default",
      })
      ;
      c.information.lb_color1:depend(Qn, {
        c.information.color,
        "Custom",
      }, {
        c.information.color_type,
        "Gradient",
      }, {
        c.information.color_gradient,
        "2x",
        "3x",
      })
      ;
      c.information.color1:depend(Qn, {
        c.information.color,
        "Custom",
      }, {
        c.information.color_type,
        "Gradient",
      }, {
        c.information.color_gradient,
        "2x",
        "3x",
      })
      ;
      c.information.lb_color2:depend(Qn, {
        c.information.color,
        "Custom",
      }, {
        c.information.color_type,
        "Gradient",
      }, {
        c.information.color_gradient,
        "2x",
        "3x",
      })
      ;
      c.information.color2:depend(Qn, {
        c.information.color,
        "Custom",
      }, {
        c.information.color_type,
        "Gradient",
      }, {
        c.information.color_gradient,
        "2x",
        "3x",
      })
      ;
      c.information.lb_color3:depend(Qn, {
        c.information.color,
        "Custom",
      }, {
        c.information.color_type,
        "Gradient",
      }, {
        c.information.color_gradient,
        "3x",
      })
      ;
      c.information.color3:depend(Qn, {
        c.information.color,
        "Custom",
      }, {
        c.information.color_type,
        "Gradient",
      }, {
        c.information.color_gradient,
        "3x",
      })
      ;
      A:depend(Qn)
      ;
      j:depend(Qn)
      ;
      c.information.list:depend(Qn)
      ;
      c.information.name:depend(Qn)
      ;
      c.information.button_create:depend(Qn)
      ;
      c.information.button_import:depend(Qn)
      ;
      c.information.button_export:depend(Qn)
      ;
      c.information.button_load:depend(Qn)
      ;
      c.information.button_delete:depend(Qn)
      ;
    end
    ;
    function h.ragebot(Qn)
      c.ragebot.resolver:depend(Qn)
      ;
      c.ragebot.lb_:depend(Qn)
      ;
      c.ragebot.lb_auto_tp:depend(Qn)
      ;
      c.ragebot.auto_tp_hot:depend(Qn)
      ;
      c.ragebot.auto_tp_air_check:depend(Qn)
      ;
      c.ragebot.lb_auto_tp_wp:depend(Qn)
      ;
      c.ragebot.lb_auto_tp_opt:depend(Qn)
      ;
      c.ragebot.auto_tp_opt:depend(Qn)
      ;
      c.ragebot.auto_tp_wp:depend(Qn)
      ;
      c.ragebot.auto_tp_delay:depend(Qn)
      ;
      c.ragebot.lb15:depend(Qn)
      ;
      c.ragebot.lb_magic_key:depend(Qn)
      ;
      c.ragebot.magic_key:depend(Qn)
      ;
      c.ragebot.magic_hitbox:depend(Qn)
      ;
      c.ragebot.lb_100:depend(Qn)
      ;
      c.ragebot.lb_forceshot:depend(Qn)
      ;
      c.ragebot.en_forceshot:depend(Qn)
      ;
      c.ragebot.force_shot_weapon:depend(Qn, {
        c.ragebot.en_forceshot,
        true,
      })
      ;
      c.ragebot.en_forceshot_ht:depend(Qn, {
        c.ragebot.en_forceshot,
        true,
      })
      ;
      c.ragebot.hitchance_force_shot:depend(Qn, {
        c.ragebot.en_forceshot,
        true,
      })
      ;
      c.ragebot.target:depend(Qn)
      ;
      c.ragebot.lb_main:depend(Qn)
      ;
      c.ragebot.hitrate:depend(Qn)
      ;
      c.ragebot.lb99:depend(Qn)
      ;
      c.ragebot.lb_autostop:depend(Qn)
      ;
      c.ragebot.autostop:depend(Qn)
      ;
      c.ragebot.lb54:depend(Qn)
      ;
      c.ragebot.lb_inter:depend(Qn)
      ;
      c.ragebot.inter:depend(Qn)
      ;
      c.ragebot.lb2:depend(Qn)
      ;
      c.ragebot.lb_auto:depend(Qn)
      ;
      c.ragebot.cond:depend(Qn)
      ;
      c.ragebot.weapon:depend(Qn)
      ;
      c.ragebot.lb4:depend(Qn)
      ;
      c.ragebot.lb_noscope:depend(Qn)
      ;
      c.ragebot.noscope_wp:depend(Qn)
      ;
      c.ragebot.noscope_dist:depend(Qn, {
        c.ragebot.noscope_wp,
        "AWP",
        "Scout",
        "Auto",
      })
      ;
      c.ragebot.noscope_hit:depend(Qn, {
        c.ragebot.noscope_wp,
        "AWP",
        "Scout",
        "Auto",
      })
      ;
      c.ragebot.lb3:depend(Qn)
      ;
      c.ragebot.ai:depend(Qn)
      ;
      c.ragebot.lb_ai:depend(Qn)
      ;
      c.ragebot.ai_hotkey:depend(Qn, {
        c.ragebot.ai,
        true,
      })
      ;
      c.ragebot.ai_visual:depend(Qn, {
        c.ragebot.ai,
        true,
      })
      ;
      c.ragebot.ai_risk_mode:depend(Qn, {
        c.ragebot.ai,
        true,
      })
      ;
      c.ragebot.ai_hit:depend(Qn, {
        c.ragebot.ai,
        true,
      })
      ;
      c.ragebot.ai_dm:depend(Qn, {
        c.ragebot.ai,
        true,
      })
      ;
      c.ragebot.ai_delay:depend(Qn, {
        c.ragebot.ai,
        true,
      })
      ;
      c.ragebot.ai_hitbox:depend(Qn, {
        c.ragebot.ai,
        true,
      })
      ;
      c.ragebot.ai_weapon:depend(Qn, {
        c.ragebot.ai,
        true,
      })
      ;
    end
    ;
    function h.aimtools(Qn)
      c.ragebot.main_switch:depend(Qn)
      ;
      c.ragebot.main_label:depend(Qn)
      ;
      c.ragebot.esp_flags:depend(Qn, {
        c.ragebot.main_switch,
        true,
      })
      ;
      c.ragebot.esp_font:depend(Qn, {
        c.ragebot.main_switch,
        true,
      }, {
        c.ragebot.esp_flags,
        true,
      })
      ;
      c.ragebot.esp_color:depend(Qn, {
        c.ragebot.main_switch,
        true,
      }, {
        c.ragebot.esp_flags,
        true,
      })
      ;
      c.ragebot.lb1:depend(Qn, {
        c.ragebot.main_switch,
        true,
      }, {
        c.ragebot.esp_flags,
        true,
      })
      ;
      c.ragebot.main_combobox:depend(Qn, {
        c.ragebot.main_switch,
        true,
      })
      ;
      for _n = 1, #tn do
        local un = {
          c.ragebot.main_combobox,
          C[_n],
        }
        ;
        local En = {
          c.ragebot.main_switch,
          true,
        }
        ;
        local vn = {
          tn[_n].options,
          "Aimbot",
        }
        ;
        local qn = {
          tn[_n].options,
          "B&S",
        }
        ;
        tn[_n].options:depend(Qn, un, En)
        ;
        tn[_n].hitscan_lb:depend(Qn, un, En, vn)
        ;
        tn[_n].hitscan:depend(Qn, un, En, vn)
        ;
        tn[_n].hitscan_high:depend(Qn, un, En, {
          tn[_n].hitscan,
          "Higher than you",
        }, vn)
        ;
        tn[_n].hitscan_low:depend(Qn, un, En, {
          tn[_n].hitscan,
          "Lower than you",
        }, vn)
        ;
        tn[_n].hitscan_leth:depend(Qn, un, En, {
          tn[_n].hitscan,
          "Lethal",
        }, vn)
        ;
        tn[_n].hitscan_after_mis:depend(Qn, un, En, {
          tn[_n].hitscan,
          "After X Misses",
        }, vn)
        ;
        tn[_n].hitscan_lower_than_X:depend(Qn, un, En, {
          tn[_n].hitscan,
          "HP lower than X",
        }, vn)
        ;
        tn[_n].hitscan_misses:depend(Qn, un, En, {
          tn[_n].hitscan,
          "After X Misses",
        }, vn, {
          tn[_n].hitscan_after_mis,
          1,
          4,
        })
        ;
        tn[_n].hitscan_hp:depend(Qn, un, En, {
          tn[_n].hitscan,
          "HP lower than X",
        }, vn, {
          tn[_n].hitscan_lower_than_X,
          1,
          4,
        })
        ;
        tn[_n].delay_lb:depend(Qn, un, En, vn)
        ;
        tn[_n].delay:depend(Qn, un, En, vn)
        ;
        tn[_n].delay_high:depend(Qn, un, En, {
          tn[_n].delay,
          "Higher than you",
        }, vn)
        ;
        tn[_n].delay_low:depend(Qn, un, En, {
          tn[_n].delay,
          "Lower than you",
        }, vn)
        ;
        tn[_n].delay_leth:depend(Qn, un, En, {
          tn[_n].delay,
          "Lethal",
        }, vn)
        ;
        tn[_n].delay_after_mis:depend(Qn, un, En, {
          tn[_n].delay,
          "After X Misses",
        }, vn)
        ;
        tn[_n].delay_lower_than_X:depend(Qn, un, En, {
          tn[_n].delay,
          "HP lower than X",
        }, vn)
        ;
        tn[_n].delay_misses:depend(Qn, un, En, {
          tn[_n].delay,
          "After X Misses",
        }, vn, {
          tn[_n].delay_after_mis,
          1,
          4,
        })
        ;
        tn[_n].delay_hp:depend(Qn, un, En, {
          tn[_n].delay,
          "HP lower than X",
        }, vn, {
          tn[_n].delay_lower_than_X,
          1,
          4,
        })
        ;
        tn[_n].multi_lb:depend(Qn, un, En, vn)
        ;
        tn[_n].multi:depend(Qn, un, En, vn)
        ;
        tn[_n].multi_high:depend(Qn, un, En, {
          tn[_n].multi,
          "Higher than you",
        }, vn)
        ;
        tn[_n].multi_low:depend(Qn, un, En, {
          tn[_n].multi,
          "Lower than you",
        }, vn)
        ;
        tn[_n].multi_lethal:depend(Qn, un, En, {
          tn[_n].multi,
          "Lethal",
        }, vn)
        ;
        tn[_n].multi_after_miss:depend(Qn, un, En, {
          tn[_n].multi,
          "After X Misses",
        }, vn)
        ;
        tn[_n].multi_hp_than_x:depend(Qn, un, En, {
          tn[_n].multi,
          "HP lower than X",
        }, vn)
        ;
        tn[_n].multi_misses:depend(Qn, un, En, {
          tn[_n].multi,
          "After X Misses",
        }, vn, {
          tn[_n].multi_after_miss,
          24,
          100,
        })
        ;
        tn[_n].multi_hp:depend(Qn, un, En, {
          tn[_n].multi,
          "HP lower than X",
        }, vn, {
          tn[_n].multi_hp_than_x,
          24,
          100,
        })
        ;
        tn[_n].hitchance_lb:depend(Qn, un, En, vn)
        ;
        tn[_n].hitchance:depend(Qn, un, En, vn)
        ;
        tn[_n].hitchance_high:depend(Qn, un, En, {
          tn[_n].hitchance,
          "Higher than you",
        }, vn)
        ;
        tn[_n].hitchance_low:depend(Qn, un, En, {
          tn[_n].hitchance,
          "Lower than you",
        }, vn)
        ;
        tn[_n].hitchance_lethal:depend(Qn, un, En, {
          tn[_n].hitchance,
          "Lethal",
        }, vn)
        ;
        tn[_n].hitchance_after_miss:depend(Qn, un, En, {
          tn[_n].hitchance,
          "After X Misses",
        }, vn)
        ;
        tn[_n].hitchance_hp_than_x:depend(Qn, un, En, {
          tn[_n].hitchance,
          "HP lower than X",
        }, vn)
        ;
        tn[_n].hitchance_misses:depend(Qn, un, En, {
          tn[_n].hitchance,
          "After X Misses",
        }, vn, {
          tn[_n].hitchance_after_miss,
          1,
          100,
        })
        ;
        tn[_n].hitchance_hp:depend(Qn, un, En, {
          tn[_n].hitchance,
          "HP lower than X",
        }, vn, {
          tn[_n].hitchance_hp_than_x,
          1,
          100,
        })
        ;
        tn[_n].body_prefer_lb:depend(Qn, un, En, qn)
        ;
        tn[_n].body_prefer:depend(Qn, un, En, qn)
        ;
        tn[_n].lb_bd_misses:depend(Qn, un, En, {
          tn[_n].body_prefer,
          "After X Misses",
        }, qn)
        ;
        tn[_n].body_misses:depend(Qn, un, En, {
          tn[_n].body_prefer,
          "After X Misses",
        }, qn)
        ;
        tn[_n].lb_bd_hp:depend(Qn, un, En, {
          tn[_n].body_prefer,
          "HP lower than X",
        }, qn)
        ;
        tn[_n].body_hp:depend(Qn, un, En, {
          tn[_n].body_prefer,
          "HP lower than X",
        }, qn)
        ;
        tn[_n].safe_prefer_lb:depend(Qn, un, En, qn)
        ;
        tn[_n].safe_prefer:depend(Qn, un, En, qn)
        ;
        tn[_n].lb_sf_misses:depend(Qn, un, En, {
          tn[_n].safe_prefer,
          "After X Misses",
        }, qn)
        ;
        tn[_n].safe_misses:depend(Qn, un, En, {
          tn[_n].safe_prefer,
          "After X Misses",
        }, qn)
        ;
        tn[_n].lb_sf_hp:depend(Qn, un, En, {
          tn[_n].safe_prefer,
          "HP lower than X",
        }, qn)
        ;
        tn[_n].safe_hp:depend(Qn, un, En, {
          tn[_n].safe_prefer,
          "HP lower than X",
        }, qn)
        ;
      end
      ;
    end
    ;
    function h.hit(Qn)
      x.label:depend(Qn)
      ;
      x.wp:depend(Qn)
      ;
      W.jumpstop_distance:depend(Qn, {
        x.wp,
        "Scout",
      })
      ;
      W.jumpstop_hotkey:depend(Qn, {
        x.wp,
        "Scout",
      })
      ;
      W.label:depend(Qn, {
        x.wp,
        "Scout",
      })
      ;
      W.jumpstop_delay:depend(Qn, {
        x.wp,
        "Scout",
      })
      ;
      s:depend(Qn)
      ;
      for s = 1, #p do
        local _n = {
          x.wp,
          S[s],
        }
        ;
        p[s].label_ovr_hit:depend(Qn, _n)
        ;
        p[s].label_ovr_air_hit:depend(Qn, _n)
        ;
        p[s].ovr_hit:depend(Qn, _n)
        ;
        p[s].hot:depend(Qn, _n)
        ;
        p[s].ovr_air_hit:depend(Qn, _n)
        ;
      end
      ;
    end
    ;
    function h.antiaim(s, Qn, _n, un, En)
      c.antiaim.selection:depend(s)
      ;
      c.antiaim.lb_side:depend(s, Qn)
      ;
      c.antiaim.send_ct:depend(s, Qn, {
        c.antiaim.side_switch,
        "T",
      })
      ;
      c.antiaim.send_t:depend(s, Qn, {
        c.antiaim.side_switch,
        "CT",
      })
      ;
      c.antiaim.label:depend(s, Qn)
      ;
      c.antiaim.condition:depend(s, Qn)
      ;
      c.antiaim.lb_flick_settings:depend(s, En)
      ;
      c.antiaim.fl_hot:depend(s, En)
      ;
      c.antiaim.pitch_type_fl:depend(s, En)
      ;
      c.antiaim.pitch_static_fl:depend(s, En, {
        c.antiaim.pitch_type_fl,
        "Static",
      })
      ;
      c.antiaim.pitch_mode1_fl:depend(s, En, {
        c.antiaim.pitch_type_fl,
        "Jitter",
        "Spin",
        "Spin[MOD]",
        "Random",
      })
      ;
      c.antiaim.pitch_mode2_fl:depend(s, En, {
        c.antiaim.pitch_type_fl,
        "Jitter",
        "Spin",
        "Spin[MOD]",
        "Random",
      })
      ;
      c.antiaim.pitch_speed_fl:depend(s, En, {
        c.antiaim.pitch_type_fl,
        "Spin",
        "Spin[MOD]",
      })
      ;
      c.antiaim.pitch_jitter_speed_fl:depend(s, En, {
        c.antiaim.pitch_type_fl,
        "Jitter",
      })
      ;
      c.antiaim.pitch_slow_def_fl:depend(s, En, {
        c.antiaim.pitch_type_fl,
        "Random",
      })
      ;
      c.antiaim.lb_features:depend(s, _n)
      ;
      c.antiaim.features:depend(s, _n)
      ;
      c.antiaim.avoid:depend(s, _n, {
        c.antiaim.features,
        "Avoid Backstab",
      })
      ;
      c.antiaim.label4:depend(s, _n, {
        c.antiaim.features,
        "Avoid Backstab",
        "Safe head",
      })
      ;
      c.antiaim.lb_safe:depend(s, _n, {
        c.antiaim.features,
        "Safe head",
      })
      ;
      c.antiaim.safe:depend(s, _n, {
        c.antiaim.features,
        "Safe head",
      })
      ;
      c.antiaim.lb_safe_head:depend(s, _n, {
        c.antiaim.features,
        "Safe head",
      })
      ;
      c.antiaim.safe_head:depend(s, _n, {
        c.antiaim.features,
        "Safe head",
      })
      ;
      c.antiaim.label_safe:depend(s, _n, {
        c.antiaim.features,
        "Safe head",
      })
      ;
      c.antiaim.label_high_ep1:depend(s, _n, {
        c.antiaim.safe,
        "High distance",
      })
      ;
      c.antiaim.label_high:depend(s, _n, {
        c.antiaim.safe,
        "High distance",
      })
      ;
      c.antiaim.high_distance_options:depend(s, _n, {
        c.antiaim.safe,
        "High distance",
      })
      ;
      c.antiaim.side_switch:depend(s, Qn)
      ;
      c.antiaim.lb_yaw_direction:depend(s, _n)
      ;
      c.antiaim.yaw_direction:depend(s, _n)
      ;
      c.antiaim.label12:depend(s, _n, {
        c.antiaim.yaw_direction,
        "Edge Yaw",
        "Freestanding",
      })
      ;
      c.antiaim.edge_yaw:depend(s, _n, {
        c.antiaim.yaw_direction,
        "Edge Yaw",
      })
      ;
      c.antiaim.label5:depend(s, _n, {
        c.antiaim.yaw_direction,
        "Freestanding",
      })
      ;
      c.antiaim.freestanding_hotkey:depend(s, _n, {
        c.antiaim.yaw_direction,
        "Freestanding",
      })
      ;
      c.antiaim.lb_freestanding_disablers:depend(s, _n, {
        c.antiaim.yaw_direction,
        "Freestanding",
      })
      ;
      c.antiaim.freestanding_disablers:depend(s, _n, {
        c.antiaim.yaw_direction,
        "Freestanding",
      })
      ;
      c.antiaim.lb_manuals_disablers:depend(s, _n, {
        c.antiaim.yaw_direction,
        "Manuals",
      })
      ;
      c.antiaim.manuals_disablers:depend(s, _n, {
        c.antiaim.yaw_direction,
        "Manuals",
      })
      ;
      c.antiaim.manuals_left:depend(s, _n, {
        c.antiaim.yaw_direction,
        "Manuals",
      })
      ;
      c.antiaim.manuals_right:depend(s, _n, {
        c.antiaim.yaw_direction,
        "Manuals",
      })
      ;
      c.antiaim.manuals_forward:depend(s, _n, {
        c.antiaim.yaw_direction,
        "Manuals",
      })
      ;
      c.antiaim.manuals_reset:depend(s, _n, {
        c.antiaim.yaw_direction,
        "Manuals",
      })
      ;
      c.antiaim.fake_label:depend(s, un)
      ;
      c.antiaim.fakeenabled:depend(s, un)
      ;
      c.antiaim.fake_amount:depend(s, un)
      ;
      c.antiaim.fake_variance:depend(s, un)
      ;
      c.antiaim.fake_limit:depend(s, un)
      ;
      c.antiaim.lb12:depend(s, un)
      ;
    end
    ;
    function h.builder(s, Qn)
      for _n = 1, #N do
        local un = s
        ;
        local s = Qn
        ;
        local Qn = {
          Bn[_n].enabled,
          function()
            if _n == 1 then
              return true
            else
              return Bn[_n].enabled:get()
            end
            ;
          end,
        }
        ;
        local En = {
          c.antiaim.condition,
          N[_n],
        }
        ;
        local vn = {
          Bn[_n].main,
          "Yaw",
        }
        ;
        local qn = {
          Bn[_n].main,
          "Defensive",
        }
        ;
        local kn = {
          Bn[_n].yaw_mode,
          "Jitter",
        }
        ;
        Bn[_n].lb1:depend(un, En, {
          c.antiaim.condition,
          function()
            return _n ~= 0
          end,
        }, s)
        ;
        Bn[_n].enabled:depend(un, En, {
          c.antiaim.condition,
          function()
            return _n ~= 1
          end,
        }, s)
        ;
        Bn[_n].state:depend(un, En, s)
        ;
        Bn[_n].label1:depend(un, En, Qn, s)
        ;
        Bn[_n].label2:depend(un, En, Qn, s)
        ;
        Bn[_n].main:depend(un, En, Qn, s)
        ;
        Bn[_n].lb_pizdec:depend(un, En, Qn, s, vn)
        ;
        Bn[_n].lb_brute:depend(un, En, Qn, s, vn)
        ;
        Bn[_n].brute_mode:depend(un, En, Qn, s, vn)
        ;
        Bn[_n].delay_force:depend(un, En, Qn, s, vn, {
          Bn[_n].brute_mode,
          "Adaptive",
          "Decrease",
          "Increase",
        })
        ;
        Bn[_n].duration_brute:depend(un, En, Qn, s, vn, {
          Bn[_n].brute_mode,
          "Adaptive",
          "Decrease",
          "Increase",
        })
        ;
        Bn[_n].label3:depend(un, En, Qn, vn, s)
        ;
        Bn[_n].offset_lb:depend(un, En, Qn, vn, s)
        ;
        Bn[_n].offset:depend(un, En, Qn, vn, s)
        ;
        Bn[_n].offset_lb1:depend(un, En, Qn, vn, s)
        ;
        Bn[_n].ofs_lb_1:depend(un, En, Qn, vn, s)
        ;
        Bn[_n].ofs_tp_1:depend(un, En, Qn, vn, s)
        ;
        Bn[_n].ofs_way_1:depend(un, En, Qn, vn, {
          Bn[_n].ofs_tp_1,
          "Way",
        }, s)
        ;
        Bn[_n].ofs_ways_delay_1:depend(un, En, Qn, vn, {
          Bn[_n].ofs_tp_1,
          "Way",
        }, s)
        ;
        for In = 1, 5 do
          if Bn[_n].ofs_ways_1[In] then
            Bn[_n].ofs_ways_1[In]:depend(un, En, Qn, vn, s, {
              Bn[_n].ofs_tp_1,
              "Way",
            }, {
              Bn[_n].ofs_way_1,
              function()
                if not Bn[_n].ofs_way_1 then
                  return false
                end
                ;
                return Bn[_n].ofs_way_1:get() >= In
              end,
            })
            ;
          end
          ;
        end
        ;
        Bn[_n].ofs_1:depend(un, En, Qn, vn, {
          Bn[_n].ofs_tp_1,
          "Default",
        }, s)
        ;
        Bn[_n].ofs_lb_2:depend(un, En, Qn, vn, s)
        ;
        Bn[_n].ofs_tp_2:depend(un, En, Qn, vn, s)
        ;
        Bn[_n].ofs_way_2:depend(un, En, Qn, vn, {
          Bn[_n].ofs_tp_2,
          "Way",
        }, s)
        ;
        Bn[_n].ofs_ways_delay_2:depend(un, En, Qn, vn, {
          Bn[_n].ofs_tp_2,
          "Way",
        }, s)
        ;
        for In = 1, 5 do
          if Bn[_n].ofs_ways_2[In] then
            Bn[_n].ofs_ways_2[In]:depend(un, En, Qn, vn, s, {
              Bn[_n].ofs_tp_2,
              "Way",
            }, {
              Bn[_n].ofs_way_2,
              function()
                if not Bn[_n].ofs_way_2 then
                  return false
                end
                ;
                return Bn[_n].ofs_way_2:get() >= In
              end,
            })
            ;
          end
          ;
        end
        ;
        Bn[_n].ofs_2:depend(un, En, Qn, {
          Bn[_n].ofs_tp_2,
          "Default",
        }, vn, s)
        ;
        Bn[_n].label4:depend(un, En, Qn, vn, s)
        ;
        Bn[_n].label5:depend(un, En, Qn, vn, s)
        ;
        Bn[_n].yaw_mode:depend(un, En, Qn, vn, s)
        ;
        Bn[_n].spna_switch:depend(un, En, Qn, vn, {
          Bn[_n].yaw_mode,
          "Spin",
        }, s)
        ;
        Bn[_n].spna:depend(un, En, Qn, vn, {
          Bn[_n].yaw_mode,
          "Spin",
        }, s)
        ;
        Bn[_n].spna2:depend(un, En, Qn, vn, {
          Bn[_n].yaw_mode,
          "Spin",
        }, s, {
          Bn[_n].spna_switch,
          true,
        })
        ;
        Bn[_n].spna_speed:depend(un, En, Qn, vn, {
          Bn[_n].yaw_mode,
          "Spin",
        }, s)
        ;
        Bn[_n].spna_speed2:depend(un, En, Qn, vn, {
          Bn[_n].yaw_mode,
          "Spin",
        }, s, {
          Bn[_n].spna_switch,
          true,
        })
        ;
        Bn[_n].rana_switch:depend(un, En, Qn, vn, {
          Bn[_n].yaw_mode,
          "Random",
        }, s)
        ;
        Bn[_n].rana:depend(un, En, Qn, vn, {
          Bn[_n].yaw_mode,
          "Random",
        }, s)
        ;
        Bn[_n].rana2:depend(un, En, Qn, vn, {
          Bn[_n].yaw_mode,
          "Random",
        }, s, {
          Bn[_n].rana_switch,
          true,
        })
        ;
        Bn[_n].label7:depend(un, En, Qn, vn, {
          Bn[_n].yaw_mode,
          "Jitter",
        }, s)
        ;
        Bn[_n].label6:depend(un, En, Qn, vn, kn, s)
        ;
        Bn[_n].yaw_jitter:depend(un, En, Qn, vn, kn, s)
        ;
        Bn[_n].xway_slider:depend(un, En, Qn, vn, kn, {
          Bn[_n].yaw_jitter,
          "X-Way",
        }, s)
        ;
        Bn[_n].xway_jitter:depend(un, En, Qn, vn, kn, {
          Bn[_n].yaw_jitter,
          "X-Way",
        }, s)
        ;
        Bn[_n].yawjitter:depend(un, En, Qn, vn, kn, {
          Bn[_n].yaw_jitter,
          "Center",
          "Offset",
          "Skitter",
          "Random",
        }, s)
        ;
        Bn[_n].label9:depend(un, En, Qn, s, vn)
        ;
        Bn[_n].label8:depend(un, En, Qn, s, vn)
        ;
        Bn[_n].bodyyaw:depend(un, En, Qn, s, vn)
        ;
        Bn[_n].bd_type:depend(un, En, Qn, s, vn, {
          Bn[_n].bodyyaw,
          "Static",
          "Jitter",
        })
        ;
        Bn[_n].body_type:depend(un, En, Qn, s, {
          Bn[_n].bodyyaw,
          "Static",
          "Jitter",
        }, vn)
        ;
        Bn[_n].body_static:depend(un, En, Qn, s, {
          Bn[_n].bodyyaw,
          "Static",
          "Jitter",
        }, vn, {
          Bn[_n].bd_type,
          "Gamesense",
        })
        ;
        Bn[_n].body_left:depend(un, En, Qn, s, {
          Bn[_n].bodyyaw,
          "Static",
          "Jitter",
        }, vn, {
          Bn[_n].bd_type,
          "Advanced",
        })
        ;
        Bn[_n].body_right:depend(un, En, Qn, s, {
          Bn[_n].bodyyaw,
          "Static",
          "Jitter",
        }, vn, {
          Bn[_n].bd_type,
          "Advanced",
        })
        ;
        Bn[_n].label11:depend(un, En, Qn, s, vn)
        ;
        Bn[_n].delay_method:depend(un, En, Qn, s, vn)
        ;
        Bn[_n].delay:depend(un, En, Qn, {
          Bn[_n].delay_method,
          "Default",
        }, s, vn)
        ;
        Bn[_n].random_delay:depend(un, En, Qn, {
          Bn[_n].delay_method,
          "Default",
        }, s, vn)
        ;
        Bn[_n].hold_ticks:depend(un, En, Qn, s, vn, {
          Bn[_n].delay_switch,
          "Hold ticks",
        })
        ;
        Bn[_n].ways:depend(un, En, Qn, {
          Bn[_n].delay_method,
          "Ways",
        }, s, vn)
        ;
        Bn[_n].delay_fluc:depend(un, En, Qn, {
          Bn[_n].delay_switch,
          "Fluctuate",
        }, s, vn)
        ;
        Bn[_n].delay_switch:depend(un, En, Qn, s, vn)
        ;
        for kn = 1, 10 do
          if Bn[_n].way_del[kn] then
            Bn[_n].way_del[kn]:depend(un, En, Qn, {
              Bn[_n].delay_method,
              "Ways",
            }, s, vn, {
              Bn[_n].ways,
              function()
                if not Bn[_n].ways then
                  return false
                end
                ;
                return Bn[_n].ways:get() >= kn
              end,
            })
            ;
          end
          ;
        end
        ;
        Bn[_n].force_lc:depend(un, En, Qn, qn, s)
        ;
        Bn[_n].def_en:depend(un, En, Qn, qn, s)
        ;
        Bn[_n].pitch_type:depend(un, En, Qn, s, qn, {
          Bn[_n].def_en,
          true,
        })
        ;
        Bn[_n].pitch_static:depend(un, En, Qn, s, qn, {
          Bn[_n].def_en,
          true,
        }, {
          Bn[_n].pitch_type,
          "Static",
        })
        ;
        Bn[_n].pitch_mode1:depend(un, En, Qn, s, qn, {
          Bn[_n].def_en,
          true,
        }, {
          Bn[_n].pitch_type,
          "Jitter",
          "Spin",
          "Spin[MOD]",
          "Random",
        })
        ;
        Bn[_n].pitch_mode2:depend(un, En, Qn, s, qn, {
          Bn[_n].def_en,
          true,
        }, {
          Bn[_n].pitch_type,
          "Jitter",
          "Spin",
          "Spin[MOD]",
          "Random",
        })
        ;
        Bn[_n].pitch_speed:depend(un, En, Qn, s, qn, {
          Bn[_n].def_en,
          true,
        }, {
          Bn[_n].pitch_type,
          "Spin",
          "Spin[MOD]",
        })
        ;
        Bn[_n].pitch_jitter_speed:depend(un, En, Qn, s, qn, {
          Bn[_n].def_en,
          true,
        }, {
          Bn[_n].pitch_type,
          "Jitter",
        })
        ;
        Bn[_n].pitch_slow_def:depend(un, En, Qn, s, qn, {
          Bn[_n].def_en,
          true,
        }, {
          Bn[_n].pitch_type,
          "Random",
        })
        ;
        Bn[_n].yaw_def:depend(un, En, Qn, s, qn, {
          Bn[_n].def_en,
          true,
        })
        ;
        Bn[_n].yaw_amount:depend(un, s, En, Qn, qn, {
          Bn[_n].def_en,
          true,
        }, {
          Bn[_n].yaw_def,
          "Static",
          "Static[FS]",
          "Random",
          "Spin",
          "Jitter",
        })
        ;
        Bn[_n].yaw_left:depend(un, s, En, Qn, qn, {
          Bn[_n].def_en,
          true,
        }, {
          Bn[_n].yaw_def,
          "Jitter[L/R]",
        })
        ;
        Bn[_n].yaw_right:depend(un, s, En, Qn, qn, {
          Bn[_n].def_en,
          true,
        }, {
          Bn[_n].yaw_def,
          "Jitter[L/R]",
        })
        ;
        Bn[_n].def_jitter_speed:depend(un, s, En, Qn, qn, {
          Bn[_n].def_en,
          true,
        }, {
          Bn[_n].yaw_def,
          "Jitter[L/R]",
          "Jitter",
        })
        ;
        Bn[_n].def_spin_speed:depend(un, s, En, Qn, qn, {
          Bn[_n].def_en,
          true,
        }, {
          Bn[_n].yaw_def,
          "Spin",
        })
        ;
        Bn[_n].adaptive_desync:depend(un, s, En, Qn, qn, {
          Bn[_n].def_en,
          true,
        }, {
          Bn[_n].yaw_def,
          function()
            return Bn[_n].yaw_def:get() ~= "Off"
          end,
        })
        ;
      end
      ;
    end
    ;
    function h.visuals(s)
      c.visuals.dpilb:depend(s)
      ;
      c.visuals.globalize_dpi:depend(s)
      ;
      c.visuals.lb_recent:depend(s)
      ;
      c.visuals.recent_color:depend(s)
      ;
      c.visuals.lb1:depend(s)
      ;
      c.visuals.lb_main:depend(s)
      ;
      c.visuals.lb2:depend(s)
      ;
      c.visuals.lb_selection:depend(s)
      ;
      c.visuals.menu_selection:depend(s)
      ;
      c.visuals.lb_space:depend(s)
      ;
      c.visuals.lb3:depend(s, {
        c.visuals.menu_selection,
        "Main",
      })
      ;
      c.visuals.lb4:depend(s, {
        c.visuals.menu_selection,
        "Main",
      })
      ;
      c.visuals.lb5:depend(s)
      ;
      c.visuals.lb6:depend(s, {
        c.visuals.menu_selection,
        "Main",
      }, {
        c.visuals.crosshair,
        true,
      })
      ;
      c.visuals.damage_label:depend(s, {
        c.visuals.menu_selection,
        "Main",
      })
      ;
      c.visuals.damage_ind:depend(s, {
        c.visuals.menu_selection,
        "Main",
      })
      ;
      c.visuals.damage_anim:depend(s, {
        c.visuals.damage_ind,
        true,
      }, {
        c.visuals.menu_selection,
        "Main",
      })
      ;
      c.visuals.damage_color:depend(s, {
        c.visuals.damage_ind,
        true,
      }, {
        c.visuals.menu_selection,
        "Main",
      })
      ;
      c.visuals.arrows_label:depend(s, {
        c.visuals.menu_selection,
        "Main",
      })
      ;
      c.visuals.arrows:depend(s, {
        c.visuals.menu_selection,
        "Main",
      })
      ;
      c.visuals.arrows_type:depend(s, {
        c.visuals.arrows,
        true,
      }, {
        c.visuals.menu_selection,
        "Main",
      })
      ;
      c.visuals.v4_mode:depend(s, {
        c.visuals.arrows,
        true,
      }, {
        c.visuals.menu_selection,
        "Main",
      }, {
        c.visuals.arrows_type,
        "V4",
      })
      ;
      c.visuals.arrows_scope:depend(s, {
        c.visuals.arrows,
        true,
      }, {
        c.visuals.menu_selection,
        "Main",
      })
      ;
      c.visuals.arrows_color:depend(s, {
        c.visuals.arrows,
        true,
      }, {
        c.visuals.menu_selection,
        "Main",
      })
      ;
      c.visuals.crosshair_label:depend(s, {
        c.visuals.menu_selection,
        "Main",
      })
      ;
      c.visuals.crosshair:depend(s, {
        c.visuals.menu_selection,
        "Main",
      })
      ;
      c.visuals.crosshair_select:depend(s, {
        c.visuals.crosshair,
        true,
      }, {
        c.visuals.menu_selection,
        "Main",
      })
      ;
      c.visuals.cr_color_type:depend(s, {
        c.visuals.menu_selection,
        "Main",
      }, {
        c.visuals.crosshair,
        true,
      })
      ;
      c.visuals.cr_color_gradient:depend(s, {
        c.visuals.menu_selection,
        "Main",
      }, {
        c.visuals.cr_color_type,
        "Gradient",
      }, {
        c.visuals.crosshair,
        true,
      })
      ;
      c.visuals.cr_color_speed:depend(s, {
        c.visuals.menu_selection,
        "Main",
      }, {
        c.visuals.cr_color_type,
        "Gradient",
      }, {
        c.visuals.crosshair,
        true,
      })
      ;
      c.visuals.cr_lb_default_color:depend(s, {
        c.visuals.menu_selection,
        "Main",
      }, {
        c.visuals.cr_color_type,
        "Default",
      }, {
        c.visuals.crosshair,
        true,
      })
      ;
      c.visuals.cr_default_color:depend(s, {
        c.visuals.menu_selection,
        "Main",
      }, {
        c.visuals.cr_color_type,
        "Default",
      }, {
        c.visuals.crosshair,
        true,
      })
      ;
      c.visuals.cr_lb_color1:depend(s, {
        c.visuals.menu_selection,
        "Main",
      }, {
        c.visuals.cr_color_type,
        "Gradient",
      }, {
        c.visuals.cr_color_gradient,
        "2x",
        "3x",
      }, {
        c.visuals.crosshair,
        true,
      })
      ;
      c.visuals.cr_color1:depend(s, {
        c.visuals.menu_selection,
        "Main",
      }, {
        c.visuals.cr_color_type,
        "Gradient",
      }, {
        c.visuals.cr_color_gradient,
        "2x",
        "3x",
      }, {
        c.visuals.crosshair,
        true,
      })
      ;
      c.visuals.cr_lb_color2:depend(s, {
        c.visuals.menu_selection,
        "Main",
      }, {
        c.visuals.cr_color_type,
        "Gradient",
      }, {
        c.visuals.cr_color_gradient,
        "2x",
        "3x",
      }, {
        c.visuals.crosshair,
        true,
      })
      ;
      c.visuals.cr_color2:depend(s, {
        c.visuals.menu_selection,
        "Main",
      }, {
        c.visuals.cr_color_type,
        "Gradient",
      }, {
        c.visuals.cr_color_gradient,
        "2x",
        "3x",
      }, {
        c.visuals.crosshair,
        true,
      })
      ;
      c.visuals.cr_lb_color3:depend(s, {
        c.visuals.menu_selection,
        "Main",
      }, {
        c.visuals.cr_color_type,
        "Gradient",
      }, {
        c.visuals.cr_color_gradient,
        "3x",
      }, {
        c.visuals.crosshair,
        true,
      })
      ;
      c.visuals.cr_color3:depend(s, {
        c.visuals.menu_selection,
        "Main",
      }, {
        c.visuals.cr_color_type,
        "Gradient",
      }, {
        c.visuals.cr_color_gradient,
        "3x",
      }, {
        c.visuals.crosshair,
        true,
      })
      ;
      c.visuals.custom_ind_gs_label:depend(s, {
        c.visuals.menu_selection,
        "Prefer gamesense indicator",
      })
      ;
      c.visuals.custom_ind_gs:depend(s, {
        c.visuals.menu_selection,
        "Prefer gamesense indicator",
      })
      ;
      c.visuals.custom_ind_gs_color:depend(s, {
        c.visuals.menu_selection,
        "Prefer gamesense indicator",
      })
      ;
      c.visuals.custom_ind_gs_colorcp:depend(s, {
        c.visuals.menu_selection,
        "Prefer gamesense indicator",
      })
      ;
      c.visuals.custom_ind_gs_icon:depend(s, {
        c.visuals.menu_selection,
        "Prefer gamesense indicator",
      })
      ;
      c.visuals.custom_ind_gs_size:depend(s, {
        c.visuals.menu_selection,
        "Prefer gamesense indicator",
      })
      ;
      c.visuals.custom_ind_gs_rect1:depend(s, {
        c.visuals.menu_selection,
        "Prefer gamesense indicator",
      })
      ;
      c.visuals.custom_ind_gs_rect:depend(s, {
        c.visuals.menu_selection,
        "Prefer gamesense indicator",
      })
      ;
      c.visuals.custom_ind_gs_back:depend(s, {
        c.visuals.menu_selection,
        "Prefer gamesense indicator",
      })
      ;
      c.visuals.lb_ui:depend(s)
      ;
      c.visuals.ui_main:depend(s)
      ;
      c.visuals.ui_color:depend(s, {
        c.visuals.ui_main,
        "Watermark",
        "Keybinds",
        "Spectator",
        "Velocity",
        "Defensive",
      })
      ;
      c.visuals.ui_lb_default_color:depend(s, {
        c.visuals.ui_main,
        "Watermark",
        "Keybinds",
        "Spectator",
        "Velocity",
        "Defensive",
      }, {
        c.visuals.ui_color,
        "Once-color",
      })
      ;
      c.visuals.ui_default_color:depend(s, {
        c.visuals.ui_main,
        "Watermark",
        "Keybinds",
        "Spectator",
        "Velocity",
        "Defensive",
      }, {
        c.visuals.ui_color,
        "Once-color",
      })
      ;
      c.visuals.ui_lb_color1:depend(s, {
        c.visuals.ui_main,
        "Watermark",
      }, {
        c.visuals.ui_color,
        "Multi-color",
      })
      ;
      c.visuals.ui_color1:depend(s, {
        c.visuals.ui_main,
        "Watermark",
      }, {
        c.visuals.ui_color,
        "Multi-color",
      })
      ;
      c.visuals.ui_lb_color2:depend(s, {
        c.visuals.ui_main,
        "Keybinds",
      }, {
        c.visuals.ui_color,
        "Multi-color",
      })
      ;
      c.visuals.ui_color2:depend(s, {
        c.visuals.ui_main,
        "Keybinds",
      }, {
        c.visuals.ui_color,
        "Multi-color",
      })
      ;
      c.visuals.ui_lb_color3:depend(s, {
        c.visuals.ui_main,
        "Spectator",
      }, {
        c.visuals.ui_color,
        "Multi-color",
      })
      ;
      c.visuals.ui_color3:depend(s, {
        c.visuals.ui_main,
        "Spectator",
      }, {
        c.visuals.ui_color,
        "Multi-color",
      })
      ;
      c.visuals.ui_lb_color4:depend(s, {
        c.visuals.ui_main,
        "Velocity",
      }, {
        c.visuals.ui_color,
        "Multi-color",
      })
      ;
      c.visuals.ui_color4:depend(s, {
        c.visuals.ui_main,
        "Velocity",
      }, {
        c.visuals.ui_color,
        "Multi-color",
      })
      ;
      c.visuals.ui_lb_color5:depend(s, {
        c.visuals.ui_main,
        "Defensive",
      }, {
        c.visuals.ui_color,
        "Multi-color",
      })
      ;
      c.visuals.ui_color5:depend(s, {
        c.visuals.ui_main,
        "Defensive",
      }, {
        c.visuals.ui_color,
        "Multi-color",
      })
      ;
      c.visuals.lb_water:depend(s, {
        c.visuals.ui_main,
        "Watermark",
      })
      ;
      c.visuals.water_main:depend(s, {
        c.visuals.ui_main,
        "Watermark",
      })
      ;
      c.visuals.hotkey_item:depend(s, {
        c.visuals.ui_main,
        "Keybinds",
      })
      ;
      c.visuals.lb_hotkeys:depend(s, {
        c.visuals.ui_main,
        "Keybinds",
      })
      ;
      c.visuals.lb_menu_bl1:depend(s)
      ;
      c.visuals.panorama_lb:depend(s)
      ;
      c.visuals.panorama_box:depend(s)
      ;
      c.visuals.tracer_en:depend(s)
      ;
      c.visuals.tracer_lb:depend(s)
      ;
      c.visuals.lb999:depend(s)
      ;
      c.visuals.lb_world_to_screen:depend(s)
      ;
      c.visuals.kibit_marker:depend(s)
      ;
      c.visuals.kibit_color:depend(s, {
        c.visuals.kibit_marker,
        "Hit",
      })
      ;
      c.visuals.kibit_color2:depend(s, {
        c.visuals.kibit_marker,
        "Miss",
      })
      ;
      c.visuals.kibit_miss:depend(s, {
        c.visuals.kibit_marker,
        "Miss",
      })
      ;
    end
    ;
    function h.miscellaneous(s, Qn, _n)
      c.misc.bluetooth:depend(s, Qn)
      ;
      c.misc.shared_lb:depend(s, Qn)
      ;
      c.misc.shared_lb2:depend(s, Qn)
      ;
      c.misc.menu:depend(s)
      ;
      c.misc.lb_misc:depend(s, Qn)
      ;
      c.misc.quickswitch:depend(s, Qn)
      ;
      c.misc.r8_round:depend(s, Qn)
      ;
      c.misc.fast_ladder:depend(s, Qn)
      ;
      c.misc.filter_console:depend(s, Qn)
      ;
      c.misc.drop_nades:depend(s, Qn)
      ;
      c.misc.drop_items:depend(s, Qn, {
        c.misc.drop_nades,
        true,
      })
      ;
      c.misc.drop_hotkey:depend(s, Qn, {
        c.misc.drop_nades,
        true,
      })
      ;
      c.misc.clantag:depend(s, Qn)
      ;
      c.misc.chat_revealer:depend(s, Qn)
      ;
      c.misc.chat_spammer:depend(s, Qn)
      ;
      c.misc.chat_spammer_type:depend(s, Qn, {
        c.misc.chat_spammer,
        true,
      })
      ;
      c.misc.lb3:depend(s, Qn)
      ;
      c.misc.lb2:depend(s, _n)
      ;
      c.misc.lb_aimbot:depend(s, Qn)
      ;
      c.misc.aimbot_on:depend(s, Qn, {
        c.misc.output_log,
        "Output",
      })
      ;
      c.misc.aimbot_on1:depend(s, Qn, {
        c.misc.output_log,
        "Screen",
      })
      ;
      c.misc.prefix_screen:depend(s, Qn, {
        c.misc.output_log,
        "Screen",
      })
      ;
      c.misc.aimbot_hit:depend(s, Qn)
      ;
      c.misc.aimbot_miss:depend(s, Qn)
      ;
      c.misc.output_output:depend(s, Qn, {
        c.misc.output_log,
        "Output",
      })
      ;
      c.misc.output_lb:depend(s, Qn, {
        c.misc.output_log,
        "Output",
      }, {
        c.misc.output_output,
        true,
      })
      ;
      c.misc.output_font:depend(s, Qn, {
        c.misc.output_log,
        "Output",
      }, {
        c.misc.output_output,
        true,
      })
      ;
      c.misc.output_anim:depend(s, Qn, {
        c.misc.output_log,
        "Output",
      }, {
        c.misc.output_output,
        true,
      })
      ;
      c.misc.output_log:depend(s, Qn)
      ;
      c.misc.output_x:depend(s, Qn, {
        c.misc.output_log,
        "Output",
      }, {
        c.misc.output_output,
        true,
      })
      ;
      c.misc.output_y:depend(s, Qn, {
        c.misc.output_log,
        "Output",
      }, {
        c.misc.output_output,
        true,
      })
      ;
      c.misc.lb_anim:depend(s, Qn)
      ;
      c.misc.lb_animbr:depend(s, Qn)
      ;
      c.misc.tab_anim:depend(s, Qn)
      ;
      c.misc.anim_walk:depend(s, Qn, {
        c.misc.tab_anim,
        "Animation breakers",
      })
      ;
      c.misc.jitter_value:depend(s, Qn, {
        c.misc.anim_walk,
        "Static",
        "Jitter",
        "Advanced Jitter",
        "Random",
      }, {
        c.misc.tab_anim,
        "Animation breakers",
      })
      ;
      c.misc.jitter_speed:depend(s, Qn, {
        c.misc.anim_walk,
        "Advanced Jitter",
      }, {
        c.misc.tab_anim,
        "Animation breakers",
      })
      ;
      c.misc.anim_air:depend(s, Qn, {
        c.misc.tab_anim,
        "Animation breakers",
      })
      ;
      c.misc.m_elements:depend(s, Qn, {
        c.misc.tab_anim,
        "Animation addons",
      })
      ;
      c.misc.anim_elem_air:depend(s, Qn, {
        c.misc.anim_air,
        "Static",
      }, {
        c.misc.tab_anim,
        "Animation breakers",
      })
      ;
      c.misc.body_lean_value:depend(s, Qn, {
        c.misc.m_elements,
        "Adjust body lean",
      }, {
        c.misc.tab_anim,
        "Animation addons",
      })
      ;
      c.misc.lb_earth:depend(s, Qn, {
        c.misc.tab_anim,
        "Animation addons",
      }, {
        c.misc.m_elements,
        "Earthquake",
      })
      ;
      c.misc.state:depend(s, Qn, {
        c.misc.tab_anim,
        "Animation addons",
      }, {
        c.misc.m_elements,
        "Earthquake",
      })
      ;
      c.misc.speedearth:depend(s, Qn, {
        c.misc.tab_anim,
        "Animation addons",
      }, {
        c.misc.m_elements,
        "Earthquake",
      })
      ;
      c.misc.lb_other:depend(s, _n)
      ;
      c.misc.aspect_ratio:depend(s, _n)
      ;
      c.misc.aspect_ratio_slider:depend(s, {
        c.misc.aspect_ratio,
        true,
      }, _n)
      ;
      c.misc.third_person:depend(s, _n)
      ;
      c.misc.third_person_slider:depend(s, {
        c.misc.third_person,
        true,
      }, _n)
      ;
      c.misc.third_person_magic:depend(s, {
        c.misc.third_person,
        true,
      }, _n)
      ;
      c.misc.lb:depend(s, _n)
      ;
      c.misc.lb_view:depend(s, _n)
      ;
      c.misc.zoom:depend(s, _n)
      ;
      c.misc.zoom_fov:depend(s, {
        c.misc.zoom,
        true,
      }, _n)
      ;
      c.misc.zoom_anim:depend(s, {
        c.misc.zoom,
        true,
      }, _n)
      ;
      c.misc.viewmodel:depend(s, _n)
      ;
      c.misc.opposite_hand:depend(s, _n, {
        c.misc.viewmodel,
        true,
      })
      ;
      c.misc.remove_sleeves:depend(s, _n, {
        c.misc.viewmodel,
        true,
      })
      ;
      c.misc.vS:depend(s, {
        c.misc.viewmodel,
        true,
      }, _n)
      ;
      c.misc.xS:depend(s, {
        c.misc.viewmodel,
        true,
      }, _n)
      ;
      c.misc.yS:depend(s, {
        c.misc.viewmodel,
        true,
      }, _n)
      ;
      c.misc.zS:depend(s, {
        c.misc.viewmodel,
        true,
      }, _n)
      ;
      c.misc.lb_scope:depend(s, _n)
      ;
      c.misc.viewinsc:depend(s, _n)
      ;
      c.misc.scope_overlay:depend(s, _n)
      ;
      c.misc.scope_mode_ovr:depend(s, {
        c.misc.scope_overlay,
        true,
      }, _n)
      ;
      c.misc.scope_disablers:depend(s, {
        c.misc.scope_overlay,
        true,
      }, _n)
      ;
      c.misc.scope_color:depend(s, {
        c.misc.scope_overlay,
        true,
      }, _n)
      ;
      c.misc.scope_size:depend(s, {
        c.misc.scope_overlay,
        true,
      }, _n)
      ;
      c.misc.scope_gap:depend(s, {
        c.misc.scope_overlay,
        true,
      }, _n)
      ;
      c.misc.scope_thickness:depend(s, {
        c.misc.scope_overlay,
        true,
      }, _n)
      ;
      c.misc.scope_position:depend(s, {
        c.misc.scope_overlay,
        true,
      }, _n)
      ;
      c.misc.scope_animation:depend(s, {
        c.misc.scope_overlay,
        true,
      }, _n)
      ;
      c.misc.lb_buybot:depend(s, Qn)
      ;
      c.misc.buybot:depend(s, Qn)
      ;
      c.misc.buybot_primary:depend(s, Qn)
      ;
      c.misc.buybot_secondary:depend(s, Qn)
      ;
      c.misc.buybot_utility:depend(s, Qn)
      ;
      c.misc.lb_game:depend(s, _n)
      ;
      c.misc.game_check:depend(s, _n)
      ;
      c.misc.game_list:depend(s, _n, {
        c.misc.game_check,
        true,
      })
      ;
    end
    ;
    h.information({
      c.main,
      "\238\132\143 Information",
    })
    ;
    h.ragebot({
      c.main,
      "\238\139\189 Ragebot",
    })
    ;
    h.aimtools({
      c.main,
      "\238\139\189 Ragebot",
    })
    ;
    h.hit({
      c.main,
      "\238\139\189 Ragebot",
    })
    ;
    h.antiaim({
      c.main,
      "\238\135\158 Anti-Aim",
    }, {
      c.antiaim.selection,
      "\238\138\175 Builder",
    }, {
      c.antiaim.selection,
      "\238\134\139 Features",
      "\238\135\163 Other",
    }, {
      c.antiaim.selection,
      "\238\135\163 Other",
    }, {
      c.antiaim.selection,
      "\238\134\139 Features",
    })
    ;
    h.builder({
      c.main,
      "\238\135\158 Anti-Aim",
    }, {
      c.antiaim.selection,
      "\238\138\175 Builder",
    })
    ;
    h.visuals({
      c.main,
      "\238\135\159 Visuals",
    })
    ;
    h.miscellaneous({
      c.main,
      "\238\135\129 Miscellaneous",
    }, {
      c.misc.menu,
      "\238\134\166 Misc",
    }, {
      c.misc.menu,
      "\238\134\167 Other",
    })
    ;
    h.drag(false)
    ;
    local h = 0
    ;
    local s = {
    }
    ;
    local Qn
    ;
    local _n
    ;
    local un = {
    }
    ;
    do
      local function En(vn)
        if not s[vn] then
          s[vn] = {
            add_yaw = 0,
            delay_mod = 0,
            pending_yaw = nil,
            pending_delay = nil,
            exec_tick = 0,
            reset_time = 0,
            last_miss_time = 0,
          }
          ;
        end
        ;
        return s[vn]
      end
      ;
      latest = 0
      ;
      damaged = 0
      ;
      function un.closest_ray_point(vn, qn, kn)
        local In, Rn = vn - qn, kn - qn
        ;
        local vn = Rn:length()
        ;
        Rn = Rn / vn
        ;
        local nn = Rn:dot(In)
        ;
        if nn < 0 then
          return qn
        elseif nn > vn then
          return kn
        end
        ;
        return qn + (Rn * nn)
      end
      ;
      local vn = 0
      ;
      function un.trigger(qn)
        local kn = (api.entity_get_local_player)()
        ;
        if (kn == nil) or (not (api.entity_is_alive)(kn)) or (latest == (api.globals_tickcount)()) then
          return 
        end
        ;
        local In = (api.client_userid_to_entindex)(qn.userid)
        ;
        if (not In) or (not (api.entity_is_enemy)(In)) or (api.entity_is_dormant)(In) then
          return 
        end
        ;
        local Rn = k(qn.x, qn.y, qn.z)
        ;
        local nn = k((api.entity_get_origin)(In))
        ;
        nn.z = nn.z + 64
        ;
        local gn = (api.entity_get_players)()
        ;
        local Gn = {
        }
        ;
        for Fn = 1, #gn do
          local yn = gn[Fn]
          ;
          if not (api.entity_is_enemy)(yn) then
            local gn = k((api.entity_hitbox_position)(yn, 0))
            ;
            local Fn = un.closest_ray_point(gn, nn, Rn)
            ;
            Gn[#Gn + 1] = gn:dist(Fn)
            ;
            if yn == kn then
              Gn.mine = Gn[#Gn]
              ;
            end
            ;
          end
          ;
        end
        ;
        local kn = (api.math_min)(unpack(Gn))
        ;
        if (Gn.mine and kn and (Gn.mine < 40)) or ((kn == Gn.mine) and (Gn.mine < 128)) then
          local kn = (api.globals_tickcount)()
          ;
          (api.client_delay_call)(0.01, function()
            if vn == kn then
              return 
            end
            ;
            (api.entity_get_player_name)(In)
            ;
            (api.client_fire_event)("pizdec:kitty:enemy_shot", {
              damaged = false,
              dist = Gn.mine,
              attacker = In,
              userid = qn.userid,
            })
            ;
          end)
          ;
          latest = kn
          ;
        end
        ;
      end
      ;
      function un.schedule_brute(qn)
        local kn = En(qn)
        ;
        local In = mn(qn, _n).brute_mode
        ;
        if In == "Disabled" then
          return 
        end
        ;
        local Rn = 0
        ;
        if In == "Adaptive" then
          Rn = (api.math_random)(-15.0, 15)
          ;
        elseif In == "Decrease" then
          Rn = (api.math_random)(-15.0, -5.0)
          ;
        elseif In == "Increase" then
          Rn = (api.math_random)(5, 15)
          ;
        end
        ;
        kn.pending_yaw = Rn
        ;
        if mn(qn, _n).delay_force then
          kn.pending_delay = (api.math_random)(2, 7)
          ;
        else
          kn.pending_delay = 0
          ;
        end
        ;
        kn.exec_tick = (api.globals_tickcount)() + (api.math_random)(2, 4)
        ;
      end
      ;
      function un.handle_brute(qn)
        local kn = En(qn)
        ;
        local En = (api.globals_realtime)()
        ;
        if (kn.pending_yaw ~= nil) and ((api.globals_tickcount)() >= kn.exec_tick) then
          kn.add_yaw = kn.pending_yaw
          ;
          kn.delay_mod = kn.pending_delay
          ;
          kn.pending_yaw = nil
          ;
          local In = mn(qn, _n).duration_brute
          ;
          if In > 0 then
            kn.reset_time = En + (In / 10)
            ;
          else
            kn.reset_time = 0
            ;
          end
          ;
        end
        ;
        if (kn.reset_time > 0) and (En >= kn.reset_time) then
          kn.add_yaw = 0
          ;
          kn.delay_mod = 0
          ;
          kn.reset_time = 0
          ;
          kn.pending_yaw = nil
          ;
        end
        ;
        return kn.add_yaw, kn.delay_mod
      end
      ;
      (api.client_set_event_callback)("player_hurt", function(En)
        if (api.client_userid_to_entindex)(En.target_index) == (api.entity_get_local_player)() then
          un.schedule_brute(X)
          ;
          vn = (api.globals_tickcount)()
          ;
        end
        ;
      end)
      ;
      (api.client_set_event_callback)("bullet_impact", un.trigger)
      ;
      (api.client_set_event_callback)("pizdec:kitty:enemy_shot", function()
        un.schedule_brute(X)
        ;
      end)
      ;
      (api.client_set_event_callback)("round_start", function()
        s = {
        }
        ;
      end)
      ;
    end
    ;
    local s = 0
    ;
    local En = {
    }
    ;
    function En.on_createmove(vn)
      local qn = (api.entity_get_prop)(vn, "m_nTickBase")
      ;
      if (api.math_abs)(qn - s) > 64 then
        s = 0
        ;
      end
      ;
      local vn = 0
      ;
      if qn > s then
        s = qn
        ;
      elseif s > qn then
        vn = (api.math_min)(13, (api.math_max)(0, (s - qn) - 1))
        ;
      end
      ;
      return vn
    end
    ;
    function En.is_defensive_active(vn)
      is_defensive = En.on_createmove(vn) > 0
      ;
      return is_defensive
    end
    ;
    (api.client_set_event_callback)("level_init", function()
      s = 0
      ;
    end)
    ;
    (api.client_set_event_callback)("paint_ui", function()
      local vn = (api.entity_get_local_player)()
      ;
      if not (api.entity_is_alive)(vn) then
        return 
      end
      ;
      En.is_defensive_active(vn)
      ;
    end)
    ;
    local vn = {
    }
    ;
    do
      local qn = 0
      ;
      local kn = 0
      ;
      function vn.state()
        local In = (api.entity_get_local_player)()
        ;
        if In == nil then
          return 
        end
        ;
        local Rn = E.new(In)
        ;
        local nn = {
          (api.entity_get_prop)(In, "m_vecVelocity"),
        }
        ;
        local gn = l.new("irggr", ((Rn:get_anim_state().on_ground == true) and 1) or 0, 0.5)
        ;
        local Gn = l.new("htirg", ((Rn:get_anim_state().hit_in_ground_animation == true) and 1) or 0, 0.5)
        ;
        if (gn < 1) and (Gn < 1) then
          qn = 1
          ;
        else
          qn = 0
          ;
        end
        ;
        local Rn = qn > 0
        ;
        local qn = (api.math_sqrt)((nn[1] ^ 2) + (nn[2] ^ 2))
        ;
        local nn = Rn
        ;
        local Rn = (api.entity_get_prop)(In, "m_flDuckAmount") > 0.7
        ;
        local In = Rn or n.fakeduck:get()
        ;
        local Rn = c.antiaim.yaw_direction:get("Freestanding") and c.antiaim.freestanding_hotkey:get()
        ;
        local gn = n.other_slowmotion[1]:get() and n.other_slowmotion[1]:get_hotkey()
        ;
        if (h ~= 0) and Bn[10].enabled:get() then
          return "Manuals"
        elseif Rn and Bn[9].enabled:get() then
          return "Freestand"
        elseif nn then
          if In and Bn[6].enabled:get() then
            return "Aerobic+"
          end
          ;
          return "Aerobic"
        elseif In then
          if (qn > 10) and Bn[8].enabled:get() then
            return "Crouch+"
          end
          ;
          return "Crouch"
        elseif qn > 10 then
          if (qn > 10) and gn and Bn[3].enabled:get() then
            return "Walking"
          end
          ;
          return "Moving"
        elseif qn < 10 then
          return "Standing"
        else
          return "Global"
        end
        ;
      end
      ;
      function vn.direction()
        local qn = (api.entity_get_local_player)()
        ;
        if qn == nil then
          return 
        end
        ;
        if c.antiaim.yaw_direction:get("Freestanding") and c.antiaim.freestanding_hotkey:get() then
          n.freestand[1]:override(true)
          ;
          n.freestand[1]:set_hotkey("Always on")
          ;
        else
          n.freestand[1]:override(false)
          ;
          n.freestand[1]:set_hotkey("On hotkey")
          ;
        end
        ;
        local In = E.new(qn)
        ;
        local Rn = In:get_anim_state()
        ;
        local In = l.new("irggr", ((Rn.on_ground == true) and 1) or 0, 0.5)
        ;
        local nn = l.new("htirg", ((Rn.hit_in_ground_animation == true) and 1) or 0, 0.5)
        ;
        local Rn = (In < 1) and (nn < 1)
        ;
        local In = (api.entity_get_prop)(qn, "m_flDuckAmount") > 0.7
        ;
        local qn = n.other_slowmotion[1]:get() and n.other_slowmotion[1]:get_hotkey()
        ;
        local nn = c.antiaim.yaw_direction:get("Freestanding")
        ;
        if nn then
          local nn = c.antiaim.freestanding_disablers
          ;
          if (nn:get("Walking") and qn) or (nn:get("Crouching") and In) or (nn:get("Aerobic") and Rn) or (nn:get("Manuals") and (h ~= 0)) then
            n.freestand[1]:override(false)
            ;
            n.freestand[1]:set_hotkey("On hotkey")
            ;
          end
          ;
        end
        ;
        c.antiaim.manuals_right:set("On hotkey")
        ;
        c.antiaim.manuals_left:set("On hotkey")
        ;
        c.antiaim.manuals_forward:set("On hotkey")
        ;
        c.antiaim.manuals_reset:set("On hotkey")
        ;
        local nn = (api.globals_curtime)()
        ;
        local gn = (kn + 0.2) < nn
        ;
        local Gn = c.antiaim.yaw_direction:get("Manuals")
        ;
        if Gn and gn then
          if c.antiaim.manuals_right:get() then
            h = ((h == 90) and 0) or 90
            ;
            kn = nn
            ;
          elseif c.antiaim.manuals_left:get() then
            h = ((h == -90.0) and 0) or -90.0
            ;
            kn = nn
            ;
          elseif c.antiaim.manuals_forward:get() then
            h = ((h == 180) and 0) or 180
            ;
            kn = nn
            ;
          elseif c.antiaim.manuals_reset:get() then
            h = 0
            ;
            kn = nn
            ;
          end
          ;
        end
        ;
        local nn = c.antiaim.manuals_disablers
        ;
        if (not Gn) or (nn:get("Walking") and qn) or (nn:get("Crouching") and In) or (nn:get("Aerobic") and Rn) then
          h = 0
          ;
        end
        ;
        if kn > (api.globals_curtime)() then
          kn = (api.globals_curtime)()
          ;
        end
        ;
        if c.antiaim.yaw_direction:get("Edge Yaw") and c.antiaim.edge_yaw:get() and (h == 0) then
          n.edgeyaw:override(true)
          ;
        else
          n.edgeyaw:override(false)
          ;
        end
        ;
      end
      ;
      function vn.is_vulnerable()
        for qn, qn in ipairs((api.entity_get_players)(true)) do
          local kn = ((api.entity_get_esp_data)(qn)).flags
          ;
          if I.band(kn, I.lshift(1, 11)) ~= 0 then
            return true
          end
          ;
        end
        ;
        return false
      end
      ;
      function vn.generate_slow_random(qn, kn, In)
        local Rn = (api.globals_realtime)()
        ;
        if (Rn - r_t) >= In then
          static_random_value = (api.client_random_int)(qn * 1, kn * 1)
          ;
          r_t = Rn
          ;
        end
        ;
        return static_random_value
      end
      ;
      function vn.spin(qn, kn, In)
        local Rn = mn(X, _n).yaw_amount
        ;
        if Rn == 0 then
          Rn = 1
          ;
        end
        ;
        local nn = (qn * 35 * (api.globals_curtime)()) % Rn
        ;
        local qn = kn or 1
        ;
        local kn = In
        ;
        return nn, qn, kn
      end
      ;
      function vn.spin_pitch(qn, kn, In, Rn, nn)
        local gn = qn
        ;
        local qn = kn
        ;
        local kn = (((api.globals_curtime)() * In) / 15) % 1
        ;
        local In = gn + ((qn - gn) * kn)
        ;
        local qn = Rn or 1
        ;
        local kn = nn
        ;
        return In, qn, kn
      end
      ;
      function vn.get_pitch_value(qn, kn, In)
        local Rn = qn
        ;
        local qn = kn
        ;
        local kn = (Rn + qn) / 2
        ;
        local nn = (qn - Rn) / 2
        ;
        return kn + ((api.math_sin)(((api.globals_curtime)() * In) / 3) * nn)
      end
      ;
      function vn.backstab()
        local qn = (api.entity_get_local_player)()
        ;
        local kn = (api.client_current_threat)()
        ;
        local In = false
        ;
        if (not kn) or (api.entity_is_dormant)(kn) then
          In = false
          ;
          return 
        end
        ;
        local Rn = {
          (api.entity_get_origin)(kn),
        }
        ;
        local nn = {
          (api.entity_get_prop)(kn, "m_vecViewOffset"),
        }
        ;
        local gn = {
          (api.client_eye_position)(),
        }
        ;
        local Gn = {
          (Rn[1] + nn[1]),
          (Rn[2] + nn[2]),
          (Rn[3] + nn[3]),
        }
        ;
        local nn = {
          (api.math_abs)(Gn[1] - gn[1]),
          (api.math_abs)(Gn[2] - gn[2]),
          (api.math_abs)(Gn[3] - gn[3]),
        }
        ;
        local Fn = (api.math_abs)(nn[1] + nn[2])
        ;
        if Fn > c.antiaim.avoid:get() then
          In = false
          ;
          return 
        end
        ;
        local nn = {
          (api.entity_get_prop)(qn, "m_vecVelocity"),
        }
        ;
        local Fn = {
          (api.entity_get_prop)(kn, "m_vecVelocity"),
        }
        ;
        local yn = (api.globals_tickinterval)() * 16
        ;
        local Tn = {
          (gn[1] + (nn[1] * yn)),
          (gn[2] + (nn[2] * yn)),
          (gn[3] + (nn[3] * yn)),
        }
        ;
        local nn = {
          (Gn[1] + (Fn[1] * yn)),
          (Gn[2] + (Fn[2] * yn)),
          (Gn[3] + (Fn[3] * yn)),
        }
        ;
        local Fn, yn = (api.client_trace_line)(qn, Tn[1], Tn[2], Tn[3], nn[1], nn[2], nn[3])
        ;
        local Mn, wn = (api.client_trace_line)(qn, nn[1], nn[2], nn[3], Tn[1], Tn[2], Tn[3])
        ;
        local nn, Tn = (api.client_trace_line)(qn, gn[1], gn[2], gn[3], Gn[1], Gn[2], Gn[3])
        ;
        local Gn, on = (api.client_trace_line)(qn, gn[1], gn[2], gn[3], Rn[1], Rn[2], Rn[3])
        ;
        local Rn = (yn == kn) or (Fn == 1)
        ;
        local gn = (wn == qn) or (Mn == 1)
        ;
        local qn = (Tn == kn) or (nn == 1)
        ;
        local nn = (on == kn) or (Gn == 1)
        ;
        local Gn = (api.entity_get_player_weapon)(kn)
        ;
        In = ((api.entity_get_classname)(Gn) == "CKnife") and (Rn or gn or qn or nn)
        ;
        return In
      end
      ;
      local qn = {
        switch_delay = 0,
        last_flick = 0,
        current_side = false,
        current_way = 1,
      }
      ;
      function vn.reset()
        qn.switch_delay = 0
        ;
        qn.last_flick = 0
        ;
        qn.current_side = false
        ;
        qn.current_way = 1
        ;
      end
      ;
      function vn.get_freestand_direction(kn)
        vn.fs_data = vn.fs_data or {
          side = 1,
          last_side = 0,
          last_hit = 0,
          hit_side = 0,
        }
        ;
        local In = vn.fs_data
        ;
        if (not kn) or ((api.entity_get_prop)(kn, "m_lifeState") ~= 0) then
          return 
        end
        ;
        if (In.hit_side ~= 0) and (((api.globals_curtime)() - In.last_hit) > 5) then
          In.last_side = 0
          ;
          In.last_hit = 0
          ;
          In.hit_side = 0
          ;
        end
        ;
        local Rn = k((api.client_eye_position)())
        ;
        local nn = k((api.client_camera_angles)())
        ;
        local gn = {
          left = 0,
          right = 0,
        }
        ;
        local Gn, Fn = 0, 0
        ;
        for yn = nn.y - 120, nn.y + 120, 30 do
          if yn ~= nn.y then
            local Tn = (api.math_rad)(yn)
            ;
            local Mn, wn, on = Rn.x + (264 * (api.math_cos)(Tn)), Rn.y + (264 * (api.math_sin)(Tn)), Rn.z
            ;
            local Tn = (api.client_trace_line)(kn, Rn.x, Rn.y, Rn.z, Mn, wn, on)
            ;
            local kn = ((yn < nn.y) and "left") or "right"
            ;
            gn[kn] = gn[kn] + Tn
            ;
            if kn == "left" then
              Gn = Gn + 1
              ;
            else
              Fn = Fn + 1
              ;
            end
            ;
          end
          ;
        end
        ;
        if Gn > 0 then
          gn.left = gn.left / Gn
          ;
        end
        ;
        if Fn > 0 then
          gn.right = gn.right / Fn
          ;
        end
        ;
        local kn = ((gn.left < gn.right) and -1.0) or 1
        ;
        local Rn = (api.math_abs)(gn.left - gn.right)
        ;
        if (kn ~= In.last_side) and (Rn > 0.07) then
          In.side = kn
          ;
        else
          In.side = In.last_side
          ;
        end
        ;
        if In.side == In.last_side then
          return In.last_side
        end
        ;
        In.last_side = In.side
        ;
        if In.hit_side ~= 0 then
          In.side = In.hit_side
          ;
        end
        ;
        if In.side == nil then
          In.side = 1
          ;
        end
        ;
        return In.side
      end
      ;
      local kn = 0
      ;
      local In = false
      ;
      function vn.apply_variance(Rn, nn)
        nn = ((nn >= Rn) and (Rn - 1)) or nn
        ;
        return (api.math_random)(Rn - (api.math_min)(nn, Rn - 1), Rn)
      end
      ;
      function vn.delay_check(Rn, Rn, Rn, nn, gn, Gn, Fn)
        local yn = mn(X, _n)
        ;
        if yn.bodyyaw == "Static" then
          return 
        end
        ;
        local Tn = bn(yn.delay_switch, "Hold ticks")
        ;
        local Mn = bn(yn.delay_switch, "Fluctuate")
        ;
        if (api.globals_chokedcommands)() == 0 then
          kn = kn + 1
          ;
        end
        ;
        local wn = Rn
        ;
        if (yn.delay_method == "Ways") and yn.way_del then
          local on = qn.current_way or 1
          ;
          wn = yn.way_del[on] or Rn
          ;
        end
        ;
        local Rn
        ;
        local on = Tn and (((api.globals_tickcount)() % 50) > ((nn or 0) * 4))
        ;
        if on then
          Rn = 1
          ;
        else
          if gn and (gn > 0) then
            local nn = (api.math_min)(wn, gn)
            ;
            local Tn = (api.math_max)(wn, gn)
            ;
            wn = (api.math_random)(nn, Tn) / 2
            ;
          end
          ;
          if Mn and Fn and (Fn > 0) then
            wn = vn.apply_variance(wn, Fn)
            ;
          end
          ;
          Rn = wn
          ;
        end
        ;
        if ((kn % (api.math_max)(1, (api.math_floor)(Rn))) == 0) and ((api.globals_chokedcommands)() == 0) then
          In = not In
          ;
          kn = 0
          ;
          local kn = 1
          ;
          if yn.delay_method == "Ways" then
            kn = Gn or 1
            ;
          else
            kn = yn.xway_slider or 1
            ;
          end
          ;
          qn.current_way = (qn.current_way or 1) + 1
          ;
          if qn.current_way > (api.math_max)(1, kn) then
            qn.current_way = 1
            ;
          end
          ;
        end
        ;
      end
      ;
      function vn.xway()
        local kn = mn(X, _n)
        ;
        if kn.yaw_jitter == "X-Way" then
          local Rn = kn.xway_slider
          ;
          if Rn <= 0 then
            return 0
          end
          ;
          local nn = qn.current_way or 1
          ;
          if nn > Rn then
            nn = 1
            ;
          end
          ;
          local gn = kn.xway_jitter
          ;
          if Rn > 1 then
            local kn = gn * 2
            ;
            local Gn = kn / (Rn - 1)
            ;
            return -gn + (Gn * (nn - 1))
          else
            return 0
          end
          ;
        end
        ;
        return 0
      end
      ;
      local kn = {
      }
      ;
      for Rn = 1, 10 do
        kn[Rn] = {
          idx1 = 1,
          idx2 = 1,
          last_t1 = 0,
          last_t2 = 0,
        }
        ;
      end
      ;
      function vn.xway_lr()
        local Rn = mn(X, _n)
        ;
        local nn = kn[X]
        ;
        local kn = 0
        ;
        if Rn.ofs_tp_1 == "Way" then
          local gn = Rn.ofs_way_1
          ;
          local Gn = Rn.ofs_ways_delay_1
          ;
          if (((api.globals_tickcount)() % Gn) == 1) and ((api.globals_tickcount)() ~= nn.last_t1) then
            nn.idx1 = nn.idx1 + 1
            ;
            if nn.idx1 > gn then
              nn.idx1 = 1
              ;
            end
            ;
            nn.last_t1 = (api.globals_tickcount)()
            ;
          end
          ;
          if Rn.ofs_ways_1[nn.idx1] then
            kn = Rn.ofs_ways_1[nn.idx1]
            ;
          end
          ;
        else
          kn = Rn.ofs_1
          ;
        end
        ;
        local gn = 0
        ;
        if Rn.ofs_tp_2 == "Way" then
          local Gn = Rn.ofs_way_2
          ;
          local Fn = Rn.ofs_ways_delay_2
          ;
          if (((api.globals_tickcount)() % Fn) == 1) and ((api.globals_tickcount)() ~= nn.last_t2) then
            nn.idx2 = nn.idx2 + 1
            ;
            if nn.idx2 > Gn then
              nn.idx2 = 1
              ;
            end
            ;
            nn.last_t2 = (api.globals_tickcount)()
            ;
          end
          ;
          if Rn.ofs_ways_2[nn.idx2] then
            gn = Rn.ofs_ways_2[nn.idx2]
            ;
          end
          ;
        else
          gn = Rn.ofs_2
          ;
        end
        ;
        return kn, gn, nn.side_state
      end
      ;
      c.antiaim.fakeenabled:override(n.fakeenabled[1]:get())
      ;
      c.antiaim.fake_amount:override(n.amount[1]:get())
      ;
      c.antiaim.fake_variance:override(n.variance[1]:get())
      ;
      c.antiaim.fake_limit:override(n.limit[1]:get())
      ;
      local kn = false
      ;
      local Rn = 0
      ;
      local nn, gn, Gn, Fn = false, false, false, false
      ;
      local yn, Tn = true, true
      ;
      function vn.is_enemies_dead()
        if not c.antiaim.features:get("Warmup AA/No Enemies") then
          return 
        end
        ;
        local Mn = 0
        ;
        for wn = 1, (api.globals_maxplayers)() do
          if ((api.entity_get_classname)(wn) == "CCSPlayer") and (api.entity_is_alive)(wn) and (api.entity_is_enemy)(wn) then
            Mn = Mn + 1
            ;
          end
          ;
        end
        ;
        return Mn
      end
      ;
      function vn.setup(Mn)
        local wn = (api.entity_get_local_player)()
        ;
        if (wn == nil) or (not (api.entity_is_alive)(wn)) then
          return 
        end
        ;
        Qn = (api.entity_get_prop)(wn, "m_iTeamNum")
        ;
        _n = ((Qn == 3) and "CT") or "T"
        ;
        if not (api.ui_is_menu_open)() then
          c.antiaim.side_switch:set(_n)
          ;
        end
        ;
        if (vn.state() == "Manuals") and mn(10, _n).enabled then
          X = 10
          ;
        elseif (vn.state() == "Freestand") and mn(9, _n).enabled then
          X = 9
          ;
        elseif (vn.state() == "Crouch+") and mn(8, _n).enabled then
          X = 8
          ;
        elseif (vn.state() == "Crouch") and mn(7, _n).enabled then
          X = 7
          ;
        elseif (vn.state() == "Aerobic+") and mn(6, _n).enabled then
          X = 6
          ;
        elseif (vn.state() == "Aerobic") and mn(5, _n).enabled then
          X = 5
          ;
        elseif (vn.state() == "Moving") and mn(4, _n).enabled then
          X = 4
          ;
        elseif (vn.state() == "Walking") and mn(3, _n).enabled then
          X = 3
          ;
        elseif (vn.state() == "Standing") and mn(2, _n).enabled then
          X = 2
          ;
        else
          X = 1
          ;
        end
        ;
        local Qn = mn(X, _n)
        ;
        if not Qn then
          return 
        end
        ;
        n.enabled:override(true)
        ;
        n.fakeenabled[1]:set_hotkey("Always on")
        ;
        n.fakeenabled[1]:override(c.antiaim.fakeenabled:get())
        ;
        n.amount[1]:override(c.antiaim.fake_amount:get())
        ;
        n.variance[1]:override(c.antiaim.fake_variance:get())
        ;
        n.limit[1]:override(c.antiaim.fake_limit:get())
        ;
        local _n = En.is_defensive_active(wn)
        ;
        if ((api.globals_tickcount)() % (Qn.def_jitter_speed or 2)) == 1 then
          nn = not nn
          ;
        end
        ;
        if ((api.globals_tickcount)() % (Qn.pitch_jitter_speed or 2)) == 1 then
          gn = not gn
          ;
        end
        ;
        if ((api.globals_tickcount)() % c.antiaim.pitch_jitter_speed_fl:get()) == 1 then
          Gn = not Gn
          ;
        end
        ;
        local on = Qn.delay_method
        ;
        local Yn = Qn.delay
        ;
        local Dn = Qn.random_delay
        ;
        local fn = Qn.ways
        ;
        local Hn = Qn.delay_fluc
        ;
        local en = Qn.way_del and Qn.way_del[qn.current_way]
        ;
        local en, ln = un.handle_brute(X)
        ;
        qn.switch_delay = (api.globals_tickcount)()
        ;
        local un = (n.dt[1]:get() and n.dt[1]:get_hotkey()) or (n.os[1]:get() and n.os[1]:get_hotkey())
        ;
        if _n and ((Qn.def_en and bn(Qn.adaptive_desync, "Delay Off")) or c.antiaim.fl_hot:get()) then
          Yn = 1
          ;
          Dn = 0
          ;
          Hn = 1
          ;
        end
        ;
        if (not un) and bn(Qn.delay_switch, "Disable on Fakelags") then
          Yn = 1
          ;
          Dn = 0
          ;
          Hn = 1
          ;
        end
        ;
        if on == "Default" then
          if Mn.chokedcommands == 0 then
            if bn(Qn.delay_switch, "Fluctuate") then
              vn.delay_check(Mn, "Fluctuate", Yn + ln, Qn.hold_ticks, Dn, fn, Hn)
              ;
            else
              vn.delay_check(Mn, "Default", Yn + ln, Qn.hold_ticks, Dn, fn, Hn)
              ;
            end
            ;
            Fn = In
            ;
          end
          ;
        elseif on == "Ways" then
          if Qn.way_del and (type(Qn.way_del) == "table") then
            vn.delay_check(Mn, "Ways", 1, Qn.hold_ticks or 0, Dn or 0, Qn.ways or 3, Hn or 1)
            ;
            Fn = In
            ;
          end
          ;
        end
        ;
        if vn.is_vulnerable() then
          if Tn then
            Tn = false
            ;
            yn = true
            ;
          end
          ;
          if s > 6 then
            yn = false
            ;
          end
          ;
        else
          Tn = true
          ;
          yn = false
          ;
        end
        ;
        if ((not Tn) and mn(9).def_en) or (mn(9).def_en and mn(9).force_lc) then
          n.freestand[1]:override(false)
          ;
          n.freestand[1]:set_hotkey("On hotkey")
          ;
        end
        ;
        n.fsbodyyaw:override(false)
        ;
        if h ~= 0 then
          n.yawbase:override("Local view")
          ;
        else
          n.yawbase:override("At targets")
          ;
        end
        ;
        n.yaw[1]:override("180")
        ;
        local mn = Qn.yaw_mode
        ;
        local mn, un = vn.xway_lr()
        ;
        local qn = {
          l = (mn or 0),
          r = (un or 0),
        }
        ;
        local mn = {
          rn = (Qn.rana or 0),
          rn2 = (Qn.rana2 or 0),
        }
        ;
        local un = {
          sp = (Qn.spna or 0),
          sp2 = (Qn.spna2 or 0),
          speed = (Qn.spna_speed or 0),
          speed2 = (Qn.spna_speed2 or 0),
        }
        ;
        local In = 0
        ;
        local Tn = 0
        ;
        local on = 0
        ;
        local Yn = Qn.offset or 0
        ;
        In = Yn + ((Fn and qn.l) or qn.r)
        ;
        if bn(Qn.yaw_mode, "Random") then
          if Qn.rana_switch then
            Tn = (api.math_random)((Fn and -mn.rn) or mn.rn2) * 0.5
            ;
          else
            Tn = (api.math_random)((Fn and -mn.rn) or mn.rn) * 0.5
            ;
          end
          ;
        end
        ;
        if bn(Qn.yaw_mode, "Spin") then
          if Qn.spna_switch then
            on = (Fn and (m(-un.sp, 0, ((((api.globals_curtime)() * un.speed) / 10) % 2) - 1) * 0.5)) or (m(un.sp2, 0, ((((api.globals_curtime)() * un.speed2) / 10) % 2) - 1) * 0.5)
            ;
          else
            on = (Fn and (m(-un.sp, 0, ((((api.globals_curtime)() * un.speed) / 10) % 2) - 1) * 0.5)) or (m(un.sp, 0, ((((api.globals_curtime)() * un.speed) / 10) % 2) - 1) * 0.5)
            ;
          end
          ;
        end
        ;
        local mn = Qn.yawjitter
        ;
        local un = Qn.body_type
        ;
        local Dn = {
          (api.entity_get_prop)(wn, "m_vecVelocity"),
        }
        ;
        local fn = (api.math_sqrt)((Dn[1] ^ 2) + (Dn[2] ^ 2))
        ;
        local Dn, Hn
        ;
        if Qn.bd_type == "Gamesense" then
          Dn = -Qn.body_static
          ;
          Hn = Qn.body_static
          ;
        else
          Dn = Qn.body_left
          ;
          Hn = Qn.body_right
          ;
        end
        ;
        if un == "Default" then
          body_value = (Fn and Dn) or Hn
          ;
        elseif un == "Spin" then
          body_value = (Fn and ((api.math_abs)((api.math_sin)((api.globals_curtime)() * 5)) * Dn)) or ((api.math_abs)((api.math_sin)((api.globals_curtime)() * 5)) * Hn)
          ;
        elseif un == "Fluctuate" then
          local ln = 0.5 + (0.5 * (api.math_sin)(Mn.command_number * 0.1))
          ;
          body_value = (Fn and (Dn * ln)) or (Hn * ln)
          ;
        elseif un == "Random" then
          body_value = (Fn and (api.math_random)(Dn, 0)) or (api.math_random)(0, Hn)
          ;
        elseif un == "Dynamic" then
          local un = (api.math_min)(fn / 300, 1)
          ;
          body_value = (Fn and (Dn * (1 - un))) or (Hn * (1 - un))
          ;
        end
        ;
        if Qn.bodyyaw == "Jitter" then
          n.bodyyaw[1]:override("Static")
          ;
          n.bodyyaw[2]:override(body_value)
          ;
        else
          n.bodyyaw[1]:override(Qn.bodyyaw)
          ;
          n.bodyyaw[2]:override(body_value)
          ;
        end
        ;
        if not ((Qn.bodyyaw == "Static") or (Qn.bodyyaw == "Off")) then
          n.yawjitter[1]:override("Off")
          ;
          if Qn.yaw_jitter == "Center" then
            In = Yn + ((Fn and (qn.l + mn)) or (qn.r - mn))
            ;
          elseif Qn.yaw_jitter == "Offset" then
            In = Yn + ((Fn and qn.l) or (qn.r - mn))
            ;
          elseif Qn.yaw_jitter == "Random" then
            In = Yn + ((Fn and (api.math_random)(qn.l + mn + (10 % (qn.l + mn)), (qn.l + mn) - (10 % (qn.l + mn)))) or (api.math_random)((qn.r - mn) + (10 % (qn.r - mn)), (qn.r - mn) - (10 % (qn.r - mn)))) + Tn
            ;
          elseif Qn.yaw_jitter == "Skitter" then
            local un = (api.math_sin)(Mn.command_number * 0.5)
            ;
            local Dn = un * mn
            ;
            if Fn then
              In = Yn + qn.l + Dn
              ;
            else
              In = Yn + qn.r + Dn
              ;
            end
            ;
          elseif Qn.yaw_jitter == "X-Way" then
            if Fn then
              In = qn.l + vn.xway(Mn) + Yn
              ;
            else
              In = (qn.r - vn.xway(Mn)) + Yn
              ;
            end
            ;
          end
          ;
        elseif Qn.yaw_jitter == "X-Way" then
          n.yawjitter[1]:override("Center")
          ;
          n.yawjitter[2]:override(vn.xway(Mn))
          ;
        else
          n.yawjitter[1]:override(Qn.yaw_jitter)
          ;
          n.yawjitter[2]:override(Qn.yawjitter)
          ;
        end
        ;
        In = In or 0
        ;
        Rn = In + Tn + on + en
        ;
        local mn = 0
        ;
        if _n and (h == 0) then
          if Qn.def_en and (not c.antiaim.fl_hot:get()) then
            if Qn.def_en then
              n.pitch[1]:override("Custom")
              ;
              if Qn.pitch_type == "Static" then
                mn = Qn.pitch_static
                ;
              elseif Qn.pitch_type == "Jitter" then
                mn = (gn and Qn.pitch_mode1) or Qn.pitch_mode2
                ;
              elseif Qn.pitch_type == "Random" then
                mn = (api.client_random_int)(Qn.pitch_mode1, Qn.pitch_mode2)
                ;
              elseif Qn.pitch_type == "Random Static" then
                mn = vn.generate_slow_random(Qn.pitch_mode1, Qn.pitch_mode2, Qn.pitch_slow_def / 10)
                ;
              elseif Qn.pitch_type == "Spin" then
                mn = vn.spin_pitch(Qn.pitch_mode1, Qn.pitch_mode2, Qn.pitch_speed, 1)
                ;
              elseif Qn.pitch_type == "Spin[MOD]" then
                mn = vn.get_pitch_value(Qn.pitch_mode1, Qn.pitch_mode2, Qn.pitch_speed)
                ;
              elseif Qn.pitch_type == "Random Ticks" then
                if ((api.globals_tickcount)() % 3) == 0 then
                  mn = 89
                  ;
                elseif ((api.globals_tickcount)() % 3) == 1 then
                  mn = 0
                  ;
                elseif ((api.globals_tickcount)() % 3) == 2 then
                  mn = -89.0
                  ;
                end
                ;
              end
              ;
            end
            ;
          elseif c.antiaim.fl_hot:get() then
            n.pitch[1]:override("Custom")
            ;
            if c.antiaim.pitch_type_fl:get() == "Static" then
              mn = c.antiaim.pitch_static_fl:get()
              ;
            elseif c.antiaim.pitch_type_fl:get() == "Jitter" then
              mn = (Gn and c.antiaim.pitch_mode1_fl:get()) or c.antiaim.pitch_mode2_fl:get()
              ;
            elseif c.antiaim.pitch_type_fl:get() == "Random" then
              mn = (api.client_random_int)(c.antiaim.pitch_mode1_fl:get(), c.antiaim.pitch_mode2_fl:get())
              ;
            elseif c.antiaim.pitch_type_fl:get() == "Random Static" then
              mn = vn.generate_slow_random(c.antiaim.pitch_mode1_fl:get(), c.antiaim.pitch_mode2_fl:get(), c.antiaim.pitch_slow_def_fl:get() / 10)
              ;
            elseif c.antiaim.pitch_type_fl:get() == "Spin" then
              mn = vn.spin_pitch(c.antiaim.pitch_mode1_fl:get(), c.antiaim.pitch_mode2_fl:get(), c.antiaim.pitch_speed_fl:get(), 1)
              ;
            elseif c.antiaim.pitch_type_fl:get() == "Spin[MOD]" then
              mn = vn.get_pitch_value(c.antiaim.pitch_mode1_fl:get(), c.antiaim.pitch_mode2_fl:get(), c.antiaim.pitch_speed_fl:get())
              ;
            elseif c.antiaim.pitch_type_fl:get() == "Random Ticks" then
              if ((api.globals_tickcount)() % 3) == 0 then
                mn = 89
                ;
              elseif ((api.globals_tickcount)() % 3) == 1 then
                mn = 0
                ;
              elseif ((api.globals_tickcount)() % 3) == 2 then
                mn = -89.0
                ;
              end
              ;
            end
            ;
          end
          ;
          n.pitch[2]:override(mn)
          ;
        else
          n.pitch[1]:override("Default")
          ;
        end
        ;
        if _n and Qn.def_en and (h == 0) then
          if bn(Qn.adaptive_desync, "Adaptive Desync") then
            n.bodyyaw[1]:override("Off")
            ;
          end
          ;
          if Qn.yaw_def == "Static" then
            Rn = Qn.yaw_amount
            ;
          elseif Qn.yaw_def == "Static[FS]" then
            Rn = Qn.yaw_amount * vn.get_freestand_direction(wn)
            ;
          elseif Qn.yaw_def == "Jitter" then
            Rn = (nn and (Qn.yaw_amount * 0.5)) or (-Qn.yaw_amount * 0.5)
            ;
          elseif Qn.yaw_def == "Jitter[L/R]" then
            Rn = (nn and Qn.yaw_left) or Qn.yaw_right
            ;
          elseif Qn.yaw_def == "Spin" then
            local bn = vn.spin(-Qn.def_spin_speed, 1)
            ;
            Rn = y.normalize_angle(bn)
            ;
          elseif Qn.yaw_def == "Random" then
            Rn = (api.client_random_int)(-Qn.yaw_amount * 0.5, Qn.yaw_amount * 0.5)
            ;
          elseif Qn.yaw_def == "3-way" then
            Rn = ((((api.globals_tickcount)() % 3) == 0) and (api.client_random_int)(-110.0, -90.0)) or ((((api.globals_tickcount)() % 3) == 1) and (api.client_random_int)(90, 120)) or ((((api.globals_tickcount)() % 3) == 2) and (api.client_random_int)(-180.0, -150.0)) or 0
            ;
          elseif Qn.yaw_def == "5-way" then
            Rn = ((((api.globals_tickcount)() % 5) == 0) and (api.client_random_int)(-90.0, -75.0)) or ((((api.globals_tickcount)() % 5) == 1) and (api.client_random_int)(-45.0, -30.0)) or ((((api.globals_tickcount)() % 5) == 2) and (api.client_random_int)(-180.0, -160.0)) or ((((api.globals_tickcount)() % 5) == 3) and (api.client_random_int)(45, 60)) or ((((api.globals_tickcount)() % 5) == 3) and (api.client_random_int)(90, 110)) or 0
            ;
          end
          ;
        end
        ;
        if yn and Qn.def_en then
          Mn.force_defensive = (Mn.command_number % 7) == 0
          ;
        elseif (c.antiaim.safe_head:get() == "Defensive") and kn then
          Mn.force_defensive = kn and ((Mn.command_number % 7) == 0)
          ;
        elseif c.antiaim.fl_hot:get() then
          Mn.force_defensive = (Mn.command_number % 7) == 0
          ;
        elseif Qn.force_lc then
          Mn.force_defensive = (Mn.command_number % 7) == 0
          ;
        else
          Mn.force_defensive = false
          ;
        end
        ;
        local bn = ((h == 0) and y.normalize_angle(Rn)) or y.normalize_angle(y.normalize_angle(h) + y.normalize_angle(Rn))
        ;
        n.yaw[2]:override(bn)
        ;
        if _n and (h == 0) then
          if c.antiaim.fl_hot:get() then
            local bn = nil
            ;
            if _n then
              if s <= 2 then
                bn = nil
                ;
              elseif s > 2 then
                if not bn then
                  bn = (api.client_random_int)(1, 50)
                  ;
                end
                ;
              end
              ;
              n.yaw[1]:override("180")
              ;
              n.yaw[2]:override(Y(90 * vn.get_freestand_direction(wn), -180.0, 180))
              ;
              n.bodyyaw[1]:override("Static")
              ;
              n.bodyyaw[2]:override(1)
              ;
              n.fsbodyyaw:override(false)
              ;
            else
              bn = nil
              ;
            end
            ;
          end
          ;
        end
        ;
        local s = (api.entity_get_player_weapon)(wn)
        ;
        local bn = {
          (api.entity_get_origin)(wn),
        }
        ;
        local mn = (api.entity_get_prop)(wn, "m_fFlags")
        ;
        local Qn = (I.band(mn, 1) == 0) or (Mn.in_jump == 1)
        ;
        local mn = (api.entity_get_prop)(wn, "m_flDuckAmount") > 0.7
        ;
        local un = {
          ["Crouch+"] = c.antiaim.high_distance_options:get("Crouch+"),
          Crouch = c.antiaim.high_distance_options:get("Crouch"),
          ["Aerobic+"] = c.antiaim.high_distance_options:get("Aerobic+"),
          Aerobic = c.antiaim.high_distance_options:get("Aerobic"),
          Walking = c.antiaim.high_distance_options:get("Walking"),
          Moving = c.antiaim.high_distance_options:get("Running"),
          Standing = c.antiaim.high_distance_options:get("Standing"),
          Freestanding = c.antiaim.high_distance_options:get("Freestanding"),
          Manuals = c.antiaim.high_distance_options:get("Manuals"),
        }
        ;
        local qn = false
        ;
        qn = un[vn.state()]
        ;
        if c.antiaim.features:get("Safe head") and (h == 0) then
          kn = false
          ;
          if s ~= nil then
            if c.antiaim.safe:get("Knife on Air + Duck") then
              if Qn and mn and ((api.entity_get_classname)(s) == "CKnife") then
                if c.antiaim.safe_head:get() == "Offensive" then
                  n.pitch[1]:override("Down")
                  ;
                  n.yawjitter[1]:override("Off")
                  ;
                  n.yaw[1]:override("180")
                  ;
                  n.yaw[2]:override(14)
                  ;
                  n.bodyyaw[1]:override("Static")
                  ;
                  n.bodyyaw[2]:override(0)
                  ;
                else
                  kn = true
                  ;
                  n.pitch[1]:override((_n and "Custom") or "Down")
                  ;
                  n.pitch[2]:override(0)
                  ;
                  n.yaw[2]:override((_n and 180) or 0)
                  ;
                  n.bodyyaw[1]:override((_n and "Static") or "Off")
                  ;
                  n.bodyyaw[2]:override(1)
                  ;
                end
                ;
              end
              ;
            end
            ;
            if c.antiaim.safe:get("Taser on Air + Duck") then
              if Qn and mn and ((api.entity_get_classname)(s) == "CWeaponTaser") then
                if c.antiaim.safe_head:get() == "Offensive" then
                  n.pitch[1]:override("Down")
                  ;
                  n.yawjitter[1]:override("Off")
                  ;
                  n.yaw[1]:override("180")
                  ;
                  n.yaw[2]:override(14)
                  ;
                  n.bodyyaw[1]:override("Static")
                  ;
                  n.bodyyaw[2]:override(0)
                  ;
                else
                  kn = true
                  ;
                  n.pitch[1]:override((_n and "Custom") or "Down")
                  ;
                  n.pitch[2]:override(0)
                  ;
                  n.yaw[2]:override((_n and 180) or 0)
                  ;
                  n.bodyyaw[1]:override((_n and "Static") or "Off")
                  ;
                  n.bodyyaw[2]:override(1)
                  ;
                end
                ;
              end
              ;
            end
            ;
            if c.antiaim.safe:get("High distance") then
              local mn = (api.client_current_threat)()
              ;
              if mn and (not (api.entity_is_dormant)(mn)) then
                local Qn = {
                  (api.entity_get_origin)(mn),
                }
                ;
                if qn then
                  if (Qn[3] < (bn[3] - 40)) and (k((api.entity_get_prop)(me, "m_vecVelocity")):length2d() <= 60) then
                    if c.antiaim.safe_head:get() == "Offensive" then
                      n.pitch[1]:override("Down")
                      ;
                      n.yawjitter[1]:override("Off")
                      ;
                      n.yaw[1]:override("180")
                      ;
                      n.yaw[2]:override(15)
                      ;
                      n.bodyyaw[1]:override("Static")
                      ;
                      n.bodyyaw[2]:override(0)
                      ;
                    else
                      kn = true
                      ;
                      n.pitch[1]:override((_n and "Custom") or "Down")
                      ;
                      n.pitch[2]:override(0)
                      ;
                      n.yaw[2]:override((_n and 180) or 0)
                      ;
                      n.bodyyaw[1]:override((_n and "Static") or "Off")
                      ;
                      n.bodyyaw[2]:override(1)
                      ;
                    end
                    ;
                  end
                  ;
                end
                ;
              end
              ;
            end
            ;
          end
          ;
        end
        ;
        if c.antiaim.features:get("Avoid Backstab") then
          if vn.backstab() then
            n.yaw[2]:override(180)
            ;
            n.yawbase:override("At targets")
            ;
          end
          ;
        end
        ;
        if c.antiaim.features:get("E-Bomb Fix") then
          if (api.entity_get_prop)(wn, "m_iTeamNum") == 2 then
            if (api.entity_get_prop)(wn, "m_bInBombZone") > 0 then
              if (I.band(Mn.buttons, 32) == 32) and ((api.entity_get_classname)(s) ~= "CC4") then
                Mn.buttons = I.band(Mn.buttons, I.bnot(32))
                ;
                n.yawbase:override("Local View")
                ;
                n.pitch[1]:override("Custom")
                ;
                n.pitch[2]:override(0)
                ;
                n.yaw[1]:override("180")
                ;
                n.yaw[2]:override(180)
                ;
                n.yawjitter[1]:override("Off")
                ;
                n.yawjitter[2]:override(0)
                ;
                n.bodyyaw[1]:override("Static")
                ;
                n.bodyyaw[2]:override(1)
                ;
              end
              ;
            end
            ;
          end
          ;
        end
        ;
        if c.antiaim.features:get("Warmup AA/No Enemies") then
          if ((api.entity_get_prop)((api.entity_get_game_rules)(), "m_bWarmupPeriod") == 1) or (vn.is_enemies_dead() == 0) then
            n.fakeenabled[1]:override(false)
            ;
            n.yaw[1]:override("Spin")
            ;
            n.yaw[2]:override(55)
            ;
            n.yawjitter[1]:override("Off")
            ;
            n.yawjitter[2]:override(0)
            ;
            n.bodyyaw[1]:override("Static")
            ;
            n.bodyyaw[2]:override(1)
            ;
            n.pitch[1]:override("Custom")
            ;
            n.pitch[2]:override(0)
            ;
          end
          ;
        end
        ;
      end
      ;
      (api.client_set_event_callback)("setup_command", vn.setup)
      ;
      (api.client_set_event_callback)("round_start", vn.reset)
      ;
      (api.client_set_event_callback)("game_newmap", vn.reset)
      ;
      (api.client_set_event_callback)("client_disconnect", vn.reset)
      ;
      (api.client_set_event_callback)("pre_render", vn.direction)
      ;
    end
    ;
    local s = {
    }
    ;
    do
      local bn = false
      ;
      local mn = false
      ;
      local Qn = {
        peekable_flag = I.lshift(1, 11),
        peek_hitboxes = {
          0,
          3,
          4,
        },
        last_aim_fire_time = -10.0,
        aimed_enemy_start_time = -1.0,
        HELPER_COMBAT_FOV = 18,
        HELPER_ENGAGE_FOV = 34,
        THREAT_PRESSURE_FOV = 64,
        THREAT_PRESSURE_MAX_DIST = 1200,
        HELPER_SOFT_SLOW_FACTOR = 0.987,
        HELPER_SOFT_SLOW_MIN = 0.945,
        HELPER_STOP_FORCE = 650,
        HELPER_PISTOL_STOP_FORCE = 860,
        HELPER_PISTOL_STOP_FORCE_FAST = 960,
        HELPER_SAFE_PERCENT = 0.16,
        SHOOT_SOON_TICKS = 3.35,
        PISTOL_SHOOT_SOON_TICKS = 11.5,
        PRE_ENGAGE_EXTRA_TICKS = 1.05,
        PRE_STOP_MARGIN = 4,
        RECENT_SHOT_WINDOW = 0.22,
        HELPER_POST_SHOT_ESCAPE_TIME = 0.2,
        AIM_LOCK_FAST_TIME = 0.13,
        AIM_LOCK_SLOW_TIME = 0.055,
        OPEN_WALK_SOFT_FACTOR_HELPER = 0.992,
        AIR_STOP_BLOCK_TIME = 0.1,
        PEEK_MEMORY_TIME = 0.12,
        MAX_PRESTOP_HOLD = 0.22,
        HELPER_FALLBACK_EARLY = true,
        HELPER_FALLBACK_MOVE_BETWEEN = true,
        HELPER_FALLBACK_SLOW_MOTION = true,
        air_stop_block_until = 0,
        last_enemy_peek_time = -10.0,
        pre_stop_hold_start = -1.0,
        spawn_grace_until = 0,
        was_alive = false,
      }
      ;
      function s.get_autostop_mode()
        local _n = (c.ragebot.autostop and c.ragebot.autostop:get()) or "Helper"
        ;
        if _n == "Off" then
          return "Off"
        end
        ;
        return "Helper"
      end
      ;
      function s.is_multiselect_ref(_n)
        return _n and _n.get and _n.get_type and (_n:get_type() == "multiselect")
      end
      ;
      local _n = {
        Early = {
          "early",
        },
        ["Move between shots"] = {
          "movebetweenshots",
          "betweenshots",
        },
        ["Slow motion"] = {
          "slowmotion",
        },
        ["Ignore molotov"] = {
          "ignoremolotov",
          "ingnoremolotov",
        },
        ["Ingnore molotov"] = {
          "ignoremolotov",
          "ingnoremolotov",
        },
        ["Jump scout"] = {
          "jumpscout",
        },
      }
      ;
      function s.normalize_mode_name(un)
        if type(un) ~= "string" then
          return ""
        end
        ;
        return string.lower((un:gsub("[^%a]", "")))
      end
      ;
      function s.get_mode_aliases(un)
        local qn = _n[un]
        ;
        if qn ~= nil then
          return qn
        end
        ;
        local _n = s.normalize_mode_name(un)
        ;
        if _n == "" then
          return nil
        end
        ;
        return {
          _n,
        }
      end
      ;
      function s.mode_name_matches(_n, un)
        local qn = s.normalize_mode_name(_n)
        ;
        if qn == "" then
          return false
        end
        ;
        local _n = s.get_mode_aliases(un)
        ;
        if _n == nil then
          return false
        end
        ;
        for un = 1, #_n do
          local kn = _n[un]
          ;
          if (qn == kn) or (string.find(qn, kn, 1, true) ~= nil) then
            return true
          end
          ;
        end
        ;
        return false
      end
      ;
      function s.find_multiselect_ref(_n)
        if s.is_multiselect_ref(_n) then
          return _n
        end
        ;
        if type(_n) ~= "table" then
          return nil
        end
        ;
        for un, un in pairs(_n) do
          if s.is_multiselect_ref(un) then
            return un
          end
          ;
        end
        ;
        return nil
      end
      ;
      function s.ref_get_safe(_n, ...)
        if (_n == nil) or (_n.get == nil) then
          return false, nil
        end
        ;
        return pcall(_n.get, _n, ...)
      end
      ;
      function s.multiselect_has_value(_n, un)
        local qn = s.find_multiselect_ref(_n)
        ;
        if qn == nil then
          return false
        end
        ;
        local _n, kn = s.ref_get_safe(qn, un)
        ;
        if _n and (type(kn) == "boolean") then
          return kn
        end
        ;
        local _n, kn = s.ref_get_safe(qn)
        ;
        if (not _n) or (type(kn) ~= "table") then
          return false
        end
        ;
        for _n, qn in pairs(kn) do
          if (type(_n) == "string") and (qn == true) and s.mode_name_matches(_n, un) then
            return true
          end
          ;
          if (type(qn) == "string") and s.mode_name_matches(qn, un) then
            return true
          end
          ;
        end
        ;
        return false
      end
      ;
      function s.multiselect_count(_n)
        local un = s.find_multiselect_ref(_n)
        ;
        if un == nil then
          return 0
        end
        ;
        local _n, qn = s.ref_get_safe(un)
        ;
        if (not _n) or (type(qn) ~= "table") then
          return 0
        end
        ;
        local _n = 0
        ;
        for un, un in pairs(qn) do
          if type(un) == "boolean" then
            if un == true then
              _n = _n + 1
              ;
            end
            ;
          else
            _n = _n + 1
            ;
          end
          ;
        end
        ;
        return _n
      end
      ;
      function s.has_any_qs_modes()
        return (s.multiselect_count(n.qs_ref) > 0) or (s.multiselect_count(n.dt_qs_ref) > 0)
      end
      ;
      function s.mode_enabled(_n)
        return s.multiselect_has_value(n.qs_ref, _n) or s.multiselect_has_value(n.dt_qs_ref, _n)
      end
      ;
      function s.get_helper_mode_flags()
        local _n = s.has_any_qs_modes()
        ;
        local un = s.mode_enabled("Early")
        ;
        local qn = s.mode_enabled("Move between shots")
        ;
        local kn = s.mode_enabled("Slow motion")
        ;
        if not _n then
          un = Qn.HELPER_FALLBACK_EARLY
          ;
          qn = Qn.HELPER_FALLBACK_MOVE_BETWEEN
          ;
          kn = Qn.HELPER_FALLBACK_SLOW_MOTION
          ;
        end
        ;
        return _n, un, qn, kn
      end
      ;
      local _n = {
        ent = nil,
        obj = nil,
      }
      ;
      function s.get_weapon_info_fast(un)
        if (E == nil) or (un == nil) then
          return nil
        end
        ;
        local qn = _n.obj
        ;
        if (_n.ent ~= un) or (qn == nil) or (type(qn.get_weapon_info) ~= "function") then
          if type(E.new) == "function" then
            qn = E.new(un)
            ;
          elseif type(E) == "function" then
            qn = E(un)
            ;
          else
            qn = nil
            ;
          end
          ;
          _n.ent = un
          ;
          _n.obj = qn
          ;
        end
        ;
        if (qn == nil) or (type(qn.get_weapon_info) ~= "function") then
          return nil
        end
        ;
        local un, kn = pcall(qn.get_weapon_info, qn)
        ;
        if not un then
          _n.ent = nil
          ;
          _n.obj = nil
          ;
          return nil
        end
        ;
        return kn
      end
      ;
      function s.get_weapon_max_speed(_n, un, qn)
        if qn ~= nil then
          local kn = (api.entity_get_prop)(_n, "m_bIsScoped") == 1
          ;
          local In = (kn and qn.flMaxSpeedAlt) or qn.flMaxSpeed
          ;
          if (In ~= nil) and (In > 0) then
            return In
          end
          ;
        end
        ;
        if v == nil then
          return 250
        end
        ;
        local qn = (api.entity_get_prop)(un, "m_iItemDefinitionIndex")
        ;
        if not qn then
          return 250
        end
        ;
        local un = I.band(qn, 65535)
        ;
        local qn = v[un]
        ;
        if (not qn) or (not qn.max_speed) then
          return 250
        end
        ;
        if ((api.entity_get_prop)(_n, "m_bIsScoped") == 1) and qn.max_speed_alt then
          return qn.max_speed_alt
        end
        ;
        return qn.max_speed
      end
      ;
      function s.get_stop_speed_limits(_n, un, qn)
        local kn = (api.entity_get_classname)(un) or ""
        ;
        local un = (api.entity_get_prop)(_n, "m_bIsScoped") == 1
        ;
        local In = (api.entity_get_prop)(_n, "m_flDuckAmount") or 0
        ;
        local Rn = (api.entity_get_prop)(_n, "m_flVelocityModifier") or 1
        ;
        local _n = (kn == "CWeaponSSG08") or (kn == "CWeaponAWP") or (kn == "CWeaponSCAR20") or (kn == "CWeaponG3SG1")
        ;
        local kn = 0.26
        ;
        if _n then
          kn = (un and 0.2) or 0.1
          ;
        end
        ;
        if In > 0.7 then
          kn = kn + 0.02
          ;
        end
        ;
        kn = kn * (api.math_max)(0.8, (api.math_min)(1, Rn))
        ;
        local _n = (api.math_max)(6, (api.math_floor)(qn * kn))
        ;
        local un = (api.math_max)(4, _n - 8)
        ;
        return _n, un
      end
      ;
      function s.limit_cmd_speed(_n, un)
        local qn = (api.math_sqrt)((_n.forwardmove * _n.forwardmove) + (_n.sidemove * _n.sidemove))
        ;
        if (qn <= 0) or (qn <= un) then
          return 
        end
        ;
        local kn = un / qn
        ;
        _n.forwardmove = _n.forwardmove * kn
        ;
        _n.sidemove = _n.sidemove * kn
        ;
      end
      ;
      function s.get_adaptive_soft_factor(_n, un, qn, kn)
        local In = (api.math_max)(0, _n - un)
        ;
        local _n = (api.math_max)(un * 1.5, 40)
        ;
        local un = (api.math_min)(1, In / _n)
        ;
        return kn - ((kn - qn) * un)
      end
      ;
      function s.get_safe_speed_cap(_n, un, qn)
        local kn = (api.math_floor)(_n * qn)
        ;
        kn = (api.math_max)(3, kn)
        ;
        return (api.math_min)(un, kn)
      end
      ;
      function s.reset_runtime_state(_n)
        Qn.aimed_enemy_start_time = -1.0
        ;
        Qn.air_stop_block_until = 0
        ;
        Qn.last_enemy_peek_time = -10.0
        ;
        Qn.pre_stop_hold_start = -1.0
        ;
        if (_n ~= nil) and (_n > 0) then
          Qn.spawn_grace_until = (api.globals_curtime)() + _n
          ;
        else
          Qn.spawn_grace_until = 0
          ;
        end
        ;
      end
      ;
      function s.helper_style_stop(_n, un, qn, kn, In, Rn)
        local nn = In
        ;
        local In = kn - nn
        ;
        if In <= 0 then
          _n.forwardmove = 0
          ;
          _n.sidemove = 0
          ;
          return 
        end
        ;
        local kn = _n.yaw
        ;
        if kn == nil then
          local nn, nn = (api.client_camera_angles)()
          ;
          kn = nn or 0
          ;
        end
        ;
        local nn = (api.math_deg)((api.math_atan2)(qn, un))
        ;
        local un = (api.math_rad)(y.normalize_angle(kn - nn))
        ;
        local qn
        ;
        if Rn then
          qn = ((In > 42) and Qn.HELPER_PISTOL_STOP_FORCE_FAST) or Qn.HELPER_PISTOL_STOP_FORCE
          ;
        elseif In > 35 then
          qn = Qn.HELPER_STOP_FORCE
          ;
        elseif In > 15 then
          qn = (api.math_min)(250, (api.math_max)(150, In * 16))
          ;
        else
          qn = (api.math_max)(50, In * 22)
          ;
        end
        ;
        _n.forwardmove = -(api.math_cos)(un) * qn
        ;
        _n.sidemove = -(api.math_sin)(un) * qn
        ;
      end
      ;
      function s.is_knife_weapon(_n, un)
        if un == nil then
          un = s.get_weapon_info_fast(_n)
          ;
        end
        ;
        if (un ~= nil) and (un.bIsMeleeWeapon ~= nil) then
          return un.bIsMeleeWeapon == true
        end
        ;
        local un = (api.entity_get_classname)(_n)
        ;
        return (un ~= nil) and (string.find(un, "Knife", 1, true) ~= nil)
      end
      ;
      function s.is_grenade_weapon(_n, un)
        if (un ~= nil) and (un.iWeaponType ~= nil) then
          local qn = tonumber(un.iWeaponType)
          ;
          if qn == 9 then
            return true
          end
          ;
        end
        ;
        local un = string.lower((api.entity_get_classname)(_n) or "")
        ;
        if un == "" then
          return false
        end
        ;
        return (string.find(un, "grenade", 1, true) ~= nil) or (string.find(un, "flashbang", 1, true) ~= nil) or (string.find(un, "molotov", 1, true) ~= nil) or (string.find(un, "incendiary", 1, true) ~= nil) or (string.find(un, "smoke", 1, true) ~= nil) or (string.find(un, "decoy", 1, true) ~= nil)
      end
      ;
      function s.is_scout_weapon(_n)
        local un = (api.entity_get_classname)(_n) or ""
        ;
        return (un == "CWeaponSSG08") or (string.find(un, "SSG08", 1, true) ~= nil)
      end
      ;
      function s.is_pistol_weapon(_n, un)
        if (un ~= nil) and (un.iWeaponType ~= nil) then
          local qn = tonumber(un.iWeaponType)
          ;
          if qn == 1 then
            return true
          end
          ;
        end
        ;
        local un = string.lower((api.entity_get_classname)(_n) or "")
        ;
        if un == "" then
          return false
        end
        ;
        return (string.find(un, "glock", 1, true) ~= nil) or (string.find(un, "hkp2000", 1, true) ~= nil) or (string.find(un, "usp", 1, true) ~= nil) or (string.find(un, "elite", 1, true) ~= nil) or (string.find(un, "p250", 1, true) ~= nil) or (string.find(un, "tec9", 1, true) ~= nil) or (string.find(un, "fiveseven", 1, true) ~= nil) or (string.find(un, "cz75", 1, true) ~= nil) or (string.find(un, "deagle", 1, true) ~= nil) or (string.find(un, "revolver", 1, true) ~= nil)
      end
      ;
      function s.is_in_molotov(_n)
        local un, qn, kn = (api.entity_get_origin)(_n)
        ;
        if (un == nil) or (kn == nil) then
          return false
        end
        ;
        local _n = ((api.entity_get_all) and (api.entity_get_all)("CInferno")) or nil
        ;
        if type(_n) ~= "table" then
          return false
        end
        ;
        for In = 1, #_n do
          local Rn = _n[In]
          ;
          local _n, In, nn = (api.entity_get_origin)(Rn)
          ;
          if (_n ~= nil) and (nn ~= nil) then
            local Rn = un - _n
            ;
            local _n = qn - In
            ;
            local un = (api.math_abs)(kn - nn)
            ;
            if (((Rn * Rn) + (_n * _n)) <= 16900) and (un <= 128) then
              return true
            end
            ;
          end
          ;
        end
        ;
        return false
      end
      ;
      function s.get_enemy_peek_context(_n, un)
        local qn, kn, In
        ;
        if (api.client_eye_position) then
          qn, kn, In = (api.client_eye_position)()
          ;
        end
        ;
        if (qn == nil) or (kn == nil) or (In == nil) then
          local Rn, nn, gn = (api.entity_get_origin)(_n)
          ;
          if (Rn ~= nil) and (nn ~= nil) and (gn ~= nil) then
            qn, kn, In = Rn, nn, gn + 64
            ;
          end
          ;
        end
        ;
        local _n = (qn ~= nil) and (kn ~= nil) and (un ~= nil)
        ;
        local In = (api.entity_get_players)(true)
        ;
        local Rn = nil
        ;
        local nn = false
        ;
        for gn = 1, #In do
          local Gn = In[gn]
          ;
          local In = (api.entity_get_esp_data)(Gn)
          ;
          local gn = In and In.flags and (I.band(In.flags, Qn.peekable_flag) ~= 0)
          ;
          if gn then
            for In = 1, #Qn.peek_hitboxes do
              local gn, Fn, yn = (api.entity_hitbox_position)(Gn, Qn.peek_hitboxes[In])
              ;
              if gn ~= nil then
                local In = (api.client_visible)(gn, Fn, yn)
                ;
                if not In then
                  goto S
                  ;
                end
                ;
                nn = true
                ;
                if _n then
                  local _n = (api.math_deg)((api.math_atan2)(Fn - kn, gn - qn))
                  ;
                  local qn = (api.math_abs)(y.normalize_angle(_n - un))
                  ;
                  if (Rn == nil) or (qn < Rn) then
                    Rn = qn
                    ;
                  end
                  ;
                end
                ;
                break
                ;
              end
              ;
              ::S::
              ;
            end
            ;
          end
          ;
        end
        ;
        return nn, Rn
      end
      ;
      function s.get_enemy_fov_and_dist(_n, un, qn)
        if (un == nil) or (api.entity_is_dormant)(un) or ((api.entity_get_prop)(un, "m_lifeState") ~= 0) then
          return nil, nil
        end
        ;
        local kn, In, Rn = (api.client_eye_position)()
        ;
        if kn == nil then
          local nn, gn, Gn = (api.entity_get_origin)(_n)
          ;
          if nn == nil then
            return nil, nil
          end
          ;
          kn, In, Rn = nn, gn, (Gn or 0) + 64
          ;
        end
        ;
        local _n, nn, gn = (api.entity_hitbox_position)(un, 0)
        ;
        if _n == nil then
          local Gn, Fn, yn = (api.entity_get_origin)(un)
          ;
          if Gn == nil then
            return nil, nil
          end
          ;
          _n, nn, gn = Gn, Fn, (yn or 0) + 54
          ;
        end
        ;
        local un, Gn, Fn = _n - kn, nn - In, gn - Rn
        ;
        local _n = (api.math_sqrt)((un * un) + (Gn * Gn))
        ;
        local kn = (api.math_sqrt)((un * un) + (Gn * Gn) + (Fn * Fn))
        ;
        if _n <= 0.1 then
          return 0, kn
        end
        ;
        local _n = (api.math_deg)((api.math_atan2)(Gn, un))
        ;
        local un = (api.math_abs)(y.normalize_angle(_n - (qn or 0)))
        ;
        return un, kn
      end
      ;
      function s.is_enemy_visible(_n, un)
        local qn = {
          (api.entity_get_origin)(_n),
        }
        ;
        local kn = {
          (api.entity_get_origin)(un),
        }
        ;
        if (qn[1] == nil) or (kn[1] == nil) then
          return false
        end
        ;
        local In = (api.client_trace_bullet)(_n, qn[1], qn[2], qn[3] + 16, kn[1], kn[2], kn[3] + 16)
        ;
        return In == un
      end
      ;
      function s.angle_math(_n, un)
        local qn = (api.math_sin)((api.math_rad)(_n))
        ;
        local kn = (api.math_cos)((api.math_rad)(_n))
        ;
        local _n = (api.math_sin)((api.math_rad)(un))
        ;
        local In = (api.math_cos)((api.math_rad)(un))
        ;
        return kn * In, kn * _n, -qn
      end
      ;
      function s.main(_n)
        local un = (api.entity_get_local_player)()
        ;
        if not un then
          Qn.was_alive = false
          ;
          s.reset_runtime_state(0.22)
          ;
          return 
        end
        ;
        local qn = (api.globals_curtime)()
        ;
        local kn = (api.entity_is_alive)(un)
        ;
        if not kn then
          if Qn.was_alive then
            s.reset_runtime_state(0.28)
            ;
          end
          ;
          Qn.was_alive = false
          ;
          return 
        end
        ;
        if not Qn.was_alive then
          Qn.was_alive = true
          ;
          s.reset_runtime_state(0.28)
          ;
        end
        ;
        if qn < Qn.spawn_grace_until then
          return 
        end
        ;
        local kn = s.get_autostop_mode()
        ;
        local In = (api.entity_get_player_weapon)(un)
        ;
        if not In then
          return 
        end
        ;
        local Rn = (api.entity_get_classname)(In) or ""
        ;
        if Rn == "CWeaponTaser" then
          return 
        end
        ;
        if kn == "Off" then
          return 
        end
        ;
        local kn, nn, gn, Gn = s.get_helper_mode_flags()
        ;
        if (not kn) and (not (nn or gn or Gn)) then
          return 
        end
        ;
        local kn = _n.yaw
        ;
        if kn == nil then
          local Fn, Fn = (api.client_camera_angles)()
          ;
          kn = Fn
          ;
        end
        ;
        local Fn = (_n.in_attack == 1) or (_n.in_attack2 == 1)
        ;
        local yn, Tn = s.get_enemy_peek_context(un, kn)
        ;
        local Mn = (api.client_current_threat)()
        ;
        local wn, on = s.get_enemy_fov_and_dist(un, Mn, kn)
        ;
        local kn = (wn ~= nil) and (on ~= nil) and (wn <= Qn.THREAT_PRESSURE_FOV) and (on <= Qn.THREAT_PRESSURE_MAX_DIST)
        ;
        local on = false
        ;
        if kn and (Mn ~= nil) then
          for Yn = 1, #Qn.peek_hitboxes do
            local Dn, fn, Hn = (api.entity_hitbox_position)(Mn, Qn.peek_hitboxes[Yn])
            ;
            if Dn ~= nil then
              if (api.client_visible)(Dn, fn, Hn) then
                on = true
                ;
                break
                ;
              end
              ;
            end
            ;
          end
          ;
        end
        ;
        local Mn = kn and on
        ;
        local Yn = kn and Fn
        ;
        if (Tn == nil) and (wn ~= nil) and on then
          Tn = wn
          ;
        end
        ;
        if yn or Mn then
          Qn.last_enemy_peek_time = qn
          ;
        end
        ;
        local kn = (qn - Qn.last_enemy_peek_time) <= Qn.PEEK_MEMORY_TIME
        ;
        if (not yn) and (not Mn) and (not kn) and (not Yn) then
          return 
        end
        ;
        local wn = (Rn == "CWeaponSCAR20") or (Rn == "CWeaponG3SG1")
        ;
        local Rn = s.get_weapon_info_fast(In)
        ;
        if s.is_knife_weapon(In, Rn) then
          return 
        end
        ;
        if s.is_grenade_weapon(In, Rn) then
          return 
        end
        ;
        local on = s.is_pistol_weapon(In, Rn)
        ;
        if s.mode_enabled("Ignore molotov") or s.mode_enabled("Ingnore molotov") then
          if s.is_in_molotov(un) then
            return 
          end
          ;
        end
        ;
        local Dn = (api.entity_get_prop)(un, "m_MoveType") or 0
        ;
        if (Dn == 8) or (Dn == 9) then
          return 
        end
        ;
        local Dn = (api.entity_get_prop)(un, "m_fFlags") or 0
        ;
        local fn = I.band(Dn, 1) ~= 0
        ;
        local Dn, Hn, en = (api.entity_get_prop)(un, "m_vecAbsVelocity")
        ;
        if Dn == nil then
          Dn, Hn, en = (api.entity_get_prop)(un, "m_vecVelocity")
          ;
        end
        ;
        if (Dn == nil) or (Hn == nil) then
          Dn, Hn, en = (api.entity_get_prop)(un, "m_vecVelocity")
          ;
        end
        ;
        Dn, Hn, en = Dn or 0, Hn or 0, en or 0
        ;
        local ln = (api.math_sqrt)((Dn * Dn) + (Hn * Hn))
        ;
        local Un = _n.in_jump == 1
        ;
        local Vn = (api.math_abs)(en)
        ;
        local en = s.mode_enabled("Jump scout") and s.is_scout_weapon(In) and (W ~= nil) and (W.jumpstop_hotkey ~= nil) and (W.jumpstop_hotkey.get ~= nil) and W.jumpstop_hotkey:get()
        ;
        if (not fn) or (Vn > 55) or Un then
          Qn.air_stop_block_until = qn + Qn.AIR_STOP_BLOCK_TIME
          ;
        end
        ;
        local Un = qn < Qn.air_stop_block_until
        ;
        if ((not fn) or Un) and (not en) then
          return 
        end
        ;
        if en and (not fn) then
          return 
        end
        ;
        local fn = s.get_weapon_max_speed(un, In, Rn)
        ;
        local Rn, en = s.get_stop_speed_limits(un, In, fn)
        ;
        local Un = (api.entity_get_prop)(un, "m_flDuckAmount") or 0
        ;
        local Vn = (api.globals_tickinterval)() * ((api.entity_get_prop)(un, "m_nTickBase") or 0)
        ;
        local Jn = (api.entity_get_prop)(In, "m_flNextPrimaryAttack") or 0
        ;
        local In = (api.entity_get_prop)(un, "m_flNextAttack") or 0
        ;
        local un = (Jn <= Vn) and (In <= Vn)
        ;
        local dn = (on and Qn.PISTOL_SHOOT_SOON_TICKS) or Qn.SHOOT_SOON_TICKS
        ;
        local On = (api.math_max)(Jn, In) - Vn
        ;
        local In = On <= ((api.globals_tickinterval)() * dn)
        ;
        local Vn = Fn
        ;
        local Fn = (qn - Qn.last_aim_fire_time) <= Qn.RECENT_SHOT_WINDOW
        ;
        local Jn = (_n.in_forward == 1) or (_n.in_back == 1) or (_n.in_moveleft == 1) or (_n.in_moveright == 1)
        ;
        local zn = qn - Qn.last_aim_fire_time
        ;
        local Xn = Qn.HELPER_POST_SHOT_ESCAPE_TIME
        ;
        local Pn = (not on) and (not wn) and (not Vn) and (zn >= 0) and (zn <= Xn)
        ;
        local wn = Qn.HELPER_COMBAT_FOV
        ;
        local Xn = Qn.HELPER_ENGAGE_FOV
        ;
        local hn = s.get_safe_speed_cap(fn, en, Qn.HELPER_SAFE_PERCENT)
        ;
        if Un > 0.55 then
          hn = (api.math_max)(2, (api.math_min)(hn, en - 2))
          ;
        end
        ;
        local an = (Tn ~= nil) and (Tn <= wn)
        ;
        local Nn = (Tn ~= nil) and (Tn <= (api.math_max)(10, wn * 0.7))
        ;
        local wn = (Tn == nil) or (Tn <= Xn)
        ;
        local Tn = yn and wn
        ;
        local yn = Mn and (Vn or (In and kn))
        ;
        local wn = kn and (In or Fn)
        ;
        local Xn = Tn or yn or wn or Yn
        ;
        local yn = Qn.PRE_ENGAGE_EXTRA_TICKS + ((on and 2) or 0)
        ;
        local Tn = (an or Xn) and (On <= ((api.globals_tickinterval)() * (dn + yn)))
        ;
        local yn = Vn or un or In or Tn
        ;
        if an then
          if Qn.aimed_enemy_start_time < 0 then
            Qn.aimed_enemy_start_time = qn
            ;
          end
          ;
        else
          Qn.aimed_enemy_start_time = -1.0
          ;
        end
        ;
        local wn = ((ln > 140) and Qn.AIM_LOCK_FAST_TIME) or Qn.AIM_LOCK_SLOW_TIME
        ;
        local dn = an and (Qn.aimed_enemy_start_time >= 0) and ((qn - Qn.aimed_enemy_start_time) >= wn)
        ;
        local wn = an and In
        ;
        local On = Vn or Fn or dn or wn
        ;
        local wn = On
        ;
        local dn = (an or Xn) and (un or In or Tn or Vn)
        ;
        local On = (not on) and Jn and (not Vn) and (not un) and (not In)
        ;
        local Cn = Jn and (not Vn) and (not Fn) and (not Xn) and (not dn)
        ;
        local Jn = Cn and (not In)
        ;
        local dn = (api.math_max)(2, en - Qn.PRE_STOP_MARGIN)
        ;
        if Un > 0.55 then
          dn = (api.math_max)(1, dn - 2)
          ;
        end
        ;
        local Sn = an and (Vn or In or Tn)
        ;
        local An = on and (Xn or an or Mn or Yn or kn)
        ;
        local jn = An and (Vn or In or Tn or ((zn >= 0) and (zn <= 0.16)))
        ;
        local zn = (api.math_max)(6, (api.math_floor)(fn * 0.11))
        ;
        local xn = (api.math_max)(8, (api.math_floor)(fn * 0.13))
        ;
        if Pn or On or (Cn and (not In) and (not jn)) then
          Qn.pre_stop_hold_start = -1.0
          ;
          return 
        end
        ;
        if (not Sn) and (not jn) then
          Qn.pre_stop_hold_start = -1.0
          ;
          return 
        end
        ;
        local fn = false
        ;
        local On = false
        ;
        local Pn = false
        ;
        local pn = nil
        ;
        if not Cn then
          if Xn and (not Fn) and (Vn or In or Tn) and (ln > (dn + 1)) then
            fn = true
            ;
          end
          ;
          if nn and Sn and yn and (wn or Tn) and (ln > (dn + 1)) then
            fn = true
            ;
          end
          ;
          if gn and wn and Sn then
            if (Vn or In or Tn) and (ln > dn) then
              fn = true
              ;
            elseif In and Nn and (ln > (hn + 6)) then
              fn = true
              ;
            elseif ln > (Rn + 5) then
              On = true
              ;
              if not un then
                pn = s.get_adaptive_soft_factor(ln, Rn, Qn.HELPER_SOFT_SLOW_MIN, Qn.HELPER_SOFT_SLOW_FACTOR)
                ;
              end
              ;
            end
            ;
            if (not un) and (ln > (hn + 4)) and (not Jn) then
              Pn = true
              ;
            end
            ;
          end
          ;
        end
        ;
        if (Un > 0.55) and (Vn or In) and wn and (ln > 1) then
          fn = true
          ;
        end
        ;
        if Vn and (ln > (api.math_max)(4, en - 1)) and (Xn or an or kn or Mn or Yn) then
          fn = true
          ;
        end
        ;
        local kn = (Vn or In or Tn or (un and an)) and (Xn or an or Mn or Yn)
        ;
        local nn = (on and zn) or (api.math_max)(2, en - 10)
        ;
        if kn and (ln > nn) then
          fn = true
          ;
        end
        ;
        if (Un > 0.55) and kn and (ln > 0.35) then
          fn = true
          ;
        end
        ;
        if on and An and (un or In or Tn) and (ln > xn) then
          fn = true
          ;
        end
        ;
        if jn and (ln > xn) then
          fn = true
          ;
        end
        ;
        if fn and (not Vn) then
          if Qn.pre_stop_hold_start < 0 then
            Qn.pre_stop_hold_start = qn
            ;
          end
          ;
          local kn = qn - Qn.pre_stop_hold_start
          ;
          local qn = Vn or In or Tn or (un and an)
          ;
          if (kn > Qn.MAX_PRESTOP_HOLD) and (not qn) then
            fn = false
            ;
            Pn = false
            ;
          end
          ;
        else
          Qn.pre_stop_hold_start = -1.0
          ;
        end
        ;
        if Gn and (ln > Rn) and (not fn) then
          if Cn then
            On = true
            ;
            if pn == nil then
              pn = Qn.OPEN_WALK_SOFT_FACTOR_HELPER
              ;
            end
            ;
          elseif wn then
            On = true
            ;
            if (not un) and (pn == nil) then
              pn = s.get_adaptive_soft_factor(ln, Rn, Qn.HELPER_SOFT_SLOW_MIN, Qn.HELPER_SOFT_SLOW_FACTOR)
              ;
            end
            ;
          end
          ;
        end
        ;
        if fn then
          s.helper_style_stop(_n, Dn, Hn, ln, en, on)
          ;
        elseif On then
          if pn ~= nil then
            _n.forwardmove = _n.forwardmove * pn
            ;
            _n.sidemove = _n.sidemove * pn
            ;
          else
            s.limit_cmd_speed(_n, (api.math_max)(Rn, en + 4))
            ;
          end
          ;
          if Pn then
            s.limit_cmd_speed(_n, hn)
            ;
          end
          ;
        elseif Pn then
          s.limit_cmd_speed(_n, hn)
          ;
        end
        ;
      end
      ;
      local function _n()
        Qn.last_aim_fire_time = (api.globals_curtime)()
        ;
        Qn.pre_stop_hold_start = -1.0
        ;
      end
      ;
      local function un(qn)
        if (qn == nil) or (qn.userid == nil) then
          return 
        end
        ;
        local kn = (api.entity_get_local_player)()
        ;
        if kn == nil then
          return 
        end
        ;
        if (api.client_userid_to_entindex)(qn.userid) == kn then
          Qn.was_alive = true
          ;
          s.reset_runtime_state(0.28)
          ;
        end
        ;
      end
      ;
      local function qn(kn)
        if (kn == nil) or (kn.userid == nil) then
          return 
        end
        ;
        local In = (api.entity_get_local_player)()
        ;
        if In == nil then
          return 
        end
        ;
        if (api.client_userid_to_entindex)(kn.userid) == In then
          Qn.was_alive = false
          ;
          s.reset_runtime_state(0.28)
          ;
        end
        ;
      end
      ;
      local function kn()
        s.reset_runtime_state(0.22)
        ;
      end
      ;
      function s.refresh_callbacks(In)
        local Rn = In
        ;
        if Rn == nil then
          Rn = s.get_autostop_mode() ~= "Off"
          ;
        end
        ;
        if mn and (bn == Rn) then
          return 
        end
        ;
        bn = Rn
        ;
        mn = true
        ;
        w.set_event_callback("setup_command", s.main, bn)
        ;
        w.set_event_callback("aim_fire", _n, bn)
        ;
        w.set_event_callback("player_spawn", un, bn)
        ;
        w.set_event_callback("player_death", qn, bn)
        ;
        w.set_event_callback("round_start", kn, bn)
        ;
        if not bn then
          Qn.was_alive = false
          ;
          s.reset_runtime_state(0)
          ;
        end
        ;
      end
      ;
      c.ragebot.autostop:set_callback(function()
        s.refresh_callbacks()
        ;
      end)
      ;
      s.refresh_callbacks()
      ;
    end
    ;
    local s = {
    }
    ;
    do
      B.cdef("        typedef struct {\n            unsigned short type;\n            unsigned short needs_interpolate;\n            void* data;\n            void* watcher;\n        } varmap_entry_t;\n\n        typedef struct {\n            varmap_entry_t* entries;\n            int count;\n        } varmapping_t;\n    ")
      ;
      local bn = setmetatable({
      }, {
        __mode = "k",
      })
      ;
      local mn = -2.0
      ;
      local Qn = 0
      ;
      local _n = {
      }
      ;
      local function un()
        local qn = (api.globals_curtime)()
        ;
        if (qn - Qn) < 0.5 then
          return 
        end
        ;
        Qn = qn
        ;
        _n = {
        }
        ;
        local qn = (api.entity_get_player_resource)()
        ;
        if not qn then
          return 
        end
        ;
        local kn = (api.entity_get_players)(true)
        ;
        for In = 1, #kn do
          local Rn = kn[In]
          ;
          local kn = (api.entity_get_prop)(qn, "m_iPing", Rn) or 0
          ;
          _n[Rn] = (api.math_min)(kn / 15.625, 16)
          ;
        end
        ;
      end
      ;
      function s.setup(qn, kn)
        if not qn then
          return 
        end
        ;
        local In = U(qn)
        ;
        if In == nil then
          return 
        end
        ;
        local U = B.cast("uintptr_t", In)
        ;
        local In = U + 36
        ;
        local Rn = B.cast("varmap_entry_t**", In)[0]
        ;
        local nn = B.cast("int*", In + 20)[0]
        ;
        if (Rn == nil) or (nn <= 0) then
          return 
        end
        ;
        local In = bn[qn]
        ;
        if In and (In < nn) then
          local gn = Rn[In]
          ;
          if (gn.watcher ~= nil) and (gn.data ~= nil) then
            V(gn.watcher, (api.globals_tickinterval)() * kn)
            ;
            return 
          end
          ;
        end
        ;
        for In = 0, nn - 1 do
          local nn = Rn[In]
          ;
          if (nn.data ~= nil) and (nn.watcher ~= nil) then
            local Rn = B.cast("uintptr_t", nn.data) - U
            ;
            if Rn == 172 then
              bn[qn] = In
              ;
              V(nn.watcher, (api.globals_tickinterval)() * kn)
              ;
              return 
            end
            ;
          end
          ;
        end
        ;
      end
      ;
      function s.run()
        local U = (api.entity_get_local_player)()
        ;
        if (not U) or (not (api.entity_is_alive)(U)) then
          return 
        end
        ;
        local U = c.ragebot.inter:get()
        ;
        if U == -1.0 then
          return 
        end
        ;
        local V = (api.entity_get_players)(true)
        ;
        if #V == 0 then
          return 
        end
        ;
        local qn = U ~= mn
        ;
        if qn then
          mn = U
          ;
        end
        ;
        if U == 0 then
          un()
          ;
        end
        ;
        for un = 1, #V do
          local qn = V[un]
          ;
          if (not (api.entity_is_alive)(qn)) or (api.entity_is_dormant)(qn) then
            bn[qn] = nil
            ;
          else
            local V
            ;
            if U == 0 then
              V = _n[qn] or 0
              ;
            else
              V = U
              ;
            end
            ;
            if V > 0 then
              s.setup(qn, V)
              ;
            end
            ;
          end
          ;
        end
        ;
      end
      ;
      local function U()
        bn = setmetatable({
        }, {
          __mode = "k",
        })
        ;
        _n = {
        }
        ;
        mn = -2.0
        ;
        Qn = 0
        ;
      end
      ;
      w.set_event_callback("level_init", U, true)
      ;
      w.set_event_callback("round_start", U, true)
      ;
      w.set_event_callback("net_update_end", s.run, true)
      ;
    end
    ;
    local U = {
    }
    ;
    do
      function U.target()
        if not c.ragebot.target:get() then
          return 
        end
        ;
        local V = (api.client_current_threat)()
        ;
        local s = (api.entity_get_player_name)(V)
        ;
        if not (api.entity_is_alive)(V) then
          return 
        end
        ;
        if not (api.entity_is_alive)((api.entity_get_local_player)()) then
          return 
        end
        ;
        (api.renderer_indicator)(230, 230, 230, 230, "TA: " .. s)
        ;
      end
      ;
      local V = {
        hit = {
        },
        missed = {
          0,
          0,
          0,
          0,
          0,
        },
        total = 0,
      }
      ;
      local s = {
        "generic",
        "head",
        "chest",
        "stomach",
        "left arm",
        "right arm",
        "left leg",
        "right leg",
        "neck",
        "unknown",
        "gear",
      }
      ;
      (api.client_set_event_callback)("aim_hit", function(bn)
        table.insert(V.hit, {
          (api.entity_get_player_name)(bn.target),
          bn.hit_chance,
          bn.damage,
          (s[bn.hitgroup + 1] or "unknown"),
        })
        ;
      end)
      ;
      (api.client_set_event_callback)("aim_miss", function(s)
        if s.reason == "spread" then
          V.missed[1] = V.missed[1] + 1
          ;
        end
        ;
        if s.reason == "prediction error" then
          V.missed[2] = V.missed[2] + 1
          ;
        end
        ;
        if (s.reason == "death") or (s.reason == "unregistered shot") then
          V.missed[3] = V.missed[3] + 1
          ;
        end
        ;
        if s.reason == "?" then
          V.missed[4] = V.missed[4] + 1
          ;
        end
        ;
      end)
      ;
      function U.hitrate()
        local s = #V.hit + V.missed[5]
        ;
        local bn = #V.hit
        ;
        local mn = ((s > 0) and (api.math_floor)((bn / s) * 100)) or 0
        ;
        if c.ragebot.hitrate:get("Percentage") and (not (c.ragebot.hitrate:get("Percentage") and c.ragebot.hitrate:get("Shot/Hit"))) then
          if c.visuals.custom_ind_gs_icon:get() then
            V.missed[5] = V.missed[1] + V.missed[2] + V.missed[4]
            ;
            (api.renderer_indicator)(230, 230, 230, 230, "HM: " .. string.format("%d%%", mn))
            ;
          else
            V.missed[5] = V.missed[1] + V.missed[2] + V.missed[4]
            ;
            (api.renderer_indicator)(230, 230, 230, 230, string.format("%d%%", mn))
            ;
          end
          ;
        elseif c.ragebot.hitrate:get("Shot/Hit") and (not (c.ragebot.hitrate:get("Percentage") and c.ragebot.hitrate:get("Shot/Hit"))) then
          if c.visuals.custom_ind_gs_icon:get() then
            V.missed[5] = V.missed[1] + V.missed[2] + V.missed[4]
            ;
            (api.renderer_indicator)(230, 230, 230, 230, "HM: " .. string.format("%d / %d", s, bn))
            ;
          else
            V.missed[5] = V.missed[1] + V.missed[2] + V.missed[4]
            ;
            (api.renderer_indicator)(230, 230, 230, 230, string.format("%d / %d", s, bn))
            ;
          end
          ;
        end
        ;
        if c.ragebot.hitrate:get("Percentage") and c.ragebot.hitrate:get("Shot/Hit") then
          if c.visuals.custom_ind_gs_icon:get() then
            V.missed[5] = V.missed[1] + V.missed[2] + V.missed[4]
            ;
            (api.renderer_indicator)(230, 230, 230, 230, "HM: " .. string.format("%d / %d (%d%%)", s, bn, mn))
            ;
          else
            V.missed[5] = V.missed[1] + V.missed[2] + V.missed[4]
            ;
            (api.renderer_indicator)(230, 230, 230, 230, string.format("%d / %d (%d%%)", s, bn, mn))
            ;
          end
          ;
        end
        ;
      end
      ;
      c.ragebot.target:set_callback(function()
        local V = c.ragebot.target:get()
        ;
        w.set_event_callback("paint_ui", U.target, V)
        ;
      end)
      ;
      c.ragebot.hitrate:set_callback(function()
        local V = #c.ragebot.hitrate:get() > 0
        ;
        w.set_event_callback("paint_ui", U.hitrate, V)
        ;
      end)
      ;
    end
    ;
    local U = {
      HISTORY_SIZE = 18,
      ACTIVE_MEMORY_TICKS = 64,
      MISS_DB_SAMPLE_CAP = 96,
      MISS_DB_MIN_SAMPLES = 2,
      MISS_DB_NEIGHBOR_RADIUS = 5,
      MISS_DB_EV_PRIOR = 1.5,
      MISS_DB_EV_WEIGHT = 1.35,
      MISS_DB_SOFT_DECAY = 0.985,
      MISS_DB_HIT_DECAY_ON_MISS = 0.58,
      MISS_DB_MISS_DECAY_ON_HIT = 0.92,
      MISS_DB_CONFLICT_RADIUS = 2,
      POSE_WEIGHT = 0.52,
      LBY_WEIGHT = 0.36,
      ANIM_WEIGHT = 0.27,
      MISS_FLIP_WEIGHT = 0.42,
      BRAIN_MIN_SAMPLES = 3,
      BRAIN_MIN_CONFIDENCE = 0.22,
      BRAIN_DECAY = 0.985,
      BRAIN_HIT_WEIGHT = 0.72,
      BRAIN_MISS_WEIGHT = 1.18,
      ANGLE_MEMORY_CAP = 48,
      ANGLE_MEMORY_MIN_SAMPLES = 3,
      ANGLE_MEMORY_MIN_RATE = 0.7,
      ANGLE_MEMORY_HIT_DECAY_ON_MISS = 0.55,
      ANGLE_MEMORY_MISS_DECAY_ON_HIT = 0.9,
    }
    ;
    local V = (api.math_abs)
    ;
    local s = (api.math_floor)
    ;
    local bn = (api.math_ceil)
    ;
    local mn = (api.math_sqrt)
    ;
    local mn = (api.math_min)
    ;
    local Qn = (api.math_max)
    ;
    do
      local function _n(un)
        if (un == nil) or (un == 0) then
          return 0
        end
        ;
        return ((un > 0) and 1) or -1.0
      end
      ;
      local function un(qn)
        qn = y.normalize_angle(qn)
        ;
        if qn >= 0 then
          return s(qn + 0.5)
        end
        ;
        return bn(qn - 0.5)
      end
      ;
      local function s(bn, ...)
        if bn == nil then
          return nil
        end
        ;
        for qn = 1, select("#", ...) do
          local kn = select(qn, ...)
          ;
          local qn, In = pcall(function()
            return bn[kn]
          end)
          ;
          if qn and (In ~= nil) then
            return In
          end
          ;
        end
        ;
        return nil
      end
      ;
      local function bn(qn)
        local kn = (api.entity_get_steam64)(qn)
        ;
        if kn ~= nil then
          return tostring(kn)
        end
        ;
        return tostring((api.entity_get_player_name)(qn) or "unknown") .. ":" .. tostring(qn)
      end
      ;
      local qn = {
        global = {
          bins = {
          },
          hit_bins = {
          },
          total = 0,
          hit_total = 0,
        },
        by_target = {
        },
        last_decay_tick = 0,
      }
      ;
      local function kn(In, Rn)
        if Rn == nil then
          Rn = "unknown"
          ;
        end
        ;
        if In[Rn] == nil then
          In[Rn] = {
            bins = {
            },
            hit_bins = {
            },
            total = 0,
            hit_total = 0,
          }
          ;
        end
        ;
        return In[Rn]
      end
      ;
      local function In(Rn)
        return un(Rn)
      end
      ;
      local function un(Rn, nn, gn)
        local Gn = Rn[gn] or 0
        ;
        if Gn <= U.MISS_DB_SAMPLE_CAP then
          return 
        end
        ;
        local Fn = U.MISS_DB_SAMPLE_CAP / Gn
        ;
        local Gn = 0
        ;
        local yn = Rn[nn]
        ;
        for nn, Tn in pairs(yn) do
          local Mn = Tn * Fn
          ;
          if Mn < 0.001 then
            yn[nn] = nil
            ;
          else
            yn[nn] = Mn
            ;
            Gn = Gn + Mn
            ;
          end
          ;
        end
        ;
        Rn[gn] = Gn
        ;
      end
      ;
      local function Rn(nn, gn, Gn)
        local Fn = 0
        ;
        local yn = nn[gn]
        ;
        for gn, Tn in pairs(yn) do
          if Tn < 0.001 then
            yn[gn] = nil
            ;
          else
            Fn = Fn + Tn
            ;
          end
          ;
        end
        ;
        nn[Gn] = Fn
        ;
      end
      ;
      local function nn(gn, Gn, Fn, yn, Tn)
        if gn == nil then
          return 
        end
        ;
        local Mn = gn[Gn]
        ;
        if Mn == nil then
          return 
        end
        ;
        local wn = U.MISS_DB_CONFLICT_RADIUS or 0
        ;
        Tn = Tn or 1
        ;
        for on = -wn, wn do
          local wn = In(yn + on)
          ;
          local yn = Mn[wn]
          ;
          if yn ~= nil then
            Mn[wn] = yn * Tn
            ;
          end
          ;
        end
        ;
        Rn(gn, Gn, Fn)
        ;
      end
      ;
      local function Rn(gn, Gn, Fn)
        if gn == nil then
          return 
        end
        ;
        local yn = In(Gn)
        ;
        Fn = Fn or 1
        ;
        nn(gn, "hit_bins", "hit_total", yn, U.MISS_DB_HIT_DECAY_ON_MISS)
        ;
        gn.bins[yn] = (gn.bins[yn] or 0) + Fn
        ;
        gn.total = (gn.total or 0) + Fn
        ;
        un(gn, "bins", "total")
        ;
      end
      ;
      local function gn(Gn, Fn, yn)
        if Gn == nil then
          return 
        end
        ;
        local Tn = In(Fn)
        ;
        yn = yn or 1
        ;
        nn(Gn, "bins", "total", Tn, U.MISS_DB_MISS_DECAY_ON_HIT)
        ;
        Gn.hit_bins[Tn] = (Gn.hit_bins[Tn] or 0) + yn
        ;
        Gn.hit_total = (Gn.hit_total or 0) + yn
        ;
        un(Gn, "hit_bins", "hit_total")
        ;
      end
      ;
      local function un(nn, Gn)
        if nn == nil then
          return 0.5
        end
        ;
        local Fn = (nn.total or 0) + (nn.hit_total or 0)
        ;
        if Fn < U.MISS_DB_MIN_SAMPLES then
          return 0.5
        end
        ;
        local Fn = In(Gn)
        ;
        local Gn = U.MISS_DB_NEIGHBOR_RADIUS
        ;
        local yn, Tn = 0, 0
        ;
        for Mn = -Gn, Gn do
          local Gn = 1 / (1 + V(Mn))
          ;
          local wn = In(Fn + Mn)
          ;
          yn = yn + ((nn.hit_bins[wn] or 0) * Gn)
          ;
          Tn = Tn + ((nn.bins[wn] or 0) * Gn)
          ;
        end
        ;
        local nn = U.MISS_DB_EV_PRIOR
        ;
        return (yn + nn) / (yn + Tn + (nn * 2))
      end
      ;
      local function nn(Gn, Fn)
        local yn = un(qn.global, Fn)
        ;
        local Tn = (Gn and qn.by_target[Gn]) or nil
        ;
        if Tn == nil then
          return yn
        end
        ;
        local Gn = (Tn.total or 0) + (Tn.hit_total or 0)
        ;
        if Gn < U.MISS_DB_MIN_SAMPLES then
          return yn
        end
        ;
        local Gn = un(Tn, Fn)
        ;
        return (yn * 0.28) + (Gn * 0.72)
      end
      ;
      local function un(Gn)
        if (Gn - (qn.last_decay_tick or 0)) < 64 then
          return 
        end
        ;
        qn.last_decay_tick = Gn
        ;
        local Gn = U.MISS_DB_SOFT_DECAY
        ;
        local function Fn(yn)
          if yn == nil then
            return 
          end
          ;
          local Tn = 0
          ;
          for Mn, wn in pairs(yn.bins) do
            local on = wn * Gn
            ;
            if on < 0.001 then
              yn.bins[Mn] = nil
              ;
            else
              yn.bins[Mn] = on
              ;
              Tn = Tn + on
              ;
            end
            ;
          end
          ;
          yn.total = Tn
          ;
          local Tn = 0
          ;
          for Mn, wn in pairs(yn.hit_bins) do
            local on = wn * Gn
            ;
            if on < 0.001 then
              yn.hit_bins[Mn] = nil
              ;
            else
              yn.hit_bins[Mn] = on
              ;
              Tn = Tn + on
              ;
            end
            ;
          end
          ;
          yn.hit_total = Tn
          ;
        end
        ;
        Fn(qn.global)
        ;
        for Gn, Gn in pairs(qn.by_target) do
          Fn(Gn)
          ;
        end
        ;
      end
      ;
      local Gn = {
        players = {
        },
        shots = {
        },
        logs = {
        },
        applied = {
        },
      }
      ;
      local function Fn()
        return {
          left = 0,
          right = 0,
          samples = 0,
        }
      end
      ;
      local function yn()
        return {
          list = {
          },
          bins = {
          },
          best_yaw = nil,
          best_rate = 0,
          best_samples = 0,
        }
      end
      ;
      local function Tn(Mn, wn)
        return {
          records = {
          },
          records_by_tick = {
          },
          last_sim_tick = -1.0,
          last_candidate = 0,
          last_score = 0,
          last_ev = 0.5,
          last_reason = "none",
          last_confidence = 0,
          last_side = 0,
          last_hit_yaw = nil,
          last_miss_yaw = nil,
          last_miss_tick = 0,
          last_miss_reason = nil,
          last_miss_hitgroup = nil,
          last_anim_update_time = nil,
          approach_abs_yaw = nil,
          miss_streak = 0,
          hit_streak = 0,
          identity = (wn or bn(Mn)),
          brain = Fn(),
          angle_memory = yn(),
        }
      end
      ;
      local function Mn(wn, on)
        wn.records = {
        }
        ;
        wn.records_by_tick = {
        }
        ;
        wn.last_sim_tick = -1.0
        ;
        wn.last_candidate = 0
        ;
        wn.last_score = 0
        ;
        wn.last_ev = 0.5
        ;
        wn.last_reason = "none"
        ;
        wn.last_confidence = 0
        ;
        wn.last_side = 0
        ;
        wn.last_hit_yaw = nil
        ;
        wn.last_miss_yaw = nil
        ;
        wn.last_miss_tick = 0
        ;
        wn.last_miss_reason = nil
        ;
        wn.last_miss_hitgroup = nil
        ;
        wn.last_anim_update_time = nil
        ;
        wn.approach_abs_yaw = nil
        ;
        wn.miss_streak = 0
        ;
        wn.hit_streak = 0
        ;
        wn.identity = on
        ;
        wn.brain = Fn()
        ;
        wn.angle_memory = yn()
        ;
      end
      ;
      local function wn(on)
        local Yn = bn(on)
        ;
        if Gn.players[on] == nil then
          Gn.players[on] = Tn(on, Yn)
          ;
        elseif Gn.players[on].identity ~= Yn then
          Mn(Gn.players[on], Yn)
          ;
        end
        ;
        return Gn.players[on]
      end
      ;
      local function Tn(Mn)
        Gn.logs[#Gn.logs + 1] = string.format("[%d] %s", (api.globals_tickcount)(), Mn)
        ;
        while #Gn.logs > 7 do
          table.remove(Gn.logs, 1)
          ;
        end
        ;
      end
      ;
      local function Mn(on, Yn, Dn)
        if Yn then
          (api.plist_set)(on, "Correction active", true)
          ;
          (api.plist_set)(on, "Force body yaw", true)
          ;
          (api.plist_set)(on, "Force body yaw value", (Dn and y.normalize_angle(Dn)) or 0)
          ;
          Gn.applied[on] = true
          ;
        elseif Gn.applied[on] then
          (api.plist_set)(on, "Force body yaw", false)
          ;
          (api.plist_set)(on, "Correction active", false)
          ;
          Gn.applied[on] = nil
          ;
        end
        ;
      end
      ;
      local function on()
        local Yn = {
        }
        ;
        for Dn in pairs(Gn.applied) do
          Yn[#Yn + 1] = Dn
          ;
        end
        ;
        for Dn = 1, #Yn do
          Mn(Yn[Dn], false, 0)
          ;
        end
        ;
      end
      ;
      local function Yn(Dn, fn)
        local Hn = Dn.records_by_tick[fn.old_sim_tick]
        ;
        if (Hn == nil) and (Dn.records[1] ~= nil) and (Dn.records[1].sim_tick ~= fn.sim_tick) then
          Hn = Dn.records[1]
          ;
        end
        ;
        if (Hn == nil) or (Hn.eye_yaw == nil) then
          fn.simtime_checked = false
          ;
          fn.simtime_base_yaw = nil
          ;
          fn.simtime_fake_abs = nil
          ;
          return 
        end
        ;
        local Dn = fn.max_desync or 0
        ;
        local en = fn.eye_yaw or 0
        ;
        local ln = y.normalize_angle(en + Dn)
        ;
        local Un = Dn
        ;
        if V(y.angle_diff(ln, Hn.eye_yaw)) > Dn then
          ln = y.normalize_angle(en - Dn)
          ;
          Un = -Dn
          ;
        end
        ;
        fn.simtime_checked = true
        ;
        fn.simtime_base_yaw = y.normalize_angle(Un)
        ;
        fn.simtime_fake_abs = ln
        ;
        fn.simtime_reference_eye = Hn.eye_yaw
        ;
      end
      ;
      local function Dn(fn, Hn, en)
        local ln = Hn.max_desync or 0
        ;
        local Un = Hn.eye_yaw or 0
        ;
        local Vn = Hn.simtime_fake_abs
        ;
        if Vn == nil then
          local Jn = fn.last_side
          ;
          if Jn == 0 then
            Jn = _n(Hn.lby_delta)
            ;
          end
          ;
          if Jn == 0 then
            Jn = _n(Hn.goal_feet_delta)
            ;
          end
          ;
          if Jn == 0 then
            Jn = 1
            ;
          end
          ;
          Vn = y.normalize_angle(Un + (Jn * ln))
          ;
        end
        ;
        local ln = s(en, "last_client_side_animation_update_time", "m_flLastClientSideAnimationUpdateTime") or (api.globals_curtime)()
        ;
        local Jn = fn.last_anim_update_time
        ;
        fn.last_anim_update_time = ln
        ;
        local dn = (Jn and (ln - Jn)) or (api.globals_tickinterval)()
        ;
        if (dn <= 0) or (dn > ((api.globals_tickinterval)() * 16)) then
          dn = (api.globals_tickinterval)()
          ;
        end
        ;
        local ln = s(en, "stop_to_full_running_fraction", "m_flStopToFullRunningFraction") or 0
        ;
        local en = ((Hn.speed2d > 0.1) and (((ln * 20) + 30) * dn)) or (100 * dn)
        ;
        local ln = fn.approach_abs_yaw or Un
        ;
        local Jn = y.approach_angle(Vn, ln, en)
        ;
        fn.approach_abs_yaw = y.normalize_angle(Jn)
        ;
        Hn.approach_base_yaw = y.normalize_angle(y.angle_diff(fn.approach_abs_yaw, Un))
        ;
        Hn.approach_rate = en
        ;
      end
      ;
      local function fn(Hn, en)
        local ln = (api.entity_get_prop)(Hn, "m_flSimulationTime")
        ;
        if ln == nil then
          return nil
        end
        ;
        local Un = E.new(Hn)
        ;
        local Vn = Un:get_anim_state()
        ;
        local Jn = Un:get_anim_overlay(3)
        ;
        local dn = Un:get_anim_overlay(6)
        ;
        local Un = (api.entity_get_prop)(Hn, "m_flOldSimulationTime")
        ;
        if (Un == nil) and (en.records[1] ~= nil) then
          Un = en.records[1].simulation_time
          ;
        end
        ;
        local On = toticks(ln)
        ;
        local zn = (Un and toticks(Un)) or On
        ;
        local Un = Y(On - zn, 1, 16)
        ;
        local Xn, Pn, hn = (api.entity_get_prop)(Hn, "m_vecVelocity")
        ;
        Xn, Pn, hn = Xn or 0, Pn or 0, hn or 0
        ;
        local an, Nn, Cn = (api.entity_get_origin)(Hn)
        ;
        an, Nn, Cn = an or 0, Nn or 0, Cn or 0
        ;
        local Sn = select(2, (api.entity_get_prop)(Hn, "m_angEyeAngles"))
        ;
        local An = y.normalize_angle((api.entity_get_prop)(Hn, "m_flLowerBodyYawTarget"))
        ;
        local jn = y.normalize_angle(s(Vn, "goal_feet_yaw", "m_flGoalFeetYaw"))
        ;
        local xn = y.normalize_angle(s(Vn, "current_feet_yaw", "m_flCurrentFeetYaw"))
        ;
        local pn = V(y.get_desync(Vn) or 0)
        ;
        local Wn = (api.entity_get_prop)(Hn, "m_flPoseParameter", 11)
        ;
        Wn = (Wn and ((Wn * 120) - 60)) or nil
        ;
        local rn = {
          ent = Hn,
          identity = en.identity,
          simulation_time = ln,
          sim_tick = On,
          old_sim_tick = zn,
          choked = Y(Un - 1, 0, 16),
          eye_yaw = Sn,
          lby = An,
          lby_delta = y.angle_diff(An, Sn),
          goal_feet_yaw = jn,
          current_feet_yaw = xn,
          goal_feet_delta = y.angle_diff(jn, Sn),
          current_feet_delta = y.angle_diff(xn, Sn),
          pose_yaw = Wn,
          max_desync = pn,
          velocity_x = Xn,
          velocity_y = Pn,
          velocity_z = hn,
          speed2d = k(Xn, Pn):length2d(),
          origin_x = an,
          origin_y = Nn,
          origin_z = Cn,
          layer3_weight = (s(Jn, "weight", "m_flWeight") or 0),
          layer3_cycle = (s(Jn, "cycle", "m_flCycle") or 0),
          layer3_playback = (s(Jn, "playback_rate", "m_playback_rate", "m_flPlaybackRate") or 0),
          layer6_weight = (s(dn, "weight", "m_flWeight") or 0),
          layer6_cycle = (s(dn, "cycle", "m_flCycle") or 0),
          layer6_playback = (s(dn, "playback_rate", "m_playback_rate", "m_flPlaybackRate") or 0),
        }
        ;
        Yn(en, rn)
        ;
        Dn(en, rn, Vn)
        ;
        return rn
      end
      ;
      local function s(Yn, Dn)
        if Dn == nil then
          return 
        end
        ;
        if Yn.last_sim_tick ~= Dn.sim_tick then
          table.insert(Yn.records, 1, Dn)
          ;
          Yn.records_by_tick[Dn.sim_tick] = Dn
          ;
          Yn.last_sim_tick = Dn.sim_tick
          ;
          while #Yn.records > U.HISTORY_SIZE do
            local Hn = table.remove(Yn.records)
            ;
            if Hn ~= nil then
              Yn.records_by_tick[Hn.sim_tick] = nil
              ;
            end
            ;
          end
          ;
        else
          Yn.records[1] = Dn
          ;
          Yn.records_by_tick[Dn.sim_tick] = Dn
          ;
        end
        ;
      end
      ;
      local function Yn(Dn, Hn, en, ln, Un, Un)
        Hn = ((Hn ~= nil) and y.normalize_angle(Hn)) or nil
        ;
        if Hn == nil then
          return 
        end
        ;
        local Vn = In(Hn)
        ;
        local Jn = Dn[Vn]
        ;
        if (Jn == nil) or ((ln or 0) > Jn.weight) then
          Dn[Vn] = {
            value = Hn,
            apply_yaw = (((Un ~= nil) and y.normalize_angle(Un)) or Hn),
            reason = (en or "candidate"),
            weight = (ln or 0),
          }
          ;
        end
        ;
      end
      ;
      local function Dn(Hn)
        if Hn == nil then
          return nil, 0, 0
        end
        ;
        local en, ln, Un = nil, 0, 0
        ;
        local Vn = -1.0
        ;
        for Jn, Jn in pairs(Hn.bins) do
          local dn = Jn.hits or 0
          ;
          local On = Jn.misses or 0
          ;
          local zn = dn + On
          ;
          if zn >= U.ANGLE_MEMORY_MIN_SAMPLES then
            local On = (dn + 0.5) / (zn + 1)
            ;
            local dn = On + (mn(zn, 8) * 0.015)
            ;
            if (On >= U.ANGLE_MEMORY_MIN_RATE) and (dn > Vn) then
              en = Jn.yaw
              ;
              ln = On
              ;
              Un = zn
              ;
              Vn = dn
              ;
            end
            ;
          end
          ;
        end
        ;
        Hn.best_yaw = en
        ;
        Hn.best_rate = ln
        ;
        Hn.best_samples = Un
        ;
        return en, ln, Un
      end
      ;
      local function Hn(en, ln, Un, Vn)
        if (en == nil) or (ln == nil) then
          return 
        end
        ;
        Vn = Vn or 1
        ;
        if Vn <= 0 then
          return 
        end
        ;
        local Jn = en.angle_memory
        ;
        if Jn == nil then
          Jn = yn()
          ;
          en.angle_memory = Jn
          ;
        end
        ;
        ln = y.normalize_angle(ln)
        ;
        local yn = In(ln)
        ;
        local In = Jn.bins[yn]
        ;
        if In == nil then
          In = {
            yaw = ln,
            hits = 0,
            misses = 0,
          }
          ;
          Jn.bins[yn] = In
          ;
        else
          In.yaw = y.normalize_angle(In.yaw + (y.angle_diff(ln, In.yaw) / 3))
          ;
        end
        ;
        if Un then
          In.misses = (In.misses or 0) * U.ANGLE_MEMORY_MISS_DECAY_ON_HIT
          ;
          In.hits = (In.hits or 0) + Vn
          ;
        else
          In.hits = (In.hits or 0) * U.ANGLE_MEMORY_HIT_DECAY_ON_MISS
          ;
          In.misses = (In.misses or 0) + Vn
          ;
        end
        ;
        table.insert(Jn.list, 1, {
          bin = yn,
          hit = ((Un and true) or false),
          weight = Vn,
        })
        ;
        while #Jn.list > U.ANGLE_MEMORY_CAP do
          local In = table.remove(Jn.list)
          ;
          local yn = (In and Jn.bins[In.bin]) or nil
          ;
          if yn ~= nil then
            local en = In.weight or 1
            ;
            if In.hit then
              yn.hits = Qn((yn.hits or 0) - en, 0)
              ;
            else
              yn.misses = Qn((yn.misses or 0) - en, 0)
              ;
            end
            ;
            if ((yn.hits or 0) + (yn.misses or 0)) <= 0 then
              Jn.bins[In.bin] = nil
              ;
            end
            ;
          end
          ;
        end
        ;
        Dn(Jn)
        ;
      end
      ;
      local function In(yn)
        local Dn = (yn and yn.angle_memory) or nil
        ;
        if Dn == nil then
          return nil, 0, 0
        end
        ;
        return Dn.best_yaw, Dn.best_rate or 0, Dn.best_samples or 0
      end
      ;
      local function yn(Dn, en, ln, Un)
        if (Dn == nil) or (en == nil) then
          return 
        end
        ;
        Un = Un or 1
        ;
        if Un <= 0 then
          return 
        end
        ;
        local Vn = _n(en)
        ;
        if Vn == 0 then
          return 
        end
        ;
        local en = Dn.brain
        ;
        if en == nil then
          en = Fn()
          ;
          Dn.brain = en
          ;
        end
        ;
        en.left = (en.left or 0) * U.BRAIN_DECAY
        ;
        en.right = (en.right or 0) * U.BRAIN_DECAY
        ;
        local Fn = ((ln and U.BRAIN_HIT_WEIGHT) or -U.BRAIN_MISS_WEIGHT) * Un
        ;
        local Dn = ((ln and -(U.BRAIN_HIT_WEIGHT / 3)) or (U.BRAIN_MISS_WEIGHT * 0.55)) * Un
        ;
        if Vn > 0 then
          en.right = en.right + Fn
          ;
          en.left = en.left + Dn
          ;
        else
          en.left = en.left + Fn
          ;
          en.right = en.right + Dn
          ;
        end
        ;
        en.left = Y(en.left, -8.0, 8)
        ;
        en.right = Y(en.right, -8.0, 8)
        ;
        en.samples = mn((en.samples or 0) + Un, 64)
        ;
      end
      ;
      local function Fn(Dn)
        local en = (Dn and Dn.brain) or nil
        ;
        if (en == nil) or ((en.samples or 0) < U.BRAIN_MIN_SAMPLES) then
          return 0, 0
        end
        ;
        local Dn = (en.right or 0) - (en.left or 0)
        ;
        local en = mn(V(Dn) / 6, 1)
        ;
        if en < U.BRAIN_MIN_CONFIDENCE then
          return 0, en
        end
        ;
        return ((Dn > 0) and 1) or -1.0, en
      end
      ;
      local function Dn(en)
        return (V(en.pose_yaw or 0) < 4) and (V(en.lby_delta or 0) < 6) and (V(en.goal_feet_delta or 0) < 6) and (V(en.current_feet_delta or 0) < 6)
      end
      ;
      local function en(ln, Un)
        local Vn = ln.records[1]
        ;
        if Vn == nil then
          return 0
        end
        ;
        if Un.speed2d < 2 then
          return 0
        end
        ;
        local ln = Un.layer6_playback - (Vn.layer6_playback or 0)
        ;
        local Jn = Un.layer3_playback - (Vn.layer3_playback or 0)
        ;
        local dn = ((V(ln) >= V(Jn)) and ln) or Jn
        ;
        Un.playback_delta = dn
        ;
        if V(dn) < 1e-05 then
          return 0
        end
        ;
        local ln = y.angle_diff(Un.eye_yaw, Vn.eye_yaw)
        ;
        if ln == 0 then
          ln = y.angle_diff(Un.goal_feet_yaw, Vn.goal_feet_yaw)
          ;
        end
        ;
        if ln == 0 then
          ln = Un.goal_feet_delta
          ;
        end
        ;
        Un.playback_yaw_delta = ln
        ;
        return _n(dn) * (((_n(ln) ~= 0) and _n(ln)) or 1)
      end
      ;
      local function ln(Un, Vn)
        local Jn = {
        }
        ;
        local dn = Vn.max_desync or 0
        ;
        local function On(zn, Xn, Pn, hn)
          Yn(Jn, zn, Xn, Pn, dn, hn)
          ;
        end
        ;
        local Yn = en(Un, Vn)
        ;
        local en, zn = Fn(Un)
        ;
        local Fn, Xn, Pn = In(Un)
        ;
        local In = _n(Vn.pose_yaw)
        ;
        local hn = _n(Vn.lby_delta)
        ;
        local an = _n(Vn.goal_feet_delta)
        ;
        local Nn = ((Yn ~= 0) and Yn) or _n(Vn.simtime_base_yaw)
        ;
        if Nn == 0 then
          Nn = en
          ;
        end
        ;
        if Nn == 0 then
          Nn = In
          ;
        end
        ;
        if Nn == 0 then
          Nn = hn
          ;
        end
        ;
        if Nn == 0 then
          Nn = an
          ;
        end
        ;
        if Nn == 0 then
          Nn = Un.last_side
          ;
        end
        ;
        if Nn == 0 then
          Nn = 1
          ;
        end
        ;
        Vn.flat_delta = Dn(Vn)
        ;
        Vn.playback_side = Yn
        ;
        Vn.brain_side = en
        ;
        Vn.brain_confidence = zn
        ;
        Vn.memory_yaw = Fn
        ;
        Vn.memory_rate = Xn
        ;
        Vn.memory_samples = Pn
        ;
        Vn.last_miss_yaw = Un.last_miss_yaw
        ;
        On(Vn.pose_yaw, "pose", (Vn.flat_delta and 0.08) or 0.84)
        ;
        On(Vn.lby_delta, "lby", (Vn.flat_delta and 0.06) or ((Vn.speed2d > 35) and 0.72) or 0.48)
        ;
        On(Vn.goal_feet_delta, "goalfeet", (Vn.flat_delta and 0.05) or 0.4)
        ;
        On(Vn.current_feet_delta, "currentfeet", (Vn.flat_delta and 0.04) or 0.3)
        ;
        On(Vn.simtime_base_yaw, "simtime-base", (Vn.simtime_checked and 1.18) or 0, Vn.simtime_fake_abs)
        ;
        On(Vn.approach_base_yaw, "approach-save", (Vn.simtime_checked and 0.46) or 0.66)
        ;
        local In = (Un.miss_streak > 0) and (Un.last_miss_yaw ~= nil) and (Fn ~= nil) and (V(y.angle_diff(Fn, Un.last_miss_yaw)) < 10)
        ;
        if (Fn ~= nil) and (not In) then
          local In = 0.6 + ((Xn or 0) * 0.55) + (mn(Pn or 0, 4) * 0.03)
          ;
          if Un.miss_streak > 0 then
            In = In * 0.55
            ;
          end
          ;
          On(Fn, "memory-best", In)
          ;
        end
        ;
        if en ~= 0 then
          On(en * dn, "brain-side", 0.82 + ((zn or 0) * 0.32))
          ;
        end
        ;
        if Yn ~= 0 then
          On(Yn * dn, "playback-side", 1.02)
          ;
        end
        ;
        On(Nn * dn, "max-side", (Vn.flat_delta and 0.86) or 0.38)
        ;
        On(0, "center", (Vn.flat_delta and 0.01) or 0.08)
        ;
        if (Un.last_candidate ~= nil) and (Un.last_candidate ~= 0) then
          On(Un.last_candidate, "last", ((Un.hit_streak > 0) and 0.48) or 0.16)
          ;
          On(-Un.last_candidate, "last-flip", ((Un.miss_streak > 0) and 0.48) or 0.18)
          ;
        end
        ;
        if (Un.last_hit_yaw ~= nil) and (Un.miss_streak <= 0) then
          On(Un.last_hit_yaw, "last-hit", 0.54 + (mn(Un.hit_streak, 3) * 0.08))
          ;
        end
        ;
        if Un.miss_streak > 0 then
          local In = Un.last_miss_yaw or Un.last_candidate or 0
          ;
          local Fn = _n(In)
          ;
          if Fn == 0 then
            Fn = Nn
            ;
          end
          ;
          On(-Fn * dn, "miss-flip", 0.72 + (mn(Un.miss_streak, 4) * 0.14))
          ;
        end
        ;
        return Jn
      end
      ;
      local function In(Fn, Yn, Dn)
        local en = Dn.value
        ;
        local Un = Dn.weight or 0
        ;
        local Dn = V(en)
        ;
        local Vn = Yn.max_desync or 0
        ;
        local Jn = nn(Yn.identity, en)
        ;
        Un = Un + ((Jn - 0.5) * U.MISS_DB_EV_WEIGHT)
        ;
        if (Yn.pose_yaw ~= nil) and ((not Yn.flat_delta) or (V(Yn.pose_yaw) > 4)) then
          local dn = V(y.angle_diff(en, Yn.pose_yaw))
          ;
          Un = Un + (U.POSE_WEIGHT * Y(1 - (dn / 42), 0, 1))
          ;
        end
        ;
        if (Yn.lby_delta ~= nil) and ((not Yn.flat_delta) or (V(Yn.lby_delta) > 6)) then
          local dn = V(y.angle_diff(en, Yn.lby_delta))
          ;
          Un = Un + (U.LBY_WEIGHT * Y(1 - (dn / 55), 0, 1))
          ;
        end
        ;
        if (Yn.goal_feet_delta ~= nil) and ((not Yn.flat_delta) or (V(Yn.goal_feet_delta) > 6)) then
          local dn = V(y.angle_diff(en, Yn.goal_feet_delta))
          ;
          Un = Un + (U.ANIM_WEIGHT * Y(1 - (dn / 50), 0, 1))
          ;
        end
        ;
        if Yn.simtime_checked and (Yn.simtime_base_yaw ~= nil) then
          local dn = V(y.angle_diff(en, Yn.simtime_base_yaw))
          ;
          Un = Un + (0.55 * Y(1 - (dn / 40), 0, 1))
          ;
        end
        ;
        if Yn.approach_base_yaw ~= nil then
          local dn = V(y.angle_diff(en, Yn.approach_base_yaw))
          ;
          Un = Un + (0.22 * Y(1 - (dn / 35), 0, 1))
          ;
        end
        ;
        if (Yn.playback_side ~= 0) and (_n(en) == Yn.playback_side) and (V(Dn - Vn) < 2) then
          Un = Un + 0.34
          ;
        end
        ;
        if (Yn.brain_side ~= 0) and (_n(en) == Yn.brain_side) and (V(Dn - Vn) < 2) then
          Un = Un + 0.18 + ((Yn.brain_confidence or 0) * 0.28)
          ;
        end
        ;
        if Yn.memory_yaw ~= nil then
          local dn = V(y.angle_diff(en, Yn.memory_yaw))
          ;
          Un = Un + (0.42 * (Yn.memory_rate or 0) * Y(1 - (dn / 32), 0, 1))
          ;
        end
        ;
        if Fn.miss_streak > 0 then
          local Yn = Fn.last_miss_yaw or Fn.last_candidate
          ;
          local dn = _n(Yn)
          ;
          if Yn ~= nil then
            local On = mn(Fn.miss_streak, 4)
            ;
            local zn = V(y.angle_diff(en, Yn)) < 10
            ;
            if zn then
              Un = Un - (U.MISS_FLIP_WEIGHT * On)
              ;
            elseif (dn ~= 0) and (_n(en) ~= dn) and (Dn > 12) then
              Un = Un + (U.MISS_FLIP_WEIGHT * 0.82 * On)
              ;
            end
            ;
            if (dn ~= 0) and (_n(en) == dn) and (Dn > (Vn - 3)) then
              Un = Un - (U.MISS_FLIP_WEIGHT * 0.42 * On)
              ;
            end
            ;
          end
          ;
        end
        ;
        if (Fn.hit_streak > 0) and (Fn.last_hit_yaw ~= nil) then
          local Yn = V(y.angle_diff(en, Fn.last_hit_yaw))
          ;
          Un = Un + (0.22 * mn(Fn.hit_streak, 3) * Y(1 - (Yn / 45), 0, 1))
          ;
        end
        ;
        return Un, Jn
      end
      ;
      local function Fn(Yn, Dn, en)
        if (Yn == nil) or (Dn == nil) or (en == nil) or (Yn.last_miss_yaw == nil) then
          return false
        end
        ;
        local Un = en.value
        ;
        if Un == nil then
          return false
        end
        ;
        local en = Yn.last_miss_yaw
        ;
        if V(y.angle_diff(Un, en)) < 10 then
          return true
        end
        ;
        local Vn = _n(en)
        ;
        local en = _n(Un)
        ;
        local Jn = Dn.max_desync or 0
        ;
        return ((Yn.miss_streak or 0) >= 2) and (Vn ~= 0) and (en == Vn) and (V(Un) > (Jn - 4))
      end
      ;
      local function Yn(Dn, en)
        for Un, Un in pairs(Dn) do
          if Un.reason == en then
            return Un
          end
          ;
        end
        ;
        return nil
      end
      ;
      local function Dn(en, Un)
        local Vn = ln(en, Un)
        ;
        local ln, Jn = nil, nil
        ;
        for dn, dn in pairs(Vn) do
          local On, zn = In(en, Un, dn)
          ;
          dn.score = On
          ;
          dn.ev = zn
          ;
          if (ln == nil) or (dn.score > ln.score) then
            Jn = ln
            ;
            ln = dn
            ;
          elseif (Jn == nil) or (dn.score > Jn.score) then
            Jn = dn
            ;
          end
          ;
        end
        ;
        if ln == nil then
          ln = {
            value = 0,
            score = 0,
            ev = 0.5,
            reason = "none",
          }
          ;
        end
        ;
        if ((en.miss_streak or 0) >= 2) and Fn(en, Un, ln) then
          local In = Yn(Vn, "miss-flip")
          ;
          if (In ~= nil) and (not Fn(en, Un, In)) then
            local Fn = ln.score or 0
            ;
            Jn = ln
            ;
            ln = In
            ;
            ln.score = Qn(ln.score or 0, Fn + 0.15 + (mn(en.miss_streak or 0, 4) * 0.08))
            ;
            ln.reason = "miss-flip-safe"
            ;
          else
            local Qn = _n(en.last_miss_yaw)
            ;
            if Qn ~= 0 then
              local In = y.normalize_angle(-Qn * (Un.max_desync or 0))
              ;
              if In ~= nil then
                Jn = ln
                ;
                ln = {
                  value = In,
                  apply_yaw = In,
                  score = ((ln.score or 0) + 0.25 + (mn(en.miss_streak or 0, 4) * 0.1)),
                  ev = nn(Un.identity, In),
                  reason = "miss-panic-flip",
                }
                ;
              end
              ;
            end
            ;
          end
          ;
        end
        ;
        local y = (Jn and (Y(ln.score - Jn.score, 0, 2) / 2)) or 0.5
        ;
        return ln, y
      end
      ;
      local function y(Qn, In)
        if In == nil then
          return false
        end
        ;
        if Qn.miss_streak > 0 then
          return true
        end
        ;
        if (api.client_current_threat)() == In.ent then
          return true
        end
        ;
        if In.choked > 0 then
          return true
        end
        ;
        if In.speed2d < 180 then
          return true
        end
        ;
        if V(In.pose_yaw or 0) > 4 then
          return true
        end
        ;
        if V(In.lby_delta or 0) > 8 then
          return true
        end
        ;
        return false
      end
      ;
      local function V(Qn)
        if (Qn == nil) or (not (api.entity_is_alive)(Qn)) or (api.entity_is_dormant)(Qn) then
          Mn(Qn, false, 0)
          ;
          return 
        end
        ;
        local In = wn(Qn)
        ;
        local nn = fn(Qn, In)
        ;
        if nn == nil then
          Mn(Qn, false, 0)
          ;
          return 
        end
        ;
        local Fn, wn = Dn(In, nn)
        ;
        s(In, nn)
        ;
        local s = y(In, nn)
        ;
        if s then
          Mn(Qn, true, Fn.apply_yaw or Fn.value)
          ;
        else
          Mn(Qn, false, 0)
          ;
        end
        ;
        In.last_candidate = Fn.value
        ;
        In.last_score = Fn.score
        ;
        In.last_ev = Fn.ev
        ;
        In.last_reason = Fn.reason
        ;
        In.last_confidence = wn
        ;
        In.last_side = ((_n(Fn.value) ~= 0) and _n(Fn.value)) or In.last_side
        ;
        In.last_record = nn
        ;
        In.last_update_tick = (api.globals_tickcount)()
        ;
      end
      ;
      local function y()
        if not c.ragebot.resolver:get() then
          on()
          ;
          return 
        end
        ;
        local s = (api.entity_get_local_player)()
        ;
        if (s == nil) or (not (api.entity_is_alive)(s)) then
          on()
          ;
          return 
        end
        ;
        (api.client_update_player_list)()
        ;
        un((api.globals_tickcount)())
        ;
        local s = {
        }
        ;
        local Qn = (api.entity_get_players)(true)
        ;
        for _n = 1, #Qn do
          local un = Qn[_n]
          ;
          s[un] = true
          ;
          V(un)
          ;
        end
        ;
        local V = (api.globals_tickcount)()
        ;
        for Qn, _n in pairs(Gn.players) do
          if (not s[Qn]) and ((V - (_n.last_update_tick or 0)) > U.ACTIVE_MEMORY_TICKS) then
            Mn(Qn, false, 0)
            ;
          end
          ;
        end
        ;
        for U, s in pairs(Gn.shots) do
          if (V - (s.tick or V)) > 256 then
            Gn.shots[U] = nil
            ;
          end
          ;
        end
        ;
      end
      ;
      local function U(V, s, Qn, _n)
        local un = kn(qn.by_target, V)
        ;
        if Qn then
          gn(qn.global, s, _n)
          ;
          gn(un, s, _n)
          ;
        else
          Rn(qn.global, s, _n)
          ;
          Rn(un, s, _n)
          ;
        end
        ;
      end
      ;
      local function V(s)
        s = tostring(s or "unknown")
        ;
        local Qn = string.lower(s)
        ;
        if (Qn == "spread") or (Qn == "death") then
          return false
        end
        ;
        if string.find(Qn, "damage", 1, true) ~= nil then
          return false
        end
        ;
        if string.find(Qn, "prediction", 1, true) ~= nil then
          return false
        end
        ;
        return true
      end
      ;
      local s = {
        [0] = "generic",
        [1] = "head",
        [2] = "chest",
        [3] = "stomach",
        [4] = "left arm",
        [5] = "right arm",
        [6] = "left leg",
        [7] = "right leg",
        [8] = "neck",
      }
      ;
      local function Qn(_n)
        if _n == nil then
          return nil
        end
        ;
        local un = _n.hitgroup
        ;
        if un == nil then
          un = _n.hit_group
          ;
        end
        ;
        if un == nil then
          un = _n.aim_hitgroup
          ;
        end
        ;
        if un == nil then
          un = _n.target_hitgroup
          ;
        end
        ;
        local _n = ((un ~= nil) and tonumber(un)) or nil
        ;
        if _n ~= nil then
          return _n
        end
        ;
        if type(un) == "string" then
          local _n = string.lower(un)
          ;
          if _n == "head" then
            return 1
          end
          ;
          if _n == "chest" then
            return 2
          end
          ;
          if _n == "stomach" then
            return 3
          end
          ;
          if _n == "left arm" then
            return 4
          end
          ;
          if _n == "right arm" then
            return 5
          end
          ;
          if _n == "left leg" then
            return 6
          end
          ;
          if _n == "right leg" then
            return 7
          end
          ;
          if _n == "neck" then
            return 8
          end
          ;
        end
        ;
        return nil
      end
      ;
      local function _n(un)
        if un == nil then
          return "unknown"
        end
        ;
        return s[un] or tostring(un)
      end
      ;
      local function s(un, qn)
        if un == nil then
          return (qn and 0.2) or 0.35, true
        end
        ;
        if (un == 1) or (un == 8) then
          return 1, true
        end
        ;
        if un == 3 then
          return (qn and 0.55) or 0.78, true
        end
        ;
        if un == 2 then
          return (qn and 0.45) or 0.68, true
        end
        ;
        if (un == 6) or (un == 7) then
          return (qn and 0.42) or 0.62, true
        end
        ;
        if (un == 4) or (un == 5) then
          return (qn and 0.18) or 0.32, true
        end
        ;
        return (qn and 0.12) or 0.24, true
      end
      ;
      local function un(qn)
        if not c.ragebot.resolver:get() then
          return 
        end
        ;
        if (qn == nil) or (qn.id == nil) or (qn.target == nil) then
          return 
        end
        ;
        local kn = qn.target
        ;
        local In = Gn.players[kn]
        ;
        local Rn = (In and In.last_record) or nil
        ;
        Gn.shots[qn.id] = {
          target = kn,
          identity = ((In and In.identity) or bn(kn)),
          yaw = ((In and In.last_candidate) or 0),
          reason = ((In and In.last_reason) or "unknown"),
          hitgroup = Qn(qn),
          tick = (api.globals_tickcount)(),
          speed2d = ((Rn and Rn.speed2d) or 0),
          choked = ((Rn and Rn.choked) or 0),
        }
        ;
      end
      ;
      local function bn(qn)
        if (qn == nil) or (qn.id == nil) then
          return 
        end
        ;
        local kn = Gn.shots[qn.id]
        ;
        if kn == nil then
          return 
        end
        ;
        local In = Qn(qn) or kn.hitgroup
        ;
        local Rn, nn = s(In, true)
        ;
        if nn then
          U(kn.identity, kn.yaw, true, Rn)
          ;
        end
        ;
        local gn = Gn.players[kn.target]
        ;
        if gn ~= nil then
          gn.miss_streak = 0
          ;
          gn.last_miss_yaw = nil
          ;
          gn.last_miss_reason = nil
          ;
          gn.last_miss_hitgroup = nil
          ;
          if nn then
            Hn(gn, kn.yaw, true, Rn)
            ;
            yn(gn, kn.yaw, true, Rn)
            ;
            if Rn >= 0.85 then
              gn.hit_streak = mn((gn.hit_streak or 0) + 1, 8)
              ;
              gn.last_hit_yaw = kn.yaw
              ;
            else
              gn.hit_streak = 0
              ;
              gn.last_hit_yaw = nil
              ;
            end
            ;
          else
            gn.hit_streak = 0
            ;
            gn.last_hit_yaw = nil
            ;
          end
          ;
        end
        ;
        Tn(string.format("hit %s yaw %.1f %s via %s", tostring((api.entity_get_player_name)(kn.target) or kn.target), kn.yaw, _n(In), kn.reason))
        ;
        Gn.shots[qn.id] = nil
        ;
      end
      ;
      local function qn(kn)
        if (kn == nil) or (kn.id == nil) then
          return 
        end
        ;
        local In = Gn.shots[kn.id]
        ;
        if In == nil then
          return 
        end
        ;
        local Rn = tostring(kn.reason or "unknown")
        ;
        local nn = Qn(kn) or In.hitgroup
        ;
        local Qn, gn = s(nn, false)
        ;
        if V(Rn) and gn then
          U(In.identity, In.yaw, false, Qn)
          ;
          local U = Gn.players[In.target]
          ;
          if U ~= nil then
            U.miss_streak = mn((U.miss_streak or 0) + Qn, 8)
            ;
            U.hit_streak = 0
            ;
            U.last_hit_yaw = nil
            ;
            U.last_miss_yaw = In.yaw
            ;
            U.last_miss_tick = (api.globals_tickcount)()
            ;
            U.last_miss_reason = Rn
            ;
            U.last_miss_hitgroup = nn
            ;
            Hn(U, In.yaw, false, Qn)
            ;
            yn(U, In.yaw, false, Qn)
            ;
          end
          ;
          Tn(string.format("miss %s yaw %.1f %s reason %s", tostring((api.entity_get_player_name)(In.target) or In.target), In.yaw, _n(nn), Rn))
          ;
        end
        ;
        Gn.shots[kn.id] = nil
        ;
      end
      ;
      local function U()
        on()
        ;
        Gn.shots = {
        }
        ;
        for V, V in pairs(Gn.players) do
          V.records = {
          }
          ;
          V.records_by_tick = {
          }
          ;
          V.last_sim_tick = -1.0
          ;
          V.last_anim_update_time = nil
          ;
          V.approach_abs_yaw = nil
          ;
          V.miss_streak = 0
          ;
          V.hit_streak = 0
          ;
          V.last_hit_yaw = nil
          ;
          V.last_miss_yaw = nil
          ;
          V.last_miss_tick = 0
          ;
          V.last_miss_reason = nil
          ;
          V.last_miss_hitgroup = nil
          ;
        end
        ;
      end
      ;
      c.ragebot.resolver:set_callback(function()
        on()
        ;
        local V = c.ragebot.resolver:get()
        ;
        w.set_event_callback("net_update_end", y, V)
        ;
        w.set_event_callback("aim_fire", un, V)
        ;
        w.set_event_callback("aim_hit", bn, V)
        ;
        w.set_event_callback("aim_miss", qn, V)
        ;
        w.set_event_callback("round_start", U, V)
        ;
        w.set_event_callback("cs_game_disconnected", U, V)
        ;
        w.set_event_callback("shutdown", on, V)
        ;
      end)
      ;
    end
    ;
    do
      local y = "On hotkey"
      ;
      local U = "Always on"
      ;
      local V = false
      ;
      local function s(bn)
        return ((bn == 0) and "Always on") or ((bn == 1) and "On hotkey") or ((bn == 2) and "Toggle") or ((bn == 3) and "Off hotkey") or "Always on"
      end
      ;
      local function bn()
        local mn = (api.entity_get_local_player)()
        ;
        if not (api.entity_is_alive)(mn) then
          V = false
          ;
          return 
        end
        ;
        local Qn = vn.state()
        ;
        local _n = (api.entity_get_prop)((api.entity_get_player_weapon)(mn), "m_iItemDefinitionIndex")
        ;
        local mn = L.get_weapon_type(_n)
        ;
        c.ragebot.cond:get()
        ;
        local _n = c.ragebot.weapon:get()
        ;
        local un = false
        ;
        local qn = {
          ["Crouch+"] = c.ragebot.cond:get("Crouch+"),
          Crouch = c.ragebot.cond:get("Crouch"),
          ["Aerobic+"] = c.ragebot.cond:get("Aerobic+"),
          Aerobic = c.ragebot.cond:get("Aerobic"),
          Walking = c.ragebot.cond:get("Walking"),
          Moving = c.ragebot.cond:get("Running"),
          Standing = c.ragebot.cond:get("Standing"),
        }
        ;
        un = qn[Qn]
        ;
        local Qn = false
        ;
        for qn, qn in ipairs(_n) do
          if string.lower(qn) == mn then
            Qn = true
            ;
            break
            ;
          end
          ;
        end
        ;
        local mn = un and Qn
        ;
        if mn then
          if not V then
            local mn, mn = n.dt[1]:get_hotkey()
            ;
            local Qn, Qn = n.os[1]:get_hotkey()
            ;
            y = s(mn)
            ;
            U = s(Qn)
            ;
            n.dt[1]:set_hotkey("On hotkey")
            ;
            n.os[1]:set_hotkey("Always On")
            ;
            V = true
            ;
          end
          ;
        elseif V then
          n.dt[1]:set_hotkey(y)
          ;
          n.os[1]:set_hotkey(U)
          ;
          V = false
          ;
        end
        ;
      end
      ;
      local s = false
      ;
      local function mn()
        local Qn = c.ragebot.cond:get()
        ;
        local _n = c.ragebot.weapon:get()
        ;
        local un = (#Qn > 0) and (#_n > 0)
        ;
        if un ~= s then
          w.set_event_callback("setup_command", bn, un)
          ;
          s = un
          ;
          if (not un) and V then
            n.dt[1]:set_hotkey(y)
            ;
            n.os[1]:set_hotkey(U)
            ;
            V = false
            ;
          end
          ;
        end
        ;
      end
      ;
      c.ragebot.cond:set_callback(mn)
      ;
      c.ragebot.weapon:set_callback(mn)
      ;
    end
    ;
    local y = false
    ;
    local U = {
    }
    ;
    function U.is_enemy_visible(V, s)
      local bn = {
        (api.entity_get_origin)(V),
      }
      ;
      local mn = {
        (api.entity_get_origin)(s),
      }
      ;
      if (bn[1] == nil) or (mn[1] == nil) then
        return false
      end
      ;
      local s = (api.client_trace_bullet)(V, bn[1], bn[2], bn[3] + 16, mn[1], mn[2], mn[3] + 16)
      ;
      return s
    end
    ;
    function U.angle_math(V, s)
      local bn = (api.math_sin)((api.math_rad)(V))
      ;
      local mn = (api.math_cos)((api.math_rad)(V))
      ;
      local V = (api.math_sin)((api.math_rad)(s))
      ;
      local Qn = (api.math_cos)((api.math_rad)(s))
      ;
      return mn * Qn, mn * V, -bn
    end
    ;
    function U.paint()
      if not W.jumpstop_hotkey:get() then
        return 
      end
      ;
      if not (c.visuals.ui_main:get("Keybinds") and c.visuals.hotkey_item:get("Jump scout")) then
        (api.renderer_indicator)(230, 230, 230, 230, "JS")
        ;
      end
      ;
    end
    ;
    function U.setup(V)
      local s = (api.entity_get_local_player)()
      ;
      if (not s) or (not (api.entity_is_alive)(s)) then
        return 
      end
      ;
      local bn = (api.entity_get_player_weapon)(s)
      ;
      if (not bn) or ((api.entity_get_classname)(bn) ~= "CWeaponSSG08") then
        return 
      end
      ;
      local bn = (api.entity_get_prop)(s, "m_fFlags")
      ;
      y = I.band(bn, 1) == 0
      ;
      if not y then
        n.delay_shot:override()
        ;
        return 
      end
      ;
      if not W.jumpstop_hotkey:get() then
        n.delay_shot:override()
        ;
        return 
      end
      ;
      n.delay_shot:override(W.jumpstop_delay:get())
      ;
      local bn = (api.entity_get_prop)(s, "m_bIsScoped") == 1
      ;
      if not bn then
        return 
      end
      ;
      local bn = (api.client_current_threat)()
      ;
      if (not bn) or (not (api.entity_is_alive)(bn)) then
        return 
      end
      ;
      local mn = k((api.entity_get_prop)(s, "m_vecOrigin"))
      ;
      local Qn = k((api.entity_get_prop)(bn, "m_vecOrigin"))
      ;
      local _n = f(mn.x, mn.y, mn.z, Qn.x, Qn.y, Qn.z)
      ;
      if U.is_enemy_visible(s, bn) then
        if W.jumpstop_distance:get() > 350 then
          if _n >= W.jumpstop_distance:get() then
            return 
          end
          ;
        end
        ;
        local bn = k((api.entity_get_prop)(s, "m_vecVelocity"))
        ;
        local s = bn:length2d()
        ;
        if s < 5 then
          V.forwardmove = 0
          ;
          V.sidemove = 0
          ;
          return 
        end
        ;
        V.quick_stop = true
        ;
        local s = k(bn:angles())
        ;
        local bn = k((api.client_camera_angles)())
        ;
        s.y = bn.y - s.y
        ;
        local bn, mn = U.angle_math(s.x, s.y)
        ;
        local s = -cvar.cl_sidespeed:get_float()
        ;
        local Qn = s * bn
        ;
        local bn = s * mn
        ;
        V.in_speed = 1
        ;
        V.forwardmove = Qn
        ;
        V.sidemove = bn
        ;
      end
      ;
    end
    ;
    (api.client_set_event_callback)("setup_command", U.setup)
    ;
    (api.client_set_event_callback)("paint_ui", U.paint)
    ;
    do
      local U = true
      ;
      local function V(s)
        local bn = (c.ragebot.auto_tp_opt and c.ragebot.auto_tp_opt:get()) or {
        }
        ;
        if not bn then
          return false
        end
        ;
        for mn, mn in ipairs(bn) do
          if mn == s then
            return true
          end
          ;
        end
        ;
        return false
      end
      ;
      local function s()
        local bn = (api.entity_get_players)(true)
        ;
        if #bn == 0 then
          return false
        end
        ;
        for mn, mn in ipairs(bn) do
          local bn = (api.entity_get_esp_data)(mn)
          ;
          if bn and (not (api.entity_is_dormant)(mn)) then
            if I.band(bn.flags, I.lshift(1, 11)) ~= 0 then
              return true
            end
            ;
          end
          ;
        end
        ;
        return false
      end
      ;
      local function bn(mn)
        if not mn then
          return nil
        end
        ;
        local Qn = I.band((api.entity_get_prop)(mn, "m_iItemDefinitionIndex"), 65535)
        ;
        if not Qn then
          return nil
        end
        ;
        if Qn == 31 then
          return "Zeus"
        end
        ;
        local _n = (api.entity_get_classname)(mn)
        ;
        if (_n == "CKnife") or string.find(_n, "Knife") then
          return "Knife"
        end
        ;
        if Qn == 40 then
          return "Scout"
        end
        ;
        if (Qn == 1) or (Qn == 64) then
          return "Deagle"
        end
        ;
        if Qn == 9 then
          return "Awp"
        end
        ;
        local mn = {
          2,
          3,
          4,
          30,
          32,
          36,
          61,
          63,
        }
        ;
        for _n, _n in pairs(mn) do
          if Qn == _n then
            return "Pistols"
          end
          ;
        end
        ;
        return nil
      end
      ;
      local mn = {
        was_peeking = false,
        recharge_tick = 0,
      }
      ;
      local function Qn(_n)
        local un = (api.entity_get_local_player)()
        ;
        if not (api.entity_is_alive)(un) then
          mn.was_peeking = false
          ;
          return 
        end
        ;
        if not c.ragebot.auto_tp_hot:get() then
          U = false
          ;
          return 
        end
        ;
        if mn.recharge_tick > (api.globals_tickcount)() then
          return 
        end
        ;
        local qn = s()
        ;
        local s = false
        ;
        if V("Break") then
          if qn then
            s = true
            ;
          end
          ;
        elseif (not mn.was_peeking) and qn then
          s = true
          ;
        end
        ;
        if s then
          local s = true
          ;
          local kn = (api.entity_get_player_weapon)(un)
          ;
          local un = bn(kn)
          ;
          local bn = c.ragebot.auto_tp_wp:get()
          ;
          local kn = false
          ;
          if un then
            for In, In in ipairs(bn) do
              if In == un then
                kn = true
                ;
                break
                ;
              end
              ;
            end
            ;
          end
          ;
          if not kn then
            s = false
            ;
          end
          ;
          local bn = V("Ignore JumpScout")
          ;
          local V = W.jumpstop_hotkey:get()
          ;
          local un = false
          ;
          if V then
            if bn then
              un = true
              ;
            else
              s = false
              ;
            end
            ;
          end
          ;
          if (not un) and c.ragebot.auto_tp_air_check:get() then
            local V = vn.state()
            ;
            if (V ~= "Aerobic") and (V ~= "Aerobic+") then
              s = false
              ;
            end
            ;
          end
          ;
          if (not n.dt[1]:get()) and n.dt[1]:get_hotkey() then
            s = false
            ;
          end
          ;
          if s then
            _n.discharge_pending = true
            ;
            local V = c.ragebot.auto_tp_delay:get()
            ;
            mn.recharge_tick = (api.globals_tickcount)() + V
            ;
          end
          ;
        end
        ;
        mn.was_peeking = qn
        ;
      end
      ;
      local function V()
        if not c.ragebot.auto_tp_hot:get() then
          return 
        end
        ;
        local s = (api.entity_get_local_player)()
        ;
        if not (api.entity_is_alive)(s) then
          return 
        end
        ;
        if mn.recharge_tick > 0 then
          if (api.globals_tickcount)() < mn.recharge_tick then
            if n.dt[1]:get() then
              n.dt[1]:override(false)
              ;
            end
            ;
          else
            if not n.dt[1]:get() then
              n.dt[1]:override(true)
              ;
            end
            ;
            mn.recharge_tick = 0
            ;
          end
          ;
        end
        ;
      end
      ;
      local function s()
        if not (c.ragebot.auto_tp_hot:get() and (api.entity_is_alive)((api.entity_get_local_player)())) then
          return 
        end
        ;
        if not (c.visuals.ui_main:get("Keybinds") and c.visuals.hotkey_item:get("Automatic teleport")) then
          (api.renderer_indicator)(230, 230, 230, 230, "AT")
          ;
        end
        ;
      end
      ;
      w.set_event_callback("paint_ui", s, U)
      ;
      w.set_event_callback("setup_command", Qn, U)
      ;
      w.set_event_callback("net_update_end", V, U)
      ;
    end
    ;
    local U = {
    }
    ;
    do
      local V = true
      ;
      function U.on_setup_command()
        local s = c.ragebot.magic_key:get()
        ;
        local bn = c.ragebot.magic_hitbox:get()
        ;
        if (bn == nil) or (#bn == 0) then
          return 
        end
        ;
        if s then
          n.target_hitbox:override(bn)
          ;
          n.multi_point:override(bn)
          ;
          n.unsafe_box:override(" ")
          ;
          V = true
          ;
        else
          n.target_hitbox:override()
          ;
          n.multi_point:override()
          ;
          n.unsafe_box:override()
          ;
          V = false
          ;
        end
        ;
      end
      ;
      function U.paint()
        local s = (api.entity_get_local_player)()
        ;
        if not (c.ragebot.magic_key:get() and (api.entity_is_alive)(s)) then
          return 
        end
        ;
        if not (c.visuals.ui_main:get("Keybinds") and c.visuals.hotkey_item:get("Magic key")) then
          (api.renderer_indicator)(230, 230, 230, 230, "MK")
          ;
        end
        ;
      end
      ;
      w.set_event_callback("paint_ui", U.paint, V)
      ;
      w.set_event_callback("setup_command", U.on_setup_command, V)
      ;
    end
    ;
    local U = false
    ;
    local V = false
    ;
    do
      local function s()
        V = false
        ;
        local bn = (api.entity_get_local_player)()
        ;
        if not (api.entity_is_alive)(bn) then
          return 
        end
        ;
        local mn = (api.client_current_threat)()
        ;
        if not mn then
          return 
        end
        ;
        local Qn = (api.entity_get_player_weapon)(bn)
        ;
        if not Qn then
          return 
        end
        ;
        local _n = (api.entity_get_prop)(Qn, "m_iItemDefinitionIndex")
        ;
        local Qn = L.get_weapon_type(_n)
        ;
        local _n = c.ragebot.noscope_hit:get()
        ;
        local un = false
        ;
        if Qn then
          local qn = {
            scout = c.ragebot.noscope_wp:get("Scout"),
            awp = c.ragebot.noscope_wp:get("AWP"),
            auto = c.ragebot.noscope_wp:get("Auto"),
          }
          ;
          un = qn[Qn]
          ;
        end
        ;
        local Qn = k((api.entity_get_prop)(bn, "m_vecOrigin"))
        ;
        local bn = k((api.entity_get_prop)(mn, "m_vecOrigin"))
        ;
        local mn = f(Qn.x, Qn.y, Qn.z, bn.x, bn.y, bn.z)
        ;
        if un then
          if mn <= (c.ragebot.noscope_dist:get() * 10) then
            n.auto_scop:override(false)
            ;
            if (_n > 0) and (not U) then
              n.hitchance:override(_n)
              ;
              V = true
              ;
            end
            ;
          else
            n.auto_scop:override()
            ;
          end
          ;
        else
          n.auto_scop:override()
          ;
        end
        ;
      end
      ;
      (api.client_set_event_callback)("setup_command", s)
      ;
    end
    ;
    do
      local f = {
        POINTS_AMOUNT = 4,
        STEP_DISTANCE = 22,
        MAX_STEP_HEIGHT = 18,
        RETURN_THRESHOLD = 0.15,
        VELOCITY_TOLERANCE = 1.011,
        ESP_ALPHA_THRESHOLD = 0.75,
        DAMAGE_MULTIPLIER_HEAD = 4,
        VISUAL_FADE_SPEED = 0.045,
        POSITION_LERP_SPEED = 0.02,
        TRACE_MASK = 33636363,
        GROUND_TRACE_DEPTH = 240,
        HORIZONTAL_CHECK_OFFSETS = {
          0,
          8,
          -8.0,
        },
        r8 = 3,
        BACKTRACK_REDUCE = 0.4,
        PEEKING_ESP_FLAG = I.lshift(1, 11),
        SAFE_DAMAGE_MARGIN = 6,
        PEEK_LOST_GRACE = 0.16,
        PEEK_SHOT_TIMEOUT = 0.72,
      }
      ;
      local s = {
        aggressive = {
          max_peeking_enemies = nil,
          require_lethal = false,
          require_safe_position = false,
          safe_hc_floor = 0,
          extra_delay = 0,
          max_incoming_damage_frac = 1,
          max_total_incoming_damage_frac = 1,
          max_threatening_enemies = 16,
        },
        balanced = {
          max_peeking_enemies = 2,
          require_lethal = false,
          require_safe_position = false,
          safe_hc_floor = 0,
          extra_delay = 0.02,
          max_incoming_damage_frac = 0.92,
          max_total_incoming_damage_frac = 1,
          max_threatening_enemies = 2,
        },
        safe = {
          max_peeking_enemies = 2,
          require_lethal = true,
          require_safe_position = true,
          safe_hc_floor = 72,
          extra_delay = 0.05,
          max_incoming_damage_frac = 0.55,
          max_total_incoming_damage_frac = 0.8,
          max_threatening_enemies = 1,
        },
      }
      ;
      local bn = {
        to_pairs = {
          vector = {
            "x",
            "y",
            "z",
          },
          imcolor = {
            "r",
            "g",
            "b",
            "a",
          },
        },
        get_type = function(mn, mn)
          local Qn = type(mn)
          ;
          if (Qn == "cdata") and mn.x and mn.y and mn.z then
            return "vector"
          elseif (Qn == "cdata") and mn.r and mn.g and mn.b and mn.a then
            return "imcolor"
          elseif (Qn == "userdata") and mn.__type then
            return string.lower(mn.__type.name)
          end
          ;
          return Qn
        end,
        copy_tables = function(mn, Qn, _n, un)
          un = un or _n
          ;
          local qn = getmetatable(_n)
          ;
          if qn and (getmetatable(Qn) == nil) then
            setmetatable(Qn, qn)
            ;
          end
          ;
          for qn, kn in pairs(_n) do
            if type(kn) == "table" then
              Qn[qn] = mn:copy_tables({
              }, kn, un[qn])
              ;
            else
              local mn = un[qn]
              ;
              if type(mn) == "boolean" then
                mn = (mn and 1) or 0
                ;
              end
              ;
              Qn[qn] = mn
              ;
            end
            ;
          end
          ;
          return Qn
        end,
        resolve = function(mn, mn, Qn, _n, un, qn)
          if type(_n) == "boolean" then
            _n = (_n and 1) or 0
            ;
          end
          ;
          if type(Qn) == "boolean" then
            Qn = (Qn and 1) or 0
            ;
          end
          ;
          local kn = mn(un, Qn, _n - Qn, qn)
          ;
          if type(_n) == "number" then
            if (api.math_abs)(_n - kn) <= 0.001 then
              return _n
            else
              local mn = kn % 1
              ;
              if mn < 0.0001 then
                return (api.math_floor)(kn)
              elseif mn > 0.9999 then
                return (api.math_ceil)(kn)
              end
              ;
            end
            ;
          end
          ;
          return kn
        end,
        perform_easing = function(mn, Qn, _n, un, qn, kn, In)
          if mn.to_pairs[Qn] then
            for Rn, Rn in ipairs(mn.to_pairs[Qn]) do
              un[Rn] = mn:perform_easing(type(un[Rn]), _n, un[Rn], qn[Rn], kn, In)
              ;
            end
            ;
            return un
          end
          ;
          if Qn == "table" then
            for Qn, Rn in pairs(qn) do
              un[Qn] = un[Qn] or Rn
              ;
              un[Qn] = mn:perform_easing(type(Rn), _n, un[Qn], Rn, kn, In)
              ;
            end
            ;
            return un
          end
          ;
          return mn:resolve(_n, un, qn, kn, In)
        end,
        new = function(mn, Qn, _n)
          if type(Qn) == "boolean" then
            Qn = (Qn and 1) or 0
            ;
          end
          ;
          local un = {
            value = (Qn or 0),
            easing = (_n or function(Qn, _n, qn, kn)
              return ((qn * Qn) / kn) + _n
            end),
          }
          ;
          local Qn = {
            update = function(_n, _n, qn, kn)
              if type(qn) == "boolean" then
                qn = (qn and 1) or 0
                ;
              end
              ;
              local In = (api.globals_absoluteframetime)()
              ;
              _n = _n or 0.15
              ;
              local Rn = mn:get_type(qn)
              ;
              local nn = mn:get_type(un.value)
              ;
              assert(Rn == nn, string.format("type mismatch. expected %s (received %s)", nn, Rn))
              ;
              if un.value == qn then
                return qn
              end
              ;
              if (In <= 0) or (In >= _n) then
                if (nn == "imcolor") or (nn == "vector") then
                  un.value = qn:clone()
                  ;
                elseif nn == "table" then
                  mn:copy_tables(un.value, qn)
                  ;
                else
                  un.value = qn
                  ;
                end
                ;
              else
                kn = kn or un.easing
                ;
                un.value = mn:perform_easing(nn, kn, un.value, qn, In, _n)
                ;
              end
              ;
              return un.value
            end,
          }
          ;
          return setmetatable(Qn, {
            __metatable = false,
            __call = Qn.update,
            __index = un,
          })
        end,
        new_interp = function(mn, mn)
          return setmetatable({
            previous = (mn or 0),
          }, {
            __call = function(mn, Qn, _n)
              _n = _n or 1
              ;
              local un = (api.globals_tickinterval)()
              ;
              if un == 0 then
                return mn.previous
              end
              ;
              local qn = (api.globals_absoluteframetime)()
              ;
              local kn = (api.math_min)(un * _n, qn) / un
              ;
              local _n = Qn - mn.previous
              ;
              if (api.math_abs)(_n) > 0 then
                mn.previous = mn.previous + (kn * _n)
                ;
              else
                mn.previous = Qn
                ;
              end
              ;
              if (mn.previous % 1) < 0.0001 then
                mn.previous = 0
                ;
              end
              ;
              return mn.previous
            end,
          })
        end,
      }
      ;
      local mn = {
        extend_vector = function(Qn, _n, un)
          local qn = (un * math.pi) / 180
          ;
          return k(Qn.x + ((api.math_cos)(qn) * _n), Qn.y + ((api.math_sin)(qn) * _n), Qn.z)
        end,
        extrapolate_position = function(Qn, _n, un, qn)
          local kn = (api.globals_tickinterval)()
          ;
          local In = cvar.sv_gravity:get_float() * kn * f.BACKTRACK_REDUCE
          ;
          local Rn = cvar.sv_jump_impulse:get_float() * kn
          ;
          local Rn = k((api.entity_get_prop)(Qn, "m_vecVelocity"))
          ;
          local nn = _n
          ;
          local _n = I.band((api.entity_get_prop)(Qn, "m_fFlags") or 0, 1) == 0
          ;
          for gn = 1, un do
            local un = nn
            ;
            local gn = Rn.z + ((_n and -In) or 0)
            ;
            nn = k(nn.x + (((qn and -Rn.x) or Rn.x) * kn), nn.y + (((qn and -Rn.y) or Rn.y) * kn), nn.z + (((qn and -gn) or gn) * kn))
            ;
            local _n = (api.client_trace_line)(Qn, un.x, un.y, un.z, nn.x, nn.y, nn.z)
            ;
            if _n <= 0.99 then
              return un
            end
            ;
          end
          ;
          return nn
        end,
        set_movement = function(Qn, _n, un)
          local qn = k((api.entity_get_origin)(un))
          ;
          local un = k(qn:to(_n):angles()).y
          ;
          Qn.in_forward = 1
          ;
          Qn.in_back = 0
          ;
          Qn.in_moveleft = 0
          ;
          Qn.in_moveright = 0
          ;
          Qn.in_speed = 0
          ;
          Qn.forwardmove = 800
          ;
          Qn.sidemove = 0
          ;
          Qn.move_yaw = un
          ;
        end,
        colored_text = function(Qn, _n)
          return string.format("\007%02x%02x%02x%02x%s", (api.math_floor)(_n[1]), (api.math_floor)(_n[2]), (api.math_floor)(_n[3]), (api.math_floor)(_n[4]), Qn)
        end,
        gradient_text = function(Qn, _n, un, qn, kn)
          un = un or _n
          ;
          qn = (api.math_max)(0, (api.math_min)(1, qn))
          ;
          if qn == 0 then
            return common.colored_text(Qn, un)
          end
          ;
          if qn == 1 then
            return common.colored_text(Qn, _n)
          end
          ;
          local In = #Qn
          ;
          local Rn = {
          }
          ;
          for nn = 1, In do
            local gn = (kn and (((1 - qn) - ((In - nn) / (In - 1))) + (1 - qn))) or ((nn - (qn * In)) / In)
            ;
            gn = (api.math_max)(0, (api.math_min)(1, gn))
            ;
            local qn = {
              bn.lerp(_n[1], un[1], gn),
              bn.lerp(_n[2], un[2], gn),
              bn.lerp(_n[3], un[3], gn),
              bn.lerp(_n[4], un[4], gn),
            }
            ;
            Rn[nn] = common.colored_text(Qn:sub(nn, nn), qn)
            ;
          end
          ;
          return table.concat(Rn)
        end,
      }
      ;
      local Qn = {
        active = false,
        charged = false,
        disabled = false,
        doubletap = {
        },
        hideshots = {
        },
        defensive = {
        },
      }
      ;
      Qn.defensive = {
        active = false,
        active_until = 0,
        ticks_from_activation = 0,
        disabled = false,
        forced = false,
        hold_ticks = 4,
        reset = function(_n)
          _n.active = false
          ;
          _n.active_until = 0
          ;
          _n.ticks_from_activation = 0
          ;
          _n.disabled = false
          ;
          _n.forced = false
          ;
        end,
        disable = function(_n)
          _n.disabled = true
          ;
        end,
        force = function(_n, un)
          local qn = (api.globals_tickcount)()
          ;
          _n.active_until = (api.math_max)(_n.active_until, qn + _n.hold_ticks)
          ;
          _n.active = true
          ;
          _n.forced = true
          ;
          if un then
            un.force_defensive = true
            ;
          end
          ;
        end,
        on_setup_command = function(_n, un)
          if not Qn.charged then
            _n:reset()
            ;
            return 
          end
          ;
          if _n.disabled then
            _n.disabled = false
            ;
          end
          ;
          if _n.forced then
            un.force_defensive = true
            ;
          end
          ;
          local un = (api.globals_tickcount)()
          ;
          _n.active = _n.active_until > un
          ;
          if _n.active then
            _n.ticks_from_activation = _n.hold_ticks - (_n.active_until - un)
            ;
          else
            _n.ticks_from_activation = 0
            ;
            _n.forced = false
            ;
          end
          ;
        end,
      }
      ;
      Qn.doubletap = {
        active = false,
        charged = false,
        disabled = false,
        forced_discharge = false,
        restore_flag = false,
        reset = function(_n)
          _n.active = false
          ;
          _n.charged = false
          ;
          _n.disabled = false
          ;
          _n.forced_discharge = false
          ;
        end,
        restore = function()
          if n.dt and n.dt[1] then
            n.dt[1]:override()
            ;
          end
          ;
        end,
        disable = function(_n)
          if n.dt and n.dt[1] then
            n.dt[1]:override(false)
            ;
          end
          ;
          _n.disabled = true
          ;
        end,
        force_discharge = function(_n, un)
          if un then
            un.discharge_pending = true
            ;
          end
          ;
          _n.forced_discharge = true
          ;
        end,
        on_setup_command = function(_n, un)
          if _n.disabled then
            _n:reset()
            ;
            _n.restore_flag = true
            ;
            return 
          end
          ;
          if _n.restore_flag then
            _n.restore_flag = false
            ;
            _n:restore()
            ;
          end
          ;
          if _n.forced_discharge then
            _n.forced_discharge = false
            ;
            un.discharge_pending = true
            ;
          end
          ;
          if (not n.dt) or (not n.dt[1]) or (not n.dt[1]:get()) or (not n.dt[1]:get_hotkey()) then
            _n:reset()
            ;
            return 
          end
          ;
          _n.active = true
          ;
          _n.charged = Qn.charged
          ;
        end,
      }
      ;
      Qn.hideshots = {
        active = false,
        charged = false,
        disabled = false,
        restore_flag = false,
        reset = function(_n)
          _n.active = false
          ;
          _n.charged = false
          ;
          _n.disabled = false
          ;
        end,
        restore = function()
          if n.os and n.os[1] then
            n.os[1]:override()
            ;
          end
          ;
        end,
        disable = function(_n)
          if n.os and n.os[1] then
            n.os[1]:override(false)
            ;
          end
          ;
          _n.disabled = true
          ;
        end,
        on_setup_command = function(_n)
          if _n.disabled then
            _n:reset()
            ;
            _n.restore_flag = true
            ;
            return 
          end
          ;
          if _n.restore_flag then
            _n.restore_flag = false
            ;
            _n:restore()
            ;
          end
          ;
          if (not n.os) or (not n.os[1]) or (not n.os[1]:get()) or (not n.os[1]:get_hotkey()) then
            _n:reset()
            ;
            return 
          end
          ;
          _n.active = true
          ;
          _n.charged = Qn.charged
          ;
        end,
      }
      ;
      function Qn:reset()
        self.active = false
        ;
        self.charged = false
        ;
        self.disabled = false
        ;
        self.doubletap:reset()
        ;
        self.hideshots:reset()
        ;
        self.defensive:reset()
        ;
      end
      ;
      function Qn.restore()
        if n.dt and n.dt[1] then
          n.dt[1]:override()
          ;
        end
        ;
        if n.os and n.os[1] then
          n.os[1]:override()
          ;
        end
        ;
      end
      ;
      function Qn:disable()
        if n.dt and n.dt[1] then
          n.dt[1]:override(false)
          ;
        end
        ;
        if n.os and n.os[1] then
          n.os[1]:override(false)
          ;
        end
        ;
        self.disabled = true
        ;
      end
      ;
      function Qn:detect()
        local _n = (api.entity_get_local_player)()
        ;
        if not _n then
          return 
        end
        ;
        local un = (api.entity_get_prop)(_n, "m_nTickBase")
        ;
        if not un then
          return 
        end
        ;
        local _n = (api.globals_tickcount)()
        ;
        local qn = (api.client_latency)()
        ;
        local kn = (api.globals_tickinterval)()
        ;
        local In = ((un - _n) - 3) - ((qn * 0.4) / kn)
        ;
        local _n = -15.0 + (((n.dt_fakelag and n.dt_fakelag:get()) or 1) - 1) + 5
        ;
        self.charged = In <= _n
        ;
      end
      ;
      function Qn:on_setup_command(_n)
        if self.disabled then
          self:reset()
          ;
          return 
        end
        ;
        self:detect()
        ;
        self.doubletap:on_setup_command(_n)
        ;
        self.hideshots:on_setup_command()
        ;
        self.defensive:on_setup_command(_n)
        ;
        self.active = self.doubletap.active or self.hideshots.active
        ;
      end
      ;
      local _n = {
        Head = {
          0,
        },
        Chest = {
          4,
          5,
          6,
        },
        Stomach = {
          2,
          3,
        },
        Arms = {
          13,
          14,
          15,
          16,
          17,
          18,
        },
        Legs = {
          7,
          8,
          9,
          10,
        },
        Feet = {
          11,
          12,
        },
      }
      ;
      local un = {
        0,
        5,
        2,
        15,
        17,
        9,
        10,
      }
      ;
      local qn = {
      }
      ;
      local kn = {
        targeting = false,
        returning = false,
        should_return = false,
        teleport = false,
        disable_exploit = false,
        current_mode = "balanced",
        current_target = nil,
        last_valid_target = nil,
        target_switch_time = 0,
        fixed_hitchance = nil,
        fixed_min_damage = nil,
        hotkeys = {
          main = false,
          force_baim = false,
        },
        cache = {
          positions = {
          },
          middle_pos = k(),
          last_returning_time = 0,
          active_point_index = 0,
          last_active_point = nil,
          current_target = nil,
          last_shot_time = 0,
          target_first_seen_time = 0,
          delay_target = nil,
          peek_started_time = 0,
          target_lost_time = 0,
          pending_shot = false,
          shot_fired = false,
        },
        visual = {
          values = {
            global_alpha = bn:new(0),
            pos = {
            },
            alpha = {
            },
          },
          active = false,
        },
      }
      ;
      local function In()
        kn.cache.pending_shot = false
        ;
        kn.cache.shot_fired = false
        ;
        kn.cache.peek_started_time = 0
        ;
        kn.cache.target_lost_time = 0
        ;
        kn.cache.last_active_point = nil
        ;
      end
      ;
      local function Rn(nn)
        local gn = (c.ragebot and c.ragebot.ai_hitbox:get()) or {
        }
        ;
        if #gn == 0 then
          gn = {
            "Head",
            "Chest",
            "Stomach",
          }
          ;
        end
        ;
        local Gn = (nn and {
          "Head",
          "Arms",
          "Legs",
          "Feet",
        }) or {
        }
        ;
        local Fn = {
        }
        ;
        for yn, yn in ipairs(gn) do
          if nn and L.table_contains(Gn, yn) then
            goto A
            ;
          end
          ;
          do
            local nn = _n[yn]
            ;
            if nn then
              for _n, _n in ipairs(nn) do
                if L.table_contains(un, _n) then
                  table.insert(Fn, _n)
                  ;
                end
                ;
              end
              ;
            end
            ;
          end
          ;
          ::A::
          ;
        end
        ;
        qn = Fn
        ;
      end
      ;
      local function _n(un, nn, gn, Gn, Gn, Gn)
        local Fn = (api.client_trace_line)(un, nn.x, nn.y, nn.z, gn.x, gn.y, gn.z, Gn)
        ;
        local un = nn + ((gn - nn) * Fn)
        ;
        return {
          end_pos = un,
          fraction = Fn,
        }
      end
      ;
      local function un(nn, gn, Gn, Fn, yn, Tn, Mn, wn, on)
        local Yn = (Gn and (Gn - Mn)) or gn
        ;
        local Gn = mn.extend_vector(Yn, ((Tn == 0) and 0) or yn, Fn)
        ;
        local yn = _n(nn, Yn, Yn + k(0, 0, f.MAX_STEP_HEIGHT), wn, on, f.TRACE_MASK)
        ;
        if yn.fraction <= 0.01 then
          return false
        end
        ;
        local Tn = yn.end_pos.z
        ;
        local yn = 1
        ;
        for Dn, Dn in ipairs(f.HORIZONTAL_CHECK_OFFSETS) do
          local fn = (Fn * math.pi) / 180
          ;
          local Fn = fn + (math.pi / 2)
          ;
          local fn = k((api.math_cos)(Fn) * Dn, (api.math_sin)(Fn) * Dn, 0)
          ;
          local Fn = (api.client_trace_line)(nn, Yn.x + fn.x, Yn.y + fn.y, Tn, Gn.x + fn.x, Gn.y + fn.y, Tn, f.TRACE_MASK)
          ;
          if Fn < yn then
            yn = Fn
            ;
          end
          ;
          if yn <= 0.01 then
            return false
          end
          ;
        end
        ;
        if yn < 0.97 then
          return false
        end
        ;
        local Fn = gn.z - f.GROUND_TRACE_DEPTH
        ;
        local gn = _n(nn, k(Gn.x, Gn.y, Tn), k(Gn.x, Gn.y, Fn), wn, on, f.TRACE_MASK)
        ;
        if gn.fraction <= 0.01 then
          return false
        end
        ;
        local _n = gn.end_pos.z
        ;
        return k(Gn.x, Gn.y, _n) + Mn
      end
      ;
      local function _n(nn, gn, Gn, Fn, yn)
        local Tn = k((api.entity_get_prop)(nn, "m_vecViewOffset"))
        ;
        local Mn = k((api.entity_get_prop)(nn, "m_vecMins"))
        ;
        local wn = k((api.entity_get_prop)(nn, "m_vecMaxs"))
        ;
        local on = {
        }
        ;
        on[0] = un(nn, gn, nil, 0, yn, 0, Tn, Mn, wn)
        ;
        for Yn = 1, Fn do
          local Fn = (((Yn % 2) == 0) and (Gn - 90)) or (Gn + 90)
          ;
          local Gn = ((Yn <= 2) and 0) or (Yn - 2)
          ;
          local Dn = on[Gn]
          ;
          if not Dn then
            on[Yn] = false
            ;
            goto j
            ;
          end
          ;
          do
            local Gn = un(nn, gn, Dn, Fn, yn, Yn, Tn, Mn, wn)
            ;
            if (not Gn) or ((api.math_abs)(Dn.z - Gn.z) > f.MAX_STEP_HEIGHT) then
              on[Yn] = false
              ;
            else
              on[Yn] = Gn
              ;
            end
            ;
          end
          ;
          ::j::
          ;
        end
        ;
        return on
      end
      ;
      local function un(nn, gn)
        if (not nn) or (not gn) then
          return false
        end
        ;
        local Gn = (api.entity_get_prop)(nn, "m_flNextAttack") or 0
        ;
        local nn = (api.entity_get_prop)(gn, "m_flNextPrimaryAttack") or 0
        ;
        local Fn = (api.entity_get_prop)(gn, "m_iClip1") or 0
        ;
        local gn = (api.globals_curtime)()
        ;
        if ((api.math_max)(0, Gn, nn) > gn) or (Fn <= 0) then
          return false
        end
        ;
        return true
      end
      ;
      local nn = {
        CWeaponSSG08 = true,
        CWeaponAWP = true,
        CWeaponG3SG1 = true,
        CWeaponSCAR20 = true,
      }
      ;
      local function gn(Gn)
        local Fn, yn, Tn = (api.entity_get_prop)(Gn, "m_vecOrigin")
        ;
        local Mn, wn, on = (api.entity_get_prop)(Gn, "m_vecViewOffset")
        ;
        if (Fn == nil) or (Mn == nil) then
          return nil
        end
        ;
        return k(Fn + Mn, yn + wn, Tn + on)
      end
      ;
      local function Gn()
        local Fn = (api.entity_get_players)(true)
        ;
        local yn = 0
        ;
        for Tn = 1, #Fn do
          local Mn = Fn[Tn]
          ;
          if Mn and (api.entity_is_alive)(Mn) and (not (api.entity_is_dormant)(Mn)) then
            local Fn = (api.entity_get_esp_data)(Mn)
            ;
            if Fn and (I.band(Fn.flags or 0, f.PEEKING_ESP_FLAG) ~= 0) then
              yn = yn + 1
              ;
            end
            ;
          end
          ;
        end
        ;
        return yn
      end
      ;
      local function Fn(yn, Tn)
        if (not yn) or (not Tn) or (not (api.entity_is_alive)(yn)) or (api.entity_is_dormant)(yn) then
          return 0
        end
        ;
        local Mn = (api.entity_get_player_weapon)(yn)
        ;
        if (not Mn) or (not un(yn, Mn)) then
          return 0
        end
        ;
        local Mn = gn(yn)
        ;
        if not Mn then
          return 0
        end
        ;
        local gn = 0
        ;
        local wn = {
          0,
          -20.0,
          -38.0,
        }
        ;
        for on = 1, #wn do
          local Yn, Yn = (api.client_trace_bullet)(yn, Mn.x, Mn.y, Mn.z, Tn.x, Tn.y, Tn.z + wn[on], false)
          ;
          if Yn and (Yn > gn) then
            gn = Yn
            ;
          end
          ;
        end
        ;
        return gn
      end
      ;
      local function gn(yn, Tn, Mn)
        local wn = (api.entity_get_prop)(yn, "m_iHealth") or 100
        ;
        if wn <= 0 then
          return false
        end
        ;
        local yn = (api.entity_get_players)(true)
        ;
        local on = 0
        ;
        local Yn = 0
        ;
        local Dn = 0
        ;
        for fn = 1, #yn do
          local Hn = yn[fn]
          ;
          if Hn and (api.entity_is_alive)(Hn) and (not (api.entity_is_dormant)(Hn)) then
            local yn = (api.entity_get_esp_data)(Hn)
            ;
            if yn and ((yn.alpha or 0) >= f.ESP_ALPHA_THRESHOLD) then
              local yn = Fn(Hn, Tn)
              ;
              if yn > 0 then
                on = on + 1
                ;
                Yn = (api.math_max)(Yn, yn)
                ;
                Dn = Dn + yn
                ;
              end
              ;
            end
            ;
          end
          ;
        end
        ;
        if on > (Mn.max_threatening_enemies or 99) then
          return false
        end
        ;
        if Yn >= (wn - f.SAFE_DAMAGE_MARGIN) then
          return false
        end
        ;
        if Yn > (wn * (Mn.max_incoming_damage_frac or 1)) then
          return false
        end
        ;
        if Dn > (wn * (Mn.max_total_incoming_damage_frac or 1)) then
          return false
        end
        ;
        return true
      end
      ;
      local function Fn(yn, Tn)
        if (not Tn) or (not (api.entity_is_alive)(Tn)) then
          return false
        end
        ;
        local Mn = (api.entity_get_player_weapon)(yn)
        ;
        if (not Mn) or (not un(yn, Mn)) then
          return false
        end
        ;
        if n.automatic_scope and (not n.automatic_scope:get()) then
          local wn = (api.entity_get_classname)(Mn)
          ;
          if nn[wn] and ((api.entity_get_prop)(yn, "m_bIsScoped") ~= 1) then
            return false
          end
          ;
        end
        ;
        if Qn.active and (not Qn.charged) then
          return false
        end
        ;
        if ((api.entity_get_prop)(yn, "m_flVelocityModifier") or 1) ~= 1 then
          return false
        end
        ;
        local nn = (api.entity_get_esp_data)(Tn)
        ;
        if (not nn) or ((nn.alpha or 0) < f.ESP_ALPHA_THRESHOLD) then
          return false
        end
        ;
        return true
      end
      ;
      local function nn(yn, Tn, Mn, wn, on)
        if (not yn) or (not Tn) then
          return false, "Invalid params"
        end
        ;
        local Yn = (api.entity_get_prop)(Tn, "m_iHealth") or 100
        ;
        local Dn = (c.ragebot and c.ragebot.ai_hit:get()) or 0
        ;
        local fn = (c.ragebot and c.ragebot.ai_dm:get()) or 0
        ;
        if kn.fixed_min_damage then
          fn = kn.fixed_min_damage
          ;
        end
        ;
        if kn.fixed_hitchance then
          Dn = kn.fixed_hitchance
          ;
        end
        ;
        if on.require_lethal then
          fn = (api.math_max)(fn, Yn)
          ;
        end
        ;
        if on.safe_hc_floor and (on.safe_hc_floor > 0) then
          Dn = (api.math_max)(Dn, on.safe_hc_floor)
          ;
        end
        ;
        if fn > 0 then
          local on = 0
          ;
          for Yn, Yn in ipairs(Mn) do
            local Hn = k((api.entity_hitbox_position)(Tn, Yn))
            ;
            local en, en = (api.client_trace_bullet)(wn, yn.x, yn.y, yn.z, Hn.x, Hn.y, Hn.z, Yn == 0)
            ;
            if en then
              if Yn == 0 then
                en = en * f.DAMAGE_MULTIPLIER_HEAD
                ;
              end
              ;
              on = (api.math_max)(on, en)
              ;
            end
            ;
          end
          ;
          if on < fn then
            return false, string.format("Damage: %d/%d", (api.math_floor)(on), fn)
          end
          ;
        end
        ;
        if Dn > 0 then
          local on = 0
          ;
          local Yn = #Mn
          ;
          for fn, fn in ipairs(Mn) do
            local Mn = k((api.entity_hitbox_position)(Tn, fn))
            ;
            local fn = (api.client_trace_bullet)(wn, yn.x, yn.y, yn.z, Mn.x, Mn.y, Mn.z, false)
            ;
            if fn == Tn then
              on = on + 1
              ;
            end
            ;
          end
          ;
          local yn = ((Yn > 0) and ((on / Yn) * 100)) or 0
          ;
          if yn < Dn then
            return false, string.format("Hitchance: %d%% < %d%%", (api.math_floor)(yn), Dn)
          end
          ;
        end
        ;
        return true, "Valid"
      end
      ;
      local function yn(Tn, Mn, wn, on, Yn)
        if (not wn) or (not (api.entity_is_alive)(wn)) then
          return nil, 0
        end
        ;
        local Dn = (api.entity_get_prop)(wn, "m_iHealth") or 100
        ;
        local fn = (n.minimum_damage and n.minimum_damage[1] and ((n.minimum_damage_override and n.minimum_damage_override[1]:get() and n.minimum_damage_override[1]:get_hotkey() and n.minimum_damage[1]:get()) or n.minimum_damage[1]:get())) or 0
        ;
        for Hn, en in ipairs(Tn) do
          if not en then
            goto x
            ;
          end
          ;
          do
            local Tn = nn(en, wn, on, Mn, Yn)
            ;
            if not Tn then
              goto x
              ;
            end
            ;
            for nn, nn in ipairs(on) do
              local Tn = k((api.entity_hitbox_position)(wn, nn))
              ;
              local wn, wn = (api.client_trace_bullet)(Mn, en.x, en.y, en.z, Tn.x, Tn.y, Tn.z, nn == 0)
              ;
              if wn then
                if nn == 0 then
                  wn = wn * f.DAMAGE_MULTIPLIER_HEAD
                  ;
                end
                ;
                if wn >= (api.math_min)(fn, Dn) then
                  kn.cache.last_shot_time = (api.globals_curtime)()
                  ;
                  return en, Hn
                end
                ;
              end
              ;
            end
            ;
          end
          ;
          ::x::
          ;
        end
        ;
        return nil, 0
      end
      ;
      local function nn(Tn)
        local Mn = (api.entity_get_player_weapon)(Tn)
        ;
        local Tn = (api.entity_get_prop)(Mn, "m_iItemDefinitionIndex")
        ;
        local Mn = L.get_weapon_type(Tn)
        ;
        local Tn = c.ragebot.ai_weapon:get()
        ;
        local wn = #Tn > 0
        ;
        local on = false
        ;
        local Yn = nil
        ;
        for Dn, Dn in ipairs(Tn) do
          if string.lower(Dn) == Mn then
            on = true
            ;
            Yn = Dn
            ;
            break
            ;
          end
          ;
        end
        ;
        if wn then
          return on, Yn
        else
          return true
        end
        ;
      end
      ;
      local function Tn(Mn)
        local wn = (api.entity_get_player_weapon)(Mn)
        ;
        if (not wn) or (not un(Mn, wn)) then
          return false
        end
        ;
        return true
      end
      ;
      local function Mn(wn)
        local on = c.ragebot and c.ragebot.ai:get() and c.ragebot.ai_hotkey:get()
        ;
        local Yn = (c.ragebot and c.ragebot.ai_risk_mode and c.ragebot.ai_risk_mode:get()) or "Balanced"
        ;
        kn.current_mode = string.lower(Yn or "balanced")
        ;
        if not s[kn.current_mode] then
          kn.current_mode = "balanced"
          ;
        end
        ;
        local Yn = s[kn.current_mode]
        ;
        if on and (not kn.hotkeys.main) then
          local s = (api.entity_get_local_player)()
          ;
          if s then
            kn.cache.middle_pos = mn.extrapolate_position(s, k((api.entity_get_origin)(s)), 13, true)
            ;
            kn.hotkeys.main = true
            ;
            Rn(false)
            ;
            In()
            ;
            kn.fixed_hitchance = (c.ragebot and c.ragebot.ai_hit:get()) or 0
            ;
            kn.fixed_min_damage = (c.ragebot and c.ragebot.ai_dm:get()) or 0
            ;
          end
          ;
        elseif (not on) and kn.hotkeys.main then
          kn.cache.target_first_seen_time = 0
          ;
          kn.cache.delay_target = nil
          ;
          kn.fixed_hitchance = nil
          ;
          kn.fixed_min_damage = nil
          ;
          In()
          ;
          if n.autopeek and n.autopeek[1] then
            n.autopeek[1]:override()
            ;
          end
          ;
          if n.quickpeek_mode then
            n.quickpeek_mode:override()
            ;
          end
          ;
          Qn:restore()
          ;
          kn.hotkeys.main = false
          ;
        end
        ;
        local s = n.forcebaim and n.forcebaim:get()
        ;
        if s ~= kn.hotkeys.force_baim then
          Rn(s)
          ;
          kn.hotkeys.force_baim = s
          ;
        end
        ;
        if not on then
          kn.targeting = false
          ;
          kn.returning = false
          ;
          kn.should_return = false
          ;
          kn.teleport = false
          ;
          kn.disable_exploit = false
          ;
          kn.visual.active = false
          ;
          In()
          ;
          return 
        end
        ;
        local s = (api.entity_get_local_player)()
        ;
        if (not s) or (not (api.entity_is_alive)(s)) then
          return 
        end
        ;
        local Rn = nn(s)
        ;
        local nn = k((api.entity_get_origin)(s))
        ;
        local on = k((api.entity_get_prop)(s, "m_vecVelocity")):length2d()
        ;
        local Dn = I.band((api.entity_get_prop)(s, "m_fFlags") or 0, 1) == 1
        ;
        local fn = (wn.in_forward == 1) or (wn.in_back == 1) or (wn.in_moveleft == 1) or (wn.in_moveright == 1) or (wn.in_jump == 1)
        ;
        local Hn = (not Dn) or fn
        ;
        local Dn = kn.cache.middle_pos:dist2d(nn)
        ;
        if ((not kn.targeting) and (not kn.returning)) or ((Dn > f.RETURN_THRESHOLD) and (on < 1.011)) then
          kn.cache.middle_pos = nn
          ;
        end
        ;
        local nn = (api.client_current_threat)()
        ;
        if nn and kn.last_valid_target and (nn ~= kn.last_valid_target) then
          kn.target_switch_time = (api.globals_curtime)()
          ;
        end
        ;
        if nn then
          kn.last_valid_target = nn
          ;
        elseif ((api.globals_curtime)() - kn.target_switch_time) > 0.5 then
          kn.last_valid_target = nil
          ;
        end
        ;
        if (not nn) and kn.last_valid_target then
          nn = kn.last_valid_target
          ;
        end
        ;
        kn.cache.current_target = nn
        ;
        local on = (nn and k((api.entity_get_origin)(nn))) or k()
        ;
        local fn = (nn and k(kn.cache.middle_pos:to(on):angles()).y) or k((api.client_camera_angles)()).y
        ;
        local on = _n(s, kn.cache.middle_pos, fn, f.POINTS_AMOUNT, f.STEP_DISTANCE)
        ;
        kn.cache.positions = on
        ;
        kn.visual.active = true
        ;
        local _n = Fn(s, nn)
        ;
        local Fn = Gn()
        ;
        local Gn = false
        ;
        if _n and nn and (not ((api.entity_is_dormant)(kn.cache.current_target))) and Rn and Tn(s, nn) then
          local _n = ((c.ragebot and c.ragebot.ai_delay:get()) or 0) / 100
          ;
          _n = _n + (Yn.extra_delay or 0)
          ;
          if _n <= 0 then
            Gn = true
            ;
          else
            local Rn = tostring(nn)
            ;
            if kn.cache.delay_target ~= Rn then
              kn.cache.target_first_seen_time = (api.globals_curtime)()
              ;
              kn.cache.delay_target = Rn
              ;
            end
            ;
            if ((api.globals_curtime)() - kn.cache.target_first_seen_time) >= _n then
              Gn = true
              ;
            end
            ;
          end
          ;
        else
          kn.cache.target_first_seen_time = 0
          ;
          kn.cache.delay_target = nil
          ;
        end
        ;
        if Gn and Yn.max_peeking_enemies and (Fn > Yn.max_peeking_enemies) then
          Gn = false
          ;
        end
        ;
        local _n, Rn = nil, 0
        ;
        if (not Hn) and (not kn.returning) and Gn then
          _n, Rn = yn(on, s, nn, qn, Yn)
          ;
        end
        ;
        if _n and Yn.require_safe_position and (not gn(s, _n, Yn)) then
          _n = nil
          ;
          Rn = 0
          ;
        end
        ;
        kn.targeting = _n ~= nil
        ;
        kn.cache.active_point_index = Rn
        ;
        local qn = (api.globals_curtime)()
        ;
        local Rn = f.PEEK_SHOT_TIMEOUT + (Yn.extra_delay or 0)
        ;
        local nn = f.PEEK_LOST_GRACE + (Yn.extra_delay or 0)
        ;
        local gn = kn.cache.pending_shot and (not kn.cache.shot_fired)
        ;
        if kn.targeting then
          kn.cache.last_active_point = _n
          ;
          if (not kn.cache.pending_shot) and (not kn.cache.shot_fired) then
            kn.cache.pending_shot = true
            ;
            kn.cache.peek_started_time = qn
            ;
          end
          ;
          kn.cache.target_lost_time = 0
          ;
        elseif gn then
          if kn.cache.target_lost_time == 0 then
            kn.cache.target_lost_time = qn
            ;
          end
          ;
        else
          kn.cache.target_lost_time = 0
          ;
        end
        ;
        gn = kn.cache.pending_shot and (not kn.cache.shot_fired)
        ;
        local Gn = gn and (kn.cache.target_lost_time > 0) and ((qn - kn.cache.target_lost_time) >= nn)
        ;
        local nn = gn and (kn.cache.peek_started_time > 0) and ((qn - kn.cache.peek_started_time) >= Rn)
        ;
        local qn = gn and (not Gn) and (not nn)
        ;
        if kn.targeting and kn.cache.shot_fired then
          kn.returning = true
          ;
          kn.should_return = false
          ;
          kn.teleport = true
          ;
          kn.disable_exploit = false
          ;
          kn.targeting = false
          ;
          In()
          ;
        elseif kn.targeting then
          mn.set_movement(wn, _n, s)
          ;
          kn.returning = false
          ;
          kn.should_return = false
          ;
          kn.teleport = false
          ;
          kn.disable_exploit = false
          ;
        elseif qn and kn.cache.last_active_point then
          mn.set_movement(wn, kn.cache.last_active_point, s)
          ;
          kn.returning = false
          ;
          kn.should_return = false
          ;
          kn.teleport = false
          ;
          kn.disable_exploit = false
          ;
        elseif Hn then
          kn.returning = false
          ;
          kn.should_return = false
          ;
          kn.teleport = false
          ;
          kn.disable_exploit = false
          ;
          In()
          ;
        elseif kn.should_return or Gn or nn then
          kn.returning = true
          ;
          kn.should_return = false
          ;
          kn.teleport = true
          ;
          kn.disable_exploit = false
          ;
          In()
          ;
        end
        ;
        if not kn.returning then
          kn.cache.last_returning_time = (api.globals_tickcount)()
          ;
        end
        ;
        if kn.returning then
          if Dn < f.RETURN_THRESHOLD then
            kn.returning = false
            ;
            kn.teleport = false
            ;
            kn.disable_exploit = false
            ;
          elseif kn.teleport then
            local mn = (api.entity_get_player_weapon)(s)
            ;
            local _n = mn and un(s, mn)
            ;
            local s = (api.globals_tickcount)() - kn.cache.last_returning_time
            ;
            if n.dt and n.dt[1] and n.dt[1]:get_hotkey() and _n then
              if s == 1 then
                Qn.defensive:force(wn)
                ;
              elseif s >= 7 then
                Qn:disable()
                ;
                kn.teleport = false
                ;
                kn.disable_exploit = true
                ;
              end
              ;
            elseif n.os and n.os[1] and n.os[1]:get_hotkey() and (not Qn.defensive.active) then
              Qn:disable()
              ;
              kn.teleport = false
              ;
              kn.disable_exploit = true
              ;
            end
            ;
          end
          ;
        end
        ;
        if n.quickpeek_mode then
          n.quickpeek_mode:override((kn.returning and {
            "Retreat on shot",
            "Retreat on key release",
          }) or nil)
          ;
        end
        ;
        if kn.disable_exploit then
          Qn:disable()
          ;
        else
          Qn:restore()
          ;
        end
        ;
        Qn:on_setup_command(wn)
        ;
      end
      ;
      local function s(mn)
        if (not c.ragebot) or (not c.ragebot.ai:get()) then
          return 
        end
        ;
        if not kn.hotkeys.main then
          return 
        end
        ;
        if not kn.cache.pending_shot then
          return 
        end
        ;
        if (not mn) or (mn.target == nil) or (mn.target == 0) then
          return 
        end
        ;
        local Qn = kn.cache.current_target
        ;
        if Qn and (mn.target ~= Qn) then
          return 
        end
        ;
        kn.cache.last_shot_time = (api.globals_curtime)()
        ;
        kn.cache.shot_fired = true
        ;
        kn.cache.pending_shot = false
        ;
        kn.cache.target_lost_time = 0
        ;
        kn.should_return = true
        ;
      end
      ;
      local function mn()
        if (not c.ragebot) or (not c.ragebot.ai:get()) or (not c.ragebot.ai_hotkey:get()) or (not c.ragebot.ai_visual:get()) then
          return 
        end
        ;
        local Qn = (api.entity_get_local_player)()
        ;
        if (not Qn) or (not (api.entity_is_alive)(Qn)) then
          return 
        end
        ;
        if not (n.third_person_alive and n.third_person_alive:get() and n.third_person_alive:get_hotkey()) then
          return 
        end
        ;
        local Qn = kn.cache.positions
        ;
        if not Qn then
          return 
        end
        ;
        local _n = kn.visual.values.global_alpha(f.VISUAL_FADE_SPEED, (kn.visual.active and 1) or 0)
        ;
        if _n <= 0 then
          return 
        end
        ;
        local un = kn.cache.active_point_index
        ;
        local qn = {
          255,
          255,
          255,
          255,
        }
        ;
        local Rn = {
          255,
          255,
          255,
          100,
        }
        ;
        for nn = 0, #Qn do
          local gn = Qn[nn]
          ;
          if not kn.visual.values.alpha[nn] then
            kn.visual.values.alpha[nn] = bn:new(0)
            ;
          end
          ;
          if not kn.visual.values.pos[nn] then
            kn.visual.values.pos[nn] = bn:new(k())
            ;
          end
          ;
          local bn = kn.visual.values.alpha[nn](f.VISUAL_FADE_SPEED, (gn and _n) or 0)
          ;
          if bn <= 0 then
            goto p
            ;
          end
          ;
          do
            if gn then
              local _n = (gn.z - 26) + (5 * bn) + (((un == nn) and 2) or 0)
              ;
              kn.visual.values.pos[nn](f.POSITION_LERP_SPEED, k(gn.x, gn.y, _n))
              ;
            end
            ;
            local f = k((api.renderer_world_to_screen)(kn.visual.values.pos[nn].value:unpack()))
            ;
            if (f.x ~= 0) and (f.y ~= 0) then
              local _n = ((un == nn) and qn) or Rn
              ;
              (api.renderer_circle)(f.x, f.y, (api.math_floor)(_n[1]), (api.math_floor)(_n[2]), (api.math_floor)(_n[3]), (api.math_floor)(_n[4] * bn), 3, 0, 1)
              ;
            end
            ;
            local f = ((nn <= 2) and 0) or (nn - 2)
            ;
            if Qn[f] and Qn[nn] then
              local Qn = k((api.renderer_world_to_screen)(kn.visual.values.pos[f].value:unpack()))
              ;
              local f = k((api.renderer_world_to_screen)(kn.visual.values.pos[nn].value:unpack()))
              ;
              if (Qn.x ~= 0) and (f.x ~= 0) then
                (api.renderer_line)(Qn.x, Qn.y, f.x, f.y, 255, 255, 255, (api.math_floor)(100 * bn))
                ;
              end
              ;
            end
            ;
          end
          ;
          ::p::
          ;
        end
        ;
      end
      ;
      c.ragebot.ai_visual:set_callback(function()
        if c.ragebot.ai_visual:get() then
          (api.client_set_event_callback)("paint", mn)
          ;
        else
          (api.client_unset_event_callback)("paint", mn)
          ;
        end
        ;
      end)
      ;
      c.ragebot.ai:set_callback(function()
        if c.ragebot.ai:get() then
          (api.client_set_event_callback)("setup_command", Mn)
          ;
          (api.client_set_event_callback)("aim_fire", s)
          ;
        else
          (api.client_unset_event_callback)("setup_command", Mn)
          ;
          (api.client_unset_event_callback)("aim_fire", s)
          ;
          (api.client_unset_event_callback)("paint", mn)
          ;
          In()
          ;
        end
        ;
      end)
      ;
    end
    ;
    local f = {
      accuracy_boost = nil,
      multipoint = nil,
      delay_shot = nil,
      plist = {
      },
    }
    ;
    local s = {
    }
    ;
    do
      local bn = {
      }
      ;
      local mn = {
      }
      ;
      local Qn = {
      }
      ;
      local _n = -1.0
      ;
      local un = 0
      ;
      local qn = false
      ;
      local kn = {
        scout = {
          idx = 4,
          lethal = 80,
        },
        awp = {
          idx = 6,
          lethal = 80,
        },
        auto = {
          idx = 5,
          lethal = 80,
        },
        revolver = {
          idx = 3,
          lethal = 80,
        },
        pistol = {
          idx = 1,
          lethal = 30,
        },
        deagle = {
          idx = 2,
          lethal = 40,
        },
      }
      ;
      function s.unset_all_overrides()
        for In = 1, 64 do
          (api.plist_set)(In, "Override prefer body aim", "-")
          ;
          (api.plist_set)(In, "Override safe point", "-")
          ;
        end
        ;
      end
      ;
      function s.update_caches(In, Rn)
        mn = {
        }
        ;
        Qn = {
        }
        ;
        if (not Rn) or (not In) then
          return 
        end
        ;
        local nn = ((type(In) == "table") and In) or {
          In,
        }
        ;
        for In, In in ipairs(nn) do
          if In and (api.entity_is_alive)(In) and (not (api.entity_is_dormant)(In)) then
            local nn = {
              (api.entity_get_origin)(In),
            }
            ;
            if nn[3] then
              local gn = nn[3]
              ;
              if gn > (Rn + 40) then
                mn[In] = true
                ;
              elseif gn < (Rn - 40) then
                Qn[In] = true
                ;
              end
              ;
              bn[In] = bn[In] or 0
              ;
            end
            ;
          end
          ;
        end
        ;
      end
      ;
      function s.smart_override(In, Rn, nn)
        if not In then
          return 
        end
        ;
        if f[nn] ~= Rn then
          In:override(Rn)
          ;
          f[nn] = Rn
          ;
        end
        ;
      end
      ;
      function s.smart_plist(In, Rn, nn)
        f.plist[In] = f.plist[In] or {
        }
        ;
        if f.plist[In][Rn] ~= nn then
          (api.plist_set)(In, Rn, nn)
          ;
          f.plist[In][Rn] = nn
          ;
        end
        ;
      end
      ;
      function s.is_baimable_plist(In, Rn, nn)
        local gn = tn[nn]
        ;
        if not gn then
          return 
        end
        ;
        local nn = (api.entity_get_prop)(In, "m_iHealth") or 0
        ;
        local Gn = bn[In] or 0
        ;
        local Fn = (kn[Rn] and kn[Rn].lethal) or 0
        ;
        local Rn = "-"
        ;
        local yn = gn.body_prefer:get()
        ;
        for Tn = 1, #yn do
          local Mn = yn[Tn]
          ;
          if ((Mn == "HP lower than X") and (nn > 0) and (nn <= gn.body_hp:get())) or ((Mn == "Lethal") and (nn <= Fn)) or ((Mn == "After X Misses") and (nn > 0) and (Gn >= gn.body_misses:get())) then
            Rn = "Force"
            ;
            break
            ;
          end
          ;
        end
        ;
        s.smart_plist(In, "Override prefer body aim", Rn)
        ;
        local Rn = "-"
        ;
        local yn = gn.safe_prefer:get()
        ;
        for Tn = 1, #yn do
          local Mn = yn[Tn]
          ;
          if ((Mn == "HP lower than X") and (nn > 0) and (nn <= gn.safe_hp:get())) or ((Mn == "Lethal") and (nn <= Fn)) or ((Mn == "After X Misses") and (nn > 0) and (Gn >= gn.safe_misses:get())) then
            Rn = "On"
            ;
            break
            ;
          end
          ;
        end
        ;
        s.smart_plist(In, "Override safe point", Rn)
        ;
      end
      ;
      function s.is_baimable_overrides(In, Rn, nn)
        if not c.ragebot.main_switch:get() then
          return 
        end
        ;
        if (not nn) or (not tn[nn]) then
          return 
        end
        ;
        local gn = tn[nn]
        ;
        local nn = (api.entity_get_prop)(In, "m_iHealth") or 0
        ;
        local Gn = bn[In] or 0
        ;
        local Fn = (kn[Rn] and kn[Rn].lethal) or 0
        ;
        local yn = mn[In] or false
        ;
        local Tn = Qn[In] or false
        ;
        local In = false
        ;
        if y and (Rn == "scout") then
          In = true
          ;
        elseif ((gn.delay_leth:get() == 1) and (nn <= Fn)) or ((gn.delay_after_mis:get() == 1) and (Gn >= gn.delay_misses:get())) or ((gn.delay_lower_than_X:get() == 1) and (nn > 0) and (nn <= gn.delay_hp:get())) or (yn and (gn.delay_high:get() == 1)) or (Tn and (gn.delay_low:get() == 1)) then
          In = true
          ;
        end
        ;
        s.smart_override(n.delay_shot, In, "delay_shot")
        ;
        local y = {
          [0] = nil,
          [1] = "Low",
          [2] = "Medium",
          [3] = "High",
          [4] = "Maximum",
        }
        ;
        local In = 0
        ;
        if (gn.hitscan_leth:get() > 0) and (nn <= Fn) then
          In = gn.hitscan_leth:get()
          ;
        elseif (gn.hitscan_after_mis:get() > 0) and (Gn >= gn.hitscan_misses:get()) then
          In = gn.hitscan_after_mis:get()
          ;
        elseif (gn.hitscan_lower_than_X:get() > 0) and (nn > 0) and (nn <= gn.hitscan_hp:get()) then
          In = gn.hitscan_lower_than_X:get()
          ;
        elseif yn and (gn.hitscan_high:get() > 0) then
          In = gn.hitscan_high:get()
          ;
        elseif Tn and (gn.hitscan_low:get() > 0) then
          In = gn.hitscan_low:get()
          ;
        end
        ;
        s.smart_override(n.accuracy_boost, y[In], "accuracy_boost")
        ;
        local y = nil
        ;
        if (gn.multi_lethal:get() > 23) and (nn <= Fn) then
          y = gn.multi_lethal:get()
          ;
        elseif (gn.multi_after_miss:get() > 23) and (Gn >= gn.multi_misses:get()) then
          y = gn.multi_after_miss:get()
          ;
        elseif (gn.multi_hp_than_x:get() > 23) and (nn > 0) and (nn <= gn.multi_hp:get()) then
          y = gn.multi_hp_than_x:get()
          ;
        elseif yn and (gn.multi_high:get() > 23) then
          y = gn.multi_high:get()
          ;
        elseif Tn and (gn.multi_low:get() > 23) then
          y = gn.multi_low:get()
          ;
        end
        ;
        local In = (y and (y > 23) and y) or nil
        ;
        s.smart_override(n.multipoint, In, "multipoint")
        ;
        local y = 0
        ;
        if (gn.hitchance_lethal:get() > 0) and (nn <= Fn) then
          y = gn.hitchance_lethal:get()
          ;
        elseif (gn.hitchance_after_miss:get() > 0) and (Gn >= gn.hitchance_misses:get()) then
          y = gn.hitchance_after_miss:get()
          ;
        elseif (gn.hitchance_hp_than_x:get() > 0) and (nn > 0) and (nn <= gn.hitchance_hp:get()) then
          y = gn.hitchance_hp_than_x:get()
          ;
        elseif yn and (gn.hitchance_high:get() > 0) then
          y = gn.hitchance_high:get()
          ;
        elseif Tn and (gn.hitchance_low:get() > 0) then
          y = gn.hitchance_low:get()
          ;
        end
        ;
        if y > 0 then
          n.hitchance:override(y)
          ;
          U = true
          ;
        else
          U = false
          ;
        end
        ;
      end
      ;
      function s.safe_baim(y)
        if not c.ragebot.main_switch:get() then
          return 
        end
        ;
        if (not y) or (not tn[y]) then
          return 
        end
        ;
        local In = tn[y]
        ;
        local y = false
        ;
        local Rn = false
        ;
        for nn, nn in ipairs(In.body_prefer:get()) do
          if nn == "Higher than you" then
            y = true
            ;
          end
          ;
        end
        ;
        for nn, nn in ipairs(In.safe_prefer:get()) do
          if nn == "Higher than you" then
            Rn = true
            ;
          end
          ;
        end
        ;
        for nn in pairs(mn) do
          local gn = (api.entity_get_prop)(nn, "m_iHealth") or 0
          ;
          if gn > 0 then
            if y then
              (api.plist_set)(nn, "Override prefer body aim", "Force")
              ;
            else
              (api.plist_set)(nn, "Override prefer body aim", "-")
              ;
            end
            ;
            if Rn then
              (api.plist_set)(nn, "Override safe point", "On")
              ;
            else
              (api.plist_set)(nn, "Override safe point", "-")
              ;
            end
            ;
          else
            (api.plist_set)(nn, "Override prefer body aim", "-")
            ;
            (api.plist_set)(nn, "Override safe point", "-")
            ;
          end
          ;
        end
        ;
        local y = false
        ;
        local Rn = false
        ;
        for nn, nn in ipairs(In.body_prefer:get()) do
          if nn == "Lower than you" then
            y = true
            ;
          end
          ;
        end
        ;
        for nn, nn in ipairs(In.safe_prefer:get()) do
          if nn == "Lower than you" then
            Rn = true
            ;
          end
          ;
        end
        ;
        for In in pairs(Qn) do
          local nn = (api.entity_get_prop)(In, "m_iHealth") or 0
          ;
          if nn > 0 then
            if y then
              (api.plist_set)(In, "Override prefer body aim", "Force")
              ;
            else
              (api.plist_set)(In, "Override prefer body aim", "-")
              ;
            end
            ;
            if Rn then
              (api.plist_set)(In, "Override safe point", "On")
              ;
            else
              (api.plist_set)(In, "Override safe point", "-")
              ;
            end
            ;
          else
            (api.plist_set)(In, "Override prefer body aim", "-")
            ;
            (api.plist_set)(In, "Override safe point", "-")
            ;
          end
          ;
        end
        ;
      end
      ;
      function s.ind()
        if (not qn) or (not c.ragebot.esp_flags:get()) then
          return 
        end
        ;
        if not (api.entity_is_alive)((api.entity_get_local_player)()) then
          return 
        end
        ;
        local y, In, Rn, nn = c.ragebot.esp_color:get()
        ;
        local gn = (api.entity_get_players)(true)
        ;
        local Gn = " "
        ;
        if c.ragebot.esp_font:get() == "Small" then
          Gn = "c-"
          ;
        elseif c.ragebot.esp_font:get() == "Verdana" then
          Gn = "c"
          ;
        elseif c.ragebot.esp_font:get() == "Bold" then
          Gn = "cb"
          ;
        end
        ;
        for Fn = 1, #gn do
          local yn = gn[Fn]
          ;
          local gn, Fn, Tn, Mn, Mn = (api.entity_get_bounding_box)(yn)
          ;
          if (gn ~= nil) and (Mn > 0) then
            local Mn = 0
            ;
            local wn = 0
            ;
            if (api.plist_get)(yn, "Override prefer body aim") == "Force" then
              Mn = 15
              ;
            end
            ;
            if (api.plist_get)(yn, "Override safe point") == "On" then
              wn = 15
              ;
            end
            ;
            Fn = Fn - 17
            ;
            gn = gn + ((Tn - gn) / 2)
            ;
            if Fn ~= nil then
              if (api.plist_get)(yn, "Override prefer body aim") == "Force" then
                (api.renderer_text)(gn - wn, Fn, y, In, Rn, nn, Gn .. K, 0, "BAIM")
                ;
              end
              ;
              if ((api.plist_get)(yn, "Override prefer body aim") == "Force") and ((api.plist_get)(yn, "Override safe point") == "On") then
                (api.renderer_text)(gn, Fn, 255, 255, 255, 255, Gn .. K, 0, " + ")
                ;
              end
              ;
              if (api.plist_get)(yn, "Override safe point") == "On" then
                (api.renderer_text)(gn + Mn, Fn, y, In, Rn, nn, Gn .. K, 0, "SAFE")
                ;
              end
              ;
            end
            ;
          end
          ;
        end
        ;
      end
      ;
      function s.player_is_baimbale()
        if not qn then
          return 
        end
        ;
        if not c.ragebot.main_switch:get() then
          s.unset_all_overrides()
          ;
          return 
        end
        ;
        local y = (api.entity_get_local_player)()
        ;
        if (not y) or (not (api.entity_is_alive)(y)) then
          s.unset_all_overrides()
          ;
          return 
        end
        ;
        local In = (api.entity_get_players)(true)
        ;
        if not In then
          return 
        end
        ;
        local Rn = select(3, (api.entity_get_origin)(y))
        ;
        local nn = (api.client_current_threat)()
        ;
        local gn = (api.entity_get_player_weapon)(y)
        ;
        if not gn then
          return 
        end
        ;
        local y = (api.entity_get_prop)(gn, "m_iItemDefinitionIndex")
        ;
        if y ~= _n then
          _n = y
          ;
          un = 10
          ;
          U = false
          ;
          s.smart_override(n.accuracy_boost, nil, "accuracy_boost")
          ;
          s.smart_override(n.multipoint, nil, "multipoint")
          ;
          s.smart_override(n.delay_shot, nil, "delay_shot")
          ;
          return 
        end
        ;
        if un > 0 then
          un = un - 1
          ;
          U = false
          ;
          s.smart_override(n.accuracy_boost, nil, "accuracy_boost")
          ;
          s.smart_override(n.multipoint, nil, "multipoint")
          ;
          s.smart_override(n.delay_shot, nil, "delay_shot")
          ;
          return 
        end
        ;
        local gn = L.get_weapon_type(y)
        ;
        local y = kn[gn]
        ;
        if (not y) or (not tn[y.idx]) then
          n.accuracy_boost:override()
          ;
          n.multipoint:override()
          ;
          U = false
          ;
          return 
        end
        ;
        local kn = y.idx
        ;
        s.update_caches(In, Rn)
        ;
        for y, y in ipairs(In) do
          s.is_baimable_plist(y, gn, kn)
          ;
        end
        ;
        if nn and (api.entity_is_alive)(nn) then
          s.is_baimable_overrides(nn, gn, kn)
          ;
        else
          s.smart_override(n.accuracy_boost, nil, "accuracy_boost")
          ;
          s.smart_override(n.multipoint, nil, "multipoint")
          ;
          s.smart_override(n.delay_shot, nil, "delay_shot")
          ;
          U = false
          ;
        end
        ;
        s.safe_baim(kn)
        ;
      end
      ;
      function s.reset_data()
        bn = {
        }
        ;
        mn = {
        }
        ;
        Qn = {
        }
        ;
        _n = -1.0
        ;
        un = 0
        ;
        U = false
        ;
        s.unset_all_overrides()
        ;
        f.plist = {
        }
        ;
      end
      ;
      function s.full_cleanup()
        qn = false
        ;
        pcall(function()
          if n.accuracy_boost then
            n.accuracy_boost:override()
            ;
          end
          ;
          if n.multipoint then
            n.multipoint:override()
            ;
          end
          ;
          if n.delay_shot then
            n.delay_shot:override()
            ;
          end
          ;
          if n.hitchance then
            n.hitchance:override()
            ;
          end
          ;
        end)
        ;
        U = false
        ;
        s.unset_all_overrides()
        ;
        s.reset_data()
        ;
      end
      ;
      c.ragebot.main_switch:set_callback(function()
        local y = c.ragebot.main_switch:get()
        ;
        qn = y
        ;
        w.set_event_callback("setup_command", s.player_is_baimbale, y)
        ;
        w.set_event_callback("paint", s.ind, y)
        ;
        w.set_event_callback("round_start", s.reset_data, y)
        ;
        if not y then
          s.full_cleanup()
          ;
        end
        ;
      end)
      ;
      w.set_event_callback("shutdown", function()
        s.full_cleanup()
        ;
      end, true)
      ;
    end
    ;
    local y = false
    ;
    local f = 1
    ;
    local s = false
    ;
    do
      local bn = -1.0
      ;
      local mn = 0
      ;
      local function Qn()
        local _n = (api.entity_get_local_player)()
        ;
        if (not _n) or (not (api.entity_is_alive)(_n)) then
          if y then
            n.hitchance:override()
            ;
            y = false
            ;
          end
          ;
          bn = -1.0
          ;
          return 
        end
        ;
        local un = (api.entity_get_player_weapon)(_n)
        ;
        if not un then
          if y then
            n.hitchance:override()
            ;
            y = false
            ;
          end
          ;
          return 
        end
        ;
        local _n = (api.entity_get_prop)(un, "m_iItemDefinitionIndex")
        ;
        if _n ~= bn then
          mn = 10
          ;
          bn = _n
          ;
          n.hitchance:override()
          ;
          y = false
          ;
          U = false
          ;
          return 
        end
        ;
        if mn > 0 then
          mn = mn - 1
          ;
          n.hitchance:override()
          ;
          y = false
          ;
          U = false
          ;
          return 
        end
        ;
        local bn = vn.state()
        ;
        s = (bn == "Aerobic") or (bn == "Aerobic+")
        ;
        local bn = L.get_weapon_type(_n)
        ;
        local mn = 0
        ;
        for _n, un in ipairs(S) do
          if string.lower(un) == bn then
            mn = _n
            ;
            f = _n
            ;
            break
            ;
          end
          ;
        end
        ;
        if mn == 0 then
          if y then
            n.hitchance:override()
            ;
            y = false
            ;
          end
          ;
          U = false
          ;
          return 
        end
        ;
        local bn = p[mn]
        ;
        local mn = bn.ovr_air_hit:get()
        ;
        local _n = bn.ovr_hit:get()
        ;
        local un = bn.hot:get()
        ;
        if s and (mn > 0) then
          n.hitchance:override(mn)
          ;
          y = true
          ;
          U = true
          ;
        elseif un and (_n > 0) then
          n.hitchance:override(_n)
          ;
          y = true
          ;
          U = true
          ;
        elseif y then
          n.hitchance:override()
          ;
          y = false
          ;
          U = false
          ;
        end
        ;
      end
      ;
      local function bn()
        if (not f) or (not p[f]) then
          return 
        end
        ;
        if y and (not s) then
          if not (c.visuals.ui_main:get("Keybinds") and c.visuals.hotkey_item:get("Hitchance")) then
            (api.renderer_indicator)(230, 230, 230, 230, "HC")
            ;
          end
          ;
        end
        ;
      end
      ;
      (api.client_set_event_callback)("paint", bn)
      ;
      (api.client_set_event_callback)("setup_command", Qn)
      ;
    end
    ;
    local s = {
    }
    ;
    do
      local bn = false
      ;
      local mn = false
      ;
      local Qn = false
      ;
      local _n = -1.0
      ;
      local un = 0
      ;
      local qn = {
        scout = {
          air = {
            perfect = 0.007,
            worst = 0.08,
          },
          land = {
            perfect = 0.003,
            worst = 0.035,
          },
          noscope = {
            perfect = 0.04,
            worst = 0.12,
          },
        },
        awp = {
          air = {
            perfect = 0.01,
            worst = 0.1,
          },
          land = {
            perfect = 0.001,
            worst = 0.025,
          },
          noscope = {
            perfect = 0.03,
            worst = 0.1,
          },
        },
        auto = {
          air = {
            perfect = 0.008,
            worst = 0.09,
          },
          land = {
            perfect = 0.002,
            worst = 0.03,
          },
          noscope = {
            perfect = 0.025,
            worst = 0.08,
          },
        },
        deagle = {
          air = {
            perfect = 0.02,
            worst = 0.15,
          },
          land = {
            perfect = 0.004,
            worst = 0.05,
          },
          noscope = {
            perfect = 0.004,
            worst = 0.05,
          },
        },
        revolver = {
          air = {
            perfect = 0.015,
            worst = 0.12,
          },
          land = {
            perfect = 0.003,
            worst = 0.04,
          },
          noscope = {
            perfect = 0.003,
            worst = 0.04,
          },
        },
        pistol = {
          air = {
            perfect = 0.02,
            worst = 0.12,
          },
          land = {
            perfect = 0.005,
            worst = 0.045,
          },
          noscope = {
            perfect = 0.005,
            worst = 0.045,
          },
        },
      }
      ;
      function s.is_weapon_supported(kn)
        if not kn then
          return false
        end
        ;
        local In = (api.entity_get_classname)(kn) or ""
        ;
        local kn = In:lower()
        ;
        return not (kn:find("knife") or kn:find("grenade") or kn:find("c4"))
      end
      ;
      function s.reset_state()
        if not y then
          n.hitchance:override()
          ;
        end
        ;
        bn = false
        ;
        mn = false
        ;
      end
      ;
      function s.is_main_hc_active()
        return y == true
      end
      ;
      function s.is_weapon_enabled_in_menu(kn)
        if not kn then
          return false
        end
        ;
        local In = c.ragebot.force_shot_weapon or c.ragebot.force_shot_weapons
        ;
        if not In then
          return false
        end
        ;
        local Rn = In:get()
        ;
        for In = 1, #Rn do
          if string.lower(Rn[In]) == kn then
            return true
          end
          ;
        end
        ;
        n.hitchance:override()
        ;
        return false
      end
      ;
      function s.is_regular_hitchance_priority_active(kn)
        local In = L.get_weapon_type(kn)
        ;
        if not In then
          return false
        end
        ;
        local kn = nil
        ;
        for Rn = 1, #S do
          if string.lower(S[Rn]) == In then
            kn = p[Rn]
            ;
            break
            ;
          end
          ;
        end
        ;
        if not kn then
          return false
        end
        ;
        local In = vn.state()
        ;
        local Rn = (In == "Aerobic") or (In == "Aerobic+")
        ;
        if (Rn and kn.ovr_air_hit and (kn.ovr_air_hit:get() > 0)) or (kn.hot and kn.hot:get() and kn.ovr_hit and (kn.ovr_hit:get() > 0)) or (n.doubletap and n.doubletap:get()) then
          return true
        end
        ;
        return false
      end
      ;
      function s.compute_dynamic_hc(kn, In, Rn, nn, gn, Gn, Fn)
        local yn = qn[kn] or qn.pistol
        ;
        local qn = ((not Gn) and yn.air) or ((not Fn) and yn.noscope) or yn.land
        ;
        local kn = (api.entity_get_prop)(gn, "m_fAccuracyPenalty") or 0
        ;
        local gn = (api.math_max)(0, (api.math_min)(1, 1 - ((kn - qn.perfect) / (qn.worst - qn.perfect))))
        ;
        local qn, kn = (api.entity_get_prop)(nn, "m_vecVelocity[0]") or 0, (api.entity_get_prop)(nn, "m_vecVelocity[1]") or 0
        ;
        local nn = (api.math_sqrt)((qn * qn) + (kn * kn))
        ;
        local qn = ((nn <= 2) and 1) or ((nn >= 85) and 0) or (1 - ((nn - 2) / 83))
        ;
        local kn = (Gn and (api.math_min)(gn, qn)) or gn
        ;
        kn = kn * kn * (3 - (2 * kn))
        ;
        local qn = ((Rn == -1.0) and (api.math_floor)(15 + (40 * (1 - kn)))) or Rn
        ;
        local Rn = (api.math_floor)(qn + ((In - qn) * (1 - kn)) + 0.5)
        ;
        return (api.math_max)(1, (api.math_min)(100, Rn))
      end
      ;
      function s.reset_state()
        if (not y) and (not U) and (not V) then
          n.hitchance:override()
          ;
        end
        ;
        bn = false
        ;
        mn = false
        ;
      end
      ;
      function s.setup_force_shot()
        local qn = (api.entity_get_local_player)()
        ;
        if (not qn) or (not (api.entity_is_alive)(qn)) then
          s.reset_state()
          ;
          _n = -1.0
          ;
          return 
        end
        ;
        local kn = (api.entity_get_player_weapon)(qn)
        ;
        if not kn then
          s.reset_state()
          ;
          return 
        end
        ;
        local In = (api.entity_get_prop)(kn, "m_iItemDefinitionIndex") or 0
        ;
        local Rn = L.get_weapon_type(In)
        ;
        local nn = s.is_weapon_enabled_in_menu(Rn)
        ;
        local gn = s.is_weapon_supported(kn)
        ;
        if (not nn) or (not gn) then
          if _n ~= In then
            s.reset_state()
            ;
            _n = In
            ;
          end
          ;
          bn = false
          ;
          mn = false
          ;
          return 
        end
        ;
        if In ~= _n then
          s.reset_state()
          ;
          un = 8
          ;
          _n = In
          ;
          return 
        end
        ;
        local _n = y or U or V
        ;
        local y = vn.state()
        ;
        local U = (y == "Aerobic") or (y == "Aerobic+")
        ;
        if U or _n then
          bn = false
          ;
          mn = true
          ;
          return 
        end
        ;
        if n.doubletap and n.doubletap:get() then
          bn = false
          ;
          mn = true
          ;
          return 
        end
        ;
        if un > 0 then
          un = un - 1
          ;
          return 
        end
        ;
        mn = false
        ;
        Qn = false
        ;
        local y = tonumber(n.hitchance:get()) or 50
        ;
        local U = c.ragebot.hitchance_force_shot:get() or 1
        ;
        local V = I.band((api.entity_get_prop)(qn, "m_fFlags") or 0, 1) == 1
        ;
        local _n = (api.entity_get_prop)(qn, "m_bIsScoped") == 1
        ;
        local un = s.compute_dynamic_hc(Rn, y, U, qn, kn, V, _n)
        ;
        if un then
          bn = true
          ;
          n.hitchance:override(un)
          ;
        else
          s.reset_state()
          ;
        end
        ;
      end
      ;
      function s.handle_logic()
        local y = c.ragebot.en_forceshot:get()
        ;
        w.set_event_callback("setup_command", function()
          if c.ragebot.en_forceshot:get() and c.ragebot.en_forceshot_ht:get() then
            s.setup_force_shot()
            ;
          else
            n.hitchance:override()
            ;
          end
          ;
        end, y)
        ;
        w.set_event_callback("paint", function()
          local U = (api.entity_get_local_player)()
          ;
          if (not U) or (not (api.entity_is_alive)(U)) then
            return 
          end
          ;
          if c.ragebot.en_forceshot:get() and (not c.ragebot.en_forceshot_ht:get()) then
            return 
          end
          ;
          if mn and (not Qn) then
            (api.renderer_indicator)(255, 0, 0, 255, "FORCE SHOT")
            ;
          elseif bn then
            (api.renderer_indicator)(233, 255, 0, 255, "FORCE SHOT")
            ;
          end
          ;
        end, y)
        ;
        if not y then
          s.reset_state()
          ;
        end
        ;
      end
      ;
      c.ragebot.en_forceshot:set_callback(s.handle_logic)
      ;
      s.handle_logic()
      ;
    end
    ;
    local y = {
    }
    ;
    do
      function y.glow()
        local U = c.visuals.cr_color_type:get()
        ;
        local V
        ;
        if U == "Gradient" then
          local U = c.visuals.cr_color_gradient:get()
          ;
          local s = (api.globals_realtime)() * c.visuals.cr_color_speed:get()
          ;
          local bn = s
          ;
          local s = (api.math_abs)((api.math_cos)(bn))
          ;
          if U == "2x" then
            local U = J.normalize_color({
              c.visuals.cr_color1:get(),
            })
            ;
            local mn = J.normalize_color({
              c.visuals.cr_color2:get(),
            })
            ;
            V = {
              (U[1] + ((mn[1] - U[1]) * s)),
              (U[2] + ((mn[2] - U[2]) * s)),
              (U[3] + ((mn[3] - U[3]) * s)),
              (U[4] + ((mn[4] - U[4]) * s)),
            }
            ;
          else
            local U = J.normalize_color({
              c.visuals.cr_color1:get(),
            })
            ;
            local s = J.normalize_color({
              c.visuals.cr_color2:get(),
            })
            ;
            local mn = J.normalize_color({
              c.visuals.cr_color3:get(),
            })
            ;
            local Qn = bn - (api.math_floor)(bn)
            ;
            if Qn < 0.33333333333333 then
              local bn = Qn * 3
              ;
              V = {
                (U[1] + ((s[1] - U[1]) * bn)),
                (U[2] + ((s[2] - U[2]) * bn)),
                (U[3] + ((s[3] - U[3]) * bn)),
                (U[4] + ((s[4] - U[4]) * bn)),
              }
              ;
            elseif Qn < 0.66666666666667 then
              local bn = (Qn - 0.33333333333333) * 3
              ;
              V = {
                (s[1] + ((mn[1] - s[1]) * bn)),
                (s[2] + ((mn[2] - s[2]) * bn)),
                (s[3] + ((mn[3] - s[3]) * bn)),
                (s[4] + ((mn[4] - s[4]) * bn)),
              }
              ;
            else
              local s = (Qn - 0.66666666666667) * 3
              ;
              V = {
                (mn[1] + ((U[1] - mn[1]) * s)),
                (mn[2] + ((U[2] - mn[2]) * s)),
                (mn[3] + ((U[3] - mn[3]) * s)),
                (mn[4] + ((U[4] - mn[4]) * s)),
              }
              ;
            end
            ;
          end
          ;
        else
          V = J.normalize_color({
            c.visuals.cr_default_color:get(),
          })
          ;
        end
        ;
        return V[1], V[2], V[3]
      end
      ;
      local U = 0
      ;
      local V = false
      ;
      local s = 0
      ;
      local bn = 0
      ;
      local mn = 0
      ;
      local Qn = 0
      ;
      local _n = 0
      ;
      local un = false
      ;
      function y.propering(qn)
        local kn = (api.entity_get_local_player)()
        ;
        if (api.entity_is_alive)(kn) then
          _n = ((qn.in_moveright == 1) and -1.0) or ((qn.in_moveleft == 1) and 1) or 0
          ;
        end
        ;
      end
      ;
      c.visuals.crosshair:set_callback(function()
        if c.visuals.crosshair:get() then
          un = true
          ;
          w.set_event_callback("setup_command", y.propering, un)
          ;
          w.set_event_callback("paint_ui", y.paint, un)
          ;
          w.set_event_callback("paint", y.scope_place, un)
          ;
        end
        ;
      end)
      ;
      function y.scope_place()
        local qn = (api.entity_get_local_player)()
        ;
        if not qn then
          return 
        end
        ;
        local kn = false
        ;
        local In = (api.entity_get_player_weapon)(qn)
        ;
        if In ~= nil then
          local Rn = v(In)
          ;
          if Rn.weapon_type_int == 9 then
            kn = true
            ;
          end
          ;
        end
        ;
        U = l.new("scoped", (qn and (kn or ((api.entity_get_prop)(qn, "m_bIsScoped") == 1)) and 1) or 0, 0.06)
        ;
        if qn and (U == 1) then
          if (not V) and (_n ~= 0) then
            s, V = -_n, true
            ;
          end
          ;
        else
          s, V = 0, false
          ;
        end
        ;
        bn = l.new("scope_side", s, 0.06)
        ;
        mn = l.new("alpha_scope", ((U == 1) and (bn == 0) and 0.5) or 1, 0.06)
        ;
      end
      ;
      function y.render_center(v, qn, kn, In, Rn, nn, gn, Gn, ...)
        if Gn == nil then
          Gn = 1
          ;
        end
        ;
        if Gn <= 0 then
          return 
        end
        ;
        local Fn = 1
        ;
        local yn = 10 * -bn
        ;
        if bn > 0 then
          Fn = Fn + bn
          ;
        elseif bn < 0 then
          Fn = Fn + bn
          ;
        end
        ;
        local Tn, Mn = (api.renderer_measure_text)(gn, ...)
        ;
        local wn = Tn
        ;
        v = (v - (wn * Fn * 0.5)) + yn
        ;
        nn = nn * Gn
        ;
        (api.renderer_text)(v, qn, kn, In, Rn, nn, gn, 0, ...)
        ;
        Qn = Qn + ((Mn + 1) * Gn)
        ;
        return v, qn, Fn, Tn, Mn
      end
      ;
      local v = 0
      ;
      local qn = 0
      ;
      function y.paint()
        local kn = (api.entity_get_local_player)()
        ;
        if not (api.entity_is_alive)(kn) then
          return 
        end
        ;
        local In, Rn, nn = c.visuals.recent_color:get()
        ;
        local gn = l.new("crosshair_master", (c.visuals.crosshair:get() and 1) or 0, 0.07)
        ;
        local Gn = l.new("crosshair_alpha", (c.visuals.crosshair:get() and mn) or 0, 0.07)
        ;
        if (not c.visuals.crosshair:get()) and (gn < 0.01) and un then
          un = false
          ;
          _n, U, V, s, bn, mn, Qn = 0, 0, false, 0, 0, 0, 0
          ;
          return 
        end
        ;
        local U = l.new("crosshair_glow", (c.visuals.crosshair_select:get("Glow module") and c.visuals.crosshair:get() and mn) or 0, 0.07)
        ;
        local V = vn.state()
        ;
        local s = c.visuals.cr_color_type:get()
        ;
        local mn = J.color("Custom", s, c.visuals.cr_color_gradient:get(), {
          c.visuals.cr_default_color:get(),
        }, {
          c.visuals.cr_color1:get(),
        }, {
          c.visuals.cr_color2:get(),
        }, {
          c.visuals.cr_color3:get(),
        }, c.visuals.cr_color_speed:get())
        ;
        local s, _n, un = y.glow()
        ;
        local Fn = (api.renderer_measure_text)(K .. "-", V)
        ;
        local yn = l.new("state_cross", ((qn == X) and (v == Fn) and 1) or 0.5, 0.07)
        ;
        if yn < 0.5 then
          v = Fn
          ;
          qn = X
          ;
        end
        ;
        local v = l.new("cr_dsy", ((api.entity_get_prop)(kn, "m_flPoseParameter", 11) * 120) - 60, 0.03)
        ;
        if v > 25 then
          v = 25
          ;
        end
        ;
        if v < -25.0 then
          v = -25.0
          ;
        end
        ;
        local X = c.antiaim.freestanding_hotkey:get() and c.antiaim.yaw_direction:get("Freestanding")
        ;
        local qn, kn, Fn = c.visuals.recent_color:get()
        ;
        local yn = l.new("cr_charge", (z.doubletap_charged() and qn) or 255, 0.07)
        ;
        local Tn = l.new("cr_charged", (z.doubletap_charged() and 1) or 0, 0.07)
        ;
        local Mn = l.new("dsa", (c.visuals.crosshair_select:get("Desync") and (v ~= 0) and (gn > 0) and 1) or 0, 0.07)
        ;
        local wn = l.new("sta", (c.visuals.crosshair_select:get("State") and (gn > 0) and 1) or 0, 0.07)
        ;
        local on = l.new("fsa", (c.visuals.crosshair_select:get("Freestanding") and X and 1) or 0, 0.07)
        ;
        local X = l.new("dta", (c.visuals.crosshair_select:get("Double tap") and n.dt[1]:get() and n.dt[1]:get_hotkey() and (not n.fakeduck:get()) and 1) or 0, 0.07)
        ;
        local Yn = l.new("osa", (c.visuals.crosshair_select:get("Onshot anti-aim") and n.os[1]:get() and n.os[1]:get_hotkey() and (not n.fakeduck:get()) and 1) or 0, 0.07)
        ;
        local Dn = l.new("mda", (c.visuals.crosshair_select:get("Minimum damage override") and n.minimum_damage_override[1]:get_hotkey() and 1) or 0, 0.07)
        ;
        local fn = l.new("bda", (c.visuals.crosshair_select:get("Body aim") and n.forcebaim:get() and 1) or 0, 0.07)
        ;
        local Hn = l.new("sfa", (c.visuals.crosshair_select:get("Safe point") and n.safepoint:get() and 1) or 0, 0.07)
        ;
        local en = l.new("fda", (c.visuals.crosshair_select:get("Duck peek assist") and n.fakeduck:get() and 1) or 0, 0.07)
        ;
        local ln = l.new("crosshair_y", c.drag.crosshair.y:get(), 0.07)
        ;
        local Un = l.new("attempt", ((ln < 150) and -1.0) or 1, 0.07)
        ;
        local Vn = l.new("acros_dsy", (Mn and (ln < 150) and -5.0) or 0, 0.07)
        ;
        local Jn = {
        }
        ;
        table.insert(Jn, {
          special = "main",
          alpha = 1,
          y_adjust = -4.0,
          r = 255,
          g = 255,
          b = 255,
          text_alpha = 255,
          font = (K .. "b"),
          text = mn("kittyhook"),
        })
        ;
        table.insert(Jn, {
          special = "desync",
          alpha = Mn,
          y_adjust = Vn,
          r = qn,
          g = kn,
          b = Fn,
          text_alpha = 0,
          font = (K .. "-"),
          text = ("desync:"):upper(),
        })
        ;
        table.insert(Jn, {
          alpha = wn,
          y_adjust = (-2.0 * wn),
          r = qn,
          g = kn,
          b = Fn,
          text_alpha = 255,
          font = (K .. "-"),
          text = V:upper(),
        })
        ;
        table.insert(Jn, {
          alpha = X,
          y_adjust = 0,
          r = yn,
          g = (kn * Tn),
          b = (Fn * Tn),
          text_alpha = 255,
          font = (K .. "-"),
          text = "DOUBLETAP",
        })
        ;
        table.insert(Jn, {
          alpha = Yn,
          y_adjust = 0,
          r = qn,
          g = kn,
          b = Fn,
          text_alpha = 255,
          font = (K .. "-"),
          text = "ONSHOT",
        })
        ;
        table.insert(Jn, {
          alpha = fn,
          y_adjust = 0,
          r = qn,
          g = kn,
          b = Fn,
          text_alpha = 255,
          font = (K .. "-"),
          text = "BODY",
        })
        ;
        table.insert(Jn, {
          alpha = Hn,
          y_adjust = 0,
          r = qn,
          g = kn,
          b = Fn,
          text_alpha = 255,
          font = (K .. "-"),
          text = "SAFE",
        })
        ;
        table.insert(Jn, {
          alpha = en,
          y_adjust = 0,
          r = qn,
          g = kn,
          b = Fn,
          text_alpha = 255,
          font = (K .. "-"),
          text = "DUCK",
        })
        ;
        table.insert(Jn, {
          alpha = Dn,
          y_adjust = 0,
          r = qn,
          g = kn,
          b = Fn,
          text_alpha = 255,
          font = (K .. "-"),
          text = "DMG",
        })
        ;
        table.insert(Jn, {
          alpha = on,
          y_adjust = 0,
          r = qn,
          g = kn,
          b = Fn,
          text_alpha = 255,
          font = (K .. "-"),
          text = "FS",
        })
        ;
        local V = (T * 0.5) + ln
        ;
        local X = 0
        ;
        local mn = math.huge
        ;
        local qn = -math.huge
        ;
        (api.renderer_measure_text)(K .. "-", "A")
        ;
        for kn, kn in ipairs(Jn) do
          local Fn = kn.alpha * gn
          ;
          if Fn > 0 then
            local yn = kn.y_adjust or 0
            ;
            local Tn = (V + ((X + yn) * Un)) - 150
            ;
            local yn, yn = (api.renderer_measure_text)(kn.font, kn.text)
            ;
            mn = (api.math_min)(mn, Tn)
            ;
            qn = (api.math_max)(qn, Tn + yn)
            ;
            if kn.special == "desync" then
              qn = (api.math_max)(qn, Tn + 6)
              ;
            end
            ;
            X = X + ((yn + 1) * Fn)
            ;
          end
          ;
        end
        ;
        local X, kn
        ;
        if mn < math.huge then
          X = mn - 2
          ;
          kn = l.new("rect", (qn - mn) + 4, 0.07)
          ;
          rect_h1 = (api.math_floor)(kn)
          ;
          local mn = k((i * 0.5) - 25, X)
          ;
          local qn = k(53, kn)
          ;
          local kn = H:create("crosshair", mn, qn, nil, c.drag.crosshair.y, nil, nil, 0, 0, i, (T / 3) - 100)
          ;
          local mn = l.new("bg_alpha", ((api.ui_is_menu_open)() and ((c.visuals.crosshair:get() and kn.hovered and 200) or 100)) or 0, 0.07) * gn
          ;
          local qn = l.new("screen_back4", ((api.ui_is_menu_open)() and c.visuals.crosshair:get() and kn.dragging and 150) or 0, 0.07) * gn
          ;
          local Fn = l.new("cross_line", ((api.ui_is_menu_open)() and c.visuals.crosshair:get() and kn.dragging and 255) or 0, 0.07) * gn
          ;
          d.rounded_rectangle((i * 0.5) - 27, X, 53, rect_h1, 150, 150, 150, mn, 4)
          ;
          (api.renderer_rectangle)(0, 0, i, T, 0, 0, 0, qn)
          ;
          (api.renderer_line)(i / 2, (T / 3) + 47, i / 2, (T / 2) + 280, 255, 255, 255, Fn)
          ;
          (api.renderer_circle)(i / 2, (T / 3) + 47, 255, 255, 255, Fn, 3, 360, 1)
          ;
          (api.renderer_circle)(i / 2, (T / 2) + 280, 255, 255, 255, Fn, 3, 360, 1)
          ;
        end
        ;
        Qn = 0
        ;
        for X, X in ipairs(Jn) do
          local mn = X.alpha * gn
          ;
          if mn <= 0 then
            goto W
            ;
          end
          ;
          do
            local qn = (V + ((Qn + X.y_adjust) * Un)) - 150
            ;
            local V = ((gn < 0.99) and "kittyhook") or X.text
            ;
            local Qn, kn, gn, gn, Fn = y.render_center(i * 0.5, qn, X.r, X.g, X.b, X.text_alpha * mn * Gn, X.font, mn, V)
            ;
            if (Qn ~= nil) and (kn ~= nil) then
              if X.special == "main" then
                d.glow_module(Qn, kn, gn, Fn, 25, 5, {
                  s,
                  _n,
                  un,
                  (55 * U),
                }, {
                  s,
                  _n,
                  un,
                  (55 * U),
                })
                ;
              elseif X.special == "desync" then
                local y = 255 * mn
                ;
                local U = 55 * mn
                ;
                (api.renderer_rectangle)(((i * 0.5) - (33 * bn)) - 26, kn, 52, 6, 5, 5, 5, y)
                ;
                (api.renderer_rectangle)(((i * 0.5) - (33 * bn)) - 25, kn + 1, 50, 3, 20, 20, 20, y)
                ;
                (api.renderer_gradient)(((i * 0.5) - (33 * bn)) - v, kn + 1, v, 4, In, Rn, nn, U, In, Rn, nn, y, true)
                ;
              end
              ;
            end
            ;
          end
          ;
          ::W::
          ;
        end
        ;
      end
      ;
    end
    ;
    local v = {
    }
    ;
    do
      local y = (api.renderer_load_svg)("<svg width=\"8\" height=\"10\" viewBox=\"0 0 8 10\"><path fill=\"#fff\" d=\"m0.384 5.802c-0.24286-0.19453-0.3842-0.48884-0.3842-0.8s0.14134-0.60547 0.3842-0.8l6.08-4c0.29513-0.22371 0.69277-0.25727 1.0212-0.086202 0.32846 0.17107 0.52889 0.51613 0.51477 0.8862l-1.92 3.96 1.92 4.04c0.01412 0.37007-0.18631 0.71513-0.51477 0.8862-0.32846 0.1711-0.7261 0.1375-1.0212-0.0862z\"/></svg>", 8, 10)
      ;
      local U = (api.renderer_load_svg)("<svg width=\"8\" height=\"10\" viewBox=\"0 0 8 10\"><path fill=\"#fff\" transform=\"rotate(180, 4, 5)\" d=\"m0.384 5.802c-0.24286-0.19453-0.3842-0.48884-0.3842-0.8s0.14134-0.60547 0.3842-0.8l6.08-4c0.29513-0.22371 0.69277-0.25727 1.0212-0.086202 0.32846 0.17107 0.52889 0.51613 0.51477 0.8862l-1.92 3.96 1.92 4.04c0.01412 0.37007-0.18631 0.71513-0.51477 0.8862-0.32846 0.1711-0.7261 0.1375-1.0212-0.0862z\"/></svg>", 8, 10)
      ;
      local V = 0
      ;
      local X = 0
      ;
      local s = false
      ;
      function v.paint()
        local bn = (api.entity_get_local_player)()
        ;
        if not (api.entity_is_alive)(bn) then
          return 
        end
        ;
        local mn = l.new("arrows_global_alpha", (c.visuals.arrows:get() and 1) or 0, 0.07)
        ;
        if (not c.visuals.arrows:get()) and (mn < 0.01) and s then
          s = false
          ;
          return 
        end
        ;
        local Qn = (api.math_abs)(c.drag.arrows.x:get())
        ;
        local _n = (i * 0.5) - Qn
        ;
        local un = (i * 0.5) + Qn
        ;
        V = l.new("arr_l_x", _n, 0.05)
        ;
        X = l.new("arr_r_x", un, 0.05)
        ;
        local Qn = {
          left = {
            x = V,
            y = (T * 0.5),
          },
          right = {
            x = X,
            y = (T * 0.5),
          },
        }
        ;
        local V, X = (api.entity_get_prop)(bn, "m_bIsScoped") == 1, (api.ui_is_menu_open)()
        ;
        scoped_space = l.new("add_scope", (c.visuals.arrows:get() and c.visuals.arrows_scope:get("Level") and V and 15) or 0)
        ;
        local _n = l.new("alpha_lv_arrows", (c.visuals.arrows:get() and c.visuals.arrows_scope:get("Alpha") and V and 90) or 150)
        ;
        local V = (c.visuals.arrows:get() and X) or (c.visuals.arrows:get() and (h ~= 0))
        ;
        local un = l.new("alpha_left_arrows", (V and ((c.visuals.arrows:get() and (h == -90.0) and 255) or 70)) or 0, 0.1) * mn
        ;
        local qn = l.new("alpha_right_arrows", (V and ((c.visuals.arrows:get() and (h == 90) and 255) or 70)) or 0, 0.1) * mn
        ;
        local V = {
          c.visuals.arrows_color:get(),
        }
        ;
        for mn, kn in pairs({
          left = Qn.left,
          right = Qn.right,
        }) do
          local Qn = ((api.entity_get_prop)(bn, "m_flPoseParameter", 11) * 120) - 60
          ;
          local bn = ((mn == "left") and "arrows_left") or "arrows_right"
          ;
          local In
          ;
          if c.visuals.arrows_type:get() == "V4" then
            if c.visuals.v4_mode:get("Arrows") and c.visuals.v4_mode:get("Desync") then
              In = ((mn == "left") and 4) or 21
              ;
            elseif c.visuals.v4_mode:get("Arrows") then
              In = ((mn == "left") and 3) or 17
              ;
            elseif c.visuals.v4_mode:get("Desync") then
              In = ((mn == "left") and -11.0) or 21
              ;
            else
              return 
            end
            ;
          else
            In = ((mn == "left") and 8) or 10
            ;
          end
          ;
          local Rn = kn.x - In
          ;
          local In = k(Rn, kn.y - 10)
          ;
          local nn = k(18, 20)
          ;
          local gn = H:create(bn, In, nn, c.drag.arrows.x, nil, nil, nil, 20, 0, 100, T)
          ;
          local bn = l.new("add_y_v4", ((c.visuals.arrows_type:get() == "V4") and c.visuals.arrows:get() and 8) or 10)
          ;
          local In = kn.y - scoped_space
          ;
          local nn = l.new("arrows_b", (X and c.visuals.arrows:get() and (((gn.hovered or gn.dragging) and 200) or 100)) or 0, 0.07)
          ;
          local gn = (api.math_floor)(l.new("arrow_bg_v4", ((c.visuals.arrows_type:get() == "V4") and ((c.visuals.v4_mode:get("Arrows") and c.visuals.v4_mode:get("Desync") and 25) or (c.visuals.v4_mode:get("Desync") and 10) or 20)) or 18, 0.07))
          ;
          if X or (nn > 0) then
            d.rounded_rectangle(Rn, (kn.y - bn) - scoped_space, gn, 20, 150, 150, 150, nn, 3)
            ;
          end
          ;
          if c.visuals.arrows_type:get() == "Kittyhook" then
            (api.renderer_texture)(((mn == "left") and y) or U, kn.x - (((mn == "left") and 3) or 5), In - 5, 8, 10, V[1], V[2], V[3], ((mn == "left") and _n and un) or (_n and qn), "f")
            ;
          elseif c.visuals.arrows_type:get() == "V4" then
            local y, U = kn.x, In
            ;
            local X, bn, _n, un = V[1], V[2], V[3], V[4]
            ;
            local V, qn, kn, In = c.visuals.recent_color:get()
            ;
            local Rn = h
            ;
            local h = mn == "right"
            ;
            local mn = (h and (Rn == 90)) or ((not h) and (Rn == -90.0))
            ;
            local Rn = (h and (Qn < -10.0)) or ((not h) and (Qn > 10))
            ;
            local Qn, nn = y + ((h and 2) or -2.0), U + 2
            ;
            local gn = y + ((h and -13.0) or 13)
            ;
            local Gn, Fn = U - 7, U + 11
            ;
            local yn, Tn, Mn, wn = (mn and X) or 35, (mn and bn) or 35, (mn and _n) or 35, l.new("v4_arrows_alpha", (c.visuals.v4_mode:get("Arrows") and c.visuals.arrows:get() and ((mn and un) or 150)) or 0, 0.07)
            ;
            (api.renderer_triangle)(Qn, nn, gn, Gn, gn, Fn, yn, Tn, Mn, wn)
            ;
            local X = y + ((h and -17.0) or 15)
            ;
            local y = U - 7
            ;
            local U, h, bn, mn = (Rn and V) or 35, (Rn and qn) or 35, (Rn and kn) or 35, l.new("v4_desync_alpha", (c.visuals.v4_mode:get("Desync") and c.visuals.arrows:get() and ((Rn and In) or 150)) or 0, 0.07)
            ;
            (api.renderer_rectangle)(X, y, 2, 18, U, h, bn, mn)
            ;
          end
          ;
        end
        ;
      end
      ;
      c.visuals.arrows:set_callback(function()
        if c.visuals.arrows:get() then
          s = true
          ;
          w.set_event_callback("paint_ui", v.paint, s)
          ;
        end
        ;
      end)
      ;
    end
    ;
    local v = {
    }
    ;
    do
      local y = {
        "Small",
        "Verdana",
        "Bold",
      }
      ;
      local U = 1
      ;
      local V = 0
      ;
      local X = false
      ;
      function v.cycle_font()
        U = (U % #y) + 1
        ;
        c.visuals.damage_select:set(y[U])
        ;
      end
      ;
      H:set_right_click_callback("damage", v.cycle_font)
      ;
      function v.paint()
        local y = (api.entity_get_local_player)()
        ;
        if not (api.entity_is_alive)(y) then
          return 
        end
        ;
        local y = n.minimum_damage[1]:get()
        ;
        local U = n.minimum_damage_override[1]:get_hotkey()
        ;
        local h = (U and 1) or 0.5
        ;
        local s = c.visuals.damage_ind:get()
        ;
        local bn = l.new("enabled_damagei", (s and h) or 0, 0.06)
        ;
        if (not s) and (bn < 0.01) and X then
          X = false
          ;
          return 
        end
        ;
        if bn < 0.001 then
          return 
        end
        ;
        local h = (U and n.minimum_damage_override[2]:get()) or y
        ;
        local y
        ;
        if h < 1 then
          y = "Auto"
          ;
          V = 0
          ;
        else
          if not c.visuals.damage_anim:get() then
            if (api.math_abs)(V - h) > 0.1 then
              V = V + ((h - V) / 20)
              ;
            else
              V = h
              ;
            end
            ;
          else
            V = h
            ;
          end
          ;
          y = (api.math_floor)(V + 0.5) .. ""
          ;
        end
        ;
        local U, V, h = c.visuals.damage_color:get()
        ;
        local mn, Qn = c.drag.damage.x:get(), c.drag.damage.y:get()
        ;
        local _n = H:create("damage", k(mn, Qn), k(20, 15), c.drag.damage.x, c.drag.damage.y, nil, nil, 0, 0, i - 100, T)
        ;
        local un = l.new("damage_alpha", ((api.ui_is_menu_open)() and s and (((_n.hovered or _n.dragging) and 200) or 100)) or 0, 0.07)
        ;
        local qn = l.new("damage_text_alpha", ((api.ui_is_menu_open)() and s and ((_n.hovered and (not _n.dragging) and 150) or 0)) or 0, 0.07)
        ;
        d.rounded_rectangle(mn, Qn, 20, 15, 150, 150, 150, un, 4)
        ;
        (api.renderer_text)(mn - 50, Qn - 13, 255, 255, 255, qn, K .. " ", 0, "Right click for change font")
        ;
        local s = ""
        ;
        local _n = c.visuals.damage_select:get()
        ;
        if _n == "Small" then
          s = "-"
          ;
        elseif _n == "Bold" then
          s = "b"
          ;
        end
        ;
        (api.renderer_text)(mn, Qn, U, V, h, 255 * bn, K .. s, 0, y)
        ;
      end
      ;
      function v.handle_damage_ind()
        if c.visuals.damage_ind:get() then
          X = true
          ;
          w.set_event_callback("paint_ui", v.paint, X)
          ;
        end
        ;
      end
      ;
      c.visuals.damage_ind:set_callback(v.handle_damage_ind)
      ;
    end
    ;
    local v = {
    }
    ;
    do
      local y = {
      }
      ;
      local U = {
        active = {
        },
      }
      ;
      local V = {
      }
      ;
      local X = {
      }
      ;
      function v.index(h)
        X[#X + 1] = h
        ;
      end
      ;
      local function h(s)
        if string.match(s, "^A$") or string.match(s, "^A - ") then
          return "A"
        elseif string.match(s, "^B$") or string.match(s, "^B - ") then
          return "B"
        elseif (s == "FATAL") or string.match(s, " HP") then
          return "FATAL"
        elseif string.match(s, "TA: ") then
          return "TA:"
        else
          return s
        end
        ;
      end
      ;
      local function s(bn)
        if c.visuals.custom_ind_gs_icon:get() then
          if bn == "OSAA" then
            return "\238\133\139 OSAA"
          elseif bn == "DUCK" then
            return "\238\132\188 DUCK"
          elseif bn == "DT" then
            return (z.doubletap_charged() and "\238\132\139 DT") or "\238\132\138 DT"
          elseif bn == "AS" then
            return "\238\138\132 AS"
          elseif bn == "DA" then
            return "\238\132\182 DA"
          elseif bn == "FS" then
            return "\238\135\162 FS"
          elseif bn == "MD" then
            return "\238\134\150 MD"
          elseif bn == "BODY" then
            return "\238\134\129 BODY"
          elseif bn == "SAFE" then
            return "\238\135\160 SAFE"
          elseif bn == "PING" then
            local mn = (api.entity_get_player_resource)((api.entity_get_local_player)())
            ;
            local Qn = (mn and (api.entity_get_prop)(mn, "m_iPing", (api.entity_get_local_player)())) or 0
            ;
            local mn
            ;
            if Qn <= 50 then
              mn = "\238\135\166"
              ;
            elseif Qn <= 100 then
              mn = "\238\135\167"
              ;
            elseif Qn <= 150 then
              mn = "\238\135\168"
              ;
            else
              mn = "\238\135\169"
              ;
            end
            ;
            return mn .. " PING"
          elseif (#bn == 1) and ((bn == "A") or (bn == "B")) then
            return "\238\135\144 " .. bn
          elseif string.match(bn, "B - ") or string.match(bn, "A - ") then
            return "\238\135\144 " .. bn
          elseif (bn == "FATAL") or string.match(bn, " HP") then
            return "\238\135\158 " .. bn
          elseif string.match(bn, "TA: ") then
            return "\238\138\175 " .. bn
          elseif string.match(bn, "^HM: ") then
            return "\238\139\189 " .. string.match(bn, "^HM: (.*)")
          else
            return bn
          end
          ;
        else
          return bn
        end
        ;
      end
      ;
      function v.draw()
        local bn = {
        }
        ;
        local mn = (T / 3) + c.drag.feature_ind.y:get()
        ;
        local Qn = mn
        ;
        local _n = H:create("feature_ind", k(0, mn - 20), k(10, 50), nil, c.drag.feature_ind.y, nil, nil, 0, T / 4, i, T / 2)
        ;
        local un = l.new("feature_ind_bg_alpha", ((api.ui_is_menu_open)() and (((_n.hovered or _n.dragging) and 200) or 150)) or 0, 0.07)
        ;
        local qn = l.new("feature_ind1", ((api.ui_is_menu_open)() and (_n.hovered or _n.dragging) and 15) or 5, 0.07)
        ;
        local kn = l.new("feature_ind2", ((api.ui_is_menu_open)() and (_n.hovered or _n.dragging) and 60) or 50, 0.07)
        ;
        local In = (api.math_floor)(l.new("feature_ind3", ((api.ui_is_menu_open)() and (_n.hovered or _n.dragging) and 30) or 20, 0.07))
        ;
        d.rounded_rectangle(0, mn - In, qn, kn, 150, 150, 150, un, 3)
        ;
        y = X
        ;
        X = {
        }
        ;
        for X, X in pairs(y) do
          local y = s(X.text)
          ;
          local s = h(X.text)
          ;
          V[s] = {
            r = X.r,
            g = X.g,
            b = X.b,
            a = X.a,
          }
          ;
          if not U.active[s] then
            U.active[s] = {
              r = 0,
              g = 0,
              b = 0,
              a = 0,
              alpha = 0,
              target_y = Qn,
              current_y = Qn,
              active = true,
              display_text = y,
            }
            ;
          else
            U.active[s].display_text = y
            ;
          end
          ;
          bn[s] = true
          ;
          U.active[s].target_y = Qn
          ;
          local X = k((api.renderer_measure_text)(K .. "+", y))
          ;
          Qn = (Qn - (X.y + c.visuals.custom_ind_gs_size:get())) + c.visuals.custom_ind_gs_rect:get()
          ;
        end
        ;
        for y, X in pairs(U.active) do
          local h = X.display_text or y
          ;
          local s = (c.visuals.custom_ind_gs:get() and 0.1) or 2
          ;
          if bn[y] then
            X.alpha = D(X.alpha, 1, s)
            ;
            X.r = D(X.r, V[y].r, s)
            ;
            X.g = D(X.g, V[y].g, s)
            ;
            X.b = D(X.b, V[y].b, s)
            ;
            X.a = D(X.a, V[y].a, s)
            ;
            X.active = true
            ;
          else
            X.alpha = D(X.alpha, 0, s)
            ;
            X.r = D(X.r, V[y].r, s)
            ;
            X.g = D(X.g, V[y].g, s)
            ;
            X.b = D(X.b, V[y].b, s)
            ;
            X.a = D(X.a, V[y].a, s)
            ;
            if X.alpha < 0.01 then
              U.active[y] = nil
              ;
              goto r
              ;
            end
            ;
          end
          ;
          do
            X.current_y = D(X.current_y, X.target_y, s)
            ;
            local U = k((api.renderer_measure_text)(K .. "+", h))
            ;
            local V = (api.math_floor)(U.x / 2)
            ;
            local s = X.current_y
            ;
            local bn = 34 - c.visuals.custom_ind_gs_rect1:get()
            ;
            local mn = (((y == "PING") or (y == "DT")) and 4) or 0
            ;
            (api.renderer_gradient)(10, s, (V + 24) - c.visuals.custom_ind_gs_rect1:get(), (U.y + 4 + mn) - c.visuals.custom_ind_gs_rect:get(), 0, 0, 0, 0, 0, 0, 0, c.visuals.custom_ind_gs_back:get() * X.alpha, true)
            ;
            (api.renderer_gradient)((34 - c.visuals.custom_ind_gs_rect1:get()) + V, s, (29 + V) - c.visuals.custom_ind_gs_rect1:get(), (U.y + 4 + mn) - c.visuals.custom_ind_gs_rect:get(), 0, 0, 0, c.visuals.custom_ind_gs_back:get() * X.alpha, 0, 0, 0, 0, true)
            ;
            (api.renderer_text)(bn, (s + 2) - c.visuals.custom_ind_gs_rect:get(), X.r, X.g, X.b, X.a * X.alpha, K .. "+", 0, h)
            ;
            if c.visuals.custom_ind_gs_color:get() then
              local V, mn, Qn = c.visuals.custom_ind_gs_colorcp:get()
              ;
              (api.renderer_text)(bn, (s + 2) - c.visuals.custom_ind_gs_rect:get(), V, mn, Qn, 55 * X.alpha, K .. "+-", 0, h)
              ;
            end
            ;
            if not c.visuals.custom_ind_gs_icon:get() then
              if y == "PING" then
                local V = (api.entity_get_player_resource)((api.entity_get_local_player)())
                ;
                local h = (V and (api.entity_get_prop)(V, "m_iPing", (api.entity_get_local_player)())) or 0
                ;
                local V = n.ping[2]:get() or 100
                ;
                local mn = (api.math_min)(h / V, 1)
                ;
                local V = l.new("ping_fill_" .. y, mn, 0.1)
                ;
                local y = X.alpha * 255
                ;
                if y > 0 then
                  local h = U.x
                  ;
                  local mn = bn
                  ;
                  local bn = (s + U.y + 2) - c.visuals.custom_ind_gs_rect:get()
                  ;
                  (api.renderer_rectangle)(mn, bn, h, 3, 30, 30, 30, (api.math_floor)(y * 0.7))
                  ;
                  (api.renderer_rectangle)(mn - 1, bn - 1, h + 2, 5, 0, 0, 0, (api.math_floor)(y * 0.8))
                  ;
                  (api.renderer_rectangle)(mn, bn, h * V, 3, X.r, X.g, X.b, y)
                  ;
                end
                ;
              end
              ;
            end
            ;
          end
          ;
          ::r::
          ;
        end
        ;
      end
      ;
      (api.client_set_event_callback)("indicator", v.index)
      ;
      (api.client_set_event_callback)("paint", v.draw)
      ;
    end
    ;
    local v = {
    }
    ;
    do
      local y = (api.renderer_load_svg)("<svg width=\"46\" height=\"46\" viewBox=\"0 0 16 16\"><path fill=\"#FFFFFF\" d=\"m13.259 13h-10.518c-0.35787 0.0023-0.68906-0.1889-0.866-0.5-0.18093-0.3088-0.18093-0.6912 0-1l5.259-9.015c0.1769-0.31014 0.50696-0.50115 0.864-0.5 0.3568-0.00121 0.68659 0.18986 0.863 0.5l5.26 9.015c0.1809 0.3088 0.1809 0.6912 0 1-0.1764 0.3097-0.5056 0.5006-0.862 0.5zm-6.259-3v2h2v-2zm0-5v4h2v-4z\"/></svg>", 46, 46)
      ;
      local U = (api.renderer_load_svg)("<svg fill=\"#FFFFFF\" width=\"64px\" height=\"64px\" viewBox=\"0 0 505.74 505.74\"><g><path d=\"M396.007,191.19c-0.478,0-1.075,0-1.554,0c-6.693-54.147-52.833-96.103-108.773-96.103 c-48.171,0-89.051,31.078-103.753,74.349c-16.734-8.128-35.381-12.67-55.224-12.67C56.658,156.765,0,213.542,0,283.707 c0,67.416,52.594,122.64,118.934,126.703v0.239h277.91c60.244-0.358,108.893-49.366,108.893-109.729 C505.617,240.317,456.609,191.19,396.007,191.19z\" fill=\"#FFFFFF\"></path></g></svg>", 64, 64)
      ;
      local V, X = 0, 0
      ;
      local h, s = 0, 0
      ;
      local bn, mn = false, false
      ;
      function v.panel_color(Qn)
        local _n = c.visuals.ui_color:get()
        ;
        local un = {
          c.visuals.ui_default_color:get(),
        }
        ;
        local qn = ((Qn == "velocity") and c.visuals.ui_color4) or c.visuals.ui_color5
        ;
        if (_n == "Multi-color") and (qn ~= nil) then
          return J.normalize_color({
            qn:get(),
          })
        end
        ;
        return J.normalize_color(un)
      end
      ;
      local function Qn(_n, un, qn, kn, In, Rn)
        un = Y(un or 0, 0, 1)
        ;
        kn = (api.math_floor)(Y(kn or 0, 0, 255))
        ;
        if kn <= 0 then
          return 
        end
        ;
        d.rec(In - 1, Rn + 2, 262, 42, 8, {
          0,
          0,
          0,
          (api.math_floor)(kn * 0.34),
        })
        ;
        d.rec(In, Rn, 260, 40, 7, {
          17,
          17,
          17,
          (api.math_floor)(kn * 0.88),
        })
        ;
        d.rec_outline(In, Rn, 260, 40, 7, 1, {
          0,
          0,
          0,
          (api.math_floor)(kn * 0.92),
        })
        ;
        d.rec_outline(In + 1, Rn + 1, 258, 38, 6, 1, {
          80,
          84,
          92,
          (api.math_floor)(kn * 0.34),
        })
        ;
        local nn, gn, Gn = qn[1], qn[2], qn[3]
        ;
        (api.renderer_gradient)(In + 7, (Rn + 40) - 1, 123, 1, 0, 0, 0, 0, nn, gn, Gn, (api.math_floor)(kn * 0.62), true)
        ;
        (api.renderer_gradient)(In + 130, (Rn + 40) - 1, 123, 1, nn, gn, Gn, (api.math_floor)(kn * 0.62), 0, 0, 0, 0, true)
        ;
        local qn = ((_n == "velocity") and y) or U
        ;
        local y = ((_n == "velocity") and 28) or 25
        ;
        (api.renderer_texture)(qn, In + 14, Rn + (api.math_floor)((40 - y) / 2), y, y, nn, gn, Gn, kn, "f")
        ;
        local y, U = In + 48, Rn + 18
        ;
        d.rec(y, U, 196, 4, 2, {
          22,
          24,
          29,
          (api.math_floor)(kn * 0.82),
        })
        ;
        d.rec_outline(y, U, 196, 4, 2, 1, {
          86,
          90,
          100,
          (api.math_floor)(kn * 0.2),
        })
        ;
        local _n = (api.math_floor)(196 * un)
        ;
        if _n > 0 then
          d.rec(y, U, _n, 4, 2, {
            nn,
            gn,
            Gn,
            (api.math_floor)(kn * 0.9),
          })
          ;
          (api.renderer_rectangle)(y + 1, U, (api.math_max)(0, _n - 2), 1, 255, 255, 255, (api.math_floor)(kn * 0.18))
          ;
        end
        ;
      end
      ;
      function v.velocity()
        local y = c.visuals.ui_main:get("Velocity")
        ;
        local U = (api.entity_get_local_player)()
        ;
        local _n = (U ~= nil) and (api.entity_is_alive)(U)
        ;
        if (not _n) and (not (api.ui_is_menu_open)()) then
          return 
        end
        ;
        local un = (_n and ((api.entity_get_prop)(U, "m_flVelocityModifier") or 1)) or 0
        ;
        local U = ((api.globals_tickcount)() % 70) / 70
        ;
        local _n = ((api.ui_is_menu_open)() and U) or un
        ;
        local U = y and ((api.ui_is_menu_open)() or (_n < 0.995))
        ;
        X = l.new("velocity_amount", (y and _n) or 0, 0.06)
        ;
        V = l.new("velocity_alpha", (U and 255) or 0, 0.06)
        ;
        if (not y) and (V < 1) and bn then
          bn = false
          ;
          w.set_event_callback("paint_ui", v.velocity, false)
          ;
          return 
        end
        ;
        local U, _n = c.drag.velocity.x:get(), c.drag.velocity.y:get()
        ;
        local un = H:create("velocity_drag", k(U, _n), k(260, 40), c.drag.velocity.x, c.drag.velocity.y, nil, nil, 0, 0, i - 260, T - 40)
        ;
        local qn = l.new("screen_darkness_alpha_vel", (y and un.dragging and (api.ui_is_menu_open)() and 100) or 0, 0.06)
        ;
        O.rect(0, 0, i, T, 0, 0, 0, qn)
        ;
        local y = v.panel_color("velocity")
        ;
        Qn("velocity", X, y, V, U, _n)
        ;
      end
      ;
      function v.defensive()
        local y = c.visuals.ui_main:get("Defensive")
        ;
        local U = (api.entity_get_local_player)()
        ;
        local V = (U ~= nil) and (api.entity_is_alive)(U)
        ;
        if (not V) and (not (api.ui_is_menu_open)()) then
          return 
        end
        ;
        local X = (V and En.on_createmove(U)) or 0
        ;
        local U = X > 0
        ;
        local V = ((api.globals_tickcount)() % 70) / 70
        ;
        local _n = ((api.ui_is_menu_open)() and V) or Y(X / 13, 0, 1)
        ;
        local V = y and ((api.ui_is_menu_open)() or U)
        ;
        s = l.new("defensive_amount", (y and _n) or 0, 0.06)
        ;
        h = l.new("defensive_alpha", (V and 255) or 0, 0.06)
        ;
        if (not y) and (h < 1) and mn then
          mn = false
          ;
          w.set_event_callback("paint_ui", v.defensive, false)
          ;
          return 
        end
        ;
        local U, V = c.drag.defensive.x:get(), c.drag.defensive.y:get()
        ;
        local X = H:create("defensive_drag", k(U, V), k(260, 40), c.drag.defensive.x, c.drag.defensive.y, nil, nil, 0, 0, i - 260, T - 40)
        ;
        U, V = c.drag.defensive.x:get(), c.drag.defensive.y:get()
        ;
        local _n = l.new("screen_darkness_alpha_def", (y and X.dragging and (api.ui_is_menu_open)() and 100) or 0, 0.06)
        ;
        O.rect(0, 0, i, T, 0, 0, 0, _n)
        ;
        local y = v.panel_color("defensive")
        ;
        Qn("defensive", s, y, h, U, V)
        ;
      end
      ;
      function v.on_menu_change()
        if c.visuals.ui_main:get("Velocity") then
          bn = true
          ;
        end
        ;
        if c.visuals.ui_main:get("Defensive") then
          mn = true
          ;
        end
        ;
        w.set_event_callback("paint_ui", v.velocity, c.visuals.ui_main:get("Velocity") or bn)
        ;
        w.set_event_callback("paint_ui", v.defensive, c.visuals.ui_main:get("Defensive") or mn)
        ;
      end
      ;
    end
    ;
    local y, U = nil, false
    ;
    local function V()
      if U then
        return y
      end
      ;
      U = true
      ;
      local U = readfile("k_bg.png")
      ;
      if U ~= nil then
        local X, h = pcall((api.renderer_load_png), U, 1, 1)
        ;
        if X then
          y = h
          ;
        end
        ;
      end
      ;
      return y
    end
    ;
    local y = {
    }
    ;
    do
      local U = {
        info_width = 0,
        last_fps_update = 0,
        current_fps = 0,
      }
      ;
      y.active_callbacks = {
        watermark = false,
        hotkey = false,
        spectators = false,
      }
      ;
      function y.get_username()
        local X = (api.entity_get_local_player)()
        ;
        if not X then
          return "unknown"
        end
        ;
        return (api.entity_get_player_name)(X) or "unknown"
      end
      ;
      function y.get_time()
        local X, h, s = (api.client_system_time)()
        ;
        return string.format("%02d:%02d:%02d", X, h, s)
      end
      ;
      function y.tointeger(X)
        return (api.math_floor)(X + 0.5)
      end
      ;
      function y.panel_color(X)
        local h = c.visuals.ui_color:get()
        ;
        local s = {
          c.visuals.ui_default_color:get(),
        }
        ;
        local bn = {
          watermark = c.visuals.ui_color1,
          hotkey = c.visuals.ui_color2,
          spectator = c.visuals.ui_color3,
        }
        ;
        if (h == "Multi-color") and (bn[X] ~= nil) then
          return J.normalize_color({
            bn[X]:get(),
          })
        end
        ;
        return J.normalize_color(s)
      end
      ;
      local function X(h, s, bn)
        local mn = l.new("screen_back_" .. h, (s and bn.dragging and (api.ui_is_menu_open)() and 100) or 0, 0.06)
        ;
        O.rect(0, 0, i, T, 0, 0, 0, mn)
        ;
      end
      ;
      function y.watermark()
        local h = c.visuals.ui_main:get("Watermark")
        ;
        local s = y.panel_color("watermark")
        ;
        local bn = l.new("water_alpha", (h and 255) or 0, 0.1)
        ;
        if (not h) and (bn < 1) then
          y.active_callbacks.watermark = false
          ;
          w.set_event_callback("paint_ui", y.watermark, false)
          ;
          return 
        end
        ;
        local mn = c.visuals.water_main:get("Water")
        ;
        local Qn = (mn and 26) or 0
        ;
        local _n = {
        }
        ;
        if c.visuals.water_main:get("Build") then
          table.insert(_n, (a.build:gsub("Kittyhook", "")))
          ;
        end
        ;
        if c.visuals.water_main:get("Name") then
          table.insert(_n, y.get_username())
          ;
        end
        ;
        if c.visuals.water_main:get("FPS") then
          local un = (api.globals_realtime)()
          ;
          if (un - U.last_fps_update) > 0.5 then
            U.current_fps = y.tointeger(1 / (api.globals_absoluteframetime)())
            ;
            U.last_fps_update = un
            ;
          end
          ;
          table.insert(_n, U.current_fps .. " fps")
          ;
        end
        ;
        if c.visuals.water_main:get("Ping") then
          table.insert(_n, y.tointeger((api.math_min)(1000, (api.client_latency)() * 1000)) .. "ms")
          ;
        end
        ;
        if c.visuals.water_main:get("Time") then
          table.insert(_n, y.get_time())
          ;
        end
        ;
        local un = 0
        ;
        for En, qn in ipairs(_n) do
          un = un + O.measure("regular", qn)
          ;
          if En < #_n then
            un = un + 14
            ;
          end
          ;
        end
        ;
        if #_n > 0 then
          un = un + 14
          ;
        end
        ;
        if un > U.info_width then
          U.info_width = un
          ;
        else
          U.info_width = m(U.info_width, un, 0.12)
          ;
        end
        ;
        local m = (api.math_ceil)(U.info_width)
        ;
        local U = ((mn and Qn) or 0) + ((mn and (m > 5) and 4) or 0) + m
        ;
        if U < 1 then
          return 
        end
        ;
        local un, En = c.drag.watermark.x:get(), c.drag.watermark.y:get()
        ;
        local qn = (api.math_max)(0, i - U)
        ;
        un = (api.math_max)(0, (api.math_min)(un, qn))
        ;
        local kn = H:create("watermark", k(un, En), k(U, 22), c.drag.watermark.x, c.drag.watermark.y, nil, nil, 0, 0, qn, T - 22)
        ;
        un, En = c.drag.watermark.x:get(), c.drag.watermark.y:get()
        ;
        un = (api.math_max)(0, (api.math_min)(un, qn))
        ;
        X("watermark", h, kn)
        ;
        if mn then
          O.panel(un, En, Qn, 22, s, bn, 7)
          ;
          local U = V()
          ;
          if U ~= nil then
            (api.renderer_texture)(U, un + 1, En, 24, 24, 255, 255, 255, bn, "f")
            ;
          else
            O.text(un + 8, En + 4, 255, 255, 255, bn, "logo", "K")
            ;
          end
          ;
        end
        ;
        if m > 5 then
          local U = un + ((mn and (Qn + 4)) or 0)
          ;
          O.panel(U, En, m, 22, s, bn, 7)
          ;
          local m = U + 7
          ;
          for U, h in ipairs(_n) do
            O.text(m, En + 5, s[1], s[2], s[3], bn, "regular", h)
            ;
            m = m + O.measure("regular", h)
            ;
            if U < #_n then
              O.rect(m + 6, En + 6, 1, 10, 255, 255, 255, 255)
              ;
              m = m + 14
              ;
            end
            ;
          end
          ;
        end
        ;
      end
      ;
      local m, U = false, nil
      ;
      local h = {
        {
          n.dt[1],
          "Double tap",
          true,
        },
        {
          n.os[1],
          "On shot anti-aim",
          true,
        },
        {
          n.minimum_damage_override[1],
          "Override damage",
          true,
        },
        {
          n.autopeek[1],
          "Quick peek assist",
          true,
        },
        {
          n.safepoint,
          "Safe point",
          false,
        },
        {
          n.forcebaim,
          "Force baim",
          false,
        },
        {
          nil,
          "Hitchance",
          function()
            _, U = p[f].hot:get()
            ;
            m = p[f].hot:get()
            ;
            return (m and true) or false, U
          end,
        },
        {
          W.jumpstop_hotkey,
          "Jump scout",
          false,
        },
        {
          nil,
          "AI Peek",
          function()
            _, U = c.ragebot.ai_hotkey:get()
            ;
            m = c.ragebot.ai_hotkey:get() and c.ragebot.ai:get()
            ;
            return (m and true) or false, U
          end,
        },
        {
          nil,
          "Edge yaw",
          function()
            _, U = c.antiaim.edge_yaw:get()
            ;
            m = c.antiaim.edge_yaw:get() and c.antiaim.yaw_direction:get("Edge Yaw")
            ;
            return (m and true) or false, U
          end,
        },
        {
          nil,
          "Freestanding",
          function()
            _, U = c.antiaim.freestanding_hotkey:get()
            ;
            m = c.antiaim.freestanding_hotkey:get() and c.antiaim.yaw_direction:get("Freestanding")
            ;
            return (m and true) or false, U
          end,
        },
        {
          c.ragebot.magic_key,
          "Magic key",
          false,
        },
        {
          c.ragebot.auto_tp_hot,
          "Automatic teleport",
          false,
        },
        {
          n.fakeduck,
          "Duck peek assist",
          false,
        },
        {
          n.ping[1],
          "Ping spike",
          true,
        },
        {
          n.edge_jump[1],
          "Edge jump",
          true,
        },
        {
          n.other_slowmotion[1],
          "Slow motion",
          true,
        },
      }
      ;
      local function m(U)
        local s = ((type(U[1]) == "table") and U[1][1]) or U[1]
        ;
        if type(U[3]) == "function" then
          local bn, mn = U[3]()
          ;
          return bn, mn
        elseif U[3] == true then
          local U, bn = s:get_hotkey()
          ;
          return U and s:get(), bn
        end
        ;
        return s:get()
      end
      ;
      local function U(s, bn)
        if s == "Ping spike" then
          return tostring(n.ping[2]:get()) .. "ms"
        elseif s == "Override damage" then
          return tostring(n.minimum_damage_override[2]:get())
        elseif s == "Hitchance" then
          return tostring(p[f].ovr_hit:get())
        elseif type(bn) == "string" then
          return bn
        end
        ;
        return ((bn == 0) and "Always on") or ((bn == 1) and "On hotkey") or ((bn == 2) and "Toggle") or ((bn == 3) and "Off hotkey") or "Always on"
      end
      ;
      function y.hotkey()
        local f = c.visuals.ui_main:get("Keybinds")
        ;
        local s = (api.entity_get_local_player)()
        ;
        local bn = (s ~= nil) and (api.entity_is_alive)(s)
        ;
        if (not bn) and (not (api.ui_is_menu_open)()) then
          return 
        end
        ;
        local s = y.panel_color("hotkey")
        ;
        local mn = c.visuals.hotkey_item:get()
        ;
        local Qn = {
        }
        ;
        local _n, un = O.measure("regular", "Hotkeys"), 0
        ;
        if bn then
          for bn, bn in ipairs(h) do
            local h, En, qn = pcall(m, bn)
            ;
            if h and En then
              local m = bn[2]
              ;
              local h = (not mn) or (#mn == 0) or L.table_contains(mn, m)
              ;
              if h then
                local h = U(m, qn)
                ;
                local U = O.measure("regular", m)
                ;
                local bn = O.measure("regular", "[" .. h .. "]")
                ;
                _n = (api.math_max)(_n, U)
                ;
                un = (api.math_max)(un, bn)
                ;
                table.insert(Qn, {
                  name = m,
                  status = h,
                  nw = U,
                  sw = bn,
                })
                ;
              end
              ;
            end
            ;
          end
          ;
        end
        ;
        if (#Qn == 0) and (api.ui_is_menu_open)() then
          table.insert(Qn, {
            name = "Double tap",
            status = "Toggle",
            nw = O.measure("regular", "Double tap"),
            sw = O.measure("regular", "[Toggle]"),
          })
          ;
          _n = (api.math_max)(_n, Qn[1].nw)
          ;
          un = (api.math_max)(un, Qn[1].sw)
          ;
        end
        ;
        local m = (f and ((#Qn > 0) or (api.ui_is_menu_open)()) and 255) or 0
        ;
        local U = l.new("hotkey_alpha", m, 0.1)
        ;
        if (not f) and (U < 1) then
          y.active_callbacks.hotkey = false
          ;
          w.set_event_callback("paint_ui", y.hotkey, false)
          ;
          return 
        end
        ;
        local m = ((#Qn > 0) and ((#Qn * 15) + 4)) or 0
        ;
        local h = (api.math_max)(150, _n + un + 24)
        ;
        local bn = 22 + m
        ;
        local m = l.new("hotkey_panel_w", h, 0.115)
        ;
        local h = l.new("hotkey_panel_h", bn, 0.115)
        ;
        local bn, mn = c.drag.hotkey.x:get(), c.drag.hotkey.y:get()
        ;
        local _n = H:create("hotkeys", k(bn, mn), k(m, h), c.drag.hotkey.x, c.drag.hotkey.y, nil, nil, 0, 0, i - m, T - h)
        ;
        bn, mn = c.drag.hotkey.x:get(), c.drag.hotkey.y:get()
        ;
        X("hotkeys", f, _n)
        ;
        O.panel(bn, mn, m, h, s, U, 7)
        ;
        local f = O.measure("regular", "Hotkeys")
        ;
        O.text((bn + (m / 2)) - (f / 2), mn + 5, 236, 237, 243, U, "regular", "Hotkeys")
        ;
        for f, _n in ipairs(Qn) do
          local Qn = 24 + ((f - 1) * 15)
          ;
          local f = (api.math_floor)(U * Y((h - Qn) / 15, 0, 1))
          ;
          if f > 1 then
            local U = mn + Qn
            ;
            O.text(bn + 6, U, 220, 222, 228, f, "regular", _n.name)
            ;
            local h = "[" .. _n.status .. "]"
            ;
            local mn = O.measure("regular", h)
            ;
            O.text(((bn + m) - mn) - 6, U, s[1], s[2], s[3], f, "regular", h)
            ;
          end
          ;
        end
        ;
      end
      ;
      local m = {
      }
      ;
      function y.avatar(f)
        local U = (api.entity_get_steam64)(f)
        ;
        local h = R.get_steam_avatar(U)
        ;
        if (U == nil) or (h == nil) then
          return nil
        end
        ;
        if (m[f] == nil) or (m[f].conts ~= h.contents) then
          m[f] = {
            conts = h.contents,
            texture = (api.renderer_load_rgba)(h.contents, h.width, h.height),
          }
          ;
        end
        ;
        return m[f].texture
      end
      ;
      function y.get_spectating_players()
        local R = (api.entity_get_local_player)()
        ;
        local f, U = {
        }, R
        ;
        for h = 1, (api.globals_maxplayers)() do
          if (api.entity_get_classname)(h) == "CCSPlayer" then
            local s = (api.entity_get_prop)(h, "m_iObserverMode")
            ;
            local bn = (api.entity_get_prop)(h, "m_hObserverTarget")
            ;
            if (bn ~= nil) and (bn <= 64) and (not (api.entity_is_alive)(h)) and ((s == 4) or (s == 5)) then
              f[bn] = f[bn] or {
              }
              ;
              if h == R then
                U = bn
                ;
              end
              ;
              table.insert(f[bn], h)
              ;
            end
            ;
          end
          ;
        end
        ;
        return f, U
      end
      ;
      function y.spectators()
        local R = c.visuals.ui_main:get("Spectator")
        ;
        local f = (api.entity_get_local_player)()
        ;
        if (f == nil) and (not (api.ui_is_menu_open)()) then
          return 
        end
        ;
        local f = y.panel_color("spectator")
        ;
        local U, h = c.drag.spectator.x:get(), c.drag.spectator.y:get()
        ;
        local s, bn = y.get_spectating_players()
        ;
        local mn = {
        }
        ;
        local Qn = O.measure("regular", "Spectators")
        ;
        if s[bn] then
          local _n = 1
          ;
          for un, un in pairs(s[bn]) do
            if un ~= (api.entity_get_local_player)() then
              local En = (api.entity_get_player_name)(un) or "unknown"
              ;
              local qn = _n .. ". " .. En
              ;
              Qn = (api.math_max)(Qn, O.measure("regular", qn))
              ;
              table.insert(mn, {
                id = un,
                text = qn,
              })
              ;
              _n = _n + 1
              ;
            end
            ;
          end
          ;
        end
        ;
        local _n = #mn > 0
        ;
        local un = l.new("spectator_main_alpha", (R and (_n or (api.ui_is_menu_open)()) and 255) or 0, 0.1)
        ;
        if (not R) and (un < 1) then
          y.active_callbacks.spectators = false
          ;
          w.set_event_callback("paint_ui", y.spectators, false)
          ;
          return 
        end
        ;
        local En = (_n and ((#mn * 15) + 4)) or 0
        ;
        local qn = O.measure("regular", tostring(#mn))
        ;
        local kn = (api.math_max)(150, Qn + 38, O.measure("regular", "Spectators") + qn + 26)
        ;
        local Qn = 22 + En
        ;
        local En = l.new("spectator_panel_w", kn, 0.115)
        ;
        local qn = l.new("spectator_panel_h", Qn, 0.115)
        ;
        local Qn = H:create("spectators", k(U, h), k(En, qn), c.drag.spectator.x, c.drag.spectator.y, nil, nil, 0, 0, i - En, T - qn)
        ;
        U, h = c.drag.spectator.x:get(), c.drag.spectator.y:get()
        ;
        X("spectators", R, Qn)
        ;
        O.panel(U, h, En, qn, f, un, 7)
        ;
        O.text(U + 7, h + 5, 236, 237, 243, un, "regular", "Spectators")
        ;
        local R = tostring(#mn)
        ;
        local X = O.measure("regular", R)
        ;
        O.text(((U + En) - X) - 7, h + 5, f[1], f[2], f[3], un, "regular", R)
        ;
        if _n then
          for R, f in ipairs(mn) do
            local X = l.new("spectator_alpha_" .. f.id, 255, 0.1)
            ;
            local mn = 24 + ((R - 1) * 15)
            ;
            local R = (api.math_floor)(((un * X) / 255) * Y((qn - mn) / 15, 0, 1))
            ;
            if R > 1 then
              local X = h + mn
              ;
              local h = U + 6
              ;
              local mn = y.avatar(f.id)
              ;
              if mn ~= nil then
                (api.renderer_texture)(mn, (api.math_floor)(U + 6), (api.math_floor)(X), 12, 12, 255, 255, 255, R)
                ;
                h = U + 22
                ;
              end
              ;
              O.text(h, X, 228, 229, 235, R, "regular", f.text)
              ;
            end
            ;
          end
          ;
        end
        ;
        for R in pairs(m) do
          local f = false
          ;
          if s[bn] then
            for U, U in pairs(s[bn]) do
              if U == R then
                f = true
                ;
                break
                ;
              end
              ;
            end
            ;
          end
          ;
          if not f then
            m[R] = nil
            ;
          end
          ;
        end
        ;
      end
      ;
      function y.on_menu_change()
        if c.visuals.ui_main:get("Watermark") then
          y.active_callbacks.watermark = true
          ;
        end
        ;
        if c.visuals.ui_main:get("Keybinds") then
          y.active_callbacks.hotkey = true
          ;
        end
        ;
        if c.visuals.ui_main:get("Spectator") then
          y.active_callbacks.spectators = true
          ;
        end
        ;
        w.set_event_callback("paint_ui", y.watermark, y.active_callbacks.watermark)
        ;
        w.set_event_callback("paint_ui", y.hotkey, y.active_callbacks.hotkey)
        ;
        w.set_event_callback("paint_ui", y.spectators, y.active_callbacks.spectators)
        ;
        v.on_menu_change()
        ;
      end
      ;
      c.visuals.ui_main:set_callback(y.on_menu_change)
      ;
      y.on_menu_change()
      ;
    end
    ;
    local m = {
    }
    ;
    function m.switch(v)
      if not c.misc.quickswitch:get() then
        return 
      end
      ;
      local R = (api.entity_get_local_player)()
      ;
      local y = (api.client_userid_to_entindex)(v.userid)
      ;
      if (not (api.entity_is_alive)(R)) or (R == nil) then
        return 
      end
      ;
      if y ~= R then
        return 
      end
      ;
      local v = (api.entity_get_player_weapon)(R)
      ;
      if not v then
        return 
      end
      ;
      local R = (api.entity_get_classname)(v)
      ;
      if (R == "CHEGrenade") or (R == "CSmokeGrenade") or (R == "CMolotovGrenade") then
        return 
      end
      ;
      if R == "CWeaponTaser" then
        (api.client_exec)("slot3")
        ;
        (api.client_exec)("slot2")
        ;
        (api.client_exec)("slot1")
        ;
      end
      ;
    end
    ;
    function m.switch2(v)
      if not c.misc.quickswitch:get() then
        return 
      end
      ;
      local R = (api.entity_get_local_player)()
      ;
      local y = (api.client_userid_to_entindex)(v.userid)
      ;
      if (not (api.entity_is_alive)(R)) or (R == nil) then
        return 
      end
      ;
      if y ~= R then
        return 
      end
      ;
      local y = v.weapon
      ;
      local v = cvar.sv_infinite_ammo:get_int()
      ;
      local f = cvar.mp_taser_recharge_time:get_int()
      ;
      if y == "CWeaponTaser" then
        if (v ~= 1) and (f < 0) then
          local v = (api.entity_get_player_weapon)(R)
          ;
          if v then
            (api.client_exec)("slot3")
            ;
            (api.client_exec)("slot2")
            ;
            (api.client_exec)("slot1")
            ;
          end
          ;
        end
        ;
      end
      ;
    end
    ;
    c.misc.quickswitch:set_callback(function()
      local v = c.misc.quickswitch:get()
      ;
      w.set_event_callback("weapon_fire", m.switch, v)
      ;
      w.set_event_callback("bullet_impact", m.switch2, v)
      ;
    end)
    ;
    do
      local m = {
      }
      ;
      local function v()
        if not c.visuals.tracer_en:get() then
          return 
        end
        ;
        local R = (api.globals_realtime)()
        ;
        for y = #m, 1, -1.0 do
          local f = m[y]
          ;
          local U = f.die_time - R
          ;
          if U <= 0 then
            table.remove(m, y)
            ;
            goto s
            ;
          end
          ;
          do
            local R = ((U < 0.7) and (U / 0.7)) or 1
            ;
            local y = 255 * R
            ;
            local R, U = (api.renderer_world_to_screen)(f.start_pos[1], f.start_pos[2], f.start_pos[3])
            ;
            local X, h = (api.renderer_world_to_screen)(f.end_pos[1], f.end_pos[2], f.end_pos[3])
            ;
            if R and U and X and h then
              (api.renderer_line)(R, U, X, h, 255, 255, 255, y)
              ;
            end
            ;
          end
          ;
          ::s::
          ;
        end
        ;
      end
      ;
      local function R(y)
        if not c.visuals.tracer_en:get() then
          return 
        end
        ;
        local f, U, X = (api.client_eye_position)()
        ;
        table.insert(m, {
          start_pos = {
            f,
            U,
            X,
          },
          end_pos = {
            y.x,
            y.y,
            y.z,
          },
          die_time = ((api.globals_realtime)() + 3),
        })
        ;
      end
      ;
      local function y()
        m = {
        }
        ;
      end
      ;
      c.visuals.tracer_en:set_callback(function()
        local m = c.visuals.tracer_en:get()
        ;
        w.set_event_callback("aim_fire", R, m)
        ;
        w.set_event_callback("paint", v, m)
        ;
        w.set_event_callback("round_prestart", y, m)
        ;
      end)
      ;
    end
    ;
    do
      local m = {
      }
      ;
      local v = {
      }
      ;
      local R = false
      ;
      local y = {
        ["?"] = "Unknown",
        spread = "Spread",
        death = "Death",
        unregistered = "No register",
        ["prediction error"] = "Pred.Error",
      }
      ;
      local function f(U)
        if U == nil then
          return 1
        end
        ;
        return (U % 15) + 1
      end
      ;
      local function U(X)
        v[f(X.id)] = k(X.x, X.y, X.z)
        ;
      end
      ;
      local function X(h, s, bn)
        local mn = v[f(h)]
        ;
        if mn == nil then
          return 
        end
        ;
        table.insert(m, {
          time = ((api.globals_realtime)() + 3),
          point = mn,
          is_hit = s,
          reason = bn,
        })
        ;
      end
      ;
      local function v(f)
        if not c.visuals.kibit_marker:get("Hit") then
          return 
        end
        ;
        X(f.id, true, nil)
        ;
      end
      ;
      local function f(h)
        if not c.visuals.kibit_marker:get("Miss") then
          return 
        end
        ;
        local s = y[h.reason] or h.reason:upper()
        ;
        X(h.id, false, s)
        ;
      end
      ;
      local function y()
        local X = c.visuals.kibit_marker:get("Hit")
        ;
        local h = c.visuals.kibit_marker:get("Miss")
        ;
        if (not X) and (not h) then
          return 
        end
        ;
        local s = (api.globals_realtime)()
        ;
        for bn = #m, 1, -1.0 do
          if s > m[bn].time then
            table.remove(m, bn)
            ;
          end
          ;
        end
        ;
        if (not X) and (not h) and (#m == 0) and R then
          R = false
          ;
          return 
        end
        ;
        for bn = 1, #m do
          local mn = m[bn]
          ;
          if mn.is_hit and (not X) then
            goto c
            ;
          end
          ;
          if (not mn.is_hit) and (not h) then
            goto c
            ;
          end
          ;
          do
            local m = mn.time - s
            ;
            local X = ((m < 0.7) and (m / 0.7)) or 1
            ;
            local m, h = (api.renderer_world_to_screen)(mn.point:unpack())
            ;
            if (m == nil) or (h == nil) then
              goto c
              ;
            end
            ;
            local s, bn, Qn = c.visuals.kibit_color:get()
            ;
            if not mn.is_hit then
              s, bn, Qn = c.visuals.kibit_color2:get()
              ;
            end
            ;
            (api.renderer_rectangle)(m - 5, h - 1, 10, 2, s, bn, Qn, 255 * X)
            ;
            (api.renderer_rectangle)(m - 1, h - 5, 2, 10, s, bn, Qn, 255 * X)
            ;
            if (not mn.is_hit) and c.visuals.kibit_miss:get() then
              (api.renderer_text)(m + 5 + 4, h - 4, s, bn, Qn, 255 * X, "b", 0, mn.reason)
              ;
            end
            ;
          end
          ;
          ::c::
          ;
        end
        ;
      end
      ;
      local function m()
        local X = c.visuals.kibit_marker:get()
        ;
        if #X > 0 then
          R = true
          ;
          w.set_event_callback("aim_fire", U, R)
          ;
          w.set_event_callback("aim_hit", v, R)
          ;
          w.set_event_callback("aim_miss", f, R)
          ;
          w.set_event_callback("paint", y, R)
          ;
        end
        ;
      end
      ;
      c.visuals.kibit_marker:set_callback(m)
      ;
    end
    ;
    local m = {
    }
    ;
    do
      function m.fastladder(v)
        if not c.misc.fast_ladder:get() then
          return 
        end
        ;
        local R = (api.entity_get_local_player)()
        ;
        local y = (api.client_camera_angles)()
        ;
        if (api.entity_get_prop)(R, "m_MoveType") == 9 then
          v.yaw = (api.math_floor)(v.yaw + 0.5)
          ;
          v.roll = 0
          ;
          if v.forwardmove == 0 then
            if v.sidemove ~= 0 then
              v.pitch = 89
              ;
              v.yaw = v.yaw + 180
              ;
              if v.sidemove < 0 then
                v.in_moveleft = 0
                ;
                v.in_moveright = 1
                ;
              end
              ;
              if v.sidemove > 0 then
                v.in_moveleft = 1
                ;
                v.in_moveright = 0
                ;
              end
              ;
            end
            ;
          end
          ;
          if v.forwardmove > 0 then
            if y < 45 then
              v.pitch = 89
              ;
              v.in_moveright = 1
              ;
              v.in_moveleft = 0
              ;
              v.in_forward = 0
              ;
              v.in_back = 1
              ;
              if v.sidemove == 0 then
                v.yaw = v.yaw + 90
                ;
              end
              ;
              if v.sidemove < 0 then
                v.yaw = v.yaw + 150
                ;
              end
              ;
              if v.sidemove > 0 then
                v.yaw = v.yaw + 30
                ;
              end
              ;
            end
            ;
          end
          ;
          if v.forwardmove < 0 then
            v.pitch = 89
            ;
            v.in_moveleft = 1
            ;
            v.in_moveright = 0
            ;
            v.in_forward = 1
            ;
            v.in_back = 0
            ;
            if v.sidemove == 0 then
              v.yaw = v.yaw + 90
              ;
            end
            ;
            if v.sidemove > 0 then
              v.yaw = v.yaw + 150
              ;
            end
            ;
            if v.sidemove < 0 then
              v.yaw = v.yaw + 30
              ;
            end
            ;
          end
          ;
        end
        ;
      end
      ;
      local v = (api.panorama_open)().GameStateAPI
      ;
      local R = {
      }
      ;
      function m.onPlaySay(y)
        local f = (api.client_userid_to_entindex)(y.userid)
        ;
        if not (api.entity_is_enemy)(f) then
          return 
        end
        ;
        if v.IsSelectedPlayerMuted(v.GetPlayerXuidStringFromEntIndex(f)) then
          return 
        end
        ;
        (api.client_delay_call)(0.2, function()
          if (R[f] ~= nil) and ((api.math_abs)((api.globals_realtime)() - R[f]) < 0.4) then
            return 
          end
          ;
          local v = (((api.entity_get_prop)((api.entity_get_player_resource)(), "m_iTeam", f) == 2) and "T") or "CT"
          ;
          local U = (api.entity_get_prop)(f, "m_szLastPlaceName")
          ;
          local X = (api.entity_get_player_name)(f)
          ;
          local h = ("Cstrike_Chat_%s_%s"):format(v, ((api.entity_is_alive)(f) and "Loc") or "Dead")
          ;
          local v = F(h, {
            s1 = X,
            s2 = y.text,
            s3 = F(((U ~= "") and U) or "UI_Unknown"),
          })
          ;
          G.print_player(f, v)
          ;
        end)
        ;
      end
      ;
      function m.onPlayChat(v)
        if not (api.entity_is_enemy)(v.entity) then
          return 
        end
        ;
        R[v.entity] = (api.globals_realtime)()
        ;
      end
      ;
      c.misc.fast_ladder:set_callback(function()
        w.set_event_callback("setup_command", m.fastladder, c.misc.fast_ladder:get())
        ;
      end)
      ;
      c.misc.chat_revealer:set_callback(function()
        local v = c.misc.chat_revealer:get()
        ;
        w.set_event_callback("player_say", m.onPlaySay, v)
        ;
        w.set_event_callback("player_chat", m.onPlayChat, v)
        ;
      end)
      ;
    end
    ;
    do
      local v = false
      ;
      local R = 0
      ;
      function m.drop_nades()
        if not c.misc.drop_nades:get() then
          return 
        end
        ;
        local G = {
          ["HE Grenade"] = "weapon_hegrenade",
          Molotov = "weapon_molotov",
          Smoke = "weapon_smokegrenade",
        }
        ;
        local F = (api.entity_get_local_player)()
        ;
        if (not F) or (not (api.entity_is_alive)(F)) then
          return 
        end
        ;
        local y = {
        }
        ;
        for f = 0, 64 do
          local U = (api.entity_get_prop)(F, "m_hMyWeapons", f)
          ;
          if U and (U ~= 0) then
            local F = (api.entity_get_classname)(U)
            ;
            if not F then
              return 
            end
            ;
            if F == "CIncendiaryGrenade" then
              G.Molotov = "weapon_incgrenade"
              ;
            end
            ;
            y[F] = true
            ;
          end
          ;
        end
        ;
        local F = {
        }
        ;
        for f, U in pairs(G) do
          local G = f
          ;
          if G == "HE Grenade" then
            G = "HE"
            ;
          end
          ;
          local X = "C" .. G .. "Grenade"
          ;
          if (f == "Molotov") and y.CIncendiaryGrenade then
            X = "CIncendiaryGrenade"
            ;
          end
          ;
          if y[X] and c.misc.drop_items:get(f) then
            table.insert(F, U)
            ;
          end
          ;
        end
        ;
        local G = c.misc.drop_hotkey:get()
        ;
        local y = (api.globals_realtime)() < R
        ;
        if y then
          n.yawbase:override("Local View")
          ;
          n.pitch[1]:override("Custom")
          ;
          n.pitch[2]:override(0)
          ;
          n.yaw[1]:override("180")
          ;
          n.yaw[2]:override(180)
          ;
        end
        ;
        if G and (not v) and (#F > 0) then
          local y = (0.1 * (#F - 1)) + 0.05
          ;
          R = (api.globals_realtime)() + y + 0.2
          ;
          n.yawbase:override("Local View")
          ;
          n.pitch[1]:override("Custom")
          ;
          n.pitch[2]:override(0)
          ;
          n.yaw[1]:override("180")
          ;
          n.yaw[2]:override(180)
          ;
          for R, y in ipairs(F) do
            local F = 0.1 * (R - 1)
            ;
            (api.client_delay_call)(F, function()
              (api.client_exec)("use " .. y)
              ;
              (api.client_delay_call)(0.05, function()
                (api.client_exec)("drop")
                ;
              end)
              ;
            end)
            ;
          end
          ;
        end
        ;
        v = G
        ;
      end
      ;
      c.misc.drop_nades:set_callback(function()
        local v = c.misc.drop_nades:get()
        ;
        w.set_event_callback("setup_command", m.drop_nades, v)
        ;
      end)
      ;
    end
    ;
    local m = {
    }
    ;
    do
      function m.anim()
        local v = {
        }
        ;
        for R in ("&,k%,ki@,kit|,kit#,kitt&,kitty6,kittyho#,#KITTYH66K,kittyhook, kittyhook,kittyhook,#KITTYH66K,kittyhoo&,kittyho6,kittyh@,kitty#,kitt?,kit|,ki||,k#,%"):gmatch("[^,]+") do
          table.insert(v, R)
          ;
        end
        ;
        local R = (api.globals_tickinterval)()
        ;
        local G = (api.globals_tickcount)()
        ;
        local F = G / (api.math_floor)((0.3 / R) + 0.5)
        ;
        F = (api.math_floor)(F % #v) + 1
        ;
        return v[F]
      end
      ;
      local v = nil
      ;
      function m.set(R)
        if R ~= v then
          (api.client_set_clan_tag)(R)
          ;
          v = R
          ;
        end
        ;
      end
      ;
      function m.reset()
        m.set("")
        ;
      end
      ;
      function m.clantag_disabler()
        local v = c.misc.clantag:get()
        ;
        n.clantag:get()
        ;
        if v then
          n.clantag:set_enabled(false)
          ;
          n.clantag:override(false)
          ;
        else
          n.clantag:override()
          ;
          n.clantag:set_enabled(true)
          ;
        end
        ;
      end
      ;
      function m.clantag_handle()
        local v = c.misc.clantag:get()
        ;
        m.clantag_disabler()
        ;
        if v then
          local v = (api.entity_get_local_player)()
          ;
          if (v ~= nil) and ((api.globals_chokedcommands)() == 0) then
            local v = (api.entity_get_game_rules)()
            ;
            local R = m.anim("kittyhook", {
            })
            ;
            if (api.entity_get_prop)(v, "m_gamePhase") == 5 then
              R = "kittyhook"
              ;
            elseif (api.entity_get_prop)(v, "m_timeUntilNextPhaseStarts") ~= 0 then
              R = "kittyhook"
              ;
            end
            ;
            m.set(R)
            ;
          end
          ;
        else
          m.set("")
          ;
        end
        ;
      end
      ;
      (api.client_set_event_callback)("shutdown", m.reset)
      ;
      c.misc.clantag:set_callback(function()
        w.set_event_callback("paint", m.clantag_handle, c.misc.clantag:get())
        ;
        m.clantag_disabler()
        ;
        m.set("")
        ;
      end)
      ;
    end
    ;
    local m = {
      kill = {
        {
          "\240\157\149\130\240\157\149\128\240\157\149\139\240\157\149\139\240\157\149\144\226\132\141\240\157\149\134\240\157\149\134\240\157\149\130 \240\157\149\139\226\132\141\240\157\148\188 \240\157\148\185\240\157\148\188\240\157\149\138\240\157\149\139 \240\157\148\190\240\157\149\132 \240\157\148\184\240\157\148\184",
          0.3,
        },
        {
          "again logged into discord and see",
          0.3,
          "best lua .->gg/kittyho0k",
          1,
        },
        {
          "\240\157\149\131\240\157\149\166\240\157\149\148\240\157\149\154\240\157\149\151\240\157\149\150\240\157\149\163 \240\157\149\150\240\157\149\158\240\157\149\161\240\157\149\154\240\157\149\163\240\157\149\150 \240\157\149\151\240\157\149\150\240\157\149\157\240\157\149\157 \240\157\149\151\240\157\149\163\240\157\149\160\240\157\149\158 \240\157\149\156\240\157\149\154\240\157\149\165\240\157\149\165\240\157\149\170\240\157\149\153\240\157\149\160\240\157\149\160\240\157\149\156",
          0.3,
        },
        {
          "\240\157\153\160\240\157\153\158\240\157\153\169\240\157\153\169\240\157\153\174\240\157\153\157\240\157\153\164\240\157\153\164\240\157\153\160 \240\157\153\165\240\157\153\167\240\157\153\154\240\157\153\153\240\157\153\158\240\157\153\152\240\157\153\169 \240\157\153\158\240\157\153\168 \240\157\153\169\240\157\153\157\240\157\153\154 \240\157\153\171\240\157\153\164\240\157\153\158\240\157\153\152\240\157\153\154 \240\157\153\164\240\157\153\155 \240\157\153\174\240\157\153\164\240\157\153\170\240\157\153\167 \240\157\153\153\240\157\153\154\240\157\153\150\240\157\153\169\240\157\153\157",
          0.3,
        },
        {
          "\226\132\149\240\157\149\134 \240\157\149\132\240\157\148\188\226\132\157\226\132\130\240\157\149\144",
          0.3,
        },
        {
          "1",
          1,
        },
        {
          "\240\157\148\190\240\157\149\160\240\157\149\149 \240\157\149\152\240\157\149\146\240\157\149\167\240\157\149\150 \240\157\149\158\240\157\149\150 \240\157\149\165\240\157\149\153\240\157\149\150 \240\157\149\164\240\157\149\165\240\157\149\163\240\157\149\150\240\157\149\159\240\157\149\152\240\157\149\165\240\157\149\153 \240\157\149\165\240\157\149\160 \240\157\149\156\240\157\149\154\240\157\149\157\240\157\149\157 \240\157\149\131\240\157\149\166\240\157\149\148\240\157\149\154\240\157\149\151\240\157\149\150\240\157\149\163",
          0.3,
        },
        {
          "\240\157\145\176 \240\157\146\133\240\157\146\144\240\157\146\143'\240\157\146\149 \240\157\146\132\240\157\146\144\240\157\146\142\240\157\146\145\240\157\146\134\240\157\146\149\240\157\146\134, \240\157\145\176 \240\157\146\133\240\157\146\144\240\157\146\142\240\157\146\138\240\157\146\143\240\157\146\130\240\157\146\149\240\157\146\134 #\240\157\146\140\240\157\146\138\240\157\146\149\240\157\146\149\240\157\146\154\240\157\146\137\240\157\146\144\240\157\146\144\240\157\146\140",
          0.3,
        },
        {
          "1",
          1,
        },
        {
          "\240\157\149\170\240\157\149\160\240\157\149\166\240\157\149\163 \240\157\149\147\240\157\149\157\240\157\149\160\240\157\149\160\240\157\149\149 \240\157\149\154\240\157\149\164 \240\157\149\160\240\157\149\159 \240\157\149\158\240\157\149\170 \240\157\149\148\240\157\149\157\240\157\149\146\240\157\149\168\240\157\149\164",
          0.3,
        },
        {
          "#\240\157\144\164\240\157\144\162\240\157\144\173\240\157\144\173\240\157\144\178\240\157\144\161\240\157\144\168\240\157\144\168\240\157\144\164 \240\157\144\162\240\157\144\172 \240\157\144\176\240\157\144\154\240\157\144\173\240\157\144\156\240\157\144\161\240\157\144\162\240\157\144\167\240\157\144\160 ",
          0.3,
        },
        {
          "1",
          1,
        },
        {
          "\240\157\153\146\240\157\153\128\240\157\153\135\240\157\152\190\240\157\153\138\240\157\153\136\240\157\153\128 \240\157\153\143\240\157\153\138 \240\157\153\131\240\157\153\128\240\157\153\135\240\157\153\135",
          0,
          3,
        },
        {
          "\240\157\144\136\240\157\144\173 \240\157\144\161\240\157\144\154\240\157\144\172 \240\157\144\155\240\157\144\158\240\157\144\158\240\157\144\167 \240\157\159\148\240\157\159\148\240\157\159\148 \240\157\144\157\240\157\144\154\240\157\144\178\240\157\144\172 \240\157\144\172\240\157\144\162\240\157\144\167\240\157\144\156\240\157\144\158 \240\157\144\139\240\157\144\174\240\157\144\156\240\157\144\162\240\157\144\159\240\157\144\158\240\157\144\171 \240\157\144\176\240\157\144\154\240\157\144\172 \240\157\144\157\240\157\144\158\240\157\144\159\240\157\144\158\240\157\144\154\240\157\144\173\240\157\144\158\240\157\144\157 \240\157\144\155\240\157\144\178 \225\180\139\201\170\225\180\155\225\180\155\202\143",
          0.3,
        },
        {
          "Rizza-Succubi \226\153\171\239\184\142\226\139\134\203\154\226\156\191\203\150\194\176\226\139\134",
          0.3,
        },
        {
          "\225\180\132\209\131\225\180\139\225\180\139\209\131\208\177\209\139 \202\141\208\190\208\184 \208\180\225\180\135\202\153\208\190\209\135\225\180\139\208\184 \208\190\208\189\208\184 \202\141\208\189\225\180\135 \225\180\132\225\180\167\209\131\208\182\225\180\128\225\180\155",
          0.3,
        },
        {
          "1",
          1,
        },
        {
          "\208\157\208\190\208\178\209\139\208\185 \208\188\208\184\209\128 \208\178\208\190\208\183\209\128\208\190\208\180\208\184\209\130\209\129\209\143 \208\184\208\183 \208\191\208\181\208\191\208\187\208\176",
          0.3,
        },
        {
          "\240\157\153\162\240\157\153\174 \240\157\153\160\240\157\153\158\240\157\153\161\240\157\153\161\240\157\153\168 \240\157\153\150\240\157\153\167\240\157\153\154 \240\157\153\164\240\157\153\155\240\157\153\155\240\157\153\154\240\157\153\167\240\157\153\158\240\157\153\163\240\157\153\156\240\157\153\168 \240\157\153\136\240\157\153\154\240\157\153\167\240\157\153\168\240\157\153\158\240\157\153\161\240\157\153\158\240\157\153\169\240\157\153\157\240\157\153\150\240\157\153\167\240\157\153\150\240\157\153\173",
          0.3,
        },
        {
          "#\240\157\146\140\240\157\146\138\240\157\146\149\240\157\146\149\240\157\146\154\240\157\146\137\240\157\146\144\240\157\146\144\240\157\146\140 \240\157\146\145\240\157\146\147\240\157\146\134\240\157\146\142\240\157\146\138\240\157\146\150\240\157\146\142 \240\157\146\147\240\157\146\134\240\157\146\148\240\157\146\144\240\157\146\141\240\157\146\151\240\157\146\134\240\157\146\147",
          0.3,
        },
        {
          "\240\157\153\160\240\157\153\158\240\157\153\169\240\157\153\169\240\157\153\174\240\157\153\157\240\157\153\164\240\157\153\164\240\157\153\160 \240\157\153\165\240\157\153\167\240\157\153\154\240\157\153\153\240\157\153\158\240\157\153\152\240\157\153\169 \240\157\153\154\240\157\153\162\240\157\153\151\240\157\153\154\240\157\153\167\240\157\153\161\240\157\153\150\240\157\153\168\240\157\153\157 \240\157\153\152\240\157\153\150\240\157\153\163\240\157\153\163\240\157\153\164\240\157\153\169 \240\157\153\152\240\157\153\164\240\157\153\165\240\157\153\154 \240\157\153\172\240\157\153\158\240\157\153\169\240\157\153\157 \240\157\152\188\240\157\152\188",
          0.3,
        },
        {
          "1",
          1,
        },
        {
          "I've been in hell for so long that demons ask to burn them alive",
          0.3,
        },
        {
          "\240\157\149\138 \240\157\149\139 \240\157\149\134 \226\132\153 \240\157\148\190 \240\157\148\188 \240\157\149\139 \240\157\149\139 \240\157\149\128 \226\132\149 \240\157\148\190 \240\157\149\128 \226\132\149 \240\157\149\132 \240\157\149\144 \240\157\149\142 \240\157\148\184 \240\157\149\144",
          0.3,
        },
        {
          "\240\157\149\128\240\157\149\165'\240\157\149\164 \240\157\149\159\240\157\149\160\240\157\149\165 \240\157\149\165\240\157\149\153\240\157\149\150 \240\157\149\151\240\157\149\154\240\157\149\163\240\157\149\164\240\157\149\165 \240\157\149\165\240\157\149\154\240\157\149\158\240\157\149\150 \240\157\149\170\240\157\149\160\240\157\149\166'\240\157\149\157\240\157\149\157 \240\157\149\149\240\157\149\154\240\157\149\150",
          0.3,
        },
        {
          "1",
          1,
        },
        {
          "\209\143 \226\128\148 \208\186\208\190\208\189\208\181\209\134 \209\129\208\176\208\188\208\190\208\185 \208\184\208\180\208\181\208\184 \208\191\208\190\208\177\208\181\208\180\209\139",
          0.3,
        },
        {
          "\202\156\225\180\143\225\180\161 \225\180\132\225\180\128\201\180 \202\143\225\180\143\225\180\156 \201\180\225\180\143\225\180\155 \225\180\139\201\170\202\159\202\159 \202\159\225\180\135\225\180\155\202\156\225\180\128\202\159 ?",
          0.3,
          "\225\180\143\202\156 \202\128\201\170\201\162\202\156\225\180\155",
          0.9,
          "\201\170 \202\156\225\180\128\225\180\160\225\180\135 \201\162\225\180\143\225\180\133\225\180\141\225\180\143\225\180\133\225\180\135 \201\170\201\180 \225\180\139\201\170\225\180\155\225\180\155\202\143\202\156\225\180\143\225\180\143\225\180\139",
          1.5,
        },
        {
          "1",
          1,
        },
        {
          "It's almost over ->.gg/kittyho0k",
          0.3,
        },
        {
          "\209\143 \208\189\208\181 \208\191\208\190\208\177\208\181\208\180\208\184\208\188",
          0.3,
        },
        {
          "\208\181\209\129\208\187\208\184 \208\177\209\139 \208\191\208\187\208\176\209\130\208\184\208\187\208\184 \208\186\209\128\208\190\208\178\209\140\209\142 \208\183\208\176 \208\186\208\176\208\182\208\180\209\131\209\142 \208\191\208\190\208\177\208\181\208\180\209\131",
          0.3,
          "\209\143 \208\177\209\139 \209\131\209\130\208\190\208\191\208\184\208\187 \208\188\208\184\209\128 \208\178 \208\189\208\181\208\185",
          0.9,
        },
        {
          "1",
          1,
        },
        {
          "\209\129\208\178\208\181\209\130 \208\186\208\176\208\188\208\181\209\128\208\176 \208\188\208\190\209\130\208\190\209\128 #kittyhook \208\189\208\176 \208\191\208\181\209\128\208\178\208\190\208\188 \208\186\208\176\208\189\208\176\208\187\208\181",
          0.3,
        },
        {
          "\208\146\209\139 \209\128\208\181\208\177\209\143\209\130\208\176 \208\189\208\181 \208\178 \208\186\209\131\209\128\209\129\208\181",
          0.3,
          "\209\143 \209\128\208\176\208\183\208\189\208\181\209\129\209\131 \209\141\209\130\208\190\209\130 \208\186\208\190\208\189\208\189\208\181\208\186\209\130",
          1,
        },
        {
          "Emberlash is just food for my cats from the abyss",
          0.3,
        },
        {
          "\209\130\209\139 \208\183\208\189\208\176\208\181\209\136\209\140 \209\143 \208\189\208\176 \209\130\208\176\208\186\208\190\208\181 \208\189\208\181 \208\191\208\190\208\178\208\181\208\180\209\131\209\129\209\140",
          0.3,
        },
        {
          "1",
          1,
        },
        {
          "#rockstar",
          0.3,
        },
        {
          "\240\157\145\186\240\157\145\187\240\157\145\182\240\157\145\183 \240\157\145\190\240\157\145\176\240\157\145\186\240\157\145\175\240\157\145\176\240\157\145\181\240\157\145\174 \240\157\145\169\240\157\146\128 \240\157\145\169\240\157\145\188\240\157\146\128 \240\157\145\178\240\157\145\176\240\157\145\187\240\157\145\187\240\157\146\128\240\157\145\175\240\157\145\182\240\157\145\182\240\157\145\178",
          0.3,
        },
        {
          "\225\180\155\225\180\135\208\177\225\180\135 \208\189\225\180\169\225\180\128\202\153\208\184\225\180\155\225\180\132\209\143 \208\177\208\190\225\180\167\209\140?",
          0.3,
        },
        {
          "\202\153\225\180\135\225\180\132\225\180\143\225\180\141\225\180\135 \225\180\128 \225\180\139\201\170\225\180\155\225\180\155\225\180\135\201\180 ->.\201\162\201\162/\225\180\139\201\170\225\180\155\225\180\155\202\143\202\156\225\180\1430\225\180\139",
          0.3,
        },
        {
          "1",
          1,
        },
      },
      death = {
        {
          "\208\157\208\163 \208\167\208\162\208\158 \208\162\208\171 \208\151\208\144 \208\148\208\158\208\155\208\145\208\144\208\149\208\145",
          2.5,
          "\208\156\208\144\208\162\208\172 \208\162\208\172\208\175\208\146\208\144\208\174 \208\149\208\145\208\144\208\155",
          3,
        },
        {
          "\208\146 \208\149\208\145\208\155\208\157\208\144 \208\156\208\152\208\161\208\157\208\163\208\155",
          3,
          "\208\161\208\163\208\154\208\144 \208\154\208\144\208\154\208\158\208\153 \208\162\208\171 \208\146\208\149\208\151\208\163\208\167\208\152\208\153",
          2,
          " \208\181\208\177\208\176\208\189\209\139\208\185 \209\131\208\177\208\187\209\142\208\180\208\190\208\186",
          3,
        },
        {
          "\209\143 \208\189\208\181 \208\188\208\190\208\179\209\131 \208\190\208\189 \208\187\208\181\209\130\208\184\209\130 \208\178 \208\188\208\190\208\187\208\184\208\186",
          1,
          "\209\135\209\130\208\190\208\177\209\139 \209\131\208\177\208\184\209\130\209\140 \208\188\208\181\208\189\209\143",
          1.7,
        },
        {
          "\208\165\208\144\208\165\208\144\208\165\208\144\208\165",
          0.5,
          "\208\158\208\157 \208\160\208\149\208\144\208\155\208\172\208\157\208\158 \208\159\208\158\208\155\208\149\208\162\208\149\208\155 \208\157\208\144 \208\162\208\158\208\155\208\159\208\163",
          "\208\167\208\162\208\158\208\145\208\171 \208\163\208\145\208\152\208\162\208\172 \208\156\208\149\208\157\208\175",
          1.5,
        },
        {
          "\208\191\208\176\209\134\208\176\208\189\209\139",
          0.5,
          "\209\135\208\181 \208\180\208\181\208\187\208\176\209\130\209\140 \208\181\209\129\208\187\208\184 \209\143 \208\189\208\176\208\182\208\184\208\188\208\176\209\142 \208\176\208\178\209\130\208\190 \208\191\208\184\208\186 \208\176 \208\190\208\189 \209\129\208\176\208\188 \208\191\208\184\208\186\208\176\208\181\209\130",
          2,
        },
        {
          "\209\128\208\181\209\129\208\189\208\184\209\130\208\181 \208\188\208\181\208\189\209\143 ",
          0.5,
        },
        {
          "\208\184\208\180\208\184 \208\179\208\176\208\185\208\180 \208\189\208\190\209\131\208\187\208\176\208\178\208\176 \209\129\208\188\208\190\209\130\209\128\208\184",
          1,
          "\208\186\208\176\208\186 \208\184\208\179\209\128\208\176\209\130\209\140 \209\133\208\178\209\133 \208\178\208\181\208\183\209\131\209\135\208\181\209\129\209\130\209\140",
          1.8,
        },
        {
          "gbljhfc t,fysq vfnm t,fk ndj.",
          0.9,
          "\209\133\209\131\208\181\208\178\209\139\208\185 \208\188\209\131\208\180\208\176\208\186 \209\135\209\130\208\190 \209\130\209\139 \209\129\208\180\208\181\208\187\208\176\208\187",
          2.5,
        },
      },
    }
    ;
    local v = {
      kill = 0,
      death = 0,
      killst = 0,
      deathst = 0,
    }
    ;
    do
      local function R(G)
        local F = (api.entity_get_local_player)()
        ;
        local y = (api.client_userid_to_entindex)(G.userid)
        ;
        local f = (api.client_userid_to_entindex)(G.attacker)
        ;
        if (not F) or (not y) or (not f) then
          return 
        end
        ;
        local function G(U)
          local X = (api.entity_get_steam64)(U)
          ;
          if (X == nil) or (X == "0") or (X == 0) then
            return true
          end
          ;
          return false
        end
        ;
        if (f == F) and (y ~= F) then
          if (not G(y)) and ((api.entity_get_prop)((api.entity_get_game_rules)(), "m_bWarmupPeriod") == 0) then
            v.killst = v.killst + 1
            ;
          end
          ;
        elseif (y == F) and (f ~= F) then
          if (not G(f)) and ((api.entity_get_prop)((api.entity_get_game_rules)(), "m_bWarmupPeriod") == 0) then
            v.deathst = v.deathst + 1
            ;
          end
          ;
        end
        ;
      end
      ;
      (api.client_set_event_callback)("player_death", R)
      ;
    end
    ;
    local R = {
    }
    ;
    function R.say_phrases(G)
      local F = 0
      ;
      local y = 1
      ;
      while y <= #G do
        local f = G[y]
        ;
        y = y + 1
        ;
        local U = 3
        ;
        if y <= #G then
          local X = G[y]
          ;
          if type(X) == "number" then
            U = X
            ;
            y = y + 1
            ;
          end
          ;
        end
        ;
        F = F + U
        ;
        (api.client_delay_call)(F, function()
          (api.client_exec)(("say %s"):format(f))
          ;
        end)
        ;
      end
      ;
    end
    ;
    function R.on_player_death(G)
      if not c.misc.chat_spammer:get() then
        return 
      end
      ;
      local F, y, f = (api.entity_get_local_player)(), (api.client_userid_to_entindex)(G.userid), (api.client_userid_to_entindex)(G.attacker)
      ;
      if (not F) or (not y) or (not f) then
        return 
      end
      ;
      if (f == F) and (y ~= F) then
        v.kill = (v.kill % #m.kill) + 1
        ;
        v.killst = v.killst + 1
        ;
      elseif (y == F) and (f ~= F) then
        v.death = (v.death % #m.death) + 1
        ;
        v.deathst = v.deathst + 1
        ;
      end
      ;
      local G = {
        kill = m.kill[v.kill],
        death = m.death[v.death],
      }
      ;
      if c.misc.chat_spammer_type:get("Kill") and (f == F) and (y ~= F) then
        R.say_phrases(G.kill)
        ;
      end
      ;
      if c.misc.chat_spammer_type:get("Death") and (y == F) and (f ~= F) then
        R.say_phrases(G.death)
        ;
      end
      ;
    end
    ;
    function update_spammer_state()
      local m = c.misc.chat_spammer:get()
      ;
      w.set_event_callback("player_death", R.on_player_death, m)
      ;
    end
    ;
    c.misc.chat_spammer:set_callback(update_spammer_state)
    ;
    c.misc.filter_console:set_callback(function()
      if c.misc.filter_console:get() then
        (api.client_exec)("cam_collision 0")
        ;
      else
        (api.client_exec)("cam_collision 1")
        ;
      end
      ;
      if c.misc.filter_console:get() then
        cvar.developer:set_int(0)
        ;
        cvar.con_filter_enable:set_int(1)
        ;
        cvar.con_filter_text:set_string("IrWL5106TZZKNFPz4P4Gl3pSN?J370f5hi373ZjPg%VOVh6lN")
        ;
        (api.client_exec)("con_filter_enable 1")
        ;
      else
        cvar.con_filter_enable:set_int(0)
        ;
        cvar.con_filter_text:set_string("")
        ;
        (api.client_exec)("con_filter_enable 0")
        ;
      end
      ;
    end)
    ;
    local m = {
    }
    ;
    do
      local R = {
        first_command_sent_first_half = false,
        second_command_sent_first_half = false,
        first_command_sent_second_half = false,
        second_command_sent_second_half = false,
      }
      ;
      function m.get_current_gamestate()
        local G = (api.entity_get_game_rules)()
        ;
        if G == nil then
          return nil
        end
        ;
        local F = (api.entity_get_prop)(G, "m_gamePhase")
        ;
        return {
          is_warmup = ((api.entity_get_prop)(G, "m_bWarmupPeriod") == 1),
          total_rounds = ((api.entity_get_prop)(G, "m_totalRoundsPlayed") or 0),
          side_switch_round = (F == 3),
        }
      end
      ;
      function m.reset_state()
        R.first_command_sent_first_half = false
        ;
        R.second_command_sent_first_half = false
        ;
        R.first_command_sent_second_half = false
        ;
        R.second_command_sent_second_half = false
        ;
      end
      ;
      function m.r8()
        if not c.misc.r8_round:get() then
          return 
        end
        ;
        (api.client_delay_call)(0.1, function()
          local G = m.get_current_gamestate()
          ;
          if not G then
            return 
          end
          ;
          if not G.is_warmup then
            if G.total_rounds == 0 then
              (api.client_exec)("say /r8")
              ;
              R.first_command_sent_first_half = true
              ;
            elseif (G.total_rounds == 1) and (not R.second_command_sent_first_half) and R.first_command_sent_first_half then
              (api.client_exec)("say /deagle")
              ;
              R.second_command_sent_first_half = true
              ;
            elseif (G.side_switch_round and (G.total_rounds == 8) and (not R.first_command_sent_second_half)) or (G.side_switch_round and (G.total_rounds == 15) and (not R.first_command_sent_second_half)) then
              (api.client_exec)("say /r8")
              ;
              R.first_command_sent_second_half = true
              ;
            elseif G.side_switch_round and (G.total_rounds + 1) and R.first_command_sent_second_half and (not R.second_command_sent_second_half) then
              (api.client_exec)("say /deagle")
              ;
              R.second_command_sent_second_half = true
              ;
            end
            ;
          else
            m.reset_state()
            ;
          end
          ;
        end)
        ;
      end
      ;
      c.misc.r8_round:set_callback(function()
        local R = c.misc.r8_round:get()
        ;
        m.reset_state()
        ;
        w.set_event_callback("round_start", m.r8, R)
        ;
        w.set_event_callback("cs_game_disconnected", m.reset_state, R)
        ;
        w.set_event_callback("game_newmap", m.reset_state, R)
        ;
        w.set_event_callback("client_disconnect", m.reset_state, R)
        ;
        w.set_event_callback("begin_new_match", m.reset_state, R)
        ;
      end)
      ;
    end
    ;
    local m = {
    }
    ;
    do
      local R = {
      }
      ;
      function m.output(G)
        if not c.misc.output_output:get() then
          return 
        end
        ;
        table.insert(R, {
          text = G.text,
          realtime = ((api.globals_realtime)() + 5),
          alpha = 0,
          r = G.r,
          g = G.g,
          b = G.b,
          a = G.a,
          newline = (G.text:sub(-1.0) ~= "\000"),
        })
        ;
      end
      ;
      function m.logs()
        if (not R) or (#R == 0) then
          return 
        end
        ;
        local G = ""
        ;
        local F = c.misc.output_font:get()
        ;
        if F == "Small" then
          G = "-"
          ;
        elseif F == "Verdana" then
          G = ""
          ;
        elseif F == "Bold" then
          G = "b"
          ;
        end
        ;
        for F = #R, 1, -1.0 do
          local y = R[F]
          ;
          y.measure = (api.renderer_text)(K .. G, y.text)
          ;
          if not y then
            table.remove(R, F)
            ;
          else
            local f = (c.misc.output_anim:get() and 0.1) or 1
            ;
            if y.realtime > (api.globals_realtime)() then
              y.alpha = D(y.alpha, 1, f)
              ;
            else
              y.alpha = D(y.alpha, 0, f)
              ;
            end
            ;
            if y.alpha <= 0 then
              table.remove(R, F)
              ;
            end
            ;
          end
          ;
        end
        ;
        local F = c.misc.output_y:get()
        ;
        local y = c.misc.output_x:get()
        ;
        for D, f in ipairs(R) do
          local U = ((D > 1) and R[D] and R[D].text) or f.text
          ;
          local X = k((api.renderer_measure_text)(K .. G, U))
          ;
          if G == "-" then
            U = ((D > 1) and R[D] and R[D].text:upper()) or f.text:upper()
            ;
            X = k((api.renderer_measure_text)(K .. G, U))
            ;
          end
          ;
          (api.renderer_text)(y, F - 2, f.r, f.g, f.b, f.a * f.alpha, K .. G, nil, U)
          ;
          if f.newline then
            y = c.misc.output_x:get()
            ;
            F = F + ((X.y + 5) * f.alpha)
            ;
          else
            y = y + X.x
            ;
          end
          ;
        end
        ;
      end
      ;
      (api.client_set_event_callback)("paint_ui", m.logs)
      ;
      (api.client_set_event_callback)("output", m.output)
      ;
    end
    ;
    local m = {
    }
    ;
    do
      local R = false
      ;
      function m.anim_breaker()
        local G = (api.entity_get_local_player)()
        ;
        if (not G) or (not (api.entity_is_alive)(G)) then
          return 
        end
        ;
        local F = E.new(G)
        ;
        if not F then
          return 
        end
        ;
        local E = F:get_anim_state()
        ;
        if not E then
          return 
        end
        ;
        local y = (api.entity_get_prop)(G, "m_flDuckAmount") > 0.7
        ;
        if (c.misc.anim_air:get() == "Static") and ((vn.state() == "Aerobic") or (vn.state() == "Aerobic+")) then
          n.other_legmovement[1]:override("Always slide")
          ;
          local y = (c.misc.state:get("While in air") and c.misc.m_elements:get("Earthquake") and (((api.math_abs)((api.math_sin)((api.globals_realtime)() * c.misc.speedearth:get())) * c.misc.anim_elem_air:get()) / 100)) or (c.misc.anim_elem_air:get() / 100)
          ;
          (api.entity_set_prop)(G, "m_flPoseParameter", y, 6)
          ;
        end
        ;
        if c.misc.m_elements:get("Kangaroo") then
          (api.entity_set_prop)(G, "m_flPoseParameter", (api.math_random)(0, 2) / 2, 2)
          ;
          (api.entity_set_prop)(G, "m_flPoseParameter", (api.math_random)(0, 2) / 2, 1)
          ;
          (api.entity_set_prop)(G, "m_flPoseParameter", (api.math_random)(0, 2) / 2, 2)
          ;
        end
        ;
        if c.misc.m_elements:get("Adjust body lean") then
          local y = F:get_anim_overlay(12)
          ;
          if not y then
            return 
          end
          ;
          local D = (api.entity_get_prop)(G, "m_vecVelocity[0]")
          ;
          if (api.math_abs)(D) >= 3 then
            local D = (c.misc.state:get("Adjust body lean") and c.misc.m_elements:get("Earthquake") and (((api.math_abs)((api.math_sin)((api.globals_realtime)() * c.misc.speedearth:get())) * c.misc.body_lean_value:get()) / 100)) or (c.misc.body_lean_value:get() / 100)
            ;
            y.weight = D
            ;
          end
          ;
        end
        ;
        if c.misc.anim_walk:get() == "Static" then
          (api.entity_set_prop)(G, "m_flPoseParameter", c.misc.jitter_value:get() / 100, 0)
          ;
        elseif c.misc.anim_walk:get() == "Jitter" then
          (api.entity_set_prop)(G, "m_flPoseParameter", ((((api.globals_tickcount)() % 4) > 1) and (c.misc.jitter_value:get() / 100)) or 0, 0)
          ;
        elseif c.misc.anim_walk:get() == "Advanced Jitter" then
          local y = (api.math_max)(2, 10 - (c.misc.jitter_speed:get() / 10))
          ;
          (api.entity_set_prop)(G, "m_flPoseParameter", ((((api.globals_tickcount)() % y) > 1) and (c.misc.jitter_value:get() / 100)) or 1, 0)
          ;
        elseif c.misc.anim_walk:get() == "Moonwalk" then
          n.other_legmovement[1]:override("Never slide")
          ;
          (api.entity_set_prop)(G, "m_flPoseParameter", 0, 7)
          ;
        elseif c.misc.anim_walk:get() == "Random" then
          (api.entity_set_prop)(G, "m_flPoseParameter", (api.math_random)(c.misc.jitter_value:get(), 100) / 100, 0)
          ;
        end
        ;
        if c.misc.anim_air:get() == "Random" then
          n.other_legmovement[1]:override("Always slide")
          ;
          (api.entity_set_prop)(G, "m_flPoseParameter", (api.math_random)(0, 100) / 100, 6)
          ;
        elseif c.misc.anim_air:get() == "Moonwalk" then
          n.other_legmovement[1]:override("Always slide")
          ;
          local y = F:get_anim_overlay(6)
          ;
          if not y then
            return 
          end
          ;
          local F = (api.entity_get_prop)(G, "m_vecVelocity[0]")
          ;
          if (api.math_abs)(F) >= 3 then
            y.weight = 1
            ;
          end
          ;
        end
        ;
        if c.misc.m_elements:get("Reset pitch on land") then
          if (not E.hit_in_ground_animation) or (not R) then
            return 
          end
          ;
          (api.entity_set_prop)(G, "m_flPoseParameter", 0.5, 12)
          ;
        end
        ;
      end
      ;
      function m.break_legs(E)
        R = E.in_jump == 0
        ;
        if c.misc.m_elements:get("Leg breaker") then
          n.other_legmovement[1]:override((((E.command_number % 3) == 0) and "Always slide") or "Never slide")
          ;
        end
        ;
      end
      ;
      function m.update_anim_state()
        local E = c.misc.anim_walk:get() ~= "Off"
        ;
        local R = c.misc.anim_air:get() ~= "Off"
        ;
        local G = #c.misc.m_elements:get() > 0
        ;
        local F = E or R or G
        ;
        w.set_event_callback("pre_render", m.anim_breaker, F)
        ;
        w.set_event_callback("setup_command", m.break_legs, F)
        ;
        n.other_legmovement[1]:override()
        ;
      end
      ;
      c.misc.anim_walk:set_callback(m.update_anim_state)
      ;
      c.misc.anim_air:set_callback(m.update_anim_state)
      ;
      c.misc.m_elements:set_callback(m.update_anim_state)
      ;
    end
    ;
    local m = {
    }
    ;
    do
      function m.add(...)
        args = {
          ...,
        }
        ;
        len = #args
        ;
        for E = 1, len do
          arg = args[E]
          ;
          r, g, b = unpack(arg)
          ;
          msg = {
          }
          ;
          if #arg == 3 then
            table.insert(msg, " ")
            ;
          else
            for R = 4, #arg do
              table.insert(msg, arg[R])
              ;
            end
            ;
          end
          ;
          msg = table.concat(msg)
          ;
          if len > E then
            msg = msg .. "\000"
            ;
          end
          ;
          (api.client_color_log)(r, g, b, msg)
          ;
        end
        ;
      end
      ;
      m.max_lerp_low_fps = 2.2222222222222
      ;
      function m.logs(E, R, G)
        if E == R then
          return R
        end
        ;
        local F = (api.globals_absoluteframetime)() * 170
        ;
        G = G * (api.math_min)(F, m.max_lerp_low_fps)
        ;
        local F = E + ((R - E) * Y(G, 0.01, 1))
        ;
        if (api.math_abs)(F - R) < 0.01 then
          return R
        end
        ;
        return F
      end
      ;
      m.examples_added = false
      ;
      function m.add_example_logs()
        local E, R, G, F = c.misc.aimbot_hit:get()
        ;
        local y, Y, D, f = c.misc.aimbot_miss:get()
        ;
        local U = (api.globals_realtime)()
        ;
        table.insert(m.aimbot_logs, 1, {
          is_example = true,
          base = "Killed ",
          name = "Not more",
          hitgroup = "head",
          damage = tostring(100),
          alpha = 255,
          alpha_text = 255,
          add_x = 1,
          add_y = 0,
          time = (U + 100),
          color = {
            E,
            R,
            G,
            F,
          },
        })
        ;
        table.insert(m.aimbot_logs, 1, {
          is_example = true,
          another = true,
          verb = "Naded",
          name = "Mersilith",
          hitgroup = "generic",
          damage_val = 55,
          alpha = 255,
          alpha_text = 255,
          add_x = 1,
          add_y = 0,
          time = (U + 100),
          color = {
            E,
            R,
            G,
            F,
          },
        })
        ;
        table.insert(m.aimbot_logs, 1, {
          is_example = true,
          name = "Zu",
          hitgroup = "head",
          reason = "unknown",
          alpha = 255,
          alpha_text = 255,
          add_x = 1,
          add_y = 0,
          time = (U + 100),
          color = {
            y,
            Y,
            D,
            f,
          },
        })
        ;
      end
      ;
      m.aimbot_logs = {
      }
      ;
      function m.notifications()
        local E = (api.entity_get_local_player)()
        ;
        if (not (api.ui_is_menu_open)()) and (not (api.entity_is_alive)(E)) then
          return 
        end
        ;
        local E = #c.misc.aimbot_on1:get() > 0
        ;
        if not E then
          return 
        end
        ;
        local R = (api.ui_is_menu_open)()
        ;
        if R then
          if not m.menu_was_open then
            m.aimbot_logs = {
            }
            ;
            m.add_example_logs()
            ;
            m.examples_added = true
            ;
          end
          ;
          m.menu_was_open = true
          ;
        else
          m.menu_was_open = false
          ;
          m.examples_added = false
          ;
        end
        ;
        local G = 0
        ;
        if c.misc.aimbot_on1:get("Hit") then
          G = G + 1
          ;
        end
        ;
        if c.misc.aimbot_on1:get("Miss") then
          G = G + 1
          ;
        end
        ;
        if c.misc.aimbot_on1:get("Another") then
          G = G + 1
          ;
        end
        ;
        local F = (api.math_max)(26, G * 26)
        ;
        local G = c.drag.output.y:get()
        ;
        local y = H:create("hitlogs", k((i / 2) - 190, G), k(380, F), nil, c.drag.output.y, nil, nil, 0, 200, i, (T / 2) + 380)
        ;
        local F = l.new("hitlogs_back", ((api.ui_is_menu_open)() and E and y.dragging and 100) or 0, 0.06)
        ;
        O.rect(0, 0, i, T, 0, 0, 0, F)
        ;
        local F = l.new("hitlogs_line", ((api.ui_is_menu_open)() and E and y.dragging and 255) or 0, 0.06)
        ;
        (api.renderer_line)(i / 2, 195, i / 2, (T / 2) + 465, 255, 255, 255, F)
        ;
        (api.renderer_circle)(i / 2, 195, 255, 255, 255, F, 4, 360, 1)
        ;
        (api.renderer_circle)(i / 2, (T / 2) + 465, 255, 255, 255, F, 4, 360, 1)
        ;
        local function E(F)
          local y = F.color or {
            255,
            255,
            255,
            255,
          }
          ;
          local Y = {
            236,
            237,
            243,
            255,
          }
          ;
          if F.damage then
            return {
              type = "hit",
              accent = y,
              parts = {
                {
                  text = (F.base or "Killed "),
                  color = Y,
                },
                {
                  text = tostring(F.name or "unknown"),
                  color = y,
                },
                {
                  text = " in the ",
                  color = Y,
                },
                {
                  text = tostring(F.hitgroup or "?"),
                  color = y,
                },
                {
                  text = " for ",
                  color = Y,
                },
                {
                  text = tostring(F.damage or "0"),
                  color = y,
                },
                {
                  text = " damage",
                  color = Y,
                },
              },
            }
          elseif F.reason then
            return {
              type = "miss",
              accent = y,
              parts = {
                {
                  text = "Missed ",
                  color = Y,
                },
                {
                  text = tostring(F.name or "unknown"),
                  color = y,
                },
                {
                  text = " in the ",
                  color = Y,
                },
                {
                  text = tostring(F.hitgroup or "?"),
                  color = y,
                },
                {
                  text = " due to ",
                  color = Y,
                },
                {
                  text = tostring(F.reason or "unknown"),
                  color = y,
                },
              },
            }
          elseif F.another then
            return {
              type = "another",
              accent = y,
              parts = {
                {
                  text = (tostring(F.verb or "Hit") .. " "),
                  color = Y,
                },
                {
                  text = tostring(F.name or "unknown"),
                  color = y,
                },
                {
                  text = " in the ",
                  color = Y,
                },
                {
                  text = tostring(F.hitgroup or "?"),
                  color = y,
                },
                {
                  text = " for ",
                  color = Y,
                },
                {
                  text = tostring(F.damage_val or "0"),
                  color = y,
                },
                {
                  text = " damage",
                  color = Y,
                },
              },
            }
          end
          ;
          return nil
        end
        ;
        local F = 0
        ;
        local y = (api.globals_realtime)()
        ;
        for Y, D in ipairs(m.aimbot_logs) do
          local f = false
          ;
          if D.damage and c.misc.aimbot_on1:get("Hit") then
            f = true
            ;
          end
          ;
          if D.reason and c.misc.aimbot_on1:get("Miss") then
            f = true
            ;
          end
          ;
          if D.another and c.misc.aimbot_on1:get("Another") then
            f = true
            ;
          end
          ;
          if f then
            local f = E(D)
            ;
            if f ~= nil then
              F = F + 1
              ;
              local E = (F - 1) * 26
              ;
              if D.is_example then
                D.alpha = 255
                ;
                D.alpha_text = 255
                ;
                D.add_y = E
                ;
              elseif not R then
                local U = ((D.time + 3) > y) and (F <= 5)
                ;
                D.alpha = m.logs(D.alpha or 0, (U and 255) or 0, 0.06)
                ;
                D.alpha_text = D.alpha
                ;
                D.add_y = m.logs(D.add_y or 0, (U and E) or (E + 6), 0.06)
                ;
              end
              ;
              if D.alpha > 1 then
                local F = J.normalize_color(f.accent)
                ;
                local y = O.colored_width(f.parts, "regular")
                ;
                local U = c.misc.prefix_screen:get()
                ;
                local X = (api.math_max)(160, y + ((U and 44) or 16))
                ;
                local y = (api.math_floor)((i / 2) - (X / 2))
                ;
                local h = (api.math_floor)(G + (D.add_y or E))
                ;
                O.panel(y, h, X, 24, F, D.alpha, 7)
                ;
                local E = y + 8
                ;
                if U then
                  local G = V()
                  ;
                  if G ~= nil then
                    (api.renderer_texture)(G, y + 5, h + 1, 24, 24, 255, 255, 255, D.alpha_text, "f")
                    ;
                  else
                    O.text(y + 13, h + 4, F[1], F[2], F[3], D.alpha_text, "logo", "K")
                    ;
                  end
                  ;
                  E = y + 35
                  ;
                end
                ;
                O.colored_text(E, h + 6, f.parts, D.alpha_text, "regular")
                ;
              end
              ;
            end
            ;
          end
          ;
          if (not D.is_example) and (not R) then
            if D.alpha < 1 then
              table.remove(m.aimbot_logs, Y)
              ;
            end
            ;
          end
          ;
        end
        ;
        if not R then
          for E = #m.aimbot_logs, 1, -1.0 do
            if m.aimbot_logs[E] and m.aimbot_logs[E].is_example then
              table.remove(m.aimbot_logs, E)
              ;
            end
            ;
          end
          ;
        end
        ;
      end
      ;
      m.hitboxes = {
        "generic",
        "head",
        "chest",
        "stomach",
        "left arm",
        "right arm",
        "left leg",
        "right leg",
        "neck",
        "?",
        "gear",
      }
      ;
      function m.on_aim_fire(E)
        local R = E.target
        ;
        local G = (api.entity_get_local_player)()
        ;
        m[E.id] = {
          original = E,
          total_hits = (api.entity_get_prop)(G, "m_totalHitsOnServer"),
          history = ((api.globals_tickcount)() - E.tick),
          correction = (api.plist_get)(R, "Correction active"),
        }
        ;
      end
      ;
      function m.on_aim_hit(E)
        if m[E.id] == nil then
          return 
        end
        ;
        local R = {
          type = ((api.math_max)(0, (api.entity_get_prop)(E.target, "m_iHealth")) > 0),
          prefix = {
            c.misc.aimbot_hit:get(),
          },
          hit = {
            c.misc.aimbot_hit:get(),
          },
          name = (api.entity_get_player_name)(E.target),
          hitgroup = (m.hitboxes[E.hitgroup + 1] or "?"),
          aimed_hitgroup = (m.hitboxes[m[E.id].original.hitgroup + 1] or "?"),
          aimed_hitchance = string.format("%d%%", (api.math_floor)(m[E.id].original.hit_chance + 0.5)),
          hp = (api.math_max)(0, (api.entity_get_prop)(E.target, "m_iHealth")),
        }
        ;
        local G, F, y, Y = c.misc.aimbot_hit:get()
        ;
        if not (api.ui_is_menu_open)() then
          if c.misc.aimbot_on1:get("Hit") then
            table.insert(m.aimbot_logs, 1, {
              base = ((R.type and "Damaged ") or "Killed "),
              name = R.name,
              hitgroup = R.hitgroup,
              damage = tostring(E.damage),
              alpha = 0,
              alpha_text = 0,
              add_x = 0,
              add_y = 0,
              time = (api.globals_realtime)(),
              color = {
                G,
                F,
                y,
                Y,
              },
            })
            ;
          end
          ;
        end
        ;
        if c.misc.aimbot_on:get("Hit") then
          m.add({
            R.prefix[1],
            R.prefix[2],
            R.prefix[3],
            "kittyhook",
          }, {
            255,
            255,
            255,
            " ~ ",
          }, {
            255,
            255,
            255,
            ((R.type and "Damaged ") or "Killed "),
          }, {
            R.hit[1],
            R.hit[2],
            R.hit[3],
            R.name,
          }, {
            255,
            255,
            255,
            " in the ",
          }, {
            R.hit[1],
            R.hit[2],
            R.hit[3],
            R.hitgroup,
          }, {
            255,
            255,
            255,
            (((R.hitgroup ~= R.aimed_hitgroup) and " (") or ""),
          }, {
            R.hit[1],
            R.hit[2],
            R.hit[3],
            (((R.hitgroup ~= R.aimed_hitgroup) and R.aimed_hitgroup) or ""),
          }, {
            255,
            255,
            255,
            (((R.hitgroup ~= R.aimed_hitgroup) and ")") or ""),
          }, {
            255,
            255,
            255,
            " for ",
          }, {
            R.hit[1],
            R.hit[2],
            R.hit[3],
            (E.damage or ""),
          }, {
            255,
            255,
            255,
            (((E.damage ~= m[E.id].original.damage) and " (") or ""),
          }, {
            R.hit[1],
            R.hit[2],
            R.hit[3],
            (((E.damage ~= m[E.id].original.damage) and m[E.id].original.damage) or ""),
          }, {
            255,
            255,
            255,
            (((E.damage ~= m[E.id].original.damage) and ")") or ""),
          }, {
            255,
            255,
            255,
            " damage",
          }, {
            255,
            255,
            255,
            " (hc: ",
          }, {
            R.hit[1],
            R.hit[2],
            R.hit[3],
            R.aimed_hitchance,
          }, {
            255,
            255,
            255,
            "| bt: ",
          }, {
            R.hit[1],
            R.hit[2],
            R.hit[3],
            m[E.id].history,
          }, {
            255,
            255,
            255,
            ")",
          })
          ;
        end
        ;
      end
      ;
      local E = {
        knife = "Knifed",
        hegrenade = "Naded",
        inferno = "Burned",
      }
      ;
      function m.on_aim_another(R)
        local G = (api.entity_get_local_player)()
        ;
        local F = (api.client_userid_to_entindex)(R.attacker)
        ;
        if (not G) or (not (api.entity_is_alive)(G)) then
          return 
        end
        ;
        if (F == nil) or (F ~= G) then
          return 
        end
        ;
        local F = (api.client_userid_to_entindex)(R.userid)
        ;
        if F == G then
          return 
        end
        ;
        local G = E[R.weapon]
        ;
        if G == nil then
          return 
        end
        ;
        local E = {
          prefix = {
            c.misc.aimbot_hit:get(),
          },
          hit = {
            c.misc.aimbot_hit:get(),
          },
          hitgroup = (m.hitboxes[R.hitgroup + 1] or "generic"),
        }
        ;
        local y = (api.entity_get_player_name)(F)
        ;
        local F, Y, D, f = c.misc.aimbot_hit:get()
        ;
        if c.misc.aimbot_on:get("Another") then
          m.add({
            E.prefix[1],
            E.prefix[2],
            E.prefix[3],
            "kittyhook",
          }, {
            255,
            255,
            255,
            " ~ ",
          }, {
            255,
            255,
            255,
            (G .. " "),
          }, {
            E.hit[1],
            E.hit[2],
            E.hit[3],
            y,
          }, {
            255,
            255,
            255,
            " in the ",
          }, {
            E.hit[1],
            E.hit[2],
            E.hit[3],
            E.hitgroup,
          }, {
            255,
            255,
            255,
            " for ",
          }, {
            E.hit[1],
            E.hit[2],
            E.hit[3],
            R.dmg_health,
          }, {
            255,
            255,
            255,
            " damage",
          })
          ;
        end
        ;
        if c.misc.aimbot_on1:get("Another") then
          table.insert(m.aimbot_logs, 1, {
            another = true,
            name = y,
            hitgroup = E.hitgroup,
            verb = G,
            damage_val = R.dmg_health,
            alpha = 0,
            alpha_text = 0,
            add_x = 0,
            add_y = 0,
            time = (api.globals_realtime)(),
            color = {
              F,
              Y,
              D,
              f,
            },
          })
          ;
        end
        ;
      end
      ;
      function m.on_aim_miss(E)
        local R = (api.entity_get_local_player)()
        ;
        local G = {
          prefix = {
            c.misc.aimbot_miss:get(),
          },
          hit = {
            c.misc.aimbot_miss:get(),
          },
          name = (api.entity_get_player_name)(E.target),
          hitgroup = (m.hitboxes[E.hitgroup + 1] or "?"),
          aimed_hitgroup = (m.hitboxes[m[E.id].original.hitgroup + 1] or "?"),
          aimed_hitchance = string.format("%d%%", (api.math_floor)(m[E.id].original.hit_chance + 0.5)),
          hp = (api.math_max)(0, (api.entity_get_prop)(E.target, "m_iHealth")),
          reason = E.reason,
        }
        ;
        local F, y, Y, D = c.misc.aimbot_miss:get()
        ;
        if G.reason == "?" then
          G.reason = "unknown"
          ;
          if m[E.id].total_hits ~= (api.entity_get_prop)(R, "m_totalHitsOnServer") then
            G.reason = "damage rejection"
            ;
          end
          ;
        end
        ;
        if c.misc.aimbot_on:get("Miss") then
          m.add({
            G.prefix[1],
            G.prefix[2],
            G.prefix[3],
            "kittyhook",
          }, {
            255,
            255,
            255,
            " ~ ",
          }, {
            255,
            255,
            255,
            "Missed ",
          }, {
            G.hit[1],
            G.hit[2],
            G.hit[3],
            G.name,
          }, {
            255,
            255,
            255,
            " in the ",
          }, {
            G.hit[1],
            G.hit[2],
            G.hit[3],
            G.hitgroup,
          }, {
            255,
            255,
            255,
            " due to ",
          }, {
            G.hit[1],
            G.hit[2],
            G.hit[3],
            G.reason,
          }, {
            255,
            255,
            255,
            " (hc: ",
          }, {
            G.hit[1],
            G.hit[2],
            G.hit[3],
            G.aimed_hitchance,
          }, {
            255,
            255,
            255,
            "| bt: ",
          }, {
            G.hit[1],
            G.hit[2],
            G.hit[3],
            m[E.id].history,
          }, {
            255,
            255,
            255,
            ")",
          })
          ;
        end
        ;
        if not (api.ui_is_menu_open)() then
          if c.misc.aimbot_on1:get("Miss") then
            table.insert(m.aimbot_logs, 1, {
              name = G.name,
              hitgroup = G.hitgroup,
              reason = G.reason,
              alpha = 0,
              alpha_text = 0,
              add_x = 0,
              add_y = 0,
              time = (api.globals_realtime)(),
              color = {
                F,
                y,
                Y,
                D,
              },
            })
            ;
          end
          ;
        end
        ;
      end
      ;
      function m.visible()
        if c.misc.aimbot_on:get("Miss") then
          n.spread:set_enabled(false)
          ;
          n.spread:override(false)
          ;
        else
          n.spread:set_enabled(true)
          ;
          n.spread:override()
          ;
        end
        ;
      end
      ;
      (api.client_set_event_callback)("aim_fire", m.on_aim_fire)
      ;
      (api.client_set_event_callback)("player_hurt", m.on_aim_another)
      ;
      (api.client_set_event_callback)("aim_miss", m.on_aim_miss)
      ;
      (api.client_set_event_callback)("aim_hit", m.on_aim_hit)
      ;
      c.misc.aimbot_on1:set_callback(function()
        local E = #c.misc.aimbot_on1:get() > 0
        ;
        w.set_event_callback("paint_ui", m.notifications, E)
        ;
      end)
      ;
      c.misc.aimbot_on:set_callback(function()
        local E = c.misc.aimbot_on:get("Miss")
        ;
        w.set_event_callback("paint_ui", m.visible, E)
        ;
        if not E then
          n.spread:set_enabled(true)
          ;
          n.spread:override()
          ;
        end
        ;
      end)
      ;
    end
    ;
    local m = {
    }
    ;
    do
      local E = {
        AWP = 4750,
        ["SCAR20/G3SG1"] = 5000,
        ["SSG-08"] = 1700,
        P250 = 300,
        ["Dual Berettas"] = 400,
        ["TEC-9/Five Seven"] = 500,
        ["Deagle/R8"] = 700,
        Kevlar = 650,
        ["Kevlar/Helmet"] = 1000,
        Molotov = 600,
        ["HE Grenade"] = 300,
        Smoke = 300,
        Flashbang = 200,
        ["Defuse kit"] = 400,
        Zeus = 200,
      }
      ;
      local R = {
        AWP = "buy awp",
        ["SCAR20/G3SG1"] = "buy scar20",
        ["SSG-08"] = "buy ssg08",
        ["Dual Berettas"] = "buy elite",
        ["TEC-9/Five Seven"] = "buy tec9",
        P250 = "buy p250",
        ["Deagle/R8"] = "buy deagle",
        ["HE Grenade"] = "buy hegrenade",
        Molotov = "buy molotov",
        Smoke = "buy smokegrenade",
        Kevlar = "buy vest",
        ["Kevlar/Helmet"] = "buy vesthelm",
        Zeus = "buy taser",
        ["Defuse kit"] = "buy defuser",
      }
      ;
      local G = false
      ;
      local F = 0
      ;
      function m.buy_by_name(y)
        local Y = R[y]
        ;
        if Y then
          (api.client_exec)(Y)
          ;
        end
        ;
      end
      ;
      function m.get_total_price()
        local R = 0
        ;
        local y = c.misc.buybot_primary:get()
        ;
        if y and (y ~= "-") and E[y] then
          R = R + E[y]
          ;
        end
        ;
        local y = c.misc.buybot_secondary:get()
        ;
        if y and (y ~= "-") and E[y] then
          R = R + E[y]
          ;
        end
        ;
        local y = c.misc.buybot_utility:get()
        ;
        for Y, Y in ipairs(y) do
          if E[Y] then
            R = R + E[Y]
            ;
          end
          ;
        end
        ;
        return R
      end
      ;
      function m.execute_buy()
        if not c.misc.buybot:get() then
          G = false
          ;
          return 
        end
        ;
        local E = (api.entity_get_local_player)()
        ;
        if (not E) or (not (api.entity_is_alive)(E)) then
          return 
        end
        ;
        local R = (api.entity_get_prop)(E, "m_iAccount") or 0
        ;
        local E = m.get_total_price()
        ;
        if R < E then
          return 
        end
        ;
        local E = c.misc.buybot_primary:get()
        ;
        if E and (E ~= "-") then
          m.buy_by_name(E)
          ;
        end
        ;
        local E = c.misc.buybot_secondary:get()
        ;
        if E and (E ~= "-") then
          m.buy_by_name(E)
          ;
        end
        ;
        local E = c.misc.buybot_utility:get()
        ;
        for R, R in ipairs(E) do
          m.buy_by_name(R)
          ;
        end
        ;
        G = false
        ;
      end
      ;
      function m.on_round_prestart()
        if not c.misc.buybot:get() then
          return 
        end
        ;
        G = true
        ;
        F = (api.globals_realtime)() + 0.1
        ;
      end
      ;
      function m.on_paint()
        if G and ((api.globals_realtime)() >= F) then
          m.execute_buy()
          ;
        end
        ;
      end
      ;
      c.misc.buybot:set_callback(function()
        local E = c.misc.buybot:get()
        ;
        w.set_event_callback("round_start", m.on_round_prestart, E)
        ;
        w.set_event_callback("paint", m.on_paint, E)
        ;
      end)
      ;
    end
    ;
    local m = {
    }
    ;
    do
      function m.aspect()
        local E, R = (api.client_screen_size)()
        ;
        local G = E / R
        ;
        local E = c.misc.aspect_ratio:get()
        ;
        local R = (E and (c.misc.aspect_ratio_slider:get() / 100)) or G
        ;
        local F = l.new("aspect_ratio_anim", R, 0.07)
        ;
        cvar.r_aspectratio:set_float(F)
        ;
        if not E then
          if (api.math_abs)(F - G) < 0.001 then
            (api.client_unset_event_callback)("paint_ui", m.aspect)
            ;
            cvar.r_aspectratio:set_float(G)
            ;
          end
          ;
        end
        ;
      end
      ;
      function m.third()
        local E = (api.entity_get_local_player)()
        ;
        if (not E) or (not (api.entity_is_alive)(E)) then
          return 
        end
        ;
        local R = c.misc.third_person:get()
        ;
        local G = c.misc.third_person_slider:get() or 100
        ;
        local F = G
        ;
        local y = 0.07
        ;
        if R then
          if c.misc.third_person_magic:get() then
            local Y, D = e(E, G)
            ;
            if D and (Y < 15) then
              F = 0
              ;
              y = 2
              ;
              n.third_person_alive:override(false)
              ;
            else
              F = (api.math_min)(G, Y)
              ;
              y = 0.07
              ;
              n.third_person_alive:override()
              ;
            end
            ;
          else
            F = G
            ;
            y = 0.07
            ;
            n.third_person_alive:override()
            ;
          end
          ;
        end
        ;
        if not R then
          F = 100
          ;
          y = 0.07
          ;
        end
        ;
        local E = l.new("thirdperson_dist", F, y)
        ;
        (api.client_set_cvar)("c_mindistance", E)
        ;
        (api.client_set_cvar)("c_maxdistance", E)
        ;
        if not R then
          if (api.math_abs)(E - 100) < 1 then
            (api.client_unset_event_callback)("paint_ui", m.third)
            ;
          end
          ;
        end
        ;
      end
      ;
      function m.zoom(E)
        local R = (api.entity_get_local_player)()
        ;
        if not R then
          return 
        end
        ;
        local G = (api.entity_get_player_weapon)(R)
        ;
        if not G then
          return 
        end
        ;
        local F = (api.entity_get_prop)(R, "m_bIsScoped") == 1
        ;
        local R = (api.entity_get_prop)(G, "m_zoomLevel")
        ;
        local G = c.misc.zoom_anim:get()
        ;
        local y = (F and (R == 2) and c.misc.zoom:get() and ((G and -c.misc.zoom_fov:get()) or -c.misc.zoom_fov:get())) or 0
        ;
        local Y = 0
        ;
        if R == 1 then
          Y = 1
          ;
        elseif R == 2 then
          Y = 1.5
          ;
        end
        ;
        local R = n.fov:get()
        ;
        local D = n.zoom:get() * 0.5
        ;
        if G then
          local G = l.new("action_sc", (F and Y) or 0)
          ;
          local f = l.new("fov_sc", R + y)
          ;
          E.fov = f - (D * G)
          ;
        else
          local G = R + y
          ;
          E.fov = G - (D * ((F and Y) or 0))
          ;
        end
        ;
      end
      ;
      function m.viewmodel()
        local E = c.misc.viewmodel:get()
        ;
        local R = (E and c.misc.vS:get()) or 68
        ;
        local G = (E and (c.misc.xS:get() / 10)) or 2.5
        ;
        local F = (E and (c.misc.yS:get() / 10)) or 0
        ;
        local y = (E and (c.misc.zS:get() / 10)) or -1.5
        ;
        local Y = l.new("viewmodel_fov", R, 0.07)
        ;
        local R = l.new("viewmodel_x", G, 0.07)
        ;
        local G = l.new("viewmodel_y", F, 0.07)
        ;
        local F = l.new("viewmodel_z", y, 0.07)
        ;
        (api.client_set_cvar)("viewmodel_fov", Y)
        ;
        (api.client_set_cvar)("viewmodel_offset_x", R)
        ;
        (api.client_set_cvar)("viewmodel_offset_y", G)
        ;
        (api.client_set_cvar)("viewmodel_offset_z", F)
        ;
        if not E then
          if ((api.math_abs)(Y - 68) < 0.1) and ((api.math_abs)(R - 2.5) < 0.1) and ((api.math_abs)(G - 0) < 0.1) and ((api.math_abs)(F - -1.5) < 0.1) then
            (api.client_unset_event_callback)("paint_ui", m.viewmodel)
            ;
          end
          ;
        end
        ;
      end
      ;
      local E = cvar.cl_righthand:get_int()
      ;
      local R = false
      ;
      function m.hand()
        local G = c.misc.opposite_hand:get() and c.misc.viewmodel:get()
        ;
        if G and (not R) then
          E = cvar.cl_righthand:get_int()
          ;
          R = true
          ;
        elseif (not G) and R then
          cvar.cl_righthand:set_raw_int(E)
          ;
          R = false
          ;
          return 
        end
        ;
        if not G then
          return 
        end
        ;
        local R = (api.entity_get_local_player)()
        ;
        if (not R) or (not (api.entity_is_alive)(R)) then
          return 
        end
        ;
        local G = (api.entity_get_player_weapon)(R)
        ;
        if G == nil then
          return 
        end
        ;
        local R = (api.entity_get_classname)(G)
        ;
        local G = R == "CKnife"
        ;
        local R = cvar.cl_righthand:get_int()
        ;
        if G then
          local G = ((E == 1) and 0) or 1
          ;
          if R ~= G then
            cvar.cl_righthand:set_raw_int(G)
            ;
          end
          ;
        elseif R ~= E then
          cvar.cl_righthand:set_raw_int(E)
          ;
        end
        ;
      end
      ;
      function m.hand_on_shutdown()
        cvar.cl_righthand:set_raw_int(E)
        ;
      end
      ;
      (api.client_set_event_callback)("run_command", m.hand)
      ;
      (api.client_set_event_callback)("shutdown", m.hand_on_shutdown)
      ;
      local E = {
      }
      ;
      function m.fetch_sleeve_materials()
        if #E == 0 then
          E = (api.materialsystem_find_materials)("sleeve") or {
          }
          ;
        end
        ;
      end
      ;
      function m.set_remove_sleeves(R)
        m.fetch_sleeve_materials()
        ;
        for G = 1, #E do
          E[G]:set_material_var_flag(2, R)
          ;
        end
        ;
      end
      ;
      function m.sleeves_update()
        local R = c.misc.remove_sleeves:get() and c.misc.viewmodel:get()
        ;
        if R then
          m.set_remove_sleeves(true)
          ;
        end
        ;
      end
      ;
      function m.reset_sleeves()
        m.set_remove_sleeves(false)
        ;
        E = {
        }
        ;
      end
      ;
      (api.client_set_event_callback)("pre_render", m.sleeves_update)
      ;
      (api.client_set_event_callback)("level_shutdown", m.reset_sleeves)
      ;
      (api.client_set_event_callback)("round_prestart", m.reset_sleeves)
      ;
      c.misc.remove_sleeves:set_callback(function()
        if c.misc.remove_sleeves:get() then
          m.set_remove_sleeves(true)
          ;
        else
          m.reset_sleeves()
          ;
        end
        ;
      end)
      ;
      function m.reset()
        m.set_remove_sleeves(false)
        ;
      end
      ;
      (api.client_set_event_callback)("override_view", m.zoom)
      ;
      (api.client_set_event_callback)("shutdown", m.reset)
      ;
      (api.client_set_event_callback)("pre_render", m.hand)
      ;
      c.misc.aspect_ratio:set_callback(function()
        if c.misc.aspect_ratio:get() then
          (api.client_set_event_callback)("paint_ui", m.aspect)
          ;
        end
        ;
      end)
      ;
      c.misc.third_person:set_callback(function()
        if c.misc.third_person:get() then
          (api.client_set_event_callback)("paint_ui", m.third)
          ;
        end
        ;
      end)
      ;
      c.misc.viewmodel:set_callback(function()
        if c.misc.viewmodel:get() then
          (api.client_set_event_callback)("paint_ui", m.viewmodel)
          ;
        end
        ;
      end)
      ;
    end
    ;
    local m = {
    }
    ;
    do
      local E = (api.client_find_signature)("client_panorama.dll", "\1395\204\204\204\204\255\016\015\183\192")
      ;
      local R = B.cast("void****", B.cast("char*", E) + 2)[0]
      ;
      local E = vtable_thunk(2, "    struct \n    {\n        char __pad_0x0000[0x1cd];\n        bool hide_vm_scope;\n    }\n    *(__thiscall*)(void*, unsigned int)")
      ;
      local G = true
      ;
      local F = false
      ;
      function m.scope_overlay()
        local y = l.new("scope_master_alpha", (c.misc.scope_overlay:get() and 1) or 0, 0.1)
        ;
        if (not c.misc.scope_overlay:get()) and (y < 0.01) and F then
          n.scope_overlay:override()
          ;
          F = false
          ;
          return 
        end
        ;
        local y, Y, D, f = (c.misc.scope_gap:get() * T) / 1080, (c.misc.scope_size:get() * T) / 1080, {
          c.misc.scope_color:get(),
        }, c.misc.scope_thickness:get()
        ;
        local e = (api.entity_get_local_player)()
        ;
        if (e == nil) or (not (api.entity_is_alive)(e)) then
          return 
        end
        ;
        local U = (api.entity_get_prop)(e, "m_bIsScoped") == 1
        ;
        local e = U
        ;
        if c.misc.scope_overlay:get() then
          n.scope_overlay:override(false)
          ;
          local U = l.new("scope_rotate_anim", ((c.misc.scope_position:get() == "Rotate") and 1) or 0, 0.05)
          ;
          local V = l.new("overlay_alpha", (e and 1) or 0, (c.misc.scope_animation:get("Alpha") and 0.05) or 2)
          ;
          local O = l.new("scope_overlay", (e and 1) or 0, (c.misc.scope_animation:get("Overlay") and 0.05) or 2)
          ;
          local X = c.misc.scope_mode_ovr:get() == "V2"
          ;
          local h, s = i / 2, T / 2
          ;
          local bn = O * Y
          ;
          local Y = O * y
          ;
          local y = V * D[4]
          ;
          local function V(O, mn)
            if c.misc.scope_disablers:get(mn) then
              return 
            end
            ;
            local mn = O + (U * 0.785398)
            ;
            local U, O = (api.math_cos)(mn), (api.math_sin)(mn)
            ;
            local mn = bn - Y
            ;
            if mn < 1 then
              return 
            end
            ;
            for bn = 0, mn, 0.5 do
              local Qn = bn / mn
              ;
              local mn = (X and (y * (1 - Qn))) or y
              ;
              if mn > 1 then
                local y = Y + bn
                ;
                local Y = h + (y * U)
                ;
                local U = s + (y * O)
                ;
                (api.renderer_rectangle)(Y - (f / 2), U - (f / 2), f, f, D[1], D[2], D[3], mn)
                ;
              end
              ;
            end
            ;
          end
          ;
          V(3.14159, "Left")
          ;
          V(0, "Right")
          ;
          V(-1.57079, "Top")
          ;
          V(1.57079, "Bottom")
          ;
        else
          local y = l.new("scope_overlay_off", (e and 1) or 0, 0.1)
          ;
          (api.renderer_rectangle)(0, T / 2, i, 1, 0, 0, 0, y * 255)
          ;
          (api.renderer_rectangle)(i / 2, 0, 1, T, 0, 0, 0, y * 255)
          ;
        end
        ;
      end
      ;
      function m.g_paint_ui()
        if c.misc.scope_overlay:get() then
          n.scope_overlay:override(true)
          ;
        else
          n.scope_overlay:override()
          ;
        end
        ;
      end
      ;
      function m.scpview()
        local n = (api.entity_get_local_player)()
        ;
        if not n then
          return 
        end
        ;
        local y = (api.entity_get_player_weapon)(n)
        ;
        if not y then
          return 
        end
        ;
        local n = (api.entity_get_prop)(y, "m_iItemDefinitionIndex")
        ;
        local y = E(R, n)
        ;
        G = not c.misc.viewinsc:get()
        ;
        y.hide_vm_scope = G
        ;
      end
      ;
      c.misc.scope_overlay:set_callback(function()
        if c.misc.scope_overlay:get() then
          F = true
          ;
          w.set_event_callback("run_command", m.scpview, F)
          ;
          w.set_event_callback("paint_ui", m.g_paint_ui, F)
          ;
          w.set_event_callback("paint", m.scope_overlay, F)
          ;
        end
        ;
      end)
      ;
    end
    ;
    local m = {
    }
    ;
    do
      local E = {
        ["Fix chams color"] = {
          "mat_autoexposure_max_multiplier",
          0.2,
          1,
        },
        ["Disable dynamic Lighting"] = {
          "r_dynamiclighting",
          0,
          1,
        },
        ["Disable dynamic Shadows"] = {
          "r_dynamic",
          0,
          1,
        },
        ["Disable ragdolls"] = {
          "cl_disable_ragdolls",
          1,
          0,
        },
        ["Disable eye gloss"] = {
          "r_eyegloss",
          0,
          1,
        },
        ["Disable bloom"] = {
          "mat_disable_bloom",
          1,
          0,
        },
        ["Disable particles"] = {
          "r_drawparticles",
          0,
          1,
        },
        ["Reduce breakable objects"] = {
          "func_break_max_pieces",
          0,
          15,
        },
      }
      ;
      function m.reset_to_defaults()
        for R, R in pairs(E) do
          local n, G, G = unpack(R)
          ;
          cvar[n]:set_int(G)
          ;
        end
        ;
      end
      ;
      function m.on_setup_command()
        if not c.misc.game_check:get() then
          m.reset_to_defaults()
          ;
          return 
        end
        ;
        local R = c.misc.game_list:get()
        ;
        for n, G in pairs(E) do
          local F, y, Y = unpack(G)
          ;
          cvar[F]:set_int((L.table_contains(R, n) and y) or Y)
          ;
        end
        ;
      end
      ;
      function m.on_shutdown()
        for R, R in pairs(E) do
          local E, n, n = unpack(R)
          ;
          cvar[E]:set_int(n)
          ;
        end
        ;
      end
      ;
      c.misc.game_check:set_callback(function()
        local E = c.misc.game_check:get()
        ;
        w.set_event_callback("setup_command", m.on_setup_command, E)
        ;
      end)
      ;
      (api.client_set_event_callback)("shutdown", m.on_shutdown)
      ;
    end
    ;
    do
      local m = {
        "Default",
        "Encode",
      }
      ;
      local E = 1
      ;
      local function R()
        E = (E % #m) + 1
        ;
        c.drag.wt.wt_type:set(m[E])
        ;
      end
      ;
      local function m(E)
        local n = {
        }
        ;
        local G = (api.globals_realtime)()
        ;
        local F = G % 3
        ;
        local y = {
          "!",
          "@",
          "#",
          "$",
          "%",
          "^",
          "&",
          "+",
          "=",
          "? ",
          "<",
          ">",
          ":",
          "~",
        }
        ;
        if F < 1 then
          local F = ((api.math_sin)(G * (math.pi / 1)) * 0.5) + 0.5
          ;
          for G = 1, #E do
            local Y = E:sub(G, G)
            ;
            if Y:match("%a") then
              if (api.math_random)() < 0.8 then
                if (api.math_random)() < F then
                  n[#n + 1] = y[(api.math_random)(#y)]
                  ;
                else
                  n[#n + 1] = Y
                  ;
                end
                ;
              else
                n[#n + 1] = Y
                ;
              end
              ;
            else
              n[#n + 1] = Y
              ;
            end
            ;
          end
          ;
        else
          n[#n + 1] = E
          ;
        end
        ;
        return table.concat(n)
      end
      ;
      local function E(n)
        if c.drag.wt.wt_type:get() == "Encode" then
          return m(n)
        else
          return n
        end
        ;
      end
      ;
      local function m()
        if (c.visuals.ui_main:get("Watermark") and c.visuals.water_main:get("Water")) or c.visuals.crosshair:get() then
          return 
        end
        ;
        local n, G = c.drag.wt.x:get(), c.drag.wt.y:get()
        ;
        local F = J.color(c.information.color:get(), c.information.color_type:get(), c.information.color_gradient:get(), {
          c.information.default_color:get(),
        }, {
          c.information.color1:get(),
        }, {
          c.information.color2:get(),
        }, {
          c.information.color3:get(),
        }, c.information.color_speed:get())
        ;
        local y, Y, D, f = c.visuals.recent_color:get()
        ;
        local e = E(a.build .. " / ")
        ;
        local U = E(a.name)
        ;
        local E = (api.renderer_measure_text)(K .. "b", e .. U)
        ;
        local V = H:create("Watermark", k(n, G), k(E + 10, 15), c.drag.wt.x, c.drag.wt.y, nil, nil, nil, nil, (i - 11) - E, T - 16)
        ;
        local k = l.new("wt_alpha", ((api.ui_is_menu_open)() and (((V.hovered or V.dragging) and 200) or 100)) or 0, 0.06)
        ;
        local O = l.new("wt_alpha_tx", ((api.ui_is_menu_open)() and ((V.hovered and (not V.dragging) and 150) or 0)) or 0, 0.06)
        ;
        d.rounded_rectangle(n + 1, G, E + 10, 15, 150, 150, 150, k, 4)
        ;
        (api.renderer_text)(n + 6, G, 255, 255, 255, 255, "b", 0, F(e))
        ;
        (api.renderer_text)(n - 6, G - 13, 255, 255, 255, O, "", 0, "Right click for change type text")
        ;
        (api.renderer_text)(n + 6 + (api.renderer_measure_text)(K .. "b", e), G, y, Y, D, f, K .. "b", 0, U)
        ;
      end
      ;
      H:set_right_click_callback("Watermark", R)
      ;
      (api.client_set_event_callback)("paint_ui", m)
      ;
    end
    ;
    do
      local __kh_bluetooth = c and c.misc and c.misc.bluetooth
      if __kh_bluetooth ~= nil then
        pcall(function()
          __kh_bluetooth:override(false)
        end)
        pcall(function()
          __kh_bluetooth:set_callback(function()
            pcall(function()
              __kh_bluetooth:override(false)
            end)
          end)
        end)
      end
    end
    ;
    do
      local __kh_remote_visual_block_1_disabled = true
    end
    ;
    do
      local __kh_remote_visual_block_2_disabled = true
    end
    ;
    local i = false
    ;
    local B = {
    }
    ;
    do
      local m = "eyJkYXRhIjp7Im1lbnUiOnsiZHJhZyI6eyJob3RrZXkiOnsieSI6NTYzLCJ4Ijo0Mjh9LCJjcm9zc2hhaXIiOnsieSI6MTcxfSwic3BlY3RhdG9yIjp7InkiOjM4MCwieCI6Mjg5fSwib3V0cHV0Ijp7InkiOjIwMH0sImZlYXR1cmVfaW5kIjp7InkiOjUwN30sIndhdGVybWFyayI6eyJ5IjowLCJ4IjoxNTk0fSwid3QiOnsieSI6Nzc2LCJ4IjowLCJ3dF90eXBlIjoiRGVmYXVsdCJ9LCJkYW1hZ2UiOnsieSI6NzA2LCJ4IjoxMjg1fSwiZGVmZW5zaXZlIjp7InkiOjQwMCwieCI6OTEyfSwiYXJyb3dzIjp7IngiOjYxfSwidmVsb2NpdHkiOnsieSI6MzQ4LCJ4IjoxMzc5fX0sInZpc3VhbHMiOnsidWlfY29sb3I0IjoiI0IwQURGRkZGIiwidWlfY29sb3IyIjoiI0ZGRkZGRkZGIiwiY3JfY29sb3IzIjoiI0JDRkZCN0M5IiwiZGFtYWdlX2NvbG9yIjoiIzlCQTBDQ0ZGIiwiZGFtYWdlX2luZCI6dHJ1ZSwiY3VzdG9tX2luZF9nc19jb2xvcmNwIjoiI0ZGRkZGRkZGIiwidWlfY29sb3IxIjoiI0ZGRkZGRkZGIiwiY3JfY29sb3JfZ3JhZGllbnQiOiIyeCIsImFycm93c19zY29wZSI6WyJBbHBoYSIsIkxldmVsIiwifiJdLCJjcm9zc2hhaXIiOnRydWUsImN1c3RvbV9pbmRfZ3NfYmFjayI6MjUsInY0X21vZGUiOlsiQXJyb3dzIiwiRGVzeW5jIiwifiJdLCJjdXN0b21faW5kX2dzX3JlY3QxIjoxNSwiaG90a2V5X2l0ZW0iOlsiRG91YmxlIHRhcCIsIk9uIHNob3QgYW50aS1haW0iLCJPdmVycmlkZSBkYW1hZ2UiLCJTYWZlIHBvaW50IiwiRm9yY2UgYmFpbSIsIkR1Y2sgcGVlayBhc3Npc3QiLCJKdW1wIHNjb3V0IiwiRWRnZSB5YXciLCJRdWljayBwZWVrIGFzc2lzdCIsIlBpbmcgc3Bpa2UiLCJFZGdlIGp1bXAiLCJ+Il0sImFycm93c190eXBlIjoiVjQiLCJjcl9jb2xvcjEiOiIjOUE5QTlBRjUiLCJ1aV9jb2xvcjMiOiIjRkZGRkZGRkYiLCJkYW1hZ2Vfc2VsZWN0IjoiQm9sZCIsImN1c3RvbV9pbmRfZ3MiOnRydWUsImN1c3RvbV9pbmRfZ3NfcmVjdCI6NCwiY3JfY29sb3IyIjoiIzlBOUVGRkY1IiwiY3VzdG9tX2luZF9nc19zaXplIjoxMiwia2liaXRfbWFya2VyIjpbIn4iXSwid2F0ZXJfbWFpbiI6WyJXYXRlciIsIkJ1aWxkIiwiTmFtZSIsIlBpbmciLCJUaW1lIiwifiJdLCJraWJpdF9taXNzIjpmYWxzZSwidWlfY29sb3I1IjoiI0ZGRkZGRkZGIiwiY3VzdG9tX2luZF9nc19pY29uIjpmYWxzZSwiY3JfZGVmYXVsdF9jb2xvciI6IiM4RUZGNzFBRCIsImtpYml0X2NvbG9yMiI6IiM5Nzk0OTQzQyIsImFycm93cyI6dHJ1ZSwicGFub3JhbWFfYm94IjpbIkRhc2hib2FyZCBJY29uIiwiU2NvcmVib2FyZCBJY29uIiwiRGlzYWJsZSBibHVyIiwifiJdLCJjcl9jb2xvcl90eXBlIjoiR3JhZGllbnQiLCJjcm9zc2hhaXJfc2VsZWN0IjpbIkdsb3cgbW9kdWxlIiwiU3RhdGUiLCJEb3VibGUgdGFwIiwiT25zaG90IGFudGktYWltIiwiQm9keSBhaW0iLCJTYWZlIHBvaW50IiwiRHVjayBwZWVrIGFzc2lzdCIsIk1pbmltdW0gZGFtYWdlIG92ZXJyaWRlIiwiRnJlZXN0YW5kaW5nIiwifiJdLCJ1aV9jb2xvciI6Ik11bHRpLWNvbG9yIiwidHJhY2VyX2VuIjp0cnVlLCJ1aV9kZWZhdWx0X2NvbG9yIjoiIzg0QUJGRkZGIiwidWlfbWFpbiI6WyJWZWxvY2l0eSIsIn4iXSwibWVudV9zZWxlY3Rpb24iOiJNYWluIiwia2liaXRfY29sb3IiOiIjOTc5NDk0M0MiLCJkYW1hZ2VfYW5pbSI6dHJ1ZSwiZ2xvYmFsaXplX2RwaSI6dHJ1ZSwiYXJyb3dzX2NvbG9yIjoiIzAwMDAwMDhCIiwicmVjZW50X2NvbG9yIjoiIzkzOTRCMkZGIiwiY3JfY29sb3Jfc3BlZWQiOjEsImN1c3RvbV9pbmRfZ3NfY29sb3IiOmZhbHNlfSwiaW5mb3JtYXRpb24iOnsibGlzdCI6MiwiY29sb3IyIjoiIzVBNUE1QUZGIiwiY29sb3JfdHlwZSI6IkdyYWRpZW50IiwiY29sb3IxIjoiI0U4OTY5NkZGIiwiZGVmYXVsdF9jb2xvciI6IiNGRkZGRkZGRiIsImNvbG9yMyI6IiNGRkZGRkZGRiIsImNvbG9yX3NwZWVkIjoyLCJjb2xvcl9ncmFkaWVudCI6IjJ4IiwiY29sb3IiOiJTa2VldCJ9LCJtYWluIjoi7oSPIEluZm9ybWF0aW9uIiwicmFnZWJvdCI6eyJlc3BfY29sb3IiOiIjRkZGRkZGRkYiLCJhaV9ob3RrZXkiOlsxLDE4LCJ+Il0sIm1hZ2ljX2hpdGJveCI6WyJIZWFkIiwifiJdLCJyZXNvbHZlciI6dHJ1ZSwiYWlfcmlza19tb2RlIjoiQmFsYW5jZWQiLCJoaXRyYXRlIjpbIn4iXSwiYXV0b3N0b3AiOiJIZWxwZXIiLCJhdXRvX3RwX2hvdCI6WzIsMCwifiJdLCJlbl9mb3JjZXNob3RfaHQiOlswLDAsIn4iXSwiYWlfaGl0Ym94IjpbIkhlYWQiLCJTdG9tYWNoIiwiQXJtcyIsIkZlZXQiLCJ+Il0sIm1hZ2ljX2tleSI6WzIsMjAsIn4iXSwibm9zY29wZV9oaXQiOjQzLCJjb25kIjpbIn4iXSwiaGl0Y2hhbmNlX2ZvcmNlX3Nob3QiOi0xLCJub3Njb3BlX2Rpc3QiOjIwLCJhdXRvX3RwX29wdCI6WyJ+Il0sImVzcF9mb250IjoiU21hbGwiLCJ0YXJnZXQiOmZhbHNlLCJhaV9kbSI6MTMsIm5vc2NvcGVfd3AiOlsiQXV0byIsIn4iXSwid2VhcG9uIjpbIn4iXSwiYXV0b190cF9kZWxheSI6MCwiYXV0b190cF93cCI6WyJ+Il0sIm1haW5fY29tYm9ib3giOiJTY291dCIsImFpIjp0cnVlLCJhaV9kZWxheSI6MTMsImFpX3Zpc3VhbCI6dHJ1ZSwiZm9yY2Vfc2hvdF93ZWFwb24iOlsiUmV2b2x2ZXIiLCJBV1AiLCJ+Il0sIm1haW5fc3dpdGNoIjpmYWxzZSwiZW5fZm9yY2VzaG90Ijp0cnVlLCJlc3BfZmxhZ3MiOmZhbHNlLCJhaV93ZWFwb24iOlsiRGVhZ2xlIiwiU2NvdXQiLCJBd3AiLCJ+Il0sImFpX2hpdCI6NjUsImludGVyIjowLCJhdXRvX3RwX2Fpcl9jaGVjayI6ZmFsc2V9LCJtaXNjIjp7ImRyb3BfaG90a2V5IjpbMiw3NCwifiJdLCJkcm9wX25hZGVzIjp0cnVlLCJyOF9yb3VuZCI6dHJ1ZSwiYm9keV9sZWFuX3ZhbHVlIjo3NSwiZmlsdGVyX2NvbnNvbGUiOnRydWUsImFuaW1fZWxlbV9haXIiOjAsInJlbW92ZV9zbGVldmVzIjp0cnVlLCJjbGFudGFnIjpmYWxzZSwiYnV5Ym90X3V0aWxpdHkiOlsiS2V2bGFyIiwiS2V2bGFyXC9IZWxtZXQiLCJIRSBHcmVuYWRlIiwiU21va2UiLCJNb2xvdG92IiwiRGVmdXNlIGtpdCIsIlpldXMiLCJ+Il0sImppdHRlcl9zcGVlZCI6NzUsIm91dHB1dF9vdXRwdXQiOnRydWUsInN0YXRlIjpbIldoaWxlIGluIGFpciIsIkFkanVzdCBib2R5IGxlYW4iLCJ+Il0sInRoaXJkX3BlcnNvbiI6dHJ1ZSwidGhpcmRfcGVyc29uX21hZ2ljIjpmYWxzZSwibV9lbGVtZW50cyI6WyJMZWcgYnJlYWtlciIsIkFkanVzdCBib2R5IGxlYW4iLCJ+Il0sInZpZXdtb2RlbCI6dHJ1ZSwic2NvcGVfY29sb3IiOiIjQjhDNUZCQjMiLCJvcHBvc2l0ZV9oYW5kIjp0cnVlLCJjaGF0X3JldmVhbGVyIjp0cnVlLCJ2UyI6MzYsInNjb3BlX292ZXJsYXkiOnRydWUsInRoaXJkX3BlcnNvbl9zbGlkZXIiOjQxLCJ6UyI6MjAsInhTIjowLCJ5UyI6LTcsInRhYl9hbmltIjoiQW5pbWF0aW9uIGFkZG9ucyIsInNjb3BlX21vZGVfb3ZyIjoiVjIiLCJqaXR0ZXJfdmFsdWUiOjUwLCJjaGF0X3NwYW1tZXJfdHlwZSI6WyJLaWxsIiwifiJdLCJxdWlja3N3aXRjaCI6dHJ1ZSwic2NvcGVfZGlzYWJsZXJzIjpbIn4iXSwic2NvcGVfZ2FwIjoxMiwiYWltYm90X21pc3MiOiIjRkZCMkIyREIiLCJkcm9wX2l0ZW1zIjpbIk1vbG90b3YiLCJIRSBHcmVuYWRlIiwifiJdLCJzY29wZV9zaXplIjo2NSwiYWltYm90X29uIjpbIkhpdCIsIk1pc3MiLCJBbm90aGVyIiwifiJdLCJzY29wZV90aGlja25lc3MiOjEsImFzcGVjdF9yYXRpbyI6dHJ1ZSwiY2hhdF9zcGFtbWVyIjp0cnVlLCJvdXRwdXRfbG9nIjoiT3V0cHV0IiwiYW5pbV9haXIiOiJTdGF0aWMiLCJnYW1lX2NoZWNrIjp0cnVlLCJhaW1ib3RfaGl0IjoiI0IyQkJGRkRCIiwiZ2FtZV9saXN0IjpbIkZpeCBjaGFtcyBjb2xvciIsIkRpc2FibGUgZHluYW1pYyBsaWdodGluZyIsIkRpc2FibGUgZHluYW1pYyBzaGFkb3dzIiwiRGlzYWJsZSByYWdkb2xscyIsIkRpc2FibGUgZXllIGdsb3NzIiwiRGlzYWJsZSBibG9vbSIsIlJlZHVjZSBicmVha2FibGUgb2JqZWN0cyIsIn4iXSwiYWltYm90X29uMSI6WyJ+Il0sInNjb3BlX2FuaW1hdGlvbiI6WyJBbHBoYSIsIk92ZXJsYXkiLCJ+Il0sInByZWZpeF9zY3JlZW4iOmZhbHNlLCJhbmltX3dhbGsiOiJBZHZhbmNlZCBKaXR0ZXIiLCJ6b29tIjp0cnVlLCJvdXRwdXRfeCI6NCwiYnV5Ym90X3NlY29uZGFyeSI6IkRlYWdsZVwvUjgiLCJvdXRwdXRfZm9udCI6IkJvbGQiLCJtZW51Ijoi7oamIE1pc2MiLCJvdXRwdXRfeSI6MTAsImJsdWV0b290aCI6dHJ1ZSwic3BlZWRlYXJ0aCI6NSwiYXNwZWN0X3JhdGlvX3NsaWRlciI6MTI1LCJ6b29tX2FuaW0iOnRydWUsInpvb21fZm92IjoxMCwic2NvcGVfcG9zaXRpb24iOiJEZWZhdWx0IiwiYnV5Ym90X3ByaW1hcnkiOiJBV1AiLCJidXlib3QiOnRydWUsIm91dHB1dF9hbmltIjp0cnVlLCJmYXN0X2xhZGRlciI6dHJ1ZSwidmlld2luc2MiOnRydWV9LCJhbnRpYWltIjp7InBpdGNoX2ppdHRlcl9zcGVlZF9mbCI6MiwiZnJlZXN0YW5kaW5nX2Rpc2FibGVycyI6WyJXYWxraW5nIiwiQ3JvdWNoaW5nIiwiQWVyb2JpYyIsIk1hbnVhbHMiLCJ+Il0sImZha2VfbGltaXQiOjE1LCJtYW51YWxzX2ZvcndhcmQiOlsxLDAsIn4iXSwibWFudWFsc19kaXNhYmxlcnMiOlsifiJdLCJwaXRjaF9tb2RlMl9mbCI6MCwieWF3X2RpcmVjdGlvbiI6WyJGcmVlc3RhbmRpbmciLCJ+Il0sImNvbmRpdGlvbiI6IkFlcm9iaWMrIiwibWFudWFsc19sZWZ0IjpbMSwwLCJ+Il0sImF2b2lkIjozNTAsInNhZmVfaGVhZCI6Ik9mZmVuc2l2ZSIsIm1hbnVhbHNfcmlnaHQiOlsxLDAsIn4iXSwicGl0Y2hfbW9kZTFfZmwiOjAsImZyZWVzdGFuZGluZ19ob3RrZXkiOlsxLDE4LCJ+Il0sImZha2VfYW1vdW50IjoiRmx1Y3R1YXRlIiwiZmVhdHVyZXMiOlsiQXZvaWQgQmFja3N0YWIiLCJFLUJvbWIgRml4IiwifiJdLCJmbF9ob3QiOlsxLDAsIn4iXSwicGl0Y2hfc3BlZWRfZmwiOjIwLCJwaXRjaF9zbG93X2RlZl9mbCI6MCwiZWRnZV95YXciOlsxLDAsIn4iXSwibWFudWFsc19yZXNldCI6WzEsMCwifiJdLCJmYWtlX3ZhcmlhbmNlIjoyNSwic2VsZWN0aW9uIjoi7oqvIEJ1aWxkZXIiLCJwaXRjaF90eXBlX2ZsIjoiT2ZmIiwicGl0Y2hfc3RhdGljX2ZsIjowLCJoaWdoX2Rpc3RhbmNlX29wdGlvbnMiOlsifiJdLCJzaWRlX3N3aXRjaCI6IkNUIiwiZmFrZWVuYWJsZWQiOnRydWUsInNhZmUiOlsifiJdfX0sInNpZGVzX2RhdGEiOnsiVCI6W3sicGl0Y2hfc3RhdGljIjowLCJib2R5X3JpZ2h0IjowLCJvZnNfd2F5c18xIjpbMCwwLDAsMCwwXSwib2ZzX3RwXzEiOiJEZWZhdWx0IiwiZGVsYXlfZmx1YyI6MSwib2Zmc2V0IjowLCJwaXRjaF9zcGVlZCI6MjAsInBpdGNoX3Nsb3dfZGVmIjowLCJ5YXdfaml0dGVyIjoiT2ZmIiwib2ZzX3RwXzIiOiJEZWZhdWx0IiwiZGVmX2VuIjpmYWxzZSwic3BuYV9zd2l0Y2giOmZhbHNlLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJvZnNfMSI6MCwic3BuYV9zcGVlZCI6MTAsInh3YXlfc2xpZGVyIjozLCJkZWxheV9zd2l0Y2giOnt9LCJzcG5hMiI6MCwic3dpdGNoIjpmYWxzZSwiYm9keV9zdGF0aWMiOjAsInlhd19hbW91bnQiOjAsIm9mc193YXlfMiI6MiwiYnJ1dGVfbW9kZSI6IkRpc2FibGVkIiwib2ZzXzIiOjAsInNwbmFfc3BlZWQyIjoxMCwiZW5hYmxlZCI6ZmFsc2UsInlhd19yaWdodCI6MCwiYmRfdHlwZSI6IkdhbWVzZW5zZSIsImJvZHlfdHlwZSI6IkRlZmF1bHQiLCJ4d2F5X2ppdHRlciI6MCwicGl0Y2hfdHlwZSI6Ik9mZiIsInJhbmFfc3dpdGNoIjpmYWxzZSwic3BuYSI6MCwib2ZzX3dheXNfMiI6WzAsMCwwLDAsMF0sImRlbGF5X2ZvcmNlIjpmYWxzZSwicmFuZG9tX2RlbGF5IjowLCJwaXRjaF9tb2RlMSI6MCwib2ZzX3dheXNfZGVsYXlfMSI6MiwieWF3aml0dGVyIjowLCJkZWxheSI6MSwibWFpbiI6IllhdyIsInBpdGNoX21vZGUyIjowLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6e30sImJvZHlfbGVmdCI6MCwiZHVyYXRpb25fYnJ1dGUiOjAsImhvbGRfdGlja3MiOjAsInlhd19kZWYiOiJPZmYiLCJ3YXlzIjozLCJ3YXlfZGVsIjpbMSwxLDEsMSwxLDEsMSwxLDEsMV0sImFkYXB0aXZlX2Rlc3luYyI6e30sImJvZHl5YXciOiJPZmYiLCJkZWZfc3Bpbl9zcGVlZCI6MjAsIm9mc193YXlfMSI6MiwiZm9yY2VfbGMiOmZhbHNlLCJyYW5hMiI6MCwieWF3X2xlZnQiOjAsInBpdGNoX2ppdHRlcl9zcGVlZCI6MiwiZGVsYXlfbWV0aG9kIjoiRGVmYXVsdCJ9LHsicGl0Y2hfc3RhdGljIjo4OSwiYm9keV9yaWdodCI6MzIsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJvZmZzZXQiOjEsInBpdGNoX3NwZWVkIjoyMCwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJPZmYiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9lbiI6dHJ1ZSwib2ZzXzEiOjQsInNwbmFfc3BlZWQiOjEwLCJiZF90eXBlIjoiQWR2YW5jZWQiLCJkZWxheV9zd2l0Y2giOnt9LCJzcG5hMiI6MCwic3dpdGNoIjp0cnVlLCJib2R5X3N0YXRpYyI6MCwiYWRhcHRpdmVfZGVzeW5jIjpbIkFkYXB0aXZlIERlc3luYyIsIkRlbGF5IE9mZiJdLCJvZnNfd2F5XzIiOjIsImJydXRlX21vZGUiOiJBZGFwdGl2ZSIsIm9mc18yIjozMiwic3BuYV9zcGVlZDIiOjEwLCJ3YXlzIjozLCJib2R5X3R5cGUiOiJTcGluIiwicmFuYTIiOjAsInlhd19yaWdodCI6MCwieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJTdGF0aWMiLCJyYW5hX3N3aXRjaCI6ZmFsc2UsInNwbmEiOjAsIm9mc193YXlzXzIiOlswLDAsMCwwLDBdLCJkZWxheV9mb3JjZSI6ZmFsc2UsInJhbmRvbV9kZWxheSI6MCwicGl0Y2hfbW9kZTEiOjAsIm9mc193YXlzX2RlbGF5XzEiOjIsInlhd2ppdHRlciI6MCwiZGVsYXkiOjEsIm1haW4iOiJEZWZlbnNpdmUiLCJwaXRjaF9tb2RlMiI6MCwicmFuYSI6MCwib2ZzX3dheXNfZGVsYXlfMiI6MiwieWF3X21vZGUiOnt9LCJib2R5X2xlZnQiOjE0NSwiZHVyYXRpb25fYnJ1dGUiOjQ3LCJob2xkX3RpY2tzIjowLCJ5YXdfZGVmIjoiUmFuZG9tIiwiZW5hYmxlZCI6dHJ1ZSwid2F5X2RlbCI6WzEsMSwxLDEsMSwxLDEsMSwxLDFdLCJ5YXdfYW1vdW50IjozNjAsImJvZHl5YXciOiJKaXR0ZXIiLCJkZWZfc3Bpbl9zcGVlZCI6NTAsIm9mc193YXlfMSI6MiwiZm9yY2VfbGMiOnRydWUsInh3YXlfc2xpZGVyIjozLCJ5YXdfbGVmdCI6MCwicGl0Y2hfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJEZWZhdWx0In0seyJwaXRjaF9zdGF0aWMiOjAsImJvZHlfcmlnaHQiOjU3LCJvZnNfd2F5c18xIjpbMCwwLDAsMCwwXSwib2ZzX3RwXzEiOiJEZWZhdWx0IiwiZGVsYXlfZmx1YyI6MSwib2Zmc2V0IjoxMCwicGl0Y2hfc3BlZWQiOjIwLCJwaXRjaF9zbG93X2RlZiI6MTAsInlhd19qaXR0ZXIiOiJDZW50ZXIiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9lbiI6dHJ1ZSwib2ZzXzEiOjAsInNwbmFfc3BlZWQiOjEwLCJiZF90eXBlIjoiQWR2YW5jZWQiLCJkZWxheV9zd2l0Y2giOlsiRGlzYWJsZSBvbiBGYWtlbGFncyJdLCJzcG5hMiI6MCwic3dpdGNoIjpmYWxzZSwiYm9keV9zdGF0aWMiOjAsImFkYXB0aXZlX2Rlc3luYyI6e30sIm9mc193YXlfMiI6MiwiYnJ1dGVfbW9kZSI6IkFkYXB0aXZlIiwib2ZzXzIiOjAsInNwbmFfc3BlZWQyIjoxMCwid2F5cyI6NiwiYm9keV90eXBlIjoiUmFuZG9tIiwicmFuYTIiOjAsInlhd19yaWdodCI6MCwieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJSYW5kb20iLCJyYW5hX3N3aXRjaCI6ZmFsc2UsInNwbmEiOjAsIm9mc193YXlzXzIiOlswLDAsMCwwLDBdLCJkZWxheV9mb3JjZSI6dHJ1ZSwicmFuZG9tX2RlbGF5IjowLCJwaXRjaF9tb2RlMSI6LTg5LCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOi0zOSwiZGVsYXkiOjEsIm1haW4iOiJEZWZlbnNpdmUiLCJwaXRjaF9tb2RlMiI6ODksInJhbmEiOjAsIm9mc193YXlzX2RlbGF5XzIiOjIsInlhd19tb2RlIjpbIkppdHRlciJdLCJib2R5X2xlZnQiOi0xNCwiZHVyYXRpb25fYnJ1dGUiOjcwLCJob2xkX3RpY2tzIjowLCJ5YXdfZGVmIjoiUmFuZG9tIiwiZW5hYmxlZCI6dHJ1ZSwid2F5X2RlbCI6WzQsNiwyLDMsNyw2LDEsOCwxLDNdLCJ5YXdfYW1vdW50IjozNjAsImJvZHl5YXciOiJKaXR0ZXIiLCJkZWZfc3Bpbl9zcGVlZCI6MjAsIm9mc193YXlfMSI6MiwiZm9yY2VfbGMiOnRydWUsInh3YXlfc2xpZGVyIjozLCJ5YXdfbGVmdCI6MCwicGl0Y2hfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJXYXlzIn0seyJwaXRjaF9zdGF0aWMiOjAsImJvZHlfcmlnaHQiOjE4MCwib2ZzX3dheXNfMSI6WzAsMCwwLDAsMF0sIm9mc190cF8xIjoiRGVmYXVsdCIsImRlbGF5X2ZsdWMiOjUsIm9mZnNldCI6MTYsInBpdGNoX3NwZWVkIjo1MCwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJDZW50ZXIiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9lbiI6dHJ1ZSwib2ZzXzEiOi0xNSwic3BuYV9zcGVlZCI6MTAsImJkX3R5cGUiOiJBZHZhbmNlZCIsImRlbGF5X3N3aXRjaCI6WyJGbHVjdHVhdGUiXSwic3BuYTIiOjAsInN3aXRjaCI6dHJ1ZSwiYm9keV9zdGF0aWMiOjAsImFkYXB0aXZlX2Rlc3luYyI6e30sIm9mc193YXlfMiI6MiwiYnJ1dGVfbW9kZSI6IkFkYXB0aXZlIiwib2ZzXzIiOjI1LCJzcG5hX3NwZWVkMiI6MTAsIndheXMiOjUsImJvZHlfdHlwZSI6IkR5bmFtaWMiLCJyYW5hMiI6MCwieWF3X3JpZ2h0IjowLCJ4d2F5X2ppdHRlciI6MCwicGl0Y2hfdHlwZSI6IlNwaW4iLCJyYW5hX3N3aXRjaCI6ZmFsc2UsInNwbmEiOjAsIm9mc193YXlzXzIiOls1NCw0MiwwLDAsMF0sImRlbGF5X2ZvcmNlIjpmYWxzZSwicmFuZG9tX2RlbGF5IjowLCJwaXRjaF9tb2RlMSI6LTg5LCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOjAsImRlbGF5IjoxLCJtYWluIjoiRGVmZW5zaXZlIiwicGl0Y2hfbW9kZTIiOjg5LCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6WyJKaXR0ZXIiXSwiYm9keV9sZWZ0IjoxMCwiZHVyYXRpb25fYnJ1dGUiOjQ4LCJob2xkX3RpY2tzIjowLCJ5YXdfZGVmIjoiU3BpbiIsImVuYWJsZWQiOnRydWUsIndheV9kZWwiOls0LDMsNCwzLDQsMSwxLDEsMSwxXSwieWF3X2Ftb3VudCI6MzYwLCJib2R5eWF3IjoiSml0dGVyIiwiZGVmX3NwaW5fc3BlZWQiOjUwLCJvZnNfd2F5XzEiOjIsImZvcmNlX2xjIjpmYWxzZSwieHdheV9zbGlkZXIiOjMsInlhd19sZWZ0IjowLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsImRlbGF5X21ldGhvZCI6IldheXMifSx7InBpdGNoX3N0YXRpYyI6MCwiYm9keV9yaWdodCI6LTE4MCwib2ZzX3dheXNfMSI6WzAsMCwwLDAsMF0sIm9mc190cF8xIjoiRGVmYXVsdCIsImRlbGF5X2ZsdWMiOjEsIm9mZnNldCI6NSwicGl0Y2hfc3BlZWQiOjEyLCJwaXRjaF9zbG93X2RlZiI6MCwieWF3X2ppdHRlciI6IkNlbnRlciIsIm9mc190cF8yIjoiRGVmYXVsdCIsImRlZl9lbiI6dHJ1ZSwic3BuYV9zd2l0Y2giOmZhbHNlLCJkZWZfaml0dGVyX3NwZWVkIjo4LCJvZnNfMSI6MCwic3BuYV9zcGVlZCI6MTAsInJhbmEyIjowLCJkZWxheV9zd2l0Y2giOlsiSG9sZCB0aWNrcyJdLCJzcG5hMiI6MCwic3dpdGNoIjp0cnVlLCJib2R5X3N0YXRpYyI6MCwieWF3X2Ftb3VudCI6MTgwLCJvZnNfd2F5XzIiOjIsImJydXRlX21vZGUiOiJEZWNyZWFzZSIsIm9mc18yIjowLCJzcG5hX3NwZWVkMiI6MTAsImVuYWJsZWQiOnRydWUsInlhd19yaWdodCI6MCwieHdheV9zbGlkZXIiOjMsImJvZHlfdHlwZSI6IlJhbmRvbSIsInh3YXlfaml0dGVyIjowLCJwaXRjaF90eXBlIjoiU3BpbiIsInJhbmFfc3dpdGNoIjpmYWxzZSwic3BuYSI6MCwib2ZzX3dheXNfMiI6WzE2LDM1LDIyLDAsMF0sImRlbGF5X2ZvcmNlIjpmYWxzZSwicmFuZG9tX2RlbGF5IjowLCJwaXRjaF9tb2RlMSI6LTEwLCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOjAsImRlbGF5IjoxLCJtYWluIjoiRGVmZW5zaXZlIiwicGl0Y2hfbW9kZTIiOjAsInJhbmEiOjAsIm9mc193YXlzX2RlbGF5XzIiOjIsInlhd19tb2RlIjpbIkppdHRlciJdLCJib2R5X2xlZnQiOjE4MCwiZHVyYXRpb25fYnJ1dGUiOjMyLCJob2xkX3RpY2tzIjowLCJ5YXdfZGVmIjoiSml0dGVyIiwid2F5cyI6OSwid2F5X2RlbCI6WzYsNSw0LDYsNSw0LDMsNCwzLDFdLCJhZGFwdGl2ZV9kZXN5bmMiOlsiQWRhcHRpdmUgRGVzeW5jIl0sImJvZHl5YXciOiJKaXR0ZXIiLCJkZWZfc3Bpbl9zcGVlZCI6MjAsIm9mc193YXlfMSI6MiwiZm9yY2VfbGMiOnRydWUsImJkX3R5cGUiOiJBZHZhbmNlZCIsInlhd19sZWZ0IjowLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsImRlbGF5X21ldGhvZCI6IkRlZmF1bHQifSx7InBpdGNoX3N0YXRpYyI6ODksImJvZHlfcmlnaHQiOjE0LCJvZnNfd2F5c18xIjpbLTE2LC0zLDAsMCwwXSwib2ZzX3RwXzEiOiJEZWZhdWx0IiwiZGVsYXlfZmx1YyI6NCwib2Zmc2V0IjoyMSwicGl0Y2hfc3BlZWQiOjMzLCJwaXRjaF9zbG93X2RlZiI6MTAsInlhd19qaXR0ZXIiOiJPZmYiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9lbiI6dHJ1ZSwib2ZzXzEiOi0xMSwic3BuYV9zcGVlZCI6MTAsInh3YXlfc2xpZGVyIjozLCJkZWxheV9zd2l0Y2giOlsiRmx1Y3R1YXRlIl0sInNwbmEyIjowLCJzd2l0Y2giOnRydWUsImJvZHlfc3RhdGljIjo0LCJhZGFwdGl2ZV9kZXN5bmMiOlsiRGVsYXkgT2ZmIl0sIm9mc193YXlfMiI6MiwiYnJ1dGVfbW9kZSI6IkRlY3JlYXNlIiwib2ZzXzIiOjI1LCJzcG5hX3NwZWVkMiI6MTAsIndheXMiOjgsImJvZHlfdHlwZSI6IkZsdWN0dWF0ZSIsImJkX3R5cGUiOiJBZHZhbmNlZCIsInlhd19yaWdodCI6MCwieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJKaXR0ZXIiLCJyYW5hX3N3aXRjaCI6dHJ1ZSwic3BuYSI6MCwib2ZzX3dheXNfMiI6WzMwLDI3LDAsMCwwXSwiZGVsYXlfZm9yY2UiOnRydWUsInJhbmRvbV9kZWxheSI6MCwicGl0Y2hfbW9kZTEiOi04OSwib2ZzX3dheXNfZGVsYXlfMSI6MiwieWF3aml0dGVyIjowLCJkZWxheSI6NiwibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjo4OSwicmFuYSI6MjgsIm9mc193YXlzX2RlbGF5XzIiOjIsInlhd19tb2RlIjp7fSwiYm9keV9sZWZ0IjoxODAsImR1cmF0aW9uX2JydXRlIjo1MywiaG9sZF90aWNrcyI6OSwieWF3X2RlZiI6IlNwaW4iLCJlbmFibGVkIjp0cnVlLCJ3YXlfZGVsIjpbNiw1LDcsOCw3LDgsNSw4LDIsMV0sInlhd19hbW91bnQiOjM2MCwiYm9keXlhdyI6IkppdHRlciIsImRlZl9zcGluX3NwZWVkIjo1MCwib2ZzX3dheV8xIjoyLCJmb3JjZV9sYyI6dHJ1ZSwicmFuYTIiOjE1LCJ5YXdfbGVmdCI6MCwicGl0Y2hfaml0dGVyX3NwZWVkIjoxNCwiZGVsYXlfbWV0aG9kIjoiRGVmYXVsdCJ9LHsicGl0Y2hfc3RhdGljIjowLCJib2R5X3JpZ2h0IjoxODAsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJvZmZzZXQiOi0zLCJwaXRjaF9zcGVlZCI6MTUsInBpdGNoX3Nsb3dfZGVmIjowLCJ5YXdfaml0dGVyIjoiT2ZmIiwib2ZzX3RwXzIiOiJEZWZhdWx0IiwiZGVmX2ppdHRlcl9zcGVlZCI6Miwic3BuYV9zd2l0Y2giOmZhbHNlLCJkZWZfZW4iOnRydWUsIm9mc18xIjotOSwic3BuYV9zcGVlZCI6MTAsImJkX3R5cGUiOiJBZHZhbmNlZCIsImRlbGF5X3N3aXRjaCI6e30sInNwbmEyIjowLCJzd2l0Y2giOnRydWUsImJvZHlfc3RhdGljIjowLCJhZGFwdGl2ZV9kZXN5bmMiOlsiQWRhcHRpdmUgRGVzeW5jIiwiRGVsYXkgT2ZmIl0sIm9mc193YXlfMiI6MiwiYnJ1dGVfbW9kZSI6IkFkYXB0aXZlIiwib2ZzXzIiOjM2LCJzcG5hX3NwZWVkMiI6MTAsIndheXMiOjMsImJvZHlfdHlwZSI6IlJhbmRvbSIsInJhbmEyIjowLCJ5YXdfcmlnaHQiOjAsInh3YXlfaml0dGVyIjowLCJwaXRjaF90eXBlIjoiU3BpbiIsInJhbmFfc3dpdGNoIjpmYWxzZSwic3BuYSI6MCwib2ZzX3dheXNfMiI6WzAsMCwwLDAsMF0sImRlbGF5X2ZvcmNlIjpmYWxzZSwicmFuZG9tX2RlbGF5IjowLCJwaXRjaF9tb2RlMSI6LTExLCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOjAsImRlbGF5IjoxLCJtYWluIjoiRGVmZW5zaXZlIiwicGl0Y2hfbW9kZTIiOjEyLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6e30sImJvZHlfbGVmdCI6LTczLCJkdXJhdGlvbl9icnV0ZSI6NDMsImhvbGRfdGlja3MiOjAsInlhd19kZWYiOiJKaXR0ZXIiLCJlbmFibGVkIjp0cnVlLCJ3YXlfZGVsIjpbMSwxLDEsMSwxLDEsMSwxLDEsMV0sInlhd19hbW91bnQiOjE4MCwiYm9keXlhdyI6IkppdHRlciIsImRlZl9zcGluX3NwZWVkIjoyMCwib2ZzX3dheV8xIjoyLCJmb3JjZV9sYyI6dHJ1ZSwieHdheV9zbGlkZXIiOjMsInlhd19sZWZ0IjowLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsImRlbGF5X21ldGhvZCI6IkRlZmF1bHQifSx7InBpdGNoX3N0YXRpYyI6LTcyLCJib2R5X3JpZ2h0Ijo5OSwib2ZzX3dheXNfMSI6WzAsMCwwLDAsMF0sIm9mc190cF8xIjoiRGVmYXVsdCIsImRlbGF5X2ZsdWMiOjEsIm9mZnNldCI6OSwicGl0Y2hfc3BlZWQiOjIwLCJwaXRjaF9zbG93X2RlZiI6MCwieWF3X2ppdHRlciI6Ik9mZiIsIm9mc190cF8yIjoiRGVmYXVsdCIsImRlZl9qaXR0ZXJfc3BlZWQiOjIsInNwbmFfc3dpdGNoIjpmYWxzZSwiZGVmX2VuIjp0cnVlLCJvZnNfMSI6Nywic3BuYV9zcGVlZCI6MTAsImJkX3R5cGUiOiJBZHZhbmNlZCIsImRlbGF5X3N3aXRjaCI6e30sInNwbmEyIjowLCJzd2l0Y2giOnRydWUsImJvZHlfc3RhdGljIjoxNCwiYWRhcHRpdmVfZGVzeW5jIjpbIkRlbGF5IE9mZiJdLCJvZnNfd2F5XzIiOjIsImJydXRlX21vZGUiOiJJbmNyZWFzZSIsIm9mc18yIjo0MCwic3BuYV9zcGVlZDIiOjEwLCJ3YXlzIjozLCJib2R5X3R5cGUiOiJTcGluIiwicmFuYTIiOjAsInlhd19yaWdodCI6MCwieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJTdGF0aWMiLCJyYW5hX3N3aXRjaCI6ZmFsc2UsInNwbmEiOjAsIm9mc193YXlzXzIiOlswLDAsMCwwLDBdLCJkZWxheV9mb3JjZSI6dHJ1ZSwicmFuZG9tX2RlbGF5IjowLCJwaXRjaF9tb2RlMSI6MCwib2ZzX3dheXNfZGVsYXlfMSI6MiwieWF3aml0dGVyIjowLCJkZWxheSI6MywibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjowLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6e30sImJvZHlfbGVmdCI6MzYsImR1cmF0aW9uX2JydXRlIjo0NiwiaG9sZF90aWNrcyI6MCwieWF3X2RlZiI6IlNwaW4iLCJlbmFibGVkIjp0cnVlLCJ3YXlfZGVsIjpbMSwxLDEsMSwxLDEsMSwxLDEsMV0sInlhd19hbW91bnQiOjM2MCwiYm9keXlhdyI6IkppdHRlciIsImRlZl9zcGluX3NwZWVkIjoyOSwib2ZzX3dheV8xIjoyLCJmb3JjZV9sYyI6dHJ1ZSwieHdheV9zbGlkZXIiOjMsInlhd19sZWZ0IjowLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsImRlbGF5X21ldGhvZCI6IkRlZmF1bHQifSx7InBpdGNoX3N0YXRpYyI6MCwiYm9keV9yaWdodCI6ODIsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJvZmZzZXQiOjAsInBpdGNoX3NwZWVkIjoyMCwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJDZW50ZXIiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9lbiI6dHJ1ZSwib2ZzXzEiOjAsInNwbmFfc3BlZWQiOjEwLCJiZF90eXBlIjoiQWR2YW5jZWQiLCJkZWxheV9zd2l0Y2giOnt9LCJzcG5hMiI6MCwic3dpdGNoIjpmYWxzZSwiYm9keV9zdGF0aWMiOjAsImFkYXB0aXZlX2Rlc3luYyI6e30sIm9mc193YXlfMiI6MiwiYnJ1dGVfbW9kZSI6IkFkYXB0aXZlIiwib2ZzXzIiOjAsInNwbmFfc3BlZWQyIjoxMCwid2F5cyI6MywiYm9keV90eXBlIjoiRHluYW1pYyIsInJhbmEyIjowLCJ5YXdfcmlnaHQiOjAsInh3YXlfaml0dGVyIjowLCJwaXRjaF90eXBlIjoiT2ZmIiwicmFuYV9zd2l0Y2giOmZhbHNlLCJzcG5hIjowLCJvZnNfd2F5c18yIjpbMCwwLDAsMCwwXSwiZGVsYXlfZm9yY2UiOmZhbHNlLCJyYW5kb21fZGVsYXkiOjAsInBpdGNoX21vZGUxIjowLCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOi0zMiwiZGVsYXkiOjEsIm1haW4iOiJEZWZlbnNpdmUiLCJwaXRjaF9tb2RlMiI6MCwicmFuYSI6MCwib2ZzX3dheXNfZGVsYXlfMiI6MiwieWF3X21vZGUiOlsiSml0dGVyIl0sImJvZHlfbGVmdCI6LTI4LCJkdXJhdGlvbl9icnV0ZSI6MzUsImhvbGRfdGlja3MiOjAsInlhd19kZWYiOiJTdGF0aWNbRlNdIiwiZW5hYmxlZCI6dHJ1ZSwid2F5X2RlbCI6WzEsMSwxLDEsMSwxLDEsMSwxLDFdLCJ5YXdfYW1vdW50Ijo5MCwiYm9keXlhdyI6IkppdHRlciIsImRlZl9zcGluX3NwZWVkIjoyMCwib2ZzX3dheV8xIjoyLCJmb3JjZV9sYyI6ZmFsc2UsInh3YXlfc2xpZGVyIjozLCJ5YXdfbGVmdCI6MCwicGl0Y2hfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJEZWZhdWx0In0seyJwaXRjaF9zdGF0aWMiOjAsImJvZHlfcmlnaHQiOjAsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJvZmZzZXQiOjAsInBpdGNoX3NwZWVkIjoyMCwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJPZmYiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJkZWZfZW4iOmZhbHNlLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9qaXR0ZXJfc3BlZWQiOjIsIm9mc18xIjowLCJzcG5hX3NwZWVkIjoxMCwieHdheV9zbGlkZXIiOjMsImRlbGF5X3N3aXRjaCI6e30sInNwbmEyIjowLCJzd2l0Y2giOmZhbHNlLCJib2R5X3N0YXRpYyI6MCwieWF3X2Ftb3VudCI6MCwib2ZzX3dheV8yIjoyLCJicnV0ZV9tb2RlIjoiRGlzYWJsZWQiLCJvZnNfMiI6MCwic3BuYV9zcGVlZDIiOjEwLCJlbmFibGVkIjpmYWxzZSwieWF3X3JpZ2h0IjowLCJiZF90eXBlIjoiR2FtZXNlbnNlIiwiYm9keV90eXBlIjoiRGVmYXVsdCIsInh3YXlfaml0dGVyIjowLCJwaXRjaF90eXBlIjoiT2ZmIiwicmFuYV9zd2l0Y2giOmZhbHNlLCJzcG5hIjowLCJvZnNfd2F5c18yIjpbMCwwLDAsMCwwXSwiZGVsYXlfZm9yY2UiOmZhbHNlLCJyYW5kb21fZGVsYXkiOjAsInBpdGNoX21vZGUxIjowLCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOjAsImRlbGF5IjoxLCJtYWluIjoiWWF3IiwicGl0Y2hfbW9kZTIiOjAsInJhbmEiOjAsIm9mc193YXlzX2RlbGF5XzIiOjIsInlhd19tb2RlIjp7fSwiYm9keV9sZWZ0IjowLCJkdXJhdGlvbl9icnV0ZSI6MCwiaG9sZF90aWNrcyI6MCwieWF3X2RlZiI6Ik9mZiIsIndheXMiOjMsIndheV9kZWwiOlsxLDEsMSwxLDEsMSwxLDEsMSwxXSwiYWRhcHRpdmVfZGVzeW5jIjp7fSwiYm9keXlhdyI6Ik9mZiIsImRlZl9zcGluX3NwZWVkIjoyMCwib2ZzX3dheV8xIjoyLCJmb3JjZV9sYyI6ZmFsc2UsInJhbmEyIjowLCJ5YXdfbGVmdCI6MCwicGl0Y2hfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJEZWZhdWx0In1dLCJDVCI6W3sicGl0Y2hfc3RhdGljIjowLCJib2R5X3JpZ2h0IjowLCJvZnNfd2F5c18xIjpbMCwwLDAsMCwwXSwib2ZzX3RwXzEiOiJEZWZhdWx0IiwiZGVsYXlfZmx1YyI6MSwicmFuYV9zd2l0Y2giOmZhbHNlLCJvZmZzZXQiOjAsInBpdGNoX3Nsb3dfZGVmIjowLCJ5YXdfaml0dGVyIjoiT2ZmIiwib2ZzX3RwXzIiOiJEZWZhdWx0IiwicGl0Y2hfaml0dGVyX3NwZWVkIjoyLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9lbiI6ZmFsc2UsInlhd19sZWZ0IjowLCJzcG5hX3NwZWVkIjoxMCwicmFuYTIiOjAsImRlbGF5X3N3aXRjaCI6e30sInNwbmEyIjowLCJmb3JjZV9sYyI6ZmFsc2UsIm9mc193YXlfMSI6MiwieHdheV9zbGlkZXIiOjMsImJvZHl5YXciOiJPZmYiLCJicnV0ZV9tb2RlIjoiRGlzYWJsZWQiLCJhZGFwdGl2ZV9kZXN5bmMiOnt9LCJzcG5hX3NwZWVkMiI6MTAsImVuYWJsZWQiOmZhbHNlLCJib2R5X3R5cGUiOiJEZWZhdWx0IiwieWF3X2Ftb3VudCI6MCwid2F5cyI6MywieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJPZmYiLCJwaXRjaF9zcGVlZCI6MjAsImhvbGRfdGlja3MiOjAsIm9mc193YXlzXzIiOlswLDAsMCwwLDBdLCJkZWxheV9mb3JjZSI6ZmFsc2UsImJvZHlfbGVmdCI6MCwiZGVsYXkiOjEsIm9mc193YXlzX2RlbGF5XzEiOjIsInlhd2ppdHRlciI6MCwicGl0Y2hfbW9kZTEiOjAsIm1haW4iOiJZYXciLCJwaXRjaF9tb2RlMiI6MCwicmFuYSI6MCwib2ZzX3dheXNfZGVsYXlfMiI6MiwieWF3X21vZGUiOnt9LCJyYW5kb21fZGVsYXkiOjAsImR1cmF0aW9uX2JydXRlIjowLCJzcG5hIjowLCJ5YXdfZGVmIjoiT2ZmIiwieWF3X3JpZ2h0IjowLCJ3YXlfZGVsIjpbMSwxLDEsMSwxLDEsMSwxLDEsMV0sIm9mc18yIjowLCJvZnNfd2F5XzIiOjIsImRlZl9zcGluX3NwZWVkIjoyMCwiYm9keV9zdGF0aWMiOjAsInN3aXRjaCI6ZmFsc2UsImJkX3R5cGUiOiJHYW1lc2Vuc2UiLCJvZnNfMSI6MCwiZGVmX2ppdHRlcl9zcGVlZCI6MiwiZGVsYXlfbWV0aG9kIjoiRGVmYXVsdCJ9LHsicGl0Y2hfc3RhdGljIjo4OSwiYm9keV9yaWdodCI6MzIsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJyYW5hX3N3aXRjaCI6ZmFsc2UsIm9mZnNldCI6MSwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJPZmYiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsInNwbmFfc3dpdGNoIjpmYWxzZSwiZGVmX2VuIjp0cnVlLCJ5YXdfbGVmdCI6MCwic3BuYV9zcGVlZCI6MTAsInJhbmEyIjowLCJkZWxheV9zd2l0Y2giOnt9LCJzcG5hMiI6MCwiZm9yY2VfbGMiOnRydWUsIm9mc193YXlfMSI6MiwieHdheV9zbGlkZXIiOjMsImJvZHl5YXciOiJKaXR0ZXIiLCJicnV0ZV9tb2RlIjoiQWRhcHRpdmUiLCJhZGFwdGl2ZV9kZXN5bmMiOlsiQWRhcHRpdmUgRGVzeW5jIiwiRGVsYXkgT2ZmIl0sInNwbmFfc3BlZWQyIjoxMCwiZW5hYmxlZCI6dHJ1ZSwiYm9keV90eXBlIjoiU3BpbiIsInlhd19hbW91bnQiOjM2MCwid2F5cyI6MywieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJTdGF0aWMiLCJwaXRjaF9zcGVlZCI6MjAsImhvbGRfdGlja3MiOjAsIm9mc193YXlzXzIiOlswLDAsMCwwLDBdLCJkZWxheV9mb3JjZSI6ZmFsc2UsImJvZHlfbGVmdCI6MTQ1LCJkZWxheSI6MSwib2ZzX3dheXNfZGVsYXlfMSI6MiwieWF3aml0dGVyIjowLCJwaXRjaF9tb2RlMSI6MCwibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjowLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6e30sInJhbmRvbV9kZWxheSI6MCwiZHVyYXRpb25fYnJ1dGUiOjQ3LCJzcG5hIjowLCJ5YXdfZGVmIjoiUmFuZG9tIiwieWF3X3JpZ2h0IjowLCJ3YXlfZGVsIjpbMSwxLDEsMSwxLDEsMSwxLDEsMV0sIm9mc18yIjozMiwib2ZzX3dheV8yIjoyLCJkZWZfc3Bpbl9zcGVlZCI6NTAsImJvZHlfc3RhdGljIjowLCJzd2l0Y2giOnRydWUsImJkX3R5cGUiOiJBZHZhbmNlZCIsIm9mc18xIjo0LCJkZWZfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJEZWZhdWx0In0seyJwaXRjaF9zdGF0aWMiOjAsImJvZHlfcmlnaHQiOjU3LCJvZnNfd2F5c18xIjpbMCwwLDAsMCwwXSwib2ZzX3RwXzEiOiJEZWZhdWx0IiwiZGVsYXlfZmx1YyI6MSwicmFuYV9zd2l0Y2giOmZhbHNlLCJvZmZzZXQiOjEwLCJwaXRjaF9zbG93X2RlZiI6MTAsInlhd19qaXR0ZXIiOiJDZW50ZXIiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsInNwbmFfc3dpdGNoIjpmYWxzZSwiZGVmX2VuIjp0cnVlLCJ5YXdfbGVmdCI6MCwic3BuYV9zcGVlZCI6MTAsInJhbmEyIjowLCJkZWxheV9zd2l0Y2giOlsiRGlzYWJsZSBvbiBGYWtlbGFncyJdLCJzcG5hMiI6MCwiZm9yY2VfbGMiOnRydWUsIm9mc193YXlfMSI6MiwieHdheV9zbGlkZXIiOjMsImJvZHl5YXciOiJKaXR0ZXIiLCJicnV0ZV9tb2RlIjoiQWRhcHRpdmUiLCJhZGFwdGl2ZV9kZXN5bmMiOnt9LCJzcG5hX3NwZWVkMiI6MTAsImVuYWJsZWQiOnRydWUsImJvZHlfdHlwZSI6IlJhbmRvbSIsInlhd19hbW91bnQiOjM2MCwid2F5cyI6NiwieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJSYW5kb20iLCJwaXRjaF9zcGVlZCI6MjAsImhvbGRfdGlja3MiOjAsIm9mc193YXlzXzIiOlswLDAsMCwwLDBdLCJkZWxheV9mb3JjZSI6dHJ1ZSwiYm9keV9sZWZ0IjotMTQsImRlbGF5IjoxLCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOi0zOSwicGl0Y2hfbW9kZTEiOi04OSwibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjo4OSwicmFuYSI6MCwib2ZzX3dheXNfZGVsYXlfMiI6MiwieWF3X21vZGUiOlsiSml0dGVyIl0sInJhbmRvbV9kZWxheSI6MCwiZHVyYXRpb25fYnJ1dGUiOjcwLCJzcG5hIjowLCJ5YXdfZGVmIjoiUmFuZG9tIiwieWF3X3JpZ2h0IjowLCJ3YXlfZGVsIjpbNCw2LDIsMyw3LDYsMSw4LDEsM10sIm9mc18yIjowLCJvZnNfd2F5XzIiOjIsImRlZl9zcGluX3NwZWVkIjoyMCwiYm9keV9zdGF0aWMiOjAsInN3aXRjaCI6ZmFsc2UsImJkX3R5cGUiOiJBZHZhbmNlZCIsIm9mc18xIjowLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJXYXlzIn0seyJwaXRjaF9zdGF0aWMiOjAsImJvZHlfcmlnaHQiOjE4MCwib2ZzX3dheXNfMSI6WzAsMCwwLDAsMF0sIm9mc190cF8xIjoiRGVmYXVsdCIsImRlbGF5X2ZsdWMiOjUsInJhbmFfc3dpdGNoIjpmYWxzZSwib2Zmc2V0IjoxNiwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJDZW50ZXIiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsInNwbmFfc3dpdGNoIjpmYWxzZSwiZGVmX2VuIjp0cnVlLCJ5YXdfbGVmdCI6MCwic3BuYV9zcGVlZCI6MTAsInJhbmEyIjowLCJkZWxheV9zd2l0Y2giOlsiRmx1Y3R1YXRlIl0sInNwbmEyIjowLCJmb3JjZV9sYyI6ZmFsc2UsIm9mc193YXlfMSI6MiwieHdheV9zbGlkZXIiOjMsImJvZHl5YXciOiJKaXR0ZXIiLCJicnV0ZV9tb2RlIjoiQWRhcHRpdmUiLCJhZGFwdGl2ZV9kZXN5bmMiOnt9LCJzcG5hX3NwZWVkMiI6MTAsImVuYWJsZWQiOnRydWUsImJvZHlfdHlwZSI6IkR5bmFtaWMiLCJ5YXdfYW1vdW50IjozNjAsIndheXMiOjUsInh3YXlfaml0dGVyIjowLCJwaXRjaF90eXBlIjoiU3BpbiIsInBpdGNoX3NwZWVkIjo1MCwiaG9sZF90aWNrcyI6MCwib2ZzX3dheXNfMiI6WzU0LDQyLDAsMCwwXSwiZGVsYXlfZm9yY2UiOmZhbHNlLCJib2R5X2xlZnQiOjEwLCJkZWxheSI6MSwib2ZzX3dheXNfZGVsYXlfMSI6MiwieWF3aml0dGVyIjowLCJwaXRjaF9tb2RlMSI6LTg5LCJtYWluIjoiRGVmZW5zaXZlIiwicGl0Y2hfbW9kZTIiOjg5LCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6WyJKaXR0ZXIiXSwicmFuZG9tX2RlbGF5IjowLCJkdXJhdGlvbl9icnV0ZSI6NDgsInNwbmEiOjAsInlhd19kZWYiOiJTcGluIiwieWF3X3JpZ2h0IjowLCJ3YXlfZGVsIjpbNCwzLDQsMyw0LDEsMSwxLDEsMV0sIm9mc18yIjoyNSwib2ZzX3dheV8yIjoyLCJkZWZfc3Bpbl9zcGVlZCI6NTAsImJvZHlfc3RhdGljIjowLCJzd2l0Y2giOnRydWUsImJkX3R5cGUiOiJBZHZhbmNlZCIsIm9mc18xIjotMTUsImRlZl9qaXR0ZXJfc3BlZWQiOjIsImRlbGF5X21ldGhvZCI6IldheXMifSx7InBpdGNoX3N0YXRpYyI6MCwiYm9keV9yaWdodCI6LTE4MCwib2ZzX3dheXNfMSI6WzAsMCwwLDAsMF0sIm9mc190cF8xIjoiRGVmYXVsdCIsImRlbGF5X2ZsdWMiOjEsInJhbmFfc3dpdGNoIjpmYWxzZSwib2Zmc2V0Ijo1LCJwaXRjaF9zbG93X2RlZiI6MCwieWF3X2ppdHRlciI6IkNlbnRlciIsIm9mc190cF8yIjoiRGVmYXVsdCIsInBpdGNoX2ppdHRlcl9zcGVlZCI6Miwic3BuYV9zd2l0Y2giOmZhbHNlLCJkZWZfaml0dGVyX3NwZWVkIjo4LCJ5YXdfbGVmdCI6MCwic3BuYV9zcGVlZCI6MTAsInh3YXlfc2xpZGVyIjozLCJkZWxheV9zd2l0Y2giOlsiSG9sZCB0aWNrcyJdLCJzcG5hMiI6MCwiZm9yY2VfbGMiOnRydWUsIm9mc193YXlfMSI6MiwiYmRfdHlwZSI6IkFkdmFuY2VkIiwiYm9keXlhdyI6IkppdHRlciIsImJydXRlX21vZGUiOiJEZWNyZWFzZSIsInlhd19hbW91bnQiOjE4MCwic3BuYV9zcGVlZDIiOjEwLCJ3YXlzIjo5LCJ5YXdfcmlnaHQiOjAsImFkYXB0aXZlX2Rlc3luYyI6WyJBZGFwdGl2ZSBEZXN5bmMiXSwiZW5hYmxlZCI6dHJ1ZSwieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJTcGluIiwicGl0Y2hfc3BlZWQiOjEyLCJob2xkX3RpY2tzIjowLCJvZnNfd2F5c18yIjpbMTYsMzUsMjIsMCwwXSwiZGVsYXlfZm9yY2UiOmZhbHNlLCJib2R5X2xlZnQiOjE4MCwiZGVsYXkiOjEsIm9mc193YXlzX2RlbGF5XzEiOjIsInlhd2ppdHRlciI6MCwicGl0Y2hfbW9kZTEiOi0xMCwibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjowLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6WyJKaXR0ZXIiXSwicmFuZG9tX2RlbGF5IjowLCJkdXJhdGlvbl9icnV0ZSI6MzIsInNwbmEiOjAsInlhd19kZWYiOiJKaXR0ZXIiLCJib2R5X3R5cGUiOiJSYW5kb20iLCJ3YXlfZGVsIjpbNiw1LDQsNiw1LDQsMyw0LDMsMV0sIm9mc18yIjowLCJvZnNfd2F5XzIiOjIsImRlZl9zcGluX3NwZWVkIjoyMCwiYm9keV9zdGF0aWMiOjAsInN3aXRjaCI6dHJ1ZSwicmFuYTIiOjAsIm9mc18xIjowLCJkZWZfZW4iOnRydWUsImRlbGF5X21ldGhvZCI6IkRlZmF1bHQifSx7InBpdGNoX3N0YXRpYyI6ODksImJvZHlfcmlnaHQiOjE0LCJvZnNfd2F5c18xIjpbLTE2LC0zLDAsMCwwXSwib2ZzX3RwXzEiOiJEZWZhdWx0IiwiZGVsYXlfZmx1YyI6NCwicmFuYV9zd2l0Y2giOnRydWUsIm9mZnNldCI6MjEsInBpdGNoX3Nsb3dfZGVmIjoxMCwieWF3X2ppdHRlciI6Ik9mZiIsIm9mc190cF8yIjoiRGVmYXVsdCIsInBpdGNoX2ppdHRlcl9zcGVlZCI6MTQsInNwbmFfc3dpdGNoIjpmYWxzZSwiZGVmX2VuIjp0cnVlLCJ5YXdfbGVmdCI6MCwic3BuYV9zcGVlZCI6MTAsImJkX3R5cGUiOiJBZHZhbmNlZCIsImRlbGF5X3N3aXRjaCI6WyJGbHVjdHVhdGUiXSwic3BuYTIiOjAsImZvcmNlX2xjIjp0cnVlLCJvZnNfd2F5XzEiOjIsInJhbmEyIjoxNSwiYm9keXlhdyI6IkppdHRlciIsImJydXRlX21vZGUiOiJEZWNyZWFzZSIsImFkYXB0aXZlX2Rlc3luYyI6WyJEZWxheSBPZmYiXSwic3BuYV9zcGVlZDIiOjEwLCJlbmFibGVkIjp0cnVlLCJib2R5X3R5cGUiOiJGbHVjdHVhdGUiLCJ5YXdfYW1vdW50IjozNjAsIndheXMiOjgsInh3YXlfaml0dGVyIjowLCJwaXRjaF90eXBlIjoiSml0dGVyIiwicGl0Y2hfc3BlZWQiOjMzLCJob2xkX3RpY2tzIjo5LCJvZnNfd2F5c18yIjpbMzAsMjcsMCwwLDBdLCJkZWxheV9mb3JjZSI6dHJ1ZSwiYm9keV9sZWZ0IjoxODAsImRlbGF5Ijo2LCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOjAsInBpdGNoX21vZGUxIjotODksIm1haW4iOiJEZWZlbnNpdmUiLCJwaXRjaF9tb2RlMiI6ODksInJhbmEiOjI4LCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6e30sInJhbmRvbV9kZWxheSI6MCwiZHVyYXRpb25fYnJ1dGUiOjUzLCJzcG5hIjowLCJ5YXdfZGVmIjoiU3BpbiIsInlhd19yaWdodCI6MCwid2F5X2RlbCI6WzYsNSw3LDgsNyw4LDUsOCwyLDFdLCJvZnNfMiI6MjUsIm9mc193YXlfMiI6MiwiZGVmX3NwaW5fc3BlZWQiOjUwLCJib2R5X3N0YXRpYyI6NCwic3dpdGNoIjp0cnVlLCJ4d2F5X3NsaWRlciI6Mywib2ZzXzEiOi0xMSwiZGVmX2ppdHRlcl9zcGVlZCI6MiwiZGVsYXlfbWV0aG9kIjoiRGVmYXVsdCJ9LHsicGl0Y2hfc3RhdGljIjowLCJib2R5X3JpZ2h0IjoxODAsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJyYW5hX3N3aXRjaCI6ZmFsc2UsIm9mZnNldCI6LTMsInBpdGNoX3Nsb3dfZGVmIjowLCJ5YXdfaml0dGVyIjoiT2ZmIiwib2ZzX3RwXzIiOiJEZWZhdWx0IiwicGl0Y2hfaml0dGVyX3NwZWVkIjoyLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9lbiI6dHJ1ZSwieWF3X2xlZnQiOjAsInNwbmFfc3BlZWQiOjEwLCJyYW5hMiI6MCwiZGVsYXlfc3dpdGNoIjp7fSwic3BuYTIiOjAsImZvcmNlX2xjIjp0cnVlLCJvZnNfd2F5XzEiOjIsInh3YXlfc2xpZGVyIjozLCJib2R5eWF3IjoiSml0dGVyIiwiYnJ1dGVfbW9kZSI6IkFkYXB0aXZlIiwiYWRhcHRpdmVfZGVzeW5jIjpbIkFkYXB0aXZlIERlc3luYyIsIkRlbGF5IE9mZiJdLCJzcG5hX3NwZWVkMiI6MTAsImVuYWJsZWQiOnRydWUsImJvZHlfdHlwZSI6IlJhbmRvbSIsInlhd19hbW91bnQiOjE4MCwid2F5cyI6MywieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJTcGluIiwicGl0Y2hfc3BlZWQiOjE1LCJob2xkX3RpY2tzIjowLCJvZnNfd2F5c18yIjpbMCwwLDAsMCwwXSwiZGVsYXlfZm9yY2UiOmZhbHNlLCJib2R5X2xlZnQiOi03MywiZGVsYXkiOjEsIm9mc193YXlzX2RlbGF5XzEiOjIsInlhd2ppdHRlciI6MCwicGl0Y2hfbW9kZTEiOi0xMSwibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjoxMiwicmFuYSI6MCwib2ZzX3dheXNfZGVsYXlfMiI6MiwieWF3X21vZGUiOnt9LCJyYW5kb21fZGVsYXkiOjAsImR1cmF0aW9uX2JydXRlIjo0Mywic3BuYSI6MCwieWF3X2RlZiI6IkppdHRlciIsInlhd19yaWdodCI6MCwid2F5X2RlbCI6WzEsMSwxLDEsMSwxLDEsMSwxLDFdLCJvZnNfMiI6MzYsIm9mc193YXlfMiI6MiwiZGVmX3NwaW5fc3BlZWQiOjIwLCJib2R5X3N0YXRpYyI6MCwic3dpdGNoIjp0cnVlLCJiZF90eXBlIjoiQWR2YW5jZWQiLCJvZnNfMSI6LTksImRlZl9qaXR0ZXJfc3BlZWQiOjIsImRlbGF5X21ldGhvZCI6IkRlZmF1bHQifSx7InBpdGNoX3N0YXRpYyI6LTcyLCJib2R5X3JpZ2h0Ijo5OSwib2ZzX3dheXNfMSI6WzAsMCwwLDAsMF0sIm9mc190cF8xIjoiRGVmYXVsdCIsImRlbGF5X2ZsdWMiOjEsInJhbmFfc3dpdGNoIjpmYWxzZSwib2Zmc2V0Ijo5LCJwaXRjaF9zbG93X2RlZiI6MCwieWF3X2ppdHRlciI6Ik9mZiIsIm9mc190cF8yIjoiRGVmYXVsdCIsInBpdGNoX2ppdHRlcl9zcGVlZCI6Miwic3BuYV9zd2l0Y2giOmZhbHNlLCJkZWZfZW4iOnRydWUsInlhd19sZWZ0IjowLCJzcG5hX3NwZWVkIjoxMCwicmFuYTIiOjAsImRlbGF5X3N3aXRjaCI6e30sInNwbmEyIjowLCJmb3JjZV9sYyI6dHJ1ZSwib2ZzX3dheV8xIjoyLCJ4d2F5X3NsaWRlciI6MywiYm9keXlhdyI6IkppdHRlciIsImJydXRlX21vZGUiOiJJbmNyZWFzZSIsImFkYXB0aXZlX2Rlc3luYyI6WyJEZWxheSBPZmYiXSwic3BuYV9zcGVlZDIiOjEwLCJlbmFibGVkIjp0cnVlLCJib2R5X3R5cGUiOiJTcGluIiwieWF3X2Ftb3VudCI6MzYwLCJ3YXlzIjozLCJ4d2F5X2ppdHRlciI6MCwicGl0Y2hfdHlwZSI6IlN0YXRpYyIsInBpdGNoX3NwZWVkIjoyMCwiaG9sZF90aWNrcyI6MCwib2ZzX3dheXNfMiI6WzAsMCwwLDAsMF0sImRlbGF5X2ZvcmNlIjp0cnVlLCJib2R5X2xlZnQiOjM2LCJkZWxheSI6Mywib2ZzX3dheXNfZGVsYXlfMSI6MiwieWF3aml0dGVyIjowLCJwaXRjaF9tb2RlMSI6MCwibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjowLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6e30sInJhbmRvbV9kZWxheSI6MCwiZHVyYXRpb25fYnJ1dGUiOjQ2LCJzcG5hIjowLCJ5YXdfZGVmIjoiU3BpbiIsInlhd19yaWdodCI6MCwid2F5X2RlbCI6WzEsMSwxLDEsMSwxLDEsMSwxLDFdLCJvZnNfMiI6NDAsIm9mc193YXlfMiI6MiwiZGVmX3NwaW5fc3BlZWQiOjI5LCJib2R5X3N0YXRpYyI6MTQsInN3aXRjaCI6dHJ1ZSwiYmRfdHlwZSI6IkFkdmFuY2VkIiwib2ZzXzEiOjcsImRlZl9qaXR0ZXJfc3BlZWQiOjIsImRlbGF5X21ldGhvZCI6IkRlZmF1bHQifSx7InBpdGNoX3N0YXRpYyI6MCwiYm9keV9yaWdodCI6ODIsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJyYW5hX3N3aXRjaCI6ZmFsc2UsIm9mZnNldCI6MCwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJDZW50ZXIiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsInNwbmFfc3dpdGNoIjpmYWxzZSwiZGVmX2VuIjp0cnVlLCJ5YXdfbGVmdCI6MCwic3BuYV9zcGVlZCI6MTAsInJhbmEyIjowLCJkZWxheV9zd2l0Y2giOnt9LCJzcG5hMiI6MCwiZm9yY2VfbGMiOmZhbHNlLCJvZnNfd2F5XzEiOjIsInh3YXlfc2xpZGVyIjozLCJib2R5eWF3IjoiSml0dGVyIiwiYnJ1dGVfbW9kZSI6IkFkYXB0aXZlIiwiYWRhcHRpdmVfZGVzeW5jIjp7fSwic3BuYV9zcGVlZDIiOjEwLCJlbmFibGVkIjp0cnVlLCJib2R5X3R5cGUiOiJEeW5hbWljIiwieWF3X2Ftb3VudCI6OTAsIndheXMiOjMsInh3YXlfaml0dGVyIjowLCJwaXRjaF90eXBlIjoiT2ZmIiwicGl0Y2hfc3BlZWQiOjIwLCJob2xkX3RpY2tzIjowLCJvZnNfd2F5c18yIjpbMCwwLDAsMCwwXSwiZGVsYXlfZm9yY2UiOmZhbHNlLCJib2R5X2xlZnQiOi0yOCwiZGVsYXkiOjEsIm9mc193YXlzX2RlbGF5XzEiOjIsInlhd2ppdHRlciI6LTMyLCJwaXRjaF9tb2RlMSI6MCwibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjowLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6WyJKaXR0ZXIiXSwicmFuZG9tX2RlbGF5IjowLCJkdXJhdGlvbl9icnV0ZSI6MzUsInNwbmEiOjAsInlhd19kZWYiOiJTdGF0aWNbRlNdIiwieWF3X3JpZ2h0IjowLCJ3YXlfZGVsIjpbMSwxLDEsMSwxLDEsMSwxLDEsMV0sIm9mc18yIjowLCJvZnNfd2F5XzIiOjIsImRlZl9zcGluX3NwZWVkIjoyMCwiYm9keV9zdGF0aWMiOjAsInN3aXRjaCI6ZmFsc2UsImJkX3R5cGUiOiJBZHZhbmNlZCIsIm9mc18xIjowLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJEZWZhdWx0In0seyJwaXRjaF9zdGF0aWMiOjAsImJvZHlfcmlnaHQiOjAsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJyYW5hX3N3aXRjaCI6ZmFsc2UsIm9mZnNldCI6MCwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJPZmYiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsInNwbmFfc3dpdGNoIjpmYWxzZSwiZGVmX2VuIjpmYWxzZSwieWF3X2xlZnQiOjAsInNwbmFfc3BlZWQiOjEwLCJyYW5hMiI6MCwiZGVsYXlfc3dpdGNoIjp7fSwic3BuYTIiOjAsImZvcmNlX2xjIjpmYWxzZSwib2ZzX3dheV8xIjoyLCJ4d2F5X3NsaWRlciI6MywiYm9keXlhdyI6Ik9mZiIsImJydXRlX21vZGUiOiJEaXNhYmxlZCIsImFkYXB0aXZlX2Rlc3luYyI6e30sInNwbmFfc3BlZWQyIjoxMCwiZW5hYmxlZCI6ZmFsc2UsImJvZHlfdHlwZSI6IkRlZmF1bHQiLCJ5YXdfYW1vdW50IjowLCJ3YXlzIjozLCJ4d2F5X2ppdHRlciI6MCwicGl0Y2hfdHlwZSI6Ik9mZiIsInBpdGNoX3NwZWVkIjoyMCwiaG9sZF90aWNrcyI6MCwib2ZzX3dheXNfMiI6WzAsMCwwLDAsMF0sImRlbGF5X2ZvcmNlIjpmYWxzZSwiYm9keV9sZWZ0IjowLCJkZWxheSI6MSwib2ZzX3dheXNfZGVsYXlfMSI6MiwieWF3aml0dGVyIjowLCJwaXRjaF9tb2RlMSI6MCwibWFpbiI6IllhdyIsInBpdGNoX21vZGUyIjowLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6e30sInJhbmRvbV9kZWxheSI6MCwiZHVyYXRpb25fYnJ1dGUiOjAsInNwbmEiOjAsInlhd19kZWYiOiJPZmYiLCJ5YXdfcmlnaHQiOjAsIndheV9kZWwiOlsxLDEsMSwxLDEsMSwxLDEsMSwxXSwib2ZzXzIiOjAsIm9mc193YXlfMiI6MiwiZGVmX3NwaW5fc3BlZWQiOjIwLCJib2R5X3N0YXRpYyI6MCwic3dpdGNoIjpmYWxzZSwiYmRfdHlwZSI6IkdhbWVzZW5zZSIsIm9mc18xIjowLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJEZWZhdWx0In1dfSwiaGl0Y2hhbmNlIjpbeyJvdnJfaGl0IjowLCJvdnJfYWlyX2hpdCI6MzEsImhvdCI6WzEsMCwifiJdfSx7Im92cl9oaXQiOjAsIm92cl9haXJfaGl0IjoyMywiaG90IjpbMiw4OCwifiJdfSx7Im92cl9oaXQiOjIzLCJvdnJfYWlyX2hpdCI6MzcsImhvdCI6WzIsODgsIn4iXX0seyJvdnJfaGl0IjozNSwib3ZyX2Fpcl9oaXQiOjQ1LCJob3QiOlsyLDg4LCJ+Il19LHsib3ZyX2hpdCI6MzksIm92cl9haXJfaGl0IjowLCJob3QiOlsyLDg4LCJ+Il19LHsib3ZyX2hpdCI6NDUsIm92cl9haXJfaGl0IjowLCJob3QiOlsyLDg4LCJ+Il19XSwiYWltdG9vbHMiOlt7Im11bHRpX2hpZ2giOjIzLCJkZWxheV9hZnRlcl9taXMiOjAsImJvZHlfaHAiOjgwLCJkZWxheV9sb3ciOjAsImRlbGF5X2xvd2VyX3RoYW5fWCI6MCwibXVsdGlfbGV0aGFsIjoyMywiZGVsYXlfbGV0aCI6MCwiZGVsYXlfbWlzc2VzIjoyLCJtdWx0aV9ocF90aGFuX3giOjIzLCJoaXRzY2FuX21pc3NlcyI6MiwiaGl0Y2hhbmNlX21pc3NlcyI6MiwiaGl0Y2hhbmNlX2xldGhhbCI6MCwic2FmZV9ocCI6ODAsImJvZHlfbWlzc2VzIjoyLCJoaXRzY2FuX2hpZ2giOjMsIm9wdGlvbnMiOiJBaW1ib3QiLCJtdWx0aV9hZnRlcl9taXNzIjoyMywiaGl0c2Nhbl9sb3ciOjIsIm11bHRpIjoiTG93ZXIgdGhhbiB5b3UiLCJoaXRzY2FuIjoiTG93ZXIgdGhhbiB5b3UiLCJkZWxheSI6IkhpZ2hlciB0aGFuIHlvdSIsImhpdGNoYW5jZV9oaWdoIjowLCJzYWZlX21pc3NlcyI6MiwiaGl0c2Nhbl9sb3dlcl90aGFuX1giOjAsIm11bHRpX2xvdyI6MjMsImhpdGNoYW5jZV9hZnRlcl9taXNzIjowLCJkZWxheV9oaWdoIjowLCJoaXRzY2FuX2FmdGVyX21pcyI6MCwiaGl0c2Nhbl9ocCI6ODAsIm11bHRpX2hwIjo4MCwiaGl0Y2hhbmNlX2hwX3RoYW5feCI6MCwiaGl0c2Nhbl9sZXRoIjoyLCJib2R5X3ByZWZlciI6WyJ+Il0sInNhZmVfcHJlZmVyIjpbIn4iXSwiaGl0Y2hhbmNlX2xvdyI6NjEsImhpdGNoYW5jZSI6Ikxvd2VyIHRoYW4geW91IiwiZGVsYXlfaHAiOjgwLCJoaXRjaGFuY2VfaHAiOjgwLCJtdWx0aV9taXNzZXMiOjJ9LHsibXVsdGlfaGlnaCI6NjQsImRlbGF5X2FmdGVyX21pcyI6MCwiYm9keV9ocCI6ODAsImRlbGF5X2xvdyI6MCwiZGVsYXlfbG93ZXJfdGhhbl9YIjowLCJtdWx0aV9sZXRoYWwiOjIzLCJkZWxheV9sZXRoIjowLCJkZWxheV9taXNzZXMiOjIsIm11bHRpX2hwX3RoYW5feCI6MjMsImhpdHNjYW5fbWlzc2VzIjoyLCJoaXRjaGFuY2VfbWlzc2VzIjoyLCJoaXRjaGFuY2VfbGV0aGFsIjowLCJzYWZlX2hwIjo4MCwiYm9keV9taXNzZXMiOjIsImhpdHNjYW5faGlnaCI6NCwib3B0aW9ucyI6IkFpbWJvdCIsIm11bHRpX2FmdGVyX21pc3MiOjIzLCJoaXRzY2FuX2xvdyI6MywibXVsdGkiOiJMb3dlciB0aGFuIHlvdSIsImhpdHNjYW4iOiJMb3dlciB0aGFuIHlvdSIsImRlbGF5IjoiSGlnaGVyIHRoYW4geW91IiwiaGl0Y2hhbmNlX2hpZ2giOjAsInNhZmVfbWlzc2VzIjoyLCJoaXRzY2FuX2xvd2VyX3RoYW5fWCI6MCwibXVsdGlfbG93Ijo1MywiaGl0Y2hhbmNlX2FmdGVyX21pc3MiOjAsImRlbGF5X2hpZ2giOjAsImhpdHNjYW5fYWZ0ZXJfbWlzIjowLCJoaXRzY2FuX2hwIjo4MCwibXVsdGlfaHAiOjgwLCJoaXRjaGFuY2VfaHBfdGhhbl94IjowLCJoaXRzY2FuX2xldGgiOjAsImJvZHlfcHJlZmVyIjpbIn4iXSwic2FmZV9wcmVmZXIiOlsiQWZ0ZXIgWCBNaXNzZXMiLCJ+Il0sImhpdGNoYW5jZV9sb3ciOjAsImhpdGNoYW5jZSI6IkhpZ2hlciB0aGFuIHlvdSIsImRlbGF5X2hwIjo4MCwiaGl0Y2hhbmNlX2hwIjo4MCwibXVsdGlfbWlzc2VzIjoyfSx7Im11bHRpX2hpZ2giOjc3LCJkZWxheV9hZnRlcl9taXMiOjAsImJvZHlfaHAiOjgwLCJkZWxheV9sb3ciOjAsImRlbGF5X2xvd2VyX3RoYW5fWCI6MCwibXVsdGlfbGV0aGFsIjoyMywiZGVsYXlfbGV0aCI6MCwiZGVsYXlfbWlzc2VzIjoyLCJtdWx0aV9ocF90aGFuX3giOjIzLCJoaXRzY2FuX21pc3NlcyI6MiwiaGl0Y2hhbmNlX21pc3NlcyI6MiwiaGl0Y2hhbmNlX2xldGhhbCI6MCwic2FmZV9ocCI6ODAsImJvZHlfbWlzc2VzIjoyLCJoaXRzY2FuX2hpZ2giOjQsIm9wdGlvbnMiOiJBaW1ib3QiLCJtdWx0aV9hZnRlcl9taXNzIjoyMywiaGl0c2Nhbl9sb3ciOjMsIm11bHRpIjoiSGlnaGVyIHRoYW4geW91IiwiaGl0c2NhbiI6IkhpZ2hlciB0aGFuIHlvdSIsImRlbGF5IjoiTG93ZXIgdGhhbiB5b3UiLCJoaXRjaGFuY2VfaGlnaCI6MCwic2FmZV9taXNzZXMiOjMsImhpdHNjYW5fbG93ZXJfdGhhbl9YIjowLCJtdWx0aV9sb3ciOjU5LCJoaXRjaGFuY2VfYWZ0ZXJfbWlzcyI6MCwiZGVsYXlfaGlnaCI6MCwiaGl0c2Nhbl9hZnRlcl9taXMiOjAsImhpdHNjYW5faHAiOjgwLCJtdWx0aV9ocCI6ODAsImhpdGNoYW5jZV9ocF90aGFuX3giOjAsImhpdHNjYW5fbGV0aCI6MCwiYm9keV9wcmVmZXIiOlsifiJdLCJzYWZlX3ByZWZlciI6WyJIaWdoZXIgdGhhbiB5b3UiLCJBZnRlciBYIE1pc3NlcyIsIn4iXSwiaGl0Y2hhbmNlX2xvdyI6NjEsImhpdGNoYW5jZSI6IkhpZ2hlciB0aGFuIHlvdSIsImRlbGF5X2hwIjo4MCwiaGl0Y2hhbmNlX2hwIjo4MCwibXVsdGlfbWlzc2VzIjowfSx7Im11bHRpX2hpZ2giOjc3LCJkZWxheV9hZnRlcl9taXMiOjEsImJvZHlfaHAiOjgwLCJkZWxheV9sb3ciOjAsImRlbGF5X2xvd2VyX3RoYW5fWCI6MCwibXVsdGlfbGV0aGFsIjoyMywiZGVsYXlfbGV0aCI6MCwiZGVsYXlfbWlzc2VzIjozLCJtdWx0aV9ocF90aGFuX3giOjIzLCJoaXRzY2FuX21pc3NlcyI6MiwiaGl0Y2hhbmNlX21pc3NlcyI6MiwiaGl0Y2hhbmNlX2xldGhhbCI6MCwic2FmZV9ocCI6ODAsImJvZHlfbWlzc2VzIjoyLCJoaXRzY2FuX2hpZ2giOjIsIm9wdGlvbnMiOiJBaW1ib3QiLCJtdWx0aV9hZnRlcl9taXNzIjoyMywiaGl0c2Nhbl9sb3ciOjAsIm11bHRpIjoiSGlnaGVyIHRoYW4geW91IiwiaGl0c2NhbiI6IkhpZ2hlciB0aGFuIHlvdSIsImRlbGF5IjoiTG93ZXIgdGhhbiB5b3UiLCJoaXRjaGFuY2VfaGlnaCI6MCwic2FmZV9taXNzZXMiOjMsImhpdHNjYW5fbG93ZXJfdGhhbl9YIjowLCJtdWx0aV9sb3ciOjIzLCJoaXRjaGFuY2VfYWZ0ZXJfbWlzcyI6MCwiZGVsYXlfaGlnaCI6MSwiaGl0c2Nhbl9hZnRlcl9taXMiOjAsImhpdHNjYW5faHAiOjgwLCJtdWx0aV9ocCI6ODAsImhpdGNoYW5jZV9ocF90aGFuX3giOjAsImhpdHNjYW5fbGV0aCI6MCwiYm9keV9wcmVmZXIiOlsifiJdLCJzYWZlX3ByZWZlciI6WyJMZXRoYWwiLCJBZnRlciBYIE1pc3NlcyIsIn4iXSwiaGl0Y2hhbmNlX2xvdyI6MCwiaGl0Y2hhbmNlIjoiSGlnaGVyIHRoYW4geW91IiwiZGVsYXlfaHAiOjgwLCJoaXRjaGFuY2VfaHAiOjgwLCJtdWx0aV9taXNzZXMiOjB9LHsibXVsdGlfaGlnaCI6MjMsImRlbGF5X2FmdGVyX21pcyI6MCwiYm9keV9ocCI6ODAsImRlbGF5X2xvdyI6MCwiZGVsYXlfbG93ZXJfdGhhbl9YIjowLCJtdWx0aV9sZXRoYWwiOjIzLCJkZWxheV9sZXRoIjowLCJkZWxheV9taXNzZXMiOjIsIm11bHRpX2hwX3RoYW5feCI6MjMsImhpdHNjYW5fbWlzc2VzIjoyLCJoaXRjaGFuY2VfbWlzc2VzIjoyLCJoaXRjaGFuY2VfbGV0aGFsIjowLCJzYWZlX2hwIjo4MCwiYm9keV9taXNzZXMiOjIsImhpdHNjYW5faGlnaCI6Mywib3B0aW9ucyI6IkFpbWJvdCIsIm11bHRpX2FmdGVyX21pc3MiOjIzLCJoaXRzY2FuX2xvdyI6MiwibXVsdGkiOiJIaWdoZXIgdGhhbiB5b3UiLCJoaXRzY2FuIjoiSGlnaGVyIHRoYW4geW91IiwiZGVsYXkiOiJIaWdoZXIgdGhhbiB5b3UiLCJoaXRjaGFuY2VfaGlnaCI6MCwic2FmZV9taXNzZXMiOjIsImhpdHNjYW5fbG93ZXJfdGhhbl9YIjowLCJtdWx0aV9sb3ciOjIzLCJoaXRjaGFuY2VfYWZ0ZXJfbWlzcyI6MCwiZGVsYXlfaGlnaCI6MCwiaGl0c2Nhbl9hZnRlcl9taXMiOjAsImhpdHNjYW5faHAiOjgwLCJtdWx0aV9ocCI6ODAsImhpdGNoYW5jZV9ocF90aGFuX3giOjAsImhpdHNjYW5fbGV0aCI6MCwiYm9keV9wcmVmZXIiOlsifiJdLCJzYWZlX3ByZWZlciI6WyJIaWdoZXIgdGhhbiB5b3UiLCJMb3dlciB0aGFuIHlvdSIsIn4iXSwiaGl0Y2hhbmNlX2xvdyI6MCwiaGl0Y2hhbmNlIjoiSGlnaGVyIHRoYW4geW91IiwiZGVsYXlfaHAiOjgwLCJoaXRjaGFuY2VfaHAiOjgwLCJtdWx0aV9taXNzZXMiOjJ9LHsibXVsdGlfaGlnaCI6ODEsImRlbGF5X2FmdGVyX21pcyI6MCwiYm9keV9ocCI6ODAsImRlbGF5X2xvdyI6MCwiZGVsYXlfbG93ZXJfdGhhbl9YIjowLCJtdWx0aV9sZXRoYWwiOjIzLCJkZWxheV9sZXRoIjowLCJkZWxheV9taXNzZXMiOjIsIm11bHRpX2hwX3RoYW5feCI6MjMsImhpdHNjYW5fbWlzc2VzIjoyLCJoaXRjaGFuY2VfbWlzc2VzIjoyLCJoaXRjaGFuY2VfbGV0aGFsIjowLCJzYWZlX2hwIjo4MCwiYm9keV9taXNzZXMiOjIsImhpdHNjYW5faGlnaCI6Mywib3B0aW9ucyI6IkFpbWJvdCIsIm11bHRpX2FmdGVyX21pc3MiOjIzLCJoaXRzY2FuX2xvdyI6MiwibXVsdGkiOiJMZXRoYWwiLCJoaXRzY2FuIjoiTGV0aGFsIiwiZGVsYXkiOiJMb3dlciB0aGFuIHlvdSIsImhpdGNoYW5jZV9oaWdoIjowLCJzYWZlX21pc3NlcyI6MSwiaGl0c2Nhbl9sb3dlcl90aGFuX1giOjAsIm11bHRpX2xvdyI6NzAsImhpdGNoYW5jZV9hZnRlcl9taXNzIjowLCJkZWxheV9oaWdoIjowLCJoaXRzY2FuX2FmdGVyX21pcyI6MCwiaGl0c2Nhbl9ocCI6ODAsIm11bHRpX2hwIjo4MCwiaGl0Y2hhbmNlX2hwX3RoYW5feCI6MCwiaGl0c2Nhbl9sZXRoIjowLCJib2R5X3ByZWZlciI6WyJIUCBsb3dlciB0aGFuIFgiLCJ+Il0sInNhZmVfcHJlZmVyIjpbIkFmdGVyIFggTWlzc2VzIiwifiJdLCJoaXRjaGFuY2VfbG93IjowLCJoaXRjaGFuY2UiOiJMb3dlciB0aGFuIHlvdSIsImRlbGF5X2hwIjo4MCwiaGl0Y2hhbmNlX2hwIjo4MCwibXVsdGlfbWlzc2VzIjoyfV0sInNjb3V0Ijp7Imp1bXBzdG9wX2hvdGtleSI6WzEsMTYsIn4iXSwianVtcHN0b3BfZGVsYXkiOmZhbHNlLCJqdW1wc3RvcF9kaXN0YW5jZSI6MzUwfX19"
      ;
      local m = {
        menu_list = {
          "Default",
        },
        cfg_list = {
          {
            "Default",
            "eyJkYXRhIjp7Im1lbnUiOnsiZHJhZyI6eyJob3RrZXkiOnsieSI6NTYzLCJ4Ijo0Mjh9LCJjcm9zc2hhaXIiOnsieSI6MTcxfSwic3BlY3RhdG9yIjp7InkiOjM4MCwieCI6Mjg5fSwib3V0cHV0Ijp7InkiOjIwMH0sImZlYXR1cmVfaW5kIjp7InkiOjUwN30sIndhdGVybWFyayI6eyJ5IjowLCJ4IjoxNTk0fSwid3QiOnsieSI6Nzc2LCJ4IjowLCJ3dF90eXBlIjoiRGVmYXVsdCJ9LCJkYW1hZ2UiOnsieSI6NzA2LCJ4IjoxMjg1fSwiZGVmZW5zaXZlIjp7InkiOjQwMCwieCI6OTEyfSwiYXJyb3dzIjp7IngiOjYxfSwidmVsb2NpdHkiOnsieSI6MzQ4LCJ4IjoxMzc5fX0sInZpc3VhbHMiOnsidWlfY29sb3I0IjoiI0IwQURGRkZGIiwidWlfY29sb3IyIjoiI0ZGRkZGRkZGIiwiY3JfY29sb3IzIjoiI0JDRkZCN0M5IiwiZGFtYWdlX2NvbG9yIjoiIzlCQTBDQ0ZGIiwiZGFtYWdlX2luZCI6dHJ1ZSwiY3VzdG9tX2luZF9nc19jb2xvcmNwIjoiI0ZGRkZGRkZGIiwidWlfY29sb3IxIjoiI0ZGRkZGRkZGIiwiY3JfY29sb3JfZ3JhZGllbnQiOiIyeCIsImFycm93c19zY29wZSI6WyJBbHBoYSIsIkxldmVsIiwifiJdLCJjcm9zc2hhaXIiOnRydWUsImN1c3RvbV9pbmRfZ3NfYmFjayI6MjUsInY0X21vZGUiOlsiQXJyb3dzIiwiRGVzeW5jIiwifiJdLCJjdXN0b21faW5kX2dzX3JlY3QxIjoxNSwiaG90a2V5X2l0ZW0iOlsiRG91YmxlIHRhcCIsIk9uIHNob3QgYW50aS1haW0iLCJPdmVycmlkZSBkYW1hZ2UiLCJTYWZlIHBvaW50IiwiRm9yY2UgYmFpbSIsIkR1Y2sgcGVlayBhc3Npc3QiLCJKdW1wIHNjb3V0IiwiRWRnZSB5YXciLCJRdWljayBwZWVrIGFzc2lzdCIsIlBpbmcgc3Bpa2UiLCJFZGdlIGp1bXAiLCJ+Il0sImFycm93c190eXBlIjoiVjQiLCJjcl9jb2xvcjEiOiIjOUE5QTlBRjUiLCJ1aV9jb2xvcjMiOiIjRkZGRkZGRkYiLCJkYW1hZ2Vfc2VsZWN0IjoiQm9sZCIsImN1c3RvbV9pbmRfZ3MiOnRydWUsImN1c3RvbV9pbmRfZ3NfcmVjdCI6NCwiY3JfY29sb3IyIjoiIzlBOUVGRkY1IiwiY3VzdG9tX2luZF9nc19zaXplIjoxMiwia2liaXRfbWFya2VyIjpbIn4iXSwid2F0ZXJfbWFpbiI6WyJXYXRlciIsIkJ1aWxkIiwiTmFtZSIsIlBpbmciLCJUaW1lIiwifiJdLCJraWJpdF9taXNzIjpmYWxzZSwidWlfY29sb3I1IjoiI0ZGRkZGRkZGIiwiY3VzdG9tX2luZF9nc19pY29uIjpmYWxzZSwiY3JfZGVmYXVsdF9jb2xvciI6IiM4RUZGNzFBRCIsImtpYml0X2NvbG9yMiI6IiM5Nzk0OTQzQyIsImFycm93cyI6dHJ1ZSwicGFub3JhbWFfYm94IjpbIkRhc2hib2FyZCBJY29uIiwiU2NvcmVib2FyZCBJY29uIiwiRGlzYWJsZSBibHVyIiwifiJdLCJjcl9jb2xvcl90eXBlIjoiR3JhZGllbnQiLCJjcm9zc2hhaXJfc2VsZWN0IjpbIkdsb3cgbW9kdWxlIiwiU3RhdGUiLCJEb3VibGUgdGFwIiwiT25zaG90IGFudGktYWltIiwiQm9keSBhaW0iLCJTYWZlIHBvaW50IiwiRHVjayBwZWVrIGFzc2lzdCIsIk1pbmltdW0gZGFtYWdlIG92ZXJyaWRlIiwiRnJlZXN0YW5kaW5nIiwifiJdLCJ1aV9jb2xvciI6Ik11bHRpLWNvbG9yIiwidHJhY2VyX2VuIjp0cnVlLCJ1aV9kZWZhdWx0X2NvbG9yIjoiIzg0QUJGRkZGIiwidWlfbWFpbiI6WyJWZWxvY2l0eSIsIn4iXSwibWVudV9zZWxlY3Rpb24iOiJNYWluIiwia2liaXRfY29sb3IiOiIjOTc5NDk0M0MiLCJkYW1hZ2VfYW5pbSI6dHJ1ZSwiZ2xvYmFsaXplX2RwaSI6dHJ1ZSwiYXJyb3dzX2NvbG9yIjoiIzAwMDAwMDhCIiwicmVjZW50X2NvbG9yIjoiIzkzOTRCMkZGIiwiY3JfY29sb3Jfc3BlZWQiOjEsImN1c3RvbV9pbmRfZ3NfY29sb3IiOmZhbHNlfSwiaW5mb3JtYXRpb24iOnsibGlzdCI6MiwiY29sb3IyIjoiIzVBNUE1QUZGIiwiY29sb3JfdHlwZSI6IkdyYWRpZW50IiwiY29sb3IxIjoiI0U4OTY5NkZGIiwiZGVmYXVsdF9jb2xvciI6IiNGRkZGRkZGRiIsImNvbG9yMyI6IiNGRkZGRkZGRiIsImNvbG9yX3NwZWVkIjoyLCJjb2xvcl9ncmFkaWVudCI6IjJ4IiwiY29sb3IiOiJTa2VldCJ9LCJtYWluIjoi7oSPIEluZm9ybWF0aW9uIiwicmFnZWJvdCI6eyJlc3BfY29sb3IiOiIjRkZGRkZGRkYiLCJhaV9ob3RrZXkiOlsxLDE4LCJ+Il0sIm1hZ2ljX2hpdGJveCI6WyJIZWFkIiwifiJdLCJyZXNvbHZlciI6dHJ1ZSwiYWlfcmlza19tb2RlIjoiQmFsYW5jZWQiLCJoaXRyYXRlIjpbIn4iXSwiYXV0b3N0b3AiOiJIZWxwZXIiLCJhdXRvX3RwX2hvdCI6WzIsMCwifiJdLCJlbl9mb3JjZXNob3RfaHQiOlswLDAsIn4iXSwiYWlfaGl0Ym94IjpbIkhlYWQiLCJTdG9tYWNoIiwiQXJtcyIsIkZlZXQiLCJ+Il0sIm1hZ2ljX2tleSI6WzIsMjAsIn4iXSwibm9zY29wZV9oaXQiOjQzLCJjb25kIjpbIn4iXSwiaGl0Y2hhbmNlX2ZvcmNlX3Nob3QiOi0xLCJub3Njb3BlX2Rpc3QiOjIwLCJhdXRvX3RwX29wdCI6WyJ+Il0sImVzcF9mb250IjoiU21hbGwiLCJ0YXJnZXQiOmZhbHNlLCJhaV9kbSI6MTMsIm5vc2NvcGVfd3AiOlsiQXV0byIsIn4iXSwid2VhcG9uIjpbIn4iXSwiYXV0b190cF9kZWxheSI6MCwiYXV0b190cF93cCI6WyJ+Il0sIm1haW5fY29tYm9ib3giOiJTY291dCIsImFpIjp0cnVlLCJhaV9kZWxheSI6MTMsImFpX3Zpc3VhbCI6dHJ1ZSwiZm9yY2Vfc2hvdF93ZWFwb24iOlsiUmV2b2x2ZXIiLCJBV1AiLCJ+Il0sIm1haW5fc3dpdGNoIjpmYWxzZSwiZW5fZm9yY2VzaG90Ijp0cnVlLCJlc3BfZmxhZ3MiOmZhbHNlLCJhaV93ZWFwb24iOlsiRGVhZ2xlIiwiU2NvdXQiLCJBd3AiLCJ+Il0sImFpX2hpdCI6NjUsImludGVyIjowLCJhdXRvX3RwX2Fpcl9jaGVjayI6ZmFsc2V9LCJtaXNjIjp7ImRyb3BfaG90a2V5IjpbMiw3NCwifiJdLCJkcm9wX25hZGVzIjp0cnVlLCJyOF9yb3VuZCI6dHJ1ZSwiYm9keV9sZWFuX3ZhbHVlIjo3NSwiZmlsdGVyX2NvbnNvbGUiOnRydWUsImFuaW1fZWxlbV9haXIiOjAsInJlbW92ZV9zbGVldmVzIjp0cnVlLCJjbGFudGFnIjpmYWxzZSwiYnV5Ym90X3V0aWxpdHkiOlsiS2V2bGFyIiwiS2V2bGFyXC9IZWxtZXQiLCJIRSBHcmVuYWRlIiwiU21va2UiLCJNb2xvdG92IiwiRGVmdXNlIGtpdCIsIlpldXMiLCJ+Il0sImppdHRlcl9zcGVlZCI6NzUsIm91dHB1dF9vdXRwdXQiOnRydWUsInN0YXRlIjpbIldoaWxlIGluIGFpciIsIkFkanVzdCBib2R5IGxlYW4iLCJ+Il0sInRoaXJkX3BlcnNvbiI6dHJ1ZSwidGhpcmRfcGVyc29uX21hZ2ljIjpmYWxzZSwibV9lbGVtZW50cyI6WyJMZWcgYnJlYWtlciIsIkFkanVzdCBib2R5IGxlYW4iLCJ+Il0sInZpZXdtb2RlbCI6dHJ1ZSwic2NvcGVfY29sb3IiOiIjQjhDNUZCQjMiLCJvcHBvc2l0ZV9oYW5kIjp0cnVlLCJjaGF0X3JldmVhbGVyIjp0cnVlLCJ2UyI6MzYsInNjb3BlX292ZXJsYXkiOnRydWUsInRoaXJkX3BlcnNvbl9zbGlkZXIiOjQxLCJ6UyI6MjAsInhTIjowLCJ5UyI6LTcsInRhYl9hbmltIjoiQW5pbWF0aW9uIGFkZG9ucyIsInNjb3BlX21vZGVfb3ZyIjoiVjIiLCJqaXR0ZXJfdmFsdWUiOjUwLCJjaGF0X3NwYW1tZXJfdHlwZSI6WyJLaWxsIiwifiJdLCJxdWlja3N3aXRjaCI6dHJ1ZSwic2NvcGVfZGlzYWJsZXJzIjpbIn4iXSwic2NvcGVfZ2FwIjoxMiwiYWltYm90X21pc3MiOiIjRkZCMkIyREIiLCJkcm9wX2l0ZW1zIjpbIk1vbG90b3YiLCJIRSBHcmVuYWRlIiwifiJdLCJzY29wZV9zaXplIjo2NSwiYWltYm90X29uIjpbIkhpdCIsIk1pc3MiLCJBbm90aGVyIiwifiJdLCJzY29wZV90aGlja25lc3MiOjEsImFzcGVjdF9yYXRpbyI6dHJ1ZSwiY2hhdF9zcGFtbWVyIjp0cnVlLCJvdXRwdXRfbG9nIjoiT3V0cHV0IiwiYW5pbV9haXIiOiJTdGF0aWMiLCJnYW1lX2NoZWNrIjp0cnVlLCJhaW1ib3RfaGl0IjoiI0IyQkJGRkRCIiwiZ2FtZV9saXN0IjpbIkZpeCBjaGFtcyBjb2xvciIsIkRpc2FibGUgZHluYW1pYyBsaWdodGluZyIsIkRpc2FibGUgZHluYW1pYyBzaGFkb3dzIiwiRGlzYWJsZSByYWdkb2xscyIsIkRpc2FibGUgZXllIGdsb3NzIiwiRGlzYWJsZSBibG9vbSIsIlJlZHVjZSBicmVha2FibGUgb2JqZWN0cyIsIn4iXSwiYWltYm90X29uMSI6WyJ+Il0sInNjb3BlX2FuaW1hdGlvbiI6WyJBbHBoYSIsIk92ZXJsYXkiLCJ+Il0sInByZWZpeF9zY3JlZW4iOmZhbHNlLCJhbmltX3dhbGsiOiJBZHZhbmNlZCBKaXR0ZXIiLCJ6b29tIjp0cnVlLCJvdXRwdXRfeCI6NCwiYnV5Ym90X3NlY29uZGFyeSI6IkRlYWdsZVwvUjgiLCJvdXRwdXRfZm9udCI6IkJvbGQiLCJtZW51Ijoi7oamIE1pc2MiLCJvdXRwdXRfeSI6MTAsImJsdWV0b290aCI6dHJ1ZSwic3BlZWRlYXJ0aCI6NSwiYXNwZWN0X3JhdGlvX3NsaWRlciI6MTI1LCJ6b29tX2FuaW0iOnRydWUsInpvb21fZm92IjoxMCwic2NvcGVfcG9zaXRpb24iOiJEZWZhdWx0IiwiYnV5Ym90X3ByaW1hcnkiOiJBV1AiLCJidXlib3QiOnRydWUsIm91dHB1dF9hbmltIjp0cnVlLCJmYXN0X2xhZGRlciI6dHJ1ZSwidmlld2luc2MiOnRydWV9LCJhbnRpYWltIjp7InBpdGNoX2ppdHRlcl9zcGVlZF9mbCI6MiwiZnJlZXN0YW5kaW5nX2Rpc2FibGVycyI6WyJXYWxraW5nIiwiQ3JvdWNoaW5nIiwiQWVyb2JpYyIsIk1hbnVhbHMiLCJ+Il0sImZha2VfbGltaXQiOjE1LCJtYW51YWxzX2ZvcndhcmQiOlsxLDAsIn4iXSwibWFudWFsc19kaXNhYmxlcnMiOlsifiJdLCJwaXRjaF9tb2RlMl9mbCI6MCwieWF3X2RpcmVjdGlvbiI6WyJGcmVlc3RhbmRpbmciLCJ+Il0sImNvbmRpdGlvbiI6IkFlcm9iaWMrIiwibWFudWFsc19sZWZ0IjpbMSwwLCJ+Il0sImF2b2lkIjozNTAsInNhZmVfaGVhZCI6Ik9mZmVuc2l2ZSIsIm1hbnVhbHNfcmlnaHQiOlsxLDAsIn4iXSwicGl0Y2hfbW9kZTFfZmwiOjAsImZyZWVzdGFuZGluZ19ob3RrZXkiOlsxLDE4LCJ+Il0sImZha2VfYW1vdW50IjoiRmx1Y3R1YXRlIiwiZmVhdHVyZXMiOlsiQXZvaWQgQmFja3N0YWIiLCJFLUJvbWIgRml4IiwifiJdLCJmbF9ob3QiOlsxLDAsIn4iXSwicGl0Y2hfc3BlZWRfZmwiOjIwLCJwaXRjaF9zbG93X2RlZl9mbCI6MCwiZWRnZV95YXciOlsxLDAsIn4iXSwibWFudWFsc19yZXNldCI6WzEsMCwifiJdLCJmYWtlX3ZhcmlhbmNlIjoyNSwic2VsZWN0aW9uIjoi7oqvIEJ1aWxkZXIiLCJwaXRjaF90eXBlX2ZsIjoiT2ZmIiwicGl0Y2hfc3RhdGljX2ZsIjowLCJoaWdoX2Rpc3RhbmNlX29wdGlvbnMiOlsifiJdLCJzaWRlX3N3aXRjaCI6IkNUIiwiZmFrZWVuYWJsZWQiOnRydWUsInNhZmUiOlsifiJdfX0sInNpZGVzX2RhdGEiOnsiVCI6W3sicGl0Y2hfc3RhdGljIjowLCJib2R5X3JpZ2h0IjowLCJvZnNfd2F5c18xIjpbMCwwLDAsMCwwXSwib2ZzX3RwXzEiOiJEZWZhdWx0IiwiZGVsYXlfZmx1YyI6MSwib2Zmc2V0IjowLCJwaXRjaF9zcGVlZCI6MjAsInBpdGNoX3Nsb3dfZGVmIjowLCJ5YXdfaml0dGVyIjoiT2ZmIiwib2ZzX3RwXzIiOiJEZWZhdWx0IiwiZGVmX2VuIjpmYWxzZSwic3BuYV9zd2l0Y2giOmZhbHNlLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJvZnNfMSI6MCwic3BuYV9zcGVlZCI6MTAsInh3YXlfc2xpZGVyIjozLCJkZWxheV9zd2l0Y2giOnt9LCJzcG5hMiI6MCwic3dpdGNoIjpmYWxzZSwiYm9keV9zdGF0aWMiOjAsInlhd19hbW91bnQiOjAsIm9mc193YXlfMiI6MiwiYnJ1dGVfbW9kZSI6IkRpc2FibGVkIiwib2ZzXzIiOjAsInNwbmFfc3BlZWQyIjoxMCwiZW5hYmxlZCI6ZmFsc2UsInlhd19yaWdodCI6MCwiYmRfdHlwZSI6IkdhbWVzZW5zZSIsImJvZHlfdHlwZSI6IkRlZmF1bHQiLCJ4d2F5X2ppdHRlciI6MCwicGl0Y2hfdHlwZSI6Ik9mZiIsInJhbmFfc3dpdGNoIjpmYWxzZSwic3BuYSI6MCwib2ZzX3dheXNfMiI6WzAsMCwwLDAsMF0sImRlbGF5X2ZvcmNlIjpmYWxzZSwicmFuZG9tX2RlbGF5IjowLCJwaXRjaF9tb2RlMSI6MCwib2ZzX3dheXNfZGVsYXlfMSI6MiwieWF3aml0dGVyIjowLCJkZWxheSI6MSwibWFpbiI6IllhdyIsInBpdGNoX21vZGUyIjowLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6e30sImJvZHlfbGVmdCI6MCwiZHVyYXRpb25fYnJ1dGUiOjAsImhvbGRfdGlja3MiOjAsInlhd19kZWYiOiJPZmYiLCJ3YXlzIjozLCJ3YXlfZGVsIjpbMSwxLDEsMSwxLDEsMSwxLDEsMV0sImFkYXB0aXZlX2Rlc3luYyI6e30sImJvZHl5YXciOiJPZmYiLCJkZWZfc3Bpbl9zcGVlZCI6MjAsIm9mc193YXlfMSI6MiwiZm9yY2VfbGMiOmZhbHNlLCJyYW5hMiI6MCwieWF3X2xlZnQiOjAsInBpdGNoX2ppdHRlcl9zcGVlZCI6MiwiZGVsYXlfbWV0aG9kIjoiRGVmYXVsdCJ9LHsicGl0Y2hfc3RhdGljIjo4OSwiYm9keV9yaWdodCI6MzIsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJvZmZzZXQiOjEsInBpdGNoX3NwZWVkIjoyMCwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJPZmYiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9lbiI6dHJ1ZSwib2ZzXzEiOjQsInNwbmFfc3BlZWQiOjEwLCJiZF90eXBlIjoiQWR2YW5jZWQiLCJkZWxheV9zd2l0Y2giOnt9LCJzcG5hMiI6MCwic3dpdGNoIjp0cnVlLCJib2R5X3N0YXRpYyI6MCwiYWRhcHRpdmVfZGVzeW5jIjpbIkFkYXB0aXZlIERlc3luYyIsIkRlbGF5IE9mZiJdLCJvZnNfd2F5XzIiOjIsImJydXRlX21vZGUiOiJBZGFwdGl2ZSIsIm9mc18yIjozMiwic3BuYV9zcGVlZDIiOjEwLCJ3YXlzIjozLCJib2R5X3R5cGUiOiJTcGluIiwicmFuYTIiOjAsInlhd19yaWdodCI6MCwieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJTdGF0aWMiLCJyYW5hX3N3aXRjaCI6ZmFsc2UsInNwbmEiOjAsIm9mc193YXlzXzIiOlswLDAsMCwwLDBdLCJkZWxheV9mb3JjZSI6ZmFsc2UsInJhbmRvbV9kZWxheSI6MCwicGl0Y2hfbW9kZTEiOjAsIm9mc193YXlzX2RlbGF5XzEiOjIsInlhd2ppdHRlciI6MCwiZGVsYXkiOjEsIm1haW4iOiJEZWZlbnNpdmUiLCJwaXRjaF9tb2RlMiI6MCwicmFuYSI6MCwib2ZzX3dheXNfZGVsYXlfMiI6MiwieWF3X21vZGUiOnt9LCJib2R5X2xlZnQiOjE0NSwiZHVyYXRpb25fYnJ1dGUiOjQ3LCJob2xkX3RpY2tzIjowLCJ5YXdfZGVmIjoiUmFuZG9tIiwiZW5hYmxlZCI6dHJ1ZSwid2F5X2RlbCI6WzEsMSwxLDEsMSwxLDEsMSwxLDFdLCJ5YXdfYW1vdW50IjozNjAsImJvZHl5YXciOiJKaXR0ZXIiLCJkZWZfc3Bpbl9zcGVlZCI6NTAsIm9mc193YXlfMSI6MiwiZm9yY2VfbGMiOnRydWUsInh3YXlfc2xpZGVyIjozLCJ5YXdfbGVmdCI6MCwicGl0Y2hfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJEZWZhdWx0In0seyJwaXRjaF9zdGF0aWMiOjAsImJvZHlfcmlnaHQiOjU3LCJvZnNfd2F5c18xIjpbMCwwLDAsMCwwXSwib2ZzX3RwXzEiOiJEZWZhdWx0IiwiZGVsYXlfZmx1YyI6MSwib2Zmc2V0IjoxMCwicGl0Y2hfc3BlZWQiOjIwLCJwaXRjaF9zbG93X2RlZiI6MTAsInlhd19qaXR0ZXIiOiJDZW50ZXIiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9lbiI6dHJ1ZSwib2ZzXzEiOjAsInNwbmFfc3BlZWQiOjEwLCJiZF90eXBlIjoiQWR2YW5jZWQiLCJkZWxheV9zd2l0Y2giOlsiRGlzYWJsZSBvbiBGYWtlbGFncyJdLCJzcG5hMiI6MCwic3dpdGNoIjpmYWxzZSwiYm9keV9zdGF0aWMiOjAsImFkYXB0aXZlX2Rlc3luYyI6e30sIm9mc193YXlfMiI6MiwiYnJ1dGVfbW9kZSI6IkFkYXB0aXZlIiwib2ZzXzIiOjAsInNwbmFfc3BlZWQyIjoxMCwid2F5cyI6NiwiYm9keV90eXBlIjoiUmFuZG9tIiwicmFuYTIiOjAsInlhd19yaWdodCI6MCwieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJSYW5kb20iLCJyYW5hX3N3aXRjaCI6ZmFsc2UsInNwbmEiOjAsIm9mc193YXlzXzIiOlswLDAsMCwwLDBdLCJkZWxheV9mb3JjZSI6dHJ1ZSwicmFuZG9tX2RlbGF5IjowLCJwaXRjaF9tb2RlMSI6LTg5LCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOi0zOSwiZGVsYXkiOjEsIm1haW4iOiJEZWZlbnNpdmUiLCJwaXRjaF9tb2RlMiI6ODksInJhbmEiOjAsIm9mc193YXlzX2RlbGF5XzIiOjIsInlhd19tb2RlIjpbIkppdHRlciJdLCJib2R5X2xlZnQiOi0xNCwiZHVyYXRpb25fYnJ1dGUiOjcwLCJob2xkX3RpY2tzIjowLCJ5YXdfZGVmIjoiUmFuZG9tIiwiZW5hYmxlZCI6dHJ1ZSwid2F5X2RlbCI6WzQsNiwyLDMsNyw2LDEsOCwxLDNdLCJ5YXdfYW1vdW50IjozNjAsImJvZHl5YXciOiJKaXR0ZXIiLCJkZWZfc3Bpbl9zcGVlZCI6MjAsIm9mc193YXlfMSI6MiwiZm9yY2VfbGMiOnRydWUsInh3YXlfc2xpZGVyIjozLCJ5YXdfbGVmdCI6MCwicGl0Y2hfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJXYXlzIn0seyJwaXRjaF9zdGF0aWMiOjAsImJvZHlfcmlnaHQiOjE4MCwib2ZzX3dheXNfMSI6WzAsMCwwLDAsMF0sIm9mc190cF8xIjoiRGVmYXVsdCIsImRlbGF5X2ZsdWMiOjUsIm9mZnNldCI6MTYsInBpdGNoX3NwZWVkIjo1MCwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJDZW50ZXIiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9lbiI6dHJ1ZSwib2ZzXzEiOi0xNSwic3BuYV9zcGVlZCI6MTAsImJkX3R5cGUiOiJBZHZhbmNlZCIsImRlbGF5X3N3aXRjaCI6WyJGbHVjdHVhdGUiXSwic3BuYTIiOjAsInN3aXRjaCI6dHJ1ZSwiYm9keV9zdGF0aWMiOjAsImFkYXB0aXZlX2Rlc3luYyI6e30sIm9mc193YXlfMiI6MiwiYnJ1dGVfbW9kZSI6IkFkYXB0aXZlIiwib2ZzXzIiOjI1LCJzcG5hX3NwZWVkMiI6MTAsIndheXMiOjUsImJvZHlfdHlwZSI6IkR5bmFtaWMiLCJyYW5hMiI6MCwieWF3X3JpZ2h0IjowLCJ4d2F5X2ppdHRlciI6MCwicGl0Y2hfdHlwZSI6IlNwaW4iLCJyYW5hX3N3aXRjaCI6ZmFsc2UsInNwbmEiOjAsIm9mc193YXlzXzIiOls1NCw0MiwwLDAsMF0sImRlbGF5X2ZvcmNlIjpmYWxzZSwicmFuZG9tX2RlbGF5IjowLCJwaXRjaF9tb2RlMSI6LTg5LCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOjAsImRlbGF5IjoxLCJtYWluIjoiRGVmZW5zaXZlIiwicGl0Y2hfbW9kZTIiOjg5LCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6WyJKaXR0ZXIiXSwiYm9keV9sZWZ0IjoxMCwiZHVyYXRpb25fYnJ1dGUiOjQ4LCJob2xkX3RpY2tzIjowLCJ5YXdfZGVmIjoiU3BpbiIsImVuYWJsZWQiOnRydWUsIndheV9kZWwiOls0LDMsNCwzLDQsMSwxLDEsMSwxXSwieWF3X2Ftb3VudCI6MzYwLCJib2R5eWF3IjoiSml0dGVyIiwiZGVmX3NwaW5fc3BlZWQiOjUwLCJvZnNfd2F5XzEiOjIsImZvcmNlX2xjIjpmYWxzZSwieHdheV9zbGlkZXIiOjMsInlhd19sZWZ0IjowLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsImRlbGF5X21ldGhvZCI6IldheXMifSx7InBpdGNoX3N0YXRpYyI6MCwiYm9keV9yaWdodCI6LTE4MCwib2ZzX3dheXNfMSI6WzAsMCwwLDAsMF0sIm9mc190cF8xIjoiRGVmYXVsdCIsImRlbGF5X2ZsdWMiOjEsIm9mZnNldCI6NSwicGl0Y2hfc3BlZWQiOjEyLCJwaXRjaF9zbG93X2RlZiI6MCwieWF3X2ppdHRlciI6IkNlbnRlciIsIm9mc190cF8yIjoiRGVmYXVsdCIsImRlZl9lbiI6dHJ1ZSwic3BuYV9zd2l0Y2giOmZhbHNlLCJkZWZfaml0dGVyX3NwZWVkIjo4LCJvZnNfMSI6MCwic3BuYV9zcGVlZCI6MTAsInJhbmEyIjowLCJkZWxheV9zd2l0Y2giOlsiSG9sZCB0aWNrcyJdLCJzcG5hMiI6MCwic3dpdGNoIjp0cnVlLCJib2R5X3N0YXRpYyI6MCwieWF3X2Ftb3VudCI6MTgwLCJvZnNfd2F5XzIiOjIsImJydXRlX21vZGUiOiJEZWNyZWFzZSIsIm9mc18yIjowLCJzcG5hX3NwZWVkMiI6MTAsImVuYWJsZWQiOnRydWUsInlhd19yaWdodCI6MCwieHdheV9zbGlkZXIiOjMsImJvZHlfdHlwZSI6IlJhbmRvbSIsInh3YXlfaml0dGVyIjowLCJwaXRjaF90eXBlIjoiU3BpbiIsInJhbmFfc3dpdGNoIjpmYWxzZSwic3BuYSI6MCwib2ZzX3dheXNfMiI6WzE2LDM1LDIyLDAsMF0sImRlbGF5X2ZvcmNlIjpmYWxzZSwicmFuZG9tX2RlbGF5IjowLCJwaXRjaF9tb2RlMSI6LTEwLCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOjAsImRlbGF5IjoxLCJtYWluIjoiRGVmZW5zaXZlIiwicGl0Y2hfbW9kZTIiOjAsInJhbmEiOjAsIm9mc193YXlzX2RlbGF5XzIiOjIsInlhd19tb2RlIjpbIkppdHRlciJdLCJib2R5X2xlZnQiOjE4MCwiZHVyYXRpb25fYnJ1dGUiOjMyLCJob2xkX3RpY2tzIjowLCJ5YXdfZGVmIjoiSml0dGVyIiwid2F5cyI6OSwid2F5X2RlbCI6WzYsNSw0LDYsNSw0LDMsNCwzLDFdLCJhZGFwdGl2ZV9kZXN5bmMiOlsiQWRhcHRpdmUgRGVzeW5jIl0sImJvZHl5YXciOiJKaXR0ZXIiLCJkZWZfc3Bpbl9zcGVlZCI6MjAsIm9mc193YXlfMSI6MiwiZm9yY2VfbGMiOnRydWUsImJkX3R5cGUiOiJBZHZhbmNlZCIsInlhd19sZWZ0IjowLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsImRlbGF5X21ldGhvZCI6IkRlZmF1bHQifSx7InBpdGNoX3N0YXRpYyI6ODksImJvZHlfcmlnaHQiOjE0LCJvZnNfd2F5c18xIjpbLTE2LC0zLDAsMCwwXSwib2ZzX3RwXzEiOiJEZWZhdWx0IiwiZGVsYXlfZmx1YyI6NCwib2Zmc2V0IjoyMSwicGl0Y2hfc3BlZWQiOjMzLCJwaXRjaF9zbG93X2RlZiI6MTAsInlhd19qaXR0ZXIiOiJPZmYiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9lbiI6dHJ1ZSwib2ZzXzEiOi0xMSwic3BuYV9zcGVlZCI6MTAsInh3YXlfc2xpZGVyIjozLCJkZWxheV9zd2l0Y2giOlsiRmx1Y3R1YXRlIl0sInNwbmEyIjowLCJzd2l0Y2giOnRydWUsImJvZHlfc3RhdGljIjo0LCJhZGFwdGl2ZV9kZXN5bmMiOlsiRGVsYXkgT2ZmIl0sIm9mc193YXlfMiI6MiwiYnJ1dGVfbW9kZSI6IkRlY3JlYXNlIiwib2ZzXzIiOjI1LCJzcG5hX3NwZWVkMiI6MTAsIndheXMiOjgsImJvZHlfdHlwZSI6IkZsdWN0dWF0ZSIsImJkX3R5cGUiOiJBZHZhbmNlZCIsInlhd19yaWdodCI6MCwieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJKaXR0ZXIiLCJyYW5hX3N3aXRjaCI6dHJ1ZSwic3BuYSI6MCwib2ZzX3dheXNfMiI6WzMwLDI3LDAsMCwwXSwiZGVsYXlfZm9yY2UiOnRydWUsInJhbmRvbV9kZWxheSI6MCwicGl0Y2hfbW9kZTEiOi04OSwib2ZzX3dheXNfZGVsYXlfMSI6MiwieWF3aml0dGVyIjowLCJkZWxheSI6NiwibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjo4OSwicmFuYSI6MjgsIm9mc193YXlzX2RlbGF5XzIiOjIsInlhd19tb2RlIjp7fSwiYm9keV9sZWZ0IjoxODAsImR1cmF0aW9uX2JydXRlIjo1MywiaG9sZF90aWNrcyI6OSwieWF3X2RlZiI6IlNwaW4iLCJlbmFibGVkIjp0cnVlLCJ3YXlfZGVsIjpbNiw1LDcsOCw3LDgsNSw4LDIsMV0sInlhd19hbW91bnQiOjM2MCwiYm9keXlhdyI6IkppdHRlciIsImRlZl9zcGluX3NwZWVkIjo1MCwib2ZzX3dheV8xIjoyLCJmb3JjZV9sYyI6dHJ1ZSwicmFuYTIiOjE1LCJ5YXdfbGVmdCI6MCwicGl0Y2hfaml0dGVyX3NwZWVkIjoxNCwiZGVsYXlfbWV0aG9kIjoiRGVmYXVsdCJ9LHsicGl0Y2hfc3RhdGljIjowLCJib2R5X3JpZ2h0IjoxODAsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJvZmZzZXQiOi0zLCJwaXRjaF9zcGVlZCI6MTUsInBpdGNoX3Nsb3dfZGVmIjowLCJ5YXdfaml0dGVyIjoiT2ZmIiwib2ZzX3RwXzIiOiJEZWZhdWx0IiwiZGVmX2ppdHRlcl9zcGVlZCI6Miwic3BuYV9zd2l0Y2giOmZhbHNlLCJkZWZfZW4iOnRydWUsIm9mc18xIjotOSwic3BuYV9zcGVlZCI6MTAsImJkX3R5cGUiOiJBZHZhbmNlZCIsImRlbGF5X3N3aXRjaCI6e30sInNwbmEyIjowLCJzd2l0Y2giOnRydWUsImJvZHlfc3RhdGljIjowLCJhZGFwdGl2ZV9kZXN5bmMiOlsiQWRhcHRpdmUgRGVzeW5jIiwiRGVsYXkgT2ZmIl0sIm9mc193YXlfMiI6MiwiYnJ1dGVfbW9kZSI6IkFkYXB0aXZlIiwib2ZzXzIiOjM2LCJzcG5hX3NwZWVkMiI6MTAsIndheXMiOjMsImJvZHlfdHlwZSI6IlJhbmRvbSIsInJhbmEyIjowLCJ5YXdfcmlnaHQiOjAsInh3YXlfaml0dGVyIjowLCJwaXRjaF90eXBlIjoiU3BpbiIsInJhbmFfc3dpdGNoIjpmYWxzZSwic3BuYSI6MCwib2ZzX3dheXNfMiI6WzAsMCwwLDAsMF0sImRlbGF5X2ZvcmNlIjpmYWxzZSwicmFuZG9tX2RlbGF5IjowLCJwaXRjaF9tb2RlMSI6LTExLCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOjAsImRlbGF5IjoxLCJtYWluIjoiRGVmZW5zaXZlIiwicGl0Y2hfbW9kZTIiOjEyLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6e30sImJvZHlfbGVmdCI6LTczLCJkdXJhdGlvbl9icnV0ZSI6NDMsImhvbGRfdGlja3MiOjAsInlhd19kZWYiOiJKaXR0ZXIiLCJlbmFibGVkIjp0cnVlLCJ3YXlfZGVsIjpbMSwxLDEsMSwxLDEsMSwxLDEsMV0sInlhd19hbW91bnQiOjE4MCwiYm9keXlhdyI6IkppdHRlciIsImRlZl9zcGluX3NwZWVkIjoyMCwib2ZzX3dheV8xIjoyLCJmb3JjZV9sYyI6dHJ1ZSwieHdheV9zbGlkZXIiOjMsInlhd19sZWZ0IjowLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsImRlbGF5X21ldGhvZCI6IkRlZmF1bHQifSx7InBpdGNoX3N0YXRpYyI6LTcyLCJib2R5X3JpZ2h0Ijo5OSwib2ZzX3dheXNfMSI6WzAsMCwwLDAsMF0sIm9mc190cF8xIjoiRGVmYXVsdCIsImRlbGF5X2ZsdWMiOjEsIm9mZnNldCI6OSwicGl0Y2hfc3BlZWQiOjIwLCJwaXRjaF9zbG93X2RlZiI6MCwieWF3X2ppdHRlciI6Ik9mZiIsIm9mc190cF8yIjoiRGVmYXVsdCIsImRlZl9qaXR0ZXJfc3BlZWQiOjIsInNwbmFfc3dpdGNoIjpmYWxzZSwiZGVmX2VuIjp0cnVlLCJvZnNfMSI6Nywic3BuYV9zcGVlZCI6MTAsImJkX3R5cGUiOiJBZHZhbmNlZCIsImRlbGF5X3N3aXRjaCI6e30sInNwbmEyIjowLCJzd2l0Y2giOnRydWUsImJvZHlfc3RhdGljIjoxNCwiYWRhcHRpdmVfZGVzeW5jIjpbIkRlbGF5IE9mZiJdLCJvZnNfd2F5XzIiOjIsImJydXRlX21vZGUiOiJJbmNyZWFzZSIsIm9mc18yIjo0MCwic3BuYV9zcGVlZDIiOjEwLCJ3YXlzIjozLCJib2R5X3R5cGUiOiJTcGluIiwicmFuYTIiOjAsInlhd19yaWdodCI6MCwieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJTdGF0aWMiLCJyYW5hX3N3aXRjaCI6ZmFsc2UsInNwbmEiOjAsIm9mc193YXlzXzIiOlswLDAsMCwwLDBdLCJkZWxheV9mb3JjZSI6dHJ1ZSwicmFuZG9tX2RlbGF5IjowLCJwaXRjaF9tb2RlMSI6MCwib2ZzX3dheXNfZGVsYXlfMSI6MiwieWF3aml0dGVyIjowLCJkZWxheSI6MywibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjowLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6e30sImJvZHlfbGVmdCI6MzYsImR1cmF0aW9uX2JydXRlIjo0NiwiaG9sZF90aWNrcyI6MCwieWF3X2RlZiI6IlNwaW4iLCJlbmFibGVkIjp0cnVlLCJ3YXlfZGVsIjpbMSwxLDEsMSwxLDEsMSwxLDEsMV0sInlhd19hbW91bnQiOjM2MCwiYm9keXlhdyI6IkppdHRlciIsImRlZl9zcGluX3NwZWVkIjoyOSwib2ZzX3dheV8xIjoyLCJmb3JjZV9sYyI6dHJ1ZSwieHdheV9zbGlkZXIiOjMsInlhd19sZWZ0IjowLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsImRlbGF5X21ldGhvZCI6IkRlZmF1bHQifSx7InBpdGNoX3N0YXRpYyI6MCwiYm9keV9yaWdodCI6ODIsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJvZmZzZXQiOjAsInBpdGNoX3NwZWVkIjoyMCwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJDZW50ZXIiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9lbiI6dHJ1ZSwib2ZzXzEiOjAsInNwbmFfc3BlZWQiOjEwLCJiZF90eXBlIjoiQWR2YW5jZWQiLCJkZWxheV9zd2l0Y2giOnt9LCJzcG5hMiI6MCwic3dpdGNoIjpmYWxzZSwiYm9keV9zdGF0aWMiOjAsImFkYXB0aXZlX2Rlc3luYyI6e30sIm9mc193YXlfMiI6MiwiYnJ1dGVfbW9kZSI6IkFkYXB0aXZlIiwib2ZzXzIiOjAsInNwbmFfc3BlZWQyIjoxMCwid2F5cyI6MywiYm9keV90eXBlIjoiRHluYW1pYyIsInJhbmEyIjowLCJ5YXdfcmlnaHQiOjAsInh3YXlfaml0dGVyIjowLCJwaXRjaF90eXBlIjoiT2ZmIiwicmFuYV9zd2l0Y2giOmZhbHNlLCJzcG5hIjowLCJvZnNfd2F5c18yIjpbMCwwLDAsMCwwXSwiZGVsYXlfZm9yY2UiOmZhbHNlLCJyYW5kb21fZGVsYXkiOjAsInBpdGNoX21vZGUxIjowLCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOi0zMiwiZGVsYXkiOjEsIm1haW4iOiJEZWZlbnNpdmUiLCJwaXRjaF9tb2RlMiI6MCwicmFuYSI6MCwib2ZzX3dheXNfZGVsYXlfMiI6MiwieWF3X21vZGUiOlsiSml0dGVyIl0sImJvZHlfbGVmdCI6LTI4LCJkdXJhdGlvbl9icnV0ZSI6MzUsImhvbGRfdGlja3MiOjAsInlhd19kZWYiOiJTdGF0aWNbRlNdIiwiZW5hYmxlZCI6dHJ1ZSwid2F5X2RlbCI6WzEsMSwxLDEsMSwxLDEsMSwxLDFdLCJ5YXdfYW1vdW50Ijo5MCwiYm9keXlhdyI6IkppdHRlciIsImRlZl9zcGluX3NwZWVkIjoyMCwib2ZzX3dheV8xIjoyLCJmb3JjZV9sYyI6ZmFsc2UsInh3YXlfc2xpZGVyIjozLCJ5YXdfbGVmdCI6MCwicGl0Y2hfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJEZWZhdWx0In0seyJwaXRjaF9zdGF0aWMiOjAsImJvZHlfcmlnaHQiOjAsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJvZmZzZXQiOjAsInBpdGNoX3NwZWVkIjoyMCwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJPZmYiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJkZWZfZW4iOmZhbHNlLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9qaXR0ZXJfc3BlZWQiOjIsIm9mc18xIjowLCJzcG5hX3NwZWVkIjoxMCwieHdheV9zbGlkZXIiOjMsImRlbGF5X3N3aXRjaCI6e30sInNwbmEyIjowLCJzd2l0Y2giOmZhbHNlLCJib2R5X3N0YXRpYyI6MCwieWF3X2Ftb3VudCI6MCwib2ZzX3dheV8yIjoyLCJicnV0ZV9tb2RlIjoiRGlzYWJsZWQiLCJvZnNfMiI6MCwic3BuYV9zcGVlZDIiOjEwLCJlbmFibGVkIjpmYWxzZSwieWF3X3JpZ2h0IjowLCJiZF90eXBlIjoiR2FtZXNlbnNlIiwiYm9keV90eXBlIjoiRGVmYXVsdCIsInh3YXlfaml0dGVyIjowLCJwaXRjaF90eXBlIjoiT2ZmIiwicmFuYV9zd2l0Y2giOmZhbHNlLCJzcG5hIjowLCJvZnNfd2F5c18yIjpbMCwwLDAsMCwwXSwiZGVsYXlfZm9yY2UiOmZhbHNlLCJyYW5kb21fZGVsYXkiOjAsInBpdGNoX21vZGUxIjowLCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOjAsImRlbGF5IjoxLCJtYWluIjoiWWF3IiwicGl0Y2hfbW9kZTIiOjAsInJhbmEiOjAsIm9mc193YXlzX2RlbGF5XzIiOjIsInlhd19tb2RlIjp7fSwiYm9keV9sZWZ0IjowLCJkdXJhdGlvbl9icnV0ZSI6MCwiaG9sZF90aWNrcyI6MCwieWF3X2RlZiI6Ik9mZiIsIndheXMiOjMsIndheV9kZWwiOlsxLDEsMSwxLDEsMSwxLDEsMSwxXSwiYWRhcHRpdmVfZGVzeW5jIjp7fSwiYm9keXlhdyI6Ik9mZiIsImRlZl9zcGluX3NwZWVkIjoyMCwib2ZzX3dheV8xIjoyLCJmb3JjZV9sYyI6ZmFsc2UsInJhbmEyIjowLCJ5YXdfbGVmdCI6MCwicGl0Y2hfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJEZWZhdWx0In1dLCJDVCI6W3sicGl0Y2hfc3RhdGljIjowLCJib2R5X3JpZ2h0IjowLCJvZnNfd2F5c18xIjpbMCwwLDAsMCwwXSwib2ZzX3RwXzEiOiJEZWZhdWx0IiwiZGVsYXlfZmx1YyI6MSwicmFuYV9zd2l0Y2giOmZhbHNlLCJvZmZzZXQiOjAsInBpdGNoX3Nsb3dfZGVmIjowLCJ5YXdfaml0dGVyIjoiT2ZmIiwib2ZzX3RwXzIiOiJEZWZhdWx0IiwicGl0Y2hfaml0dGVyX3NwZWVkIjoyLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9lbiI6ZmFsc2UsInlhd19sZWZ0IjowLCJzcG5hX3NwZWVkIjoxMCwicmFuYTIiOjAsImRlbGF5X3N3aXRjaCI6e30sInNwbmEyIjowLCJmb3JjZV9sYyI6ZmFsc2UsIm9mc193YXlfMSI6MiwieHdheV9zbGlkZXIiOjMsImJvZHl5YXciOiJPZmYiLCJicnV0ZV9tb2RlIjoiRGlzYWJsZWQiLCJhZGFwdGl2ZV9kZXN5bmMiOnt9LCJzcG5hX3NwZWVkMiI6MTAsImVuYWJsZWQiOmZhbHNlLCJib2R5X3R5cGUiOiJEZWZhdWx0IiwieWF3X2Ftb3VudCI6MCwid2F5cyI6MywieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJPZmYiLCJwaXRjaF9zcGVlZCI6MjAsImhvbGRfdGlja3MiOjAsIm9mc193YXlzXzIiOlswLDAsMCwwLDBdLCJkZWxheV9mb3JjZSI6ZmFsc2UsImJvZHlfbGVmdCI6MCwiZGVsYXkiOjEsIm9mc193YXlzX2RlbGF5XzEiOjIsInlhd2ppdHRlciI6MCwicGl0Y2hfbW9kZTEiOjAsIm1haW4iOiJZYXciLCJwaXRjaF9tb2RlMiI6MCwicmFuYSI6MCwib2ZzX3dheXNfZGVsYXlfMiI6MiwieWF3X21vZGUiOnt9LCJyYW5kb21fZGVsYXkiOjAsImR1cmF0aW9uX2JydXRlIjowLCJzcG5hIjowLCJ5YXdfZGVmIjoiT2ZmIiwieWF3X3JpZ2h0IjowLCJ3YXlfZGVsIjpbMSwxLDEsMSwxLDEsMSwxLDEsMV0sIm9mc18yIjowLCJvZnNfd2F5XzIiOjIsImRlZl9zcGluX3NwZWVkIjoyMCwiYm9keV9zdGF0aWMiOjAsInN3aXRjaCI6ZmFsc2UsImJkX3R5cGUiOiJHYW1lc2Vuc2UiLCJvZnNfMSI6MCwiZGVmX2ppdHRlcl9zcGVlZCI6MiwiZGVsYXlfbWV0aG9kIjoiRGVmYXVsdCJ9LHsicGl0Y2hfc3RhdGljIjo4OSwiYm9keV9yaWdodCI6MzIsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJyYW5hX3N3aXRjaCI6ZmFsc2UsIm9mZnNldCI6MSwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJPZmYiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsInNwbmFfc3dpdGNoIjpmYWxzZSwiZGVmX2VuIjp0cnVlLCJ5YXdfbGVmdCI6MCwic3BuYV9zcGVlZCI6MTAsInJhbmEyIjowLCJkZWxheV9zd2l0Y2giOnt9LCJzcG5hMiI6MCwiZm9yY2VfbGMiOnRydWUsIm9mc193YXlfMSI6MiwieHdheV9zbGlkZXIiOjMsImJvZHl5YXciOiJKaXR0ZXIiLCJicnV0ZV9tb2RlIjoiQWRhcHRpdmUiLCJhZGFwdGl2ZV9kZXN5bmMiOlsiQWRhcHRpdmUgRGVzeW5jIiwiRGVsYXkgT2ZmIl0sInNwbmFfc3BlZWQyIjoxMCwiZW5hYmxlZCI6dHJ1ZSwiYm9keV90eXBlIjoiU3BpbiIsInlhd19hbW91bnQiOjM2MCwid2F5cyI6MywieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJTdGF0aWMiLCJwaXRjaF9zcGVlZCI6MjAsImhvbGRfdGlja3MiOjAsIm9mc193YXlzXzIiOlswLDAsMCwwLDBdLCJkZWxheV9mb3JjZSI6ZmFsc2UsImJvZHlfbGVmdCI6MTQ1LCJkZWxheSI6MSwib2ZzX3dheXNfZGVsYXlfMSI6MiwieWF3aml0dGVyIjowLCJwaXRjaF9tb2RlMSI6MCwibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjowLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6e30sInJhbmRvbV9kZWxheSI6MCwiZHVyYXRpb25fYnJ1dGUiOjQ3LCJzcG5hIjowLCJ5YXdfZGVmIjoiUmFuZG9tIiwieWF3X3JpZ2h0IjowLCJ3YXlfZGVsIjpbMSwxLDEsMSwxLDEsMSwxLDEsMV0sIm9mc18yIjozMiwib2ZzX3dheV8yIjoyLCJkZWZfc3Bpbl9zcGVlZCI6NTAsImJvZHlfc3RhdGljIjowLCJzd2l0Y2giOnRydWUsImJkX3R5cGUiOiJBZHZhbmNlZCIsIm9mc18xIjo0LCJkZWZfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJEZWZhdWx0In0seyJwaXRjaF9zdGF0aWMiOjAsImJvZHlfcmlnaHQiOjU3LCJvZnNfd2F5c18xIjpbMCwwLDAsMCwwXSwib2ZzX3RwXzEiOiJEZWZhdWx0IiwiZGVsYXlfZmx1YyI6MSwicmFuYV9zd2l0Y2giOmZhbHNlLCJvZmZzZXQiOjEwLCJwaXRjaF9zbG93X2RlZiI6MTAsInlhd19qaXR0ZXIiOiJDZW50ZXIiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsInNwbmFfc3dpdGNoIjpmYWxzZSwiZGVmX2VuIjp0cnVlLCJ5YXdfbGVmdCI6MCwic3BuYV9zcGVlZCI6MTAsInJhbmEyIjowLCJkZWxheV9zd2l0Y2giOlsiRGlzYWJsZSBvbiBGYWtlbGFncyJdLCJzcG5hMiI6MCwiZm9yY2VfbGMiOnRydWUsIm9mc193YXlfMSI6MiwieHdheV9zbGlkZXIiOjMsImJvZHl5YXciOiJKaXR0ZXIiLCJicnV0ZV9tb2RlIjoiQWRhcHRpdmUiLCJhZGFwdGl2ZV9kZXN5bmMiOnt9LCJzcG5hX3NwZWVkMiI6MTAsImVuYWJsZWQiOnRydWUsImJvZHlfdHlwZSI6IlJhbmRvbSIsInlhd19hbW91bnQiOjM2MCwid2F5cyI6NiwieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJSYW5kb20iLCJwaXRjaF9zcGVlZCI6MjAsImhvbGRfdGlja3MiOjAsIm9mc193YXlzXzIiOlswLDAsMCwwLDBdLCJkZWxheV9mb3JjZSI6dHJ1ZSwiYm9keV9sZWZ0IjotMTQsImRlbGF5IjoxLCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOi0zOSwicGl0Y2hfbW9kZTEiOi04OSwibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjo4OSwicmFuYSI6MCwib2ZzX3dheXNfZGVsYXlfMiI6MiwieWF3X21vZGUiOlsiSml0dGVyIl0sInJhbmRvbV9kZWxheSI6MCwiZHVyYXRpb25fYnJ1dGUiOjcwLCJzcG5hIjowLCJ5YXdfZGVmIjoiUmFuZG9tIiwieWF3X3JpZ2h0IjowLCJ3YXlfZGVsIjpbNCw2LDIsMyw3LDYsMSw4LDEsM10sIm9mc18yIjowLCJvZnNfd2F5XzIiOjIsImRlZl9zcGluX3NwZWVkIjoyMCwiYm9keV9zdGF0aWMiOjAsInN3aXRjaCI6ZmFsc2UsImJkX3R5cGUiOiJBZHZhbmNlZCIsIm9mc18xIjowLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJXYXlzIn0seyJwaXRjaF9zdGF0aWMiOjAsImJvZHlfcmlnaHQiOjE4MCwib2ZzX3dheXNfMSI6WzAsMCwwLDAsMF0sIm9mc190cF8xIjoiRGVmYXVsdCIsImRlbGF5X2ZsdWMiOjUsInJhbmFfc3dpdGNoIjpmYWxzZSwib2Zmc2V0IjoxNiwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJDZW50ZXIiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsInNwbmFfc3dpdGNoIjpmYWxzZSwiZGVmX2VuIjp0cnVlLCJ5YXdfbGVmdCI6MCwic3BuYV9zcGVlZCI6MTAsInJhbmEyIjowLCJkZWxheV9zd2l0Y2giOlsiRmx1Y3R1YXRlIl0sInNwbmEyIjowLCJmb3JjZV9sYyI6ZmFsc2UsIm9mc193YXlfMSI6MiwieHdheV9zbGlkZXIiOjMsImJvZHl5YXciOiJKaXR0ZXIiLCJicnV0ZV9tb2RlIjoiQWRhcHRpdmUiLCJhZGFwdGl2ZV9kZXN5bmMiOnt9LCJzcG5hX3NwZWVkMiI6MTAsImVuYWJsZWQiOnRydWUsImJvZHlfdHlwZSI6IkR5bmFtaWMiLCJ5YXdfYW1vdW50IjozNjAsIndheXMiOjUsInh3YXlfaml0dGVyIjowLCJwaXRjaF90eXBlIjoiU3BpbiIsInBpdGNoX3NwZWVkIjo1MCwiaG9sZF90aWNrcyI6MCwib2ZzX3dheXNfMiI6WzU0LDQyLDAsMCwwXSwiZGVsYXlfZm9yY2UiOmZhbHNlLCJib2R5X2xlZnQiOjEwLCJkZWxheSI6MSwib2ZzX3dheXNfZGVsYXlfMSI6MiwieWF3aml0dGVyIjowLCJwaXRjaF9tb2RlMSI6LTg5LCJtYWluIjoiRGVmZW5zaXZlIiwicGl0Y2hfbW9kZTIiOjg5LCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6WyJKaXR0ZXIiXSwicmFuZG9tX2RlbGF5IjowLCJkdXJhdGlvbl9icnV0ZSI6NDgsInNwbmEiOjAsInlhd19kZWYiOiJTcGluIiwieWF3X3JpZ2h0IjowLCJ3YXlfZGVsIjpbNCwzLDQsMyw0LDEsMSwxLDEsMV0sIm9mc18yIjoyNSwib2ZzX3dheV8yIjoyLCJkZWZfc3Bpbl9zcGVlZCI6NTAsImJvZHlfc3RhdGljIjowLCJzd2l0Y2giOnRydWUsImJkX3R5cGUiOiJBZHZhbmNlZCIsIm9mc18xIjotMTUsImRlZl9qaXR0ZXJfc3BlZWQiOjIsImRlbGF5X21ldGhvZCI6IldheXMifSx7InBpdGNoX3N0YXRpYyI6MCwiYm9keV9yaWdodCI6LTE4MCwib2ZzX3dheXNfMSI6WzAsMCwwLDAsMF0sIm9mc190cF8xIjoiRGVmYXVsdCIsImRlbGF5X2ZsdWMiOjEsInJhbmFfc3dpdGNoIjpmYWxzZSwib2Zmc2V0Ijo1LCJwaXRjaF9zbG93X2RlZiI6MCwieWF3X2ppdHRlciI6IkNlbnRlciIsIm9mc190cF8yIjoiRGVmYXVsdCIsInBpdGNoX2ppdHRlcl9zcGVlZCI6Miwic3BuYV9zd2l0Y2giOmZhbHNlLCJkZWZfaml0dGVyX3NwZWVkIjo4LCJ5YXdfbGVmdCI6MCwic3BuYV9zcGVlZCI6MTAsInh3YXlfc2xpZGVyIjozLCJkZWxheV9zd2l0Y2giOlsiSG9sZCB0aWNrcyJdLCJzcG5hMiI6MCwiZm9yY2VfbGMiOnRydWUsIm9mc193YXlfMSI6MiwiYmRfdHlwZSI6IkFkdmFuY2VkIiwiYm9keXlhdyI6IkppdHRlciIsImJydXRlX21vZGUiOiJEZWNyZWFzZSIsInlhd19hbW91bnQiOjE4MCwic3BuYV9zcGVlZDIiOjEwLCJ3YXlzIjo5LCJ5YXdfcmlnaHQiOjAsImFkYXB0aXZlX2Rlc3luYyI6WyJBZGFwdGl2ZSBEZXN5bmMiXSwiZW5hYmxlZCI6dHJ1ZSwieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJTcGluIiwicGl0Y2hfc3BlZWQiOjEyLCJob2xkX3RpY2tzIjowLCJvZnNfd2F5c18yIjpbMTYsMzUsMjIsMCwwXSwiZGVsYXlfZm9yY2UiOmZhbHNlLCJib2R5X2xlZnQiOjE4MCwiZGVsYXkiOjEsIm9mc193YXlzX2RlbGF5XzEiOjIsInlhd2ppdHRlciI6MCwicGl0Y2hfbW9kZTEiOi0xMCwibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjowLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6WyJKaXR0ZXIiXSwicmFuZG9tX2RlbGF5IjowLCJkdXJhdGlvbl9icnV0ZSI6MzIsInNwbmEiOjAsInlhd19kZWYiOiJKaXR0ZXIiLCJib2R5X3R5cGUiOiJSYW5kb20iLCJ3YXlfZGVsIjpbNiw1LDQsNiw1LDQsMyw0LDMsMV0sIm9mc18yIjowLCJvZnNfd2F5XzIiOjIsImRlZl9zcGluX3NwZWVkIjoyMCwiYm9keV9zdGF0aWMiOjAsInN3aXRjaCI6dHJ1ZSwicmFuYTIiOjAsIm9mc18xIjowLCJkZWZfZW4iOnRydWUsImRlbGF5X21ldGhvZCI6IkRlZmF1bHQifSx7InBpdGNoX3N0YXRpYyI6ODksImJvZHlfcmlnaHQiOjE0LCJvZnNfd2F5c18xIjpbLTE2LC0zLDAsMCwwXSwib2ZzX3RwXzEiOiJEZWZhdWx0IiwiZGVsYXlfZmx1YyI6NCwicmFuYV9zd2l0Y2giOnRydWUsIm9mZnNldCI6MjEsInBpdGNoX3Nsb3dfZGVmIjoxMCwieWF3X2ppdHRlciI6Ik9mZiIsIm9mc190cF8yIjoiRGVmYXVsdCIsInBpdGNoX2ppdHRlcl9zcGVlZCI6MTQsInNwbmFfc3dpdGNoIjpmYWxzZSwiZGVmX2VuIjp0cnVlLCJ5YXdfbGVmdCI6MCwic3BuYV9zcGVlZCI6MTAsImJkX3R5cGUiOiJBZHZhbmNlZCIsImRlbGF5X3N3aXRjaCI6WyJGbHVjdHVhdGUiXSwic3BuYTIiOjAsImZvcmNlX2xjIjp0cnVlLCJvZnNfd2F5XzEiOjIsInJhbmEyIjoxNSwiYm9keXlhdyI6IkppdHRlciIsImJydXRlX21vZGUiOiJEZWNyZWFzZSIsImFkYXB0aXZlX2Rlc3luYyI6WyJEZWxheSBPZmYiXSwic3BuYV9zcGVlZDIiOjEwLCJlbmFibGVkIjp0cnVlLCJib2R5X3R5cGUiOiJGbHVjdHVhdGUiLCJ5YXdfYW1vdW50IjozNjAsIndheXMiOjgsInh3YXlfaml0dGVyIjowLCJwaXRjaF90eXBlIjoiSml0dGVyIiwicGl0Y2hfc3BlZWQiOjMzLCJob2xkX3RpY2tzIjo5LCJvZnNfd2F5c18yIjpbMzAsMjcsMCwwLDBdLCJkZWxheV9mb3JjZSI6dHJ1ZSwiYm9keV9sZWZ0IjoxODAsImRlbGF5Ijo2LCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOjAsInBpdGNoX21vZGUxIjotODksIm1haW4iOiJEZWZlbnNpdmUiLCJwaXRjaF9tb2RlMiI6ODksInJhbmEiOjI4LCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6e30sInJhbmRvbV9kZWxheSI6MCwiZHVyYXRpb25fYnJ1dGUiOjUzLCJzcG5hIjowLCJ5YXdfZGVmIjoiU3BpbiIsInlhd19yaWdodCI6MCwid2F5X2RlbCI6WzYsNSw3LDgsNyw4LDUsOCwyLDFdLCJvZnNfMiI6MjUsIm9mc193YXlfMiI6MiwiZGVmX3NwaW5fc3BlZWQiOjUwLCJib2R5X3N0YXRpYyI6NCwic3dpdGNoIjp0cnVlLCJ4d2F5X3NsaWRlciI6Mywib2ZzXzEiOi0xMSwiZGVmX2ppdHRlcl9zcGVlZCI6MiwiZGVsYXlfbWV0aG9kIjoiRGVmYXVsdCJ9LHsicGl0Y2hfc3RhdGljIjowLCJib2R5X3JpZ2h0IjoxODAsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJyYW5hX3N3aXRjaCI6ZmFsc2UsIm9mZnNldCI6LTMsInBpdGNoX3Nsb3dfZGVmIjowLCJ5YXdfaml0dGVyIjoiT2ZmIiwib2ZzX3RwXzIiOiJEZWZhdWx0IiwicGl0Y2hfaml0dGVyX3NwZWVkIjoyLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9lbiI6dHJ1ZSwieWF3X2xlZnQiOjAsInNwbmFfc3BlZWQiOjEwLCJyYW5hMiI6MCwiZGVsYXlfc3dpdGNoIjp7fSwic3BuYTIiOjAsImZvcmNlX2xjIjp0cnVlLCJvZnNfd2F5XzEiOjIsInh3YXlfc2xpZGVyIjozLCJib2R5eWF3IjoiSml0dGVyIiwiYnJ1dGVfbW9kZSI6IkFkYXB0aXZlIiwiYWRhcHRpdmVfZGVzeW5jIjpbIkFkYXB0aXZlIERlc3luYyIsIkRlbGF5IE9mZiJdLCJzcG5hX3NwZWVkMiI6MTAsImVuYWJsZWQiOnRydWUsImJvZHlfdHlwZSI6IlJhbmRvbSIsInlhd19hbW91bnQiOjE4MCwid2F5cyI6MywieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJTcGluIiwicGl0Y2hfc3BlZWQiOjE1LCJob2xkX3RpY2tzIjowLCJvZnNfd2F5c18yIjpbMCwwLDAsMCwwXSwiZGVsYXlfZm9yY2UiOmZhbHNlLCJib2R5X2xlZnQiOi03MywiZGVsYXkiOjEsIm9mc193YXlzX2RlbGF5XzEiOjIsInlhd2ppdHRlciI6MCwicGl0Y2hfbW9kZTEiOi0xMSwibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjoxMiwicmFuYSI6MCwib2ZzX3dheXNfZGVsYXlfMiI6MiwieWF3X21vZGUiOnt9LCJyYW5kb21fZGVsYXkiOjAsImR1cmF0aW9uX2JydXRlIjo0Mywic3BuYSI6MCwieWF3X2RlZiI6IkppdHRlciIsInlhd19yaWdodCI6MCwid2F5X2RlbCI6WzEsMSwxLDEsMSwxLDEsMSwxLDFdLCJvZnNfMiI6MzYsIm9mc193YXlfMiI6MiwiZGVmX3NwaW5fc3BlZWQiOjIwLCJib2R5X3N0YXRpYyI6MCwic3dpdGNoIjp0cnVlLCJiZF90eXBlIjoiQWR2YW5jZWQiLCJvZnNfMSI6LTksImRlZl9qaXR0ZXJfc3BlZWQiOjIsImRlbGF5X21ldGhvZCI6IkRlZmF1bHQifSx7InBpdGNoX3N0YXRpYyI6LTcyLCJib2R5X3JpZ2h0Ijo5OSwib2ZzX3dheXNfMSI6WzAsMCwwLDAsMF0sIm9mc190cF8xIjoiRGVmYXVsdCIsImRlbGF5X2ZsdWMiOjEsInJhbmFfc3dpdGNoIjpmYWxzZSwib2Zmc2V0Ijo5LCJwaXRjaF9zbG93X2RlZiI6MCwieWF3X2ppdHRlciI6Ik9mZiIsIm9mc190cF8yIjoiRGVmYXVsdCIsInBpdGNoX2ppdHRlcl9zcGVlZCI6Miwic3BuYV9zd2l0Y2giOmZhbHNlLCJkZWZfZW4iOnRydWUsInlhd19sZWZ0IjowLCJzcG5hX3NwZWVkIjoxMCwicmFuYTIiOjAsImRlbGF5X3N3aXRjaCI6e30sInNwbmEyIjowLCJmb3JjZV9sYyI6dHJ1ZSwib2ZzX3dheV8xIjoyLCJ4d2F5X3NsaWRlciI6MywiYm9keXlhdyI6IkppdHRlciIsImJydXRlX21vZGUiOiJJbmNyZWFzZSIsImFkYXB0aXZlX2Rlc3luYyI6WyJEZWxheSBPZmYiXSwic3BuYV9zcGVlZDIiOjEwLCJlbmFibGVkIjp0cnVlLCJib2R5X3R5cGUiOiJTcGluIiwieWF3X2Ftb3VudCI6MzYwLCJ3YXlzIjozLCJ4d2F5X2ppdHRlciI6MCwicGl0Y2hfdHlwZSI6IlN0YXRpYyIsInBpdGNoX3NwZWVkIjoyMCwiaG9sZF90aWNrcyI6MCwib2ZzX3dheXNfMiI6WzAsMCwwLDAsMF0sImRlbGF5X2ZvcmNlIjp0cnVlLCJib2R5X2xlZnQiOjM2LCJkZWxheSI6Mywib2ZzX3dheXNfZGVsYXlfMSI6MiwieWF3aml0dGVyIjowLCJwaXRjaF9tb2RlMSI6MCwibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjowLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6e30sInJhbmRvbV9kZWxheSI6MCwiZHVyYXRpb25fYnJ1dGUiOjQ2LCJzcG5hIjowLCJ5YXdfZGVmIjoiU3BpbiIsInlhd19yaWdodCI6MCwid2F5X2RlbCI6WzEsMSwxLDEsMSwxLDEsMSwxLDFdLCJvZnNfMiI6NDAsIm9mc193YXlfMiI6MiwiZGVmX3NwaW5fc3BlZWQiOjI5LCJib2R5X3N0YXRpYyI6MTQsInN3aXRjaCI6dHJ1ZSwiYmRfdHlwZSI6IkFkdmFuY2VkIiwib2ZzXzEiOjcsImRlZl9qaXR0ZXJfc3BlZWQiOjIsImRlbGF5X21ldGhvZCI6IkRlZmF1bHQifSx7InBpdGNoX3N0YXRpYyI6MCwiYm9keV9yaWdodCI6ODIsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJyYW5hX3N3aXRjaCI6ZmFsc2UsIm9mZnNldCI6MCwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJDZW50ZXIiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsInNwbmFfc3dpdGNoIjpmYWxzZSwiZGVmX2VuIjp0cnVlLCJ5YXdfbGVmdCI6MCwic3BuYV9zcGVlZCI6MTAsInJhbmEyIjowLCJkZWxheV9zd2l0Y2giOnt9LCJzcG5hMiI6MCwiZm9yY2VfbGMiOmZhbHNlLCJvZnNfd2F5XzEiOjIsInh3YXlfc2xpZGVyIjozLCJib2R5eWF3IjoiSml0dGVyIiwiYnJ1dGVfbW9kZSI6IkFkYXB0aXZlIiwiYWRhcHRpdmVfZGVzeW5jIjp7fSwic3BuYV9zcGVlZDIiOjEwLCJlbmFibGVkIjp0cnVlLCJib2R5X3R5cGUiOiJEeW5hbWljIiwieWF3X2Ftb3VudCI6OTAsIndheXMiOjMsInh3YXlfaml0dGVyIjowLCJwaXRjaF90eXBlIjoiT2ZmIiwicGl0Y2hfc3BlZWQiOjIwLCJob2xkX3RpY2tzIjowLCJvZnNfd2F5c18yIjpbMCwwLDAsMCwwXSwiZGVsYXlfZm9yY2UiOmZhbHNlLCJib2R5X2xlZnQiOi0yOCwiZGVsYXkiOjEsIm9mc193YXlzX2RlbGF5XzEiOjIsInlhd2ppdHRlciI6LTMyLCJwaXRjaF9tb2RlMSI6MCwibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjowLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6WyJKaXR0ZXIiXSwicmFuZG9tX2RlbGF5IjowLCJkdXJhdGlvbl9icnV0ZSI6MzUsInNwbmEiOjAsInlhd19kZWYiOiJTdGF0aWNbRlNdIiwieWF3X3JpZ2h0IjowLCJ3YXlfZGVsIjpbMSwxLDEsMSwxLDEsMSwxLDEsMV0sIm9mc18yIjowLCJvZnNfd2F5XzIiOjIsImRlZl9zcGluX3NwZWVkIjoyMCwiYm9keV9zdGF0aWMiOjAsInN3aXRjaCI6ZmFsc2UsImJkX3R5cGUiOiJBZHZhbmNlZCIsIm9mc18xIjowLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJEZWZhdWx0In0seyJwaXRjaF9zdGF0aWMiOjAsImJvZHlfcmlnaHQiOjAsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJyYW5hX3N3aXRjaCI6ZmFsc2UsIm9mZnNldCI6MCwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJPZmYiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsInNwbmFfc3dpdGNoIjpmYWxzZSwiZGVmX2VuIjpmYWxzZSwieWF3X2xlZnQiOjAsInNwbmFfc3BlZWQiOjEwLCJyYW5hMiI6MCwiZGVsYXlfc3dpdGNoIjp7fSwic3BuYTIiOjAsImZvcmNlX2xjIjpmYWxzZSwib2ZzX3dheV8xIjoyLCJ4d2F5X3NsaWRlciI6MywiYm9keXlhdyI6Ik9mZiIsImJydXRlX21vZGUiOiJEaXNhYmxlZCIsImFkYXB0aXZlX2Rlc3luYyI6e30sInNwbmFfc3BlZWQyIjoxMCwiZW5hYmxlZCI6ZmFsc2UsImJvZHlfdHlwZSI6IkRlZmF1bHQiLCJ5YXdfYW1vdW50IjowLCJ3YXlzIjozLCJ4d2F5X2ppdHRlciI6MCwicGl0Y2hfdHlwZSI6Ik9mZiIsInBpdGNoX3NwZWVkIjoyMCwiaG9sZF90aWNrcyI6MCwib2ZzX3dheXNfMiI6WzAsMCwwLDAsMF0sImRlbGF5X2ZvcmNlIjpmYWxzZSwiYm9keV9sZWZ0IjowLCJkZWxheSI6MSwib2ZzX3dheXNfZGVsYXlfMSI6MiwieWF3aml0dGVyIjowLCJwaXRjaF9tb2RlMSI6MCwibWFpbiI6IllhdyIsInBpdGNoX21vZGUyIjowLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6e30sInJhbmRvbV9kZWxheSI6MCwiZHVyYXRpb25fYnJ1dGUiOjAsInNwbmEiOjAsInlhd19kZWYiOiJPZmYiLCJ5YXdfcmlnaHQiOjAsIndheV9kZWwiOlsxLDEsMSwxLDEsMSwxLDEsMSwxXSwib2ZzXzIiOjAsIm9mc193YXlfMiI6MiwiZGVmX3NwaW5fc3BlZWQiOjIwLCJib2R5X3N0YXRpYyI6MCwic3dpdGNoIjpmYWxzZSwiYmRfdHlwZSI6IkdhbWVzZW5zZSIsIm9mc18xIjowLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJEZWZhdWx0In1dfSwiaGl0Y2hhbmNlIjpbeyJvdnJfaGl0IjowLCJvdnJfYWlyX2hpdCI6MzEsImhvdCI6WzEsMCwifiJdfSx7Im92cl9oaXQiOjAsIm92cl9haXJfaGl0IjoyMywiaG90IjpbMiw4OCwifiJdfSx7Im92cl9oaXQiOjIzLCJvdnJfYWlyX2hpdCI6MzcsImhvdCI6WzIsODgsIn4iXX0seyJvdnJfaGl0IjozNSwib3ZyX2Fpcl9oaXQiOjQ1LCJob3QiOlsyLDg4LCJ+Il19LHsib3ZyX2hpdCI6MzksIm92cl9haXJfaGl0IjowLCJob3QiOlsyLDg4LCJ+Il19LHsib3ZyX2hpdCI6NDUsIm92cl9haXJfaGl0IjowLCJob3QiOlsyLDg4LCJ+Il19XSwiYWltdG9vbHMiOlt7Im11bHRpX2hpZ2giOjIzLCJkZWxheV9hZnRlcl9taXMiOjAsImJvZHlfaHAiOjgwLCJkZWxheV9sb3ciOjAsImRlbGF5X2xvd2VyX3RoYW5fWCI6MCwibXVsdGlfbGV0aGFsIjoyMywiZGVsYXlfbGV0aCI6MCwiZGVsYXlfbWlzc2VzIjoyLCJtdWx0aV9ocF90aGFuX3giOjIzLCJoaXRzY2FuX21pc3NlcyI6MiwiaGl0Y2hhbmNlX21pc3NlcyI6MiwiaGl0Y2hhbmNlX2xldGhhbCI6MCwic2FmZV9ocCI6ODAsImJvZHlfbWlzc2VzIjoyLCJoaXRzY2FuX2hpZ2giOjMsIm9wdGlvbnMiOiJBaW1ib3QiLCJtdWx0aV9hZnRlcl9taXNzIjoyMywiaGl0c2Nhbl9sb3ciOjIsIm11bHRpIjoiTG93ZXIgdGhhbiB5b3UiLCJoaXRzY2FuIjoiTG93ZXIgdGhhbiB5b3UiLCJkZWxheSI6IkhpZ2hlciB0aGFuIHlvdSIsImhpdGNoYW5jZV9oaWdoIjowLCJzYWZlX21pc3NlcyI6MiwiaGl0c2Nhbl9sb3dlcl90aGFuX1giOjAsIm11bHRpX2xvdyI6MjMsImhpdGNoYW5jZV9hZnRlcl9taXNzIjowLCJkZWxheV9oaWdoIjowLCJoaXRzY2FuX2FmdGVyX21pcyI6MCwiaGl0c2Nhbl9ocCI6ODAsIm11bHRpX2hwIjo4MCwiaGl0Y2hhbmNlX2hwX3RoYW5feCI6MCwiaGl0c2Nhbl9sZXRoIjoyLCJib2R5X3ByZWZlciI6WyJ+Il0sInNhZmVfcHJlZmVyIjpbIn4iXSwiaGl0Y2hhbmNlX2xvdyI6NjEsImhpdGNoYW5jZSI6Ikxvd2VyIHRoYW4geW91IiwiZGVsYXlfaHAiOjgwLCJoaXRjaGFuY2VfaHAiOjgwLCJtdWx0aV9taXNzZXMiOjJ9LHsibXVsdGlfaGlnaCI6NjQsImRlbGF5X2FmdGVyX21pcyI6MCwiYm9keV9ocCI6ODAsImRlbGF5X2xvdyI6MCwiZGVsYXlfbG93ZXJfdGhhbl9YIjowLCJtdWx0aV9sZXRoYWwiOjIzLCJkZWxheV9sZXRoIjowLCJkZWxheV9taXNzZXMiOjIsIm11bHRpX2hwX3RoYW5feCI6MjMsImhpdHNjYW5fbWlzc2VzIjoyLCJoaXRjaGFuY2VfbWlzc2VzIjoyLCJoaXRjaGFuY2VfbGV0aGFsIjowLCJzYWZlX2hwIjo4MCwiYm9keV9taXNzZXMiOjIsImhpdHNjYW5faGlnaCI6NCwib3B0aW9ucyI6IkFpbWJvdCIsIm11bHRpX2FmdGVyX21pc3MiOjIzLCJoaXRzY2FuX2xvdyI6MywibXVsdGkiOiJMb3dlciB0aGFuIHlvdSIsImhpdHNjYW4iOiJMb3dlciB0aGFuIHlvdSIsImRlbGF5IjoiSGlnaGVyIHRoYW4geW91IiwiaGl0Y2hhbmNlX2hpZ2giOjAsInNhZmVfbWlzc2VzIjoyLCJoaXRzY2FuX2xvd2VyX3RoYW5fWCI6MCwibXVsdGlfbG93Ijo1MywiaGl0Y2hhbmNlX2FmdGVyX21pc3MiOjAsImRlbGF5X2hpZ2giOjAsImhpdHNjYW5fYWZ0ZXJfbWlzIjowLCJoaXRzY2FuX2hwIjo4MCwibXVsdGlfaHAiOjgwLCJoaXRjaGFuY2VfaHBfdGhhbl94IjowLCJoaXRzY2FuX2xldGgiOjAsImJvZHlfcHJlZmVyIjpbIn4iXSwic2FmZV9wcmVmZXIiOlsiQWZ0ZXIgWCBNaXNzZXMiLCJ+Il0sImhpdGNoYW5jZV9sb3ciOjAsImhpdGNoYW5jZSI6IkhpZ2hlciB0aGFuIHlvdSIsImRlbGF5X2hwIjo4MCwiaGl0Y2hhbmNlX2hwIjo4MCwibXVsdGlfbWlzc2VzIjoyfSx7Im11bHRpX2hpZ2giOjc3LCJkZWxheV9hZnRlcl9taXMiOjAsImJvZHlfaHAiOjgwLCJkZWxheV9sb3ciOjAsImRlbGF5X2xvd2VyX3RoYW5fWCI6MCwibXVsdGlfbGV0aGFsIjoyMywiZGVsYXlfbGV0aCI6MCwiZGVsYXlfbWlzc2VzIjoyLCJtdWx0aV9ocF90aGFuX3giOjIzLCJoaXRzY2FuX21pc3NlcyI6MiwiaGl0Y2hhbmNlX21pc3NlcyI6MiwiaGl0Y2hhbmNlX2xldGhhbCI6MCwic2FmZV9ocCI6ODAsImJvZHlfbWlzc2VzIjoyLCJoaXRzY2FuX2hpZ2giOjQsIm9wdGlvbnMiOiJBaW1ib3QiLCJtdWx0aV9hZnRlcl9taXNzIjoyMywiaGl0c2Nhbl9sb3ciOjMsIm11bHRpIjoiSGlnaGVyIHRoYW4geW91IiwiaGl0c2NhbiI6IkhpZ2hlciB0aGFuIHlvdSIsImRlbGF5IjoiTG93ZXIgdGhhbiB5b3UiLCJoaXRjaGFuY2VfaGlnaCI6MCwic2FmZV9taXNzZXMiOjMsImhpdHNjYW5fbG93ZXJfdGhhbl9YIjowLCJtdWx0aV9sb3ciOjU5LCJoaXRjaGFuY2VfYWZ0ZXJfbWlzcyI6MCwiZGVsYXlfaGlnaCI6MCwiaGl0c2Nhbl9hZnRlcl9taXMiOjAsImhpdHNjYW5faHAiOjgwLCJtdWx0aV9ocCI6ODAsImhpdGNoYW5jZV9ocF90aGFuX3giOjAsImhpdHNjYW5fbGV0aCI6MCwiYm9keV9wcmVmZXIiOlsifiJdLCJzYWZlX3ByZWZlciI6WyJIaWdoZXIgdGhhbiB5b3UiLCJBZnRlciBYIE1pc3NlcyIsIn4iXSwiaGl0Y2hhbmNlX2xvdyI6NjEsImhpdGNoYW5jZSI6IkhpZ2hlciB0aGFuIHlvdSIsImRlbGF5X2hwIjo4MCwiaGl0Y2hhbmNlX2hwIjo4MCwibXVsdGlfbWlzc2VzIjowfSx7Im11bHRpX2hpZ2giOjc3LCJkZWxheV9hZnRlcl9taXMiOjEsImJvZHlfaHAiOjgwLCJkZWxheV9sb3ciOjAsImRlbGF5X2xvd2VyX3RoYW5fWCI6MCwibXVsdGlfbGV0aGFsIjoyMywiZGVsYXlfbGV0aCI6MCwiZGVsYXlfbWlzc2VzIjozLCJtdWx0aV9ocF90aGFuX3giOjIzLCJoaXRzY2FuX21pc3NlcyI6MiwiaGl0Y2hhbmNlX21pc3NlcyI6MiwiaGl0Y2hhbmNlX2xldGhhbCI6MCwic2FmZV9ocCI6ODAsImJvZHlfbWlzc2VzIjoyLCJoaXRzY2FuX2hpZ2giOjIsIm9wdGlvbnMiOiJBaW1ib3QiLCJtdWx0aV9hZnRlcl9taXNzIjoyMywiaGl0c2Nhbl9sb3ciOjAsIm11bHRpIjoiSGlnaGVyIHRoYW4geW91IiwiaGl0c2NhbiI6IkhpZ2hlciB0aGFuIHlvdSIsImRlbGF5IjoiTG93ZXIgdGhhbiB5b3UiLCJoaXRjaGFuY2VfaGlnaCI6MCwic2FmZV9taXNzZXMiOjMsImhpdHNjYW5fbG93ZXJfdGhhbl9YIjowLCJtdWx0aV9sb3ciOjIzLCJoaXRjaGFuY2VfYWZ0ZXJfbWlzcyI6MCwiZGVsYXlfaGlnaCI6MSwiaGl0c2Nhbl9hZnRlcl9taXMiOjAsImhpdHNjYW5faHAiOjgwLCJtdWx0aV9ocCI6ODAsImhpdGNoYW5jZV9ocF90aGFuX3giOjAsImhpdHNjYW5fbGV0aCI6MCwiYm9keV9wcmVmZXIiOlsifiJdLCJzYWZlX3ByZWZlciI6WyJMZXRoYWwiLCJBZnRlciBYIE1pc3NlcyIsIn4iXSwiaGl0Y2hhbmNlX2xvdyI6MCwiaGl0Y2hhbmNlIjoiSGlnaGVyIHRoYW4geW91IiwiZGVsYXlfaHAiOjgwLCJoaXRjaGFuY2VfaHAiOjgwLCJtdWx0aV9taXNzZXMiOjB9LHsibXVsdGlfaGlnaCI6MjMsImRlbGF5X2FmdGVyX21pcyI6MCwiYm9keV9ocCI6ODAsImRlbGF5X2xvdyI6MCwiZGVsYXlfbG93ZXJfdGhhbl9YIjowLCJtdWx0aV9sZXRoYWwiOjIzLCJkZWxheV9sZXRoIjowLCJkZWxheV9taXNzZXMiOjIsIm11bHRpX2hwX3RoYW5feCI6MjMsImhpdHNjYW5fbWlzc2VzIjoyLCJoaXRjaGFuY2VfbWlzc2VzIjoyLCJoaXRjaGFuY2VfbGV0aGFsIjowLCJzYWZlX2hwIjo4MCwiYm9keV9taXNzZXMiOjIsImhpdHNjYW5faGlnaCI6Mywib3B0aW9ucyI6IkFpbWJvdCIsIm11bHRpX2FmdGVyX21pc3MiOjIzLCJoaXRzY2FuX2xvdyI6MiwibXVsdGkiOiJIaWdoZXIgdGhhbiB5b3UiLCJoaXRzY2FuIjoiSGlnaGVyIHRoYW4geW91IiwiZGVsYXkiOiJIaWdoZXIgdGhhbiB5b3UiLCJoaXRjaGFuY2VfaGlnaCI6MCwic2FmZV9taXNzZXMiOjIsImhpdHNjYW5fbG93ZXJfdGhhbl9YIjowLCJtdWx0aV9sb3ciOjIzLCJoaXRjaGFuY2VfYWZ0ZXJfbWlzcyI6MCwiZGVsYXlfaGlnaCI6MCwiaGl0c2Nhbl9hZnRlcl9taXMiOjAsImhpdHNjYW5faHAiOjgwLCJtdWx0aV9ocCI6ODAsImhpdGNoYW5jZV9ocF90aGFuX3giOjAsImhpdHNjYW5fbGV0aCI6MCwiYm9keV9wcmVmZXIiOlsifiJdLCJzYWZlX3ByZWZlciI6WyJIaWdoZXIgdGhhbiB5b3UiLCJMb3dlciB0aGFuIHlvdSIsIn4iXSwiaGl0Y2hhbmNlX2xvdyI6MCwiaGl0Y2hhbmNlIjoiSGlnaGVyIHRoYW4geW91IiwiZGVsYXlfaHAiOjgwLCJoaXRjaGFuY2VfaHAiOjgwLCJtdWx0aV9taXNzZXMiOjJ9LHsibXVsdGlfaGlnaCI6ODEsImRlbGF5X2FmdGVyX21pcyI6MCwiYm9keV9ocCI6ODAsImRlbGF5X2xvdyI6MCwiZGVsYXlfbG93ZXJfdGhhbl9YIjowLCJtdWx0aV9sZXRoYWwiOjIzLCJkZWxheV9sZXRoIjowLCJkZWxheV9taXNzZXMiOjIsIm11bHRpX2hwX3RoYW5feCI6MjMsImhpdHNjYW5fbWlzc2VzIjoyLCJoaXRjaGFuY2VfbWlzc2VzIjoyLCJoaXRjaGFuY2VfbGV0aGFsIjowLCJzYWZlX2hwIjo4MCwiYm9keV9taXNzZXMiOjIsImhpdHNjYW5faGlnaCI6Mywib3B0aW9ucyI6IkFpbWJvdCIsIm11bHRpX2FmdGVyX21pc3MiOjIzLCJoaXRzY2FuX2xvdyI6MiwibXVsdGkiOiJMZXRoYWwiLCJoaXRzY2FuIjoiTGV0aGFsIiwiZGVsYXkiOiJMb3dlciB0aGFuIHlvdSIsImhpdGNoYW5jZV9oaWdoIjowLCJzYWZlX21pc3NlcyI6MSwiaGl0c2Nhbl9sb3dlcl90aGFuX1giOjAsIm11bHRpX2xvdyI6NzAsImhpdGNoYW5jZV9hZnRlcl9taXNzIjowLCJkZWxheV9oaWdoIjowLCJoaXRzY2FuX2FmdGVyX21pcyI6MCwiaGl0c2Nhbl9ocCI6ODAsIm11bHRpX2hwIjo4MCwiaGl0Y2hhbmNlX2hwX3RoYW5feCI6MCwiaGl0c2Nhbl9sZXRoIjowLCJib2R5X3ByZWZlciI6WyJIUCBsb3dlciB0aGFuIFgiLCJ+Il0sInNhZmVfcHJlZmVyIjpbIkFmdGVyIFggTWlzc2VzIiwifiJdLCJoaXRjaGFuY2VfbG93IjowLCJoaXRjaGFuY2UiOiJMb3dlciB0aGFuIHlvdSIsImRlbGF5X2hwIjo4MCwiaGl0Y2hhbmNlX2hwIjo4MCwibXVsdGlfbWlzc2VzIjoyfV0sInNjb3V0Ijp7Imp1bXBzdG9wX2hvdGtleSI6WzEsMTYsIn4iXSwianVtcHN0b3BfZGVsYXkiOmZhbHNlLCJqdW1wc3RvcF9kaXN0YW5jZSI6MzUwfX19",
          },
        },
      }
      ;
      local E = nil
      ;
      local k = m
      ;
      local I = readfile("kitty.json")
      ;
      function B.save_db()
        k.version = 2
        ;
        writefile("kitty.json", q.stringify(k))
        ;
      end
      ;
      if I and (I ~= "") then
        local R, n = pcall(q.parse, I)
        ;
        if R and n and (type(n) == "table") and n.cfg_list then
          k = n
          ;
          local R = k.version or 0
          ;
          local n = (k.cfg_list[1] and k.cfg_list[1][2]) or ""
          ;
          local G = #n < 100
          ;
          if (R < 2) or G then
            if not k.cfg_list[1] then
              k.cfg_list[1] = {
                "Default",
                "eyJkYXRhIjp7Im1lbnUiOnsiZHJhZyI6eyJob3RrZXkiOnsieSI6NTYzLCJ4Ijo0Mjh9LCJjcm9zc2hhaXIiOnsieSI6MTcxfSwic3BlY3RhdG9yIjp7InkiOjM4MCwieCI6Mjg5fSwib3V0cHV0Ijp7InkiOjIwMH0sImZlYXR1cmVfaW5kIjp7InkiOjUwN30sIndhdGVybWFyayI6eyJ5IjowLCJ4IjoxNTk0fSwid3QiOnsieSI6Nzc2LCJ4IjowLCJ3dF90eXBlIjoiRGVmYXVsdCJ9LCJkYW1hZ2UiOnsieSI6NzA2LCJ4IjoxMjg1fSwiZGVmZW5zaXZlIjp7InkiOjQwMCwieCI6OTEyfSwiYXJyb3dzIjp7IngiOjYxfSwidmVsb2NpdHkiOnsieSI6MzQ4LCJ4IjoxMzc5fX0sInZpc3VhbHMiOnsidWlfY29sb3I0IjoiI0IwQURGRkZGIiwidWlfY29sb3IyIjoiI0ZGRkZGRkZGIiwiY3JfY29sb3IzIjoiI0JDRkZCN0M5IiwiZGFtYWdlX2NvbG9yIjoiIzlCQTBDQ0ZGIiwiZGFtYWdlX2luZCI6dHJ1ZSwiY3VzdG9tX2luZF9nc19jb2xvcmNwIjoiI0ZGRkZGRkZGIiwidWlfY29sb3IxIjoiI0ZGRkZGRkZGIiwiY3JfY29sb3JfZ3JhZGllbnQiOiIyeCIsImFycm93c19zY29wZSI6WyJBbHBoYSIsIkxldmVsIiwifiJdLCJjcm9zc2hhaXIiOnRydWUsImN1c3RvbV9pbmRfZ3NfYmFjayI6MjUsInY0X21vZGUiOlsiQXJyb3dzIiwiRGVzeW5jIiwifiJdLCJjdXN0b21faW5kX2dzX3JlY3QxIjoxNSwiaG90a2V5X2l0ZW0iOlsiRG91YmxlIHRhcCIsIk9uIHNob3QgYW50aS1haW0iLCJPdmVycmlkZSBkYW1hZ2UiLCJTYWZlIHBvaW50IiwiRm9yY2UgYmFpbSIsIkR1Y2sgcGVlayBhc3Npc3QiLCJKdW1wIHNjb3V0IiwiRWRnZSB5YXciLCJRdWljayBwZWVrIGFzc2lzdCIsIlBpbmcgc3Bpa2UiLCJFZGdlIGp1bXAiLCJ+Il0sImFycm93c190eXBlIjoiVjQiLCJjcl9jb2xvcjEiOiIjOUE5QTlBRjUiLCJ1aV9jb2xvcjMiOiIjRkZGRkZGRkYiLCJkYW1hZ2Vfc2VsZWN0IjoiQm9sZCIsImN1c3RvbV9pbmRfZ3MiOnRydWUsImN1c3RvbV9pbmRfZ3NfcmVjdCI6NCwiY3JfY29sb3IyIjoiIzlBOUVGRkY1IiwiY3VzdG9tX2luZF9nc19zaXplIjoxMiwia2liaXRfbWFya2VyIjpbIn4iXSwid2F0ZXJfbWFpbiI6WyJXYXRlciIsIkJ1aWxkIiwiTmFtZSIsIlBpbmciLCJUaW1lIiwifiJdLCJraWJpdF9taXNzIjpmYWxzZSwidWlfY29sb3I1IjoiI0ZGRkZGRkZGIiwiY3VzdG9tX2luZF9nc19pY29uIjpmYWxzZSwiY3JfZGVmYXVsdF9jb2xvciI6IiM4RUZGNzFBRCIsImtpYml0X2NvbG9yMiI6IiM5Nzk0OTQzQyIsImFycm93cyI6dHJ1ZSwicGFub3JhbWFfYm94IjpbIkRhc2hib2FyZCBJY29uIiwiU2NvcmVib2FyZCBJY29uIiwiRGlzYWJsZSBibHVyIiwifiJdLCJjcl9jb2xvcl90eXBlIjoiR3JhZGllbnQiLCJjcm9zc2hhaXJfc2VsZWN0IjpbIkdsb3cgbW9kdWxlIiwiU3RhdGUiLCJEb3VibGUgdGFwIiwiT25zaG90IGFudGktYWltIiwiQm9keSBhaW0iLCJTYWZlIHBvaW50IiwiRHVjayBwZWVrIGFzc2lzdCIsIk1pbmltdW0gZGFtYWdlIG92ZXJyaWRlIiwiRnJlZXN0YW5kaW5nIiwifiJdLCJ1aV9jb2xvciI6Ik11bHRpLWNvbG9yIiwidHJhY2VyX2VuIjp0cnVlLCJ1aV9kZWZhdWx0X2NvbG9yIjoiIzg0QUJGRkZGIiwidWlfbWFpbiI6WyJWZWxvY2l0eSIsIn4iXSwibWVudV9zZWxlY3Rpb24iOiJNYWluIiwia2liaXRfY29sb3IiOiIjOTc5NDk0M0MiLCJkYW1hZ2VfYW5pbSI6dHJ1ZSwiZ2xvYmFsaXplX2RwaSI6dHJ1ZSwiYXJyb3dzX2NvbG9yIjoiIzAwMDAwMDhCIiwicmVjZW50X2NvbG9yIjoiIzkzOTRCMkZGIiwiY3JfY29sb3Jfc3BlZWQiOjEsImN1c3RvbV9pbmRfZ3NfY29sb3IiOmZhbHNlfSwiaW5mb3JtYXRpb24iOnsibGlzdCI6MiwiY29sb3IyIjoiIzVBNUE1QUZGIiwiY29sb3JfdHlwZSI6IkdyYWRpZW50IiwiY29sb3IxIjoiI0U4OTY5NkZGIiwiZGVmYXVsdF9jb2xvciI6IiNGRkZGRkZGRiIsImNvbG9yMyI6IiNGRkZGRkZGRiIsImNvbG9yX3NwZWVkIjoyLCJjb2xvcl9ncmFkaWVudCI6IjJ4IiwiY29sb3IiOiJTa2VldCJ9LCJtYWluIjoi7oSPIEluZm9ybWF0aW9uIiwicmFnZWJvdCI6eyJlc3BfY29sb3IiOiIjRkZGRkZGRkYiLCJhaV9ob3RrZXkiOlsxLDE4LCJ+Il0sIm1hZ2ljX2hpdGJveCI6WyJIZWFkIiwifiJdLCJyZXNvbHZlciI6dHJ1ZSwiYWlfcmlza19tb2RlIjoiQmFsYW5jZWQiLCJoaXRyYXRlIjpbIn4iXSwiYXV0b3N0b3AiOiJIZWxwZXIiLCJhdXRvX3RwX2hvdCI6WzIsMCwifiJdLCJlbl9mb3JjZXNob3RfaHQiOlswLDAsIn4iXSwiYWlfaGl0Ym94IjpbIkhlYWQiLCJTdG9tYWNoIiwiQXJtcyIsIkZlZXQiLCJ+Il0sIm1hZ2ljX2tleSI6WzIsMjAsIn4iXSwibm9zY29wZV9oaXQiOjQzLCJjb25kIjpbIn4iXSwiaGl0Y2hhbmNlX2ZvcmNlX3Nob3QiOi0xLCJub3Njb3BlX2Rpc3QiOjIwLCJhdXRvX3RwX29wdCI6WyJ+Il0sImVzcF9mb250IjoiU21hbGwiLCJ0YXJnZXQiOmZhbHNlLCJhaV9kbSI6MTMsIm5vc2NvcGVfd3AiOlsiQXV0byIsIn4iXSwid2VhcG9uIjpbIn4iXSwiYXV0b190cF9kZWxheSI6MCwiYXV0b190cF93cCI6WyJ+Il0sIm1haW5fY29tYm9ib3giOiJTY291dCIsImFpIjp0cnVlLCJhaV9kZWxheSI6MTMsImFpX3Zpc3VhbCI6dHJ1ZSwiZm9yY2Vfc2hvdF93ZWFwb24iOlsiUmV2b2x2ZXIiLCJBV1AiLCJ+Il0sIm1haW5fc3dpdGNoIjpmYWxzZSwiZW5fZm9yY2VzaG90Ijp0cnVlLCJlc3BfZmxhZ3MiOmZhbHNlLCJhaV93ZWFwb24iOlsiRGVhZ2xlIiwiU2NvdXQiLCJBd3AiLCJ+Il0sImFpX2hpdCI6NjUsImludGVyIjowLCJhdXRvX3RwX2Fpcl9jaGVjayI6ZmFsc2V9LCJtaXNjIjp7ImRyb3BfaG90a2V5IjpbMiw3NCwifiJdLCJkcm9wX25hZGVzIjp0cnVlLCJyOF9yb3VuZCI6dHJ1ZSwiYm9keV9sZWFuX3ZhbHVlIjo3NSwiZmlsdGVyX2NvbnNvbGUiOnRydWUsImFuaW1fZWxlbV9haXIiOjAsInJlbW92ZV9zbGVldmVzIjp0cnVlLCJjbGFudGFnIjpmYWxzZSwiYnV5Ym90X3V0aWxpdHkiOlsiS2V2bGFyIiwiS2V2bGFyXC9IZWxtZXQiLCJIRSBHcmVuYWRlIiwiU21va2UiLCJNb2xvdG92IiwiRGVmdXNlIGtpdCIsIlpldXMiLCJ+Il0sImppdHRlcl9zcGVlZCI6NzUsIm91dHB1dF9vdXRwdXQiOnRydWUsInN0YXRlIjpbIldoaWxlIGluIGFpciIsIkFkanVzdCBib2R5IGxlYW4iLCJ+Il0sInRoaXJkX3BlcnNvbiI6dHJ1ZSwidGhpcmRfcGVyc29uX21hZ2ljIjpmYWxzZSwibV9lbGVtZW50cyI6WyJMZWcgYnJlYWtlciIsIkFkanVzdCBib2R5IGxlYW4iLCJ+Il0sInZpZXdtb2RlbCI6dHJ1ZSwic2NvcGVfY29sb3IiOiIjQjhDNUZCQjMiLCJvcHBvc2l0ZV9oYW5kIjp0cnVlLCJjaGF0X3JldmVhbGVyIjp0cnVlLCJ2UyI6MzYsInNjb3BlX292ZXJsYXkiOnRydWUsInRoaXJkX3BlcnNvbl9zbGlkZXIiOjQxLCJ6UyI6MjAsInhTIjowLCJ5UyI6LTcsInRhYl9hbmltIjoiQW5pbWF0aW9uIGFkZG9ucyIsInNjb3BlX21vZGVfb3ZyIjoiVjIiLCJqaXR0ZXJfdmFsdWUiOjUwLCJjaGF0X3NwYW1tZXJfdHlwZSI6WyJLaWxsIiwifiJdLCJxdWlja3N3aXRjaCI6dHJ1ZSwic2NvcGVfZGlzYWJsZXJzIjpbIn4iXSwic2NvcGVfZ2FwIjoxMiwiYWltYm90X21pc3MiOiIjRkZCMkIyREIiLCJkcm9wX2l0ZW1zIjpbIk1vbG90b3YiLCJIRSBHcmVuYWRlIiwifiJdLCJzY29wZV9zaXplIjo2NSwiYWltYm90X29uIjpbIkhpdCIsIk1pc3MiLCJBbm90aGVyIiwifiJdLCJzY29wZV90aGlja25lc3MiOjEsImFzcGVjdF9yYXRpbyI6dHJ1ZSwiY2hhdF9zcGFtbWVyIjp0cnVlLCJvdXRwdXRfbG9nIjoiT3V0cHV0IiwiYW5pbV9haXIiOiJTdGF0aWMiLCJnYW1lX2NoZWNrIjp0cnVlLCJhaW1ib3RfaGl0IjoiI0IyQkJGRkRCIiwiZ2FtZV9saXN0IjpbIkZpeCBjaGFtcyBjb2xvciIsIkRpc2FibGUgZHluYW1pYyBsaWdodGluZyIsIkRpc2FibGUgZHluYW1pYyBzaGFkb3dzIiwiRGlzYWJsZSByYWdkb2xscyIsIkRpc2FibGUgZXllIGdsb3NzIiwiRGlzYWJsZSBibG9vbSIsIlJlZHVjZSBicmVha2FibGUgb2JqZWN0cyIsIn4iXSwiYWltYm90X29uMSI6WyJ+Il0sInNjb3BlX2FuaW1hdGlvbiI6WyJBbHBoYSIsIk92ZXJsYXkiLCJ+Il0sInByZWZpeF9zY3JlZW4iOmZhbHNlLCJhbmltX3dhbGsiOiJBZHZhbmNlZCBKaXR0ZXIiLCJ6b29tIjp0cnVlLCJvdXRwdXRfeCI6NCwiYnV5Ym90X3NlY29uZGFyeSI6IkRlYWdsZVwvUjgiLCJvdXRwdXRfZm9udCI6IkJvbGQiLCJtZW51Ijoi7oamIE1pc2MiLCJvdXRwdXRfeSI6MTAsImJsdWV0b290aCI6dHJ1ZSwic3BlZWRlYXJ0aCI6NSwiYXNwZWN0X3JhdGlvX3NsaWRlciI6MTI1LCJ6b29tX2FuaW0iOnRydWUsInpvb21fZm92IjoxMCwic2NvcGVfcG9zaXRpb24iOiJEZWZhdWx0IiwiYnV5Ym90X3ByaW1hcnkiOiJBV1AiLCJidXlib3QiOnRydWUsIm91dHB1dF9hbmltIjp0cnVlLCJmYXN0X2xhZGRlciI6dHJ1ZSwidmlld2luc2MiOnRydWV9LCJhbnRpYWltIjp7InBpdGNoX2ppdHRlcl9zcGVlZF9mbCI6MiwiZnJlZXN0YW5kaW5nX2Rpc2FibGVycyI6WyJXYWxraW5nIiwiQ3JvdWNoaW5nIiwiQWVyb2JpYyIsIk1hbnVhbHMiLCJ+Il0sImZha2VfbGltaXQiOjE1LCJtYW51YWxzX2ZvcndhcmQiOlsxLDAsIn4iXSwibWFudWFsc19kaXNhYmxlcnMiOlsifiJdLCJwaXRjaF9tb2RlMl9mbCI6MCwieWF3X2RpcmVjdGlvbiI6WyJGcmVlc3RhbmRpbmciLCJ+Il0sImNvbmRpdGlvbiI6IkFlcm9iaWMrIiwibWFudWFsc19sZWZ0IjpbMSwwLCJ+Il0sImF2b2lkIjozNTAsInNhZmVfaGVhZCI6Ik9mZmVuc2l2ZSIsIm1hbnVhbHNfcmlnaHQiOlsxLDAsIn4iXSwicGl0Y2hfbW9kZTFfZmwiOjAsImZyZWVzdGFuZGluZ19ob3RrZXkiOlsxLDE4LCJ+Il0sImZha2VfYW1vdW50IjoiRmx1Y3R1YXRlIiwiZmVhdHVyZXMiOlsiQXZvaWQgQmFja3N0YWIiLCJFLUJvbWIgRml4IiwifiJdLCJmbF9ob3QiOlsxLDAsIn4iXSwicGl0Y2hfc3BlZWRfZmwiOjIwLCJwaXRjaF9zbG93X2RlZl9mbCI6MCwiZWRnZV95YXciOlsxLDAsIn4iXSwibWFudWFsc19yZXNldCI6WzEsMCwifiJdLCJmYWtlX3ZhcmlhbmNlIjoyNSwic2VsZWN0aW9uIjoi7oqvIEJ1aWxkZXIiLCJwaXRjaF90eXBlX2ZsIjoiT2ZmIiwicGl0Y2hfc3RhdGljX2ZsIjowLCJoaWdoX2Rpc3RhbmNlX29wdGlvbnMiOlsifiJdLCJzaWRlX3N3aXRjaCI6IkNUIiwiZmFrZWVuYWJsZWQiOnRydWUsInNhZmUiOlsifiJdfX0sInNpZGVzX2RhdGEiOnsiVCI6W3sicGl0Y2hfc3RhdGljIjowLCJib2R5X3JpZ2h0IjowLCJvZnNfd2F5c18xIjpbMCwwLDAsMCwwXSwib2ZzX3RwXzEiOiJEZWZhdWx0IiwiZGVsYXlfZmx1YyI6MSwib2Zmc2V0IjowLCJwaXRjaF9zcGVlZCI6MjAsInBpdGNoX3Nsb3dfZGVmIjowLCJ5YXdfaml0dGVyIjoiT2ZmIiwib2ZzX3RwXzIiOiJEZWZhdWx0IiwiZGVmX2VuIjpmYWxzZSwic3BuYV9zd2l0Y2giOmZhbHNlLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJvZnNfMSI6MCwic3BuYV9zcGVlZCI6MTAsInh3YXlfc2xpZGVyIjozLCJkZWxheV9zd2l0Y2giOnt9LCJzcG5hMiI6MCwic3dpdGNoIjpmYWxzZSwiYm9keV9zdGF0aWMiOjAsInlhd19hbW91bnQiOjAsIm9mc193YXlfMiI6MiwiYnJ1dGVfbW9kZSI6IkRpc2FibGVkIiwib2ZzXzIiOjAsInNwbmFfc3BlZWQyIjoxMCwiZW5hYmxlZCI6ZmFsc2UsInlhd19yaWdodCI6MCwiYmRfdHlwZSI6IkdhbWVzZW5zZSIsImJvZHlfdHlwZSI6IkRlZmF1bHQiLCJ4d2F5X2ppdHRlciI6MCwicGl0Y2hfdHlwZSI6Ik9mZiIsInJhbmFfc3dpdGNoIjpmYWxzZSwic3BuYSI6MCwib2ZzX3dheXNfMiI6WzAsMCwwLDAsMF0sImRlbGF5X2ZvcmNlIjpmYWxzZSwicmFuZG9tX2RlbGF5IjowLCJwaXRjaF9tb2RlMSI6MCwib2ZzX3dheXNfZGVsYXlfMSI6MiwieWF3aml0dGVyIjowLCJkZWxheSI6MSwibWFpbiI6IllhdyIsInBpdGNoX21vZGUyIjowLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6e30sImJvZHlfbGVmdCI6MCwiZHVyYXRpb25fYnJ1dGUiOjAsImhvbGRfdGlja3MiOjAsInlhd19kZWYiOiJPZmYiLCJ3YXlzIjozLCJ3YXlfZGVsIjpbMSwxLDEsMSwxLDEsMSwxLDEsMV0sImFkYXB0aXZlX2Rlc3luYyI6e30sImJvZHl5YXciOiJPZmYiLCJkZWZfc3Bpbl9zcGVlZCI6MjAsIm9mc193YXlfMSI6MiwiZm9yY2VfbGMiOmZhbHNlLCJyYW5hMiI6MCwieWF3X2xlZnQiOjAsInBpdGNoX2ppdHRlcl9zcGVlZCI6MiwiZGVsYXlfbWV0aG9kIjoiRGVmYXVsdCJ9LHsicGl0Y2hfc3RhdGljIjo4OSwiYm9keV9yaWdodCI6MzIsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJvZmZzZXQiOjEsInBpdGNoX3NwZWVkIjoyMCwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJPZmYiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9lbiI6dHJ1ZSwib2ZzXzEiOjQsInNwbmFfc3BlZWQiOjEwLCJiZF90eXBlIjoiQWR2YW5jZWQiLCJkZWxheV9zd2l0Y2giOnt9LCJzcG5hMiI6MCwic3dpdGNoIjp0cnVlLCJib2R5X3N0YXRpYyI6MCwiYWRhcHRpdmVfZGVzeW5jIjpbIkFkYXB0aXZlIERlc3luYyIsIkRlbGF5IE9mZiJdLCJvZnNfd2F5XzIiOjIsImJydXRlX21vZGUiOiJBZGFwdGl2ZSIsIm9mc18yIjozMiwic3BuYV9zcGVlZDIiOjEwLCJ3YXlzIjozLCJib2R5X3R5cGUiOiJTcGluIiwicmFuYTIiOjAsInlhd19yaWdodCI6MCwieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJTdGF0aWMiLCJyYW5hX3N3aXRjaCI6ZmFsc2UsInNwbmEiOjAsIm9mc193YXlzXzIiOlswLDAsMCwwLDBdLCJkZWxheV9mb3JjZSI6ZmFsc2UsInJhbmRvbV9kZWxheSI6MCwicGl0Y2hfbW9kZTEiOjAsIm9mc193YXlzX2RlbGF5XzEiOjIsInlhd2ppdHRlciI6MCwiZGVsYXkiOjEsIm1haW4iOiJEZWZlbnNpdmUiLCJwaXRjaF9tb2RlMiI6MCwicmFuYSI6MCwib2ZzX3dheXNfZGVsYXlfMiI6MiwieWF3X21vZGUiOnt9LCJib2R5X2xlZnQiOjE0NSwiZHVyYXRpb25fYnJ1dGUiOjQ3LCJob2xkX3RpY2tzIjowLCJ5YXdfZGVmIjoiUmFuZG9tIiwiZW5hYmxlZCI6dHJ1ZSwid2F5X2RlbCI6WzEsMSwxLDEsMSwxLDEsMSwxLDFdLCJ5YXdfYW1vdW50IjozNjAsImJvZHl5YXciOiJKaXR0ZXIiLCJkZWZfc3Bpbl9zcGVlZCI6NTAsIm9mc193YXlfMSI6MiwiZm9yY2VfbGMiOnRydWUsInh3YXlfc2xpZGVyIjozLCJ5YXdfbGVmdCI6MCwicGl0Y2hfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJEZWZhdWx0In0seyJwaXRjaF9zdGF0aWMiOjAsImJvZHlfcmlnaHQiOjU3LCJvZnNfd2F5c18xIjpbMCwwLDAsMCwwXSwib2ZzX3RwXzEiOiJEZWZhdWx0IiwiZGVsYXlfZmx1YyI6MSwib2Zmc2V0IjoxMCwicGl0Y2hfc3BlZWQiOjIwLCJwaXRjaF9zbG93X2RlZiI6MTAsInlhd19qaXR0ZXIiOiJDZW50ZXIiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9lbiI6dHJ1ZSwib2ZzXzEiOjAsInNwbmFfc3BlZWQiOjEwLCJiZF90eXBlIjoiQWR2YW5jZWQiLCJkZWxheV9zd2l0Y2giOlsiRGlzYWJsZSBvbiBGYWtlbGFncyJdLCJzcG5hMiI6MCwic3dpdGNoIjpmYWxzZSwiYm9keV9zdGF0aWMiOjAsImFkYXB0aXZlX2Rlc3luYyI6e30sIm9mc193YXlfMiI6MiwiYnJ1dGVfbW9kZSI6IkFkYXB0aXZlIiwib2ZzXzIiOjAsInNwbmFfc3BlZWQyIjoxMCwid2F5cyI6NiwiYm9keV90eXBlIjoiUmFuZG9tIiwicmFuYTIiOjAsInlhd19yaWdodCI6MCwieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJSYW5kb20iLCJyYW5hX3N3aXRjaCI6ZmFsc2UsInNwbmEiOjAsIm9mc193YXlzXzIiOlswLDAsMCwwLDBdLCJkZWxheV9mb3JjZSI6dHJ1ZSwicmFuZG9tX2RlbGF5IjowLCJwaXRjaF9tb2RlMSI6LTg5LCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOi0zOSwiZGVsYXkiOjEsIm1haW4iOiJEZWZlbnNpdmUiLCJwaXRjaF9tb2RlMiI6ODksInJhbmEiOjAsIm9mc193YXlzX2RlbGF5XzIiOjIsInlhd19tb2RlIjpbIkppdHRlciJdLCJib2R5X2xlZnQiOi0xNCwiZHVyYXRpb25fYnJ1dGUiOjcwLCJob2xkX3RpY2tzIjowLCJ5YXdfZGVmIjoiUmFuZG9tIiwiZW5hYmxlZCI6dHJ1ZSwid2F5X2RlbCI6WzQsNiwyLDMsNyw2LDEsOCwxLDNdLCJ5YXdfYW1vdW50IjozNjAsImJvZHl5YXciOiJKaXR0ZXIiLCJkZWZfc3Bpbl9zcGVlZCI6MjAsIm9mc193YXlfMSI6MiwiZm9yY2VfbGMiOnRydWUsInh3YXlfc2xpZGVyIjozLCJ5YXdfbGVmdCI6MCwicGl0Y2hfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJXYXlzIn0seyJwaXRjaF9zdGF0aWMiOjAsImJvZHlfcmlnaHQiOjE4MCwib2ZzX3dheXNfMSI6WzAsMCwwLDAsMF0sIm9mc190cF8xIjoiRGVmYXVsdCIsImRlbGF5X2ZsdWMiOjUsIm9mZnNldCI6MTYsInBpdGNoX3NwZWVkIjo1MCwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJDZW50ZXIiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9lbiI6dHJ1ZSwib2ZzXzEiOi0xNSwic3BuYV9zcGVlZCI6MTAsImJkX3R5cGUiOiJBZHZhbmNlZCIsImRlbGF5X3N3aXRjaCI6WyJGbHVjdHVhdGUiXSwic3BuYTIiOjAsInN3aXRjaCI6dHJ1ZSwiYm9keV9zdGF0aWMiOjAsImFkYXB0aXZlX2Rlc3luYyI6e30sIm9mc193YXlfMiI6MiwiYnJ1dGVfbW9kZSI6IkFkYXB0aXZlIiwib2ZzXzIiOjI1LCJzcG5hX3NwZWVkMiI6MTAsIndheXMiOjUsImJvZHlfdHlwZSI6IkR5bmFtaWMiLCJyYW5hMiI6MCwieWF3X3JpZ2h0IjowLCJ4d2F5X2ppdHRlciI6MCwicGl0Y2hfdHlwZSI6IlNwaW4iLCJyYW5hX3N3aXRjaCI6ZmFsc2UsInNwbmEiOjAsIm9mc193YXlzXzIiOls1NCw0MiwwLDAsMF0sImRlbGF5X2ZvcmNlIjpmYWxzZSwicmFuZG9tX2RlbGF5IjowLCJwaXRjaF9tb2RlMSI6LTg5LCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOjAsImRlbGF5IjoxLCJtYWluIjoiRGVmZW5zaXZlIiwicGl0Y2hfbW9kZTIiOjg5LCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6WyJKaXR0ZXIiXSwiYm9keV9sZWZ0IjoxMCwiZHVyYXRpb25fYnJ1dGUiOjQ4LCJob2xkX3RpY2tzIjowLCJ5YXdfZGVmIjoiU3BpbiIsImVuYWJsZWQiOnRydWUsIndheV9kZWwiOls0LDMsNCwzLDQsMSwxLDEsMSwxXSwieWF3X2Ftb3VudCI6MzYwLCJib2R5eWF3IjoiSml0dGVyIiwiZGVmX3NwaW5fc3BlZWQiOjUwLCJvZnNfd2F5XzEiOjIsImZvcmNlX2xjIjpmYWxzZSwieHdheV9zbGlkZXIiOjMsInlhd19sZWZ0IjowLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsImRlbGF5X21ldGhvZCI6IldheXMifSx7InBpdGNoX3N0YXRpYyI6MCwiYm9keV9yaWdodCI6LTE4MCwib2ZzX3dheXNfMSI6WzAsMCwwLDAsMF0sIm9mc190cF8xIjoiRGVmYXVsdCIsImRlbGF5X2ZsdWMiOjEsIm9mZnNldCI6NSwicGl0Y2hfc3BlZWQiOjEyLCJwaXRjaF9zbG93X2RlZiI6MCwieWF3X2ppdHRlciI6IkNlbnRlciIsIm9mc190cF8yIjoiRGVmYXVsdCIsImRlZl9lbiI6dHJ1ZSwic3BuYV9zd2l0Y2giOmZhbHNlLCJkZWZfaml0dGVyX3NwZWVkIjo4LCJvZnNfMSI6MCwic3BuYV9zcGVlZCI6MTAsInJhbmEyIjowLCJkZWxheV9zd2l0Y2giOlsiSG9sZCB0aWNrcyJdLCJzcG5hMiI6MCwic3dpdGNoIjp0cnVlLCJib2R5X3N0YXRpYyI6MCwieWF3X2Ftb3VudCI6MTgwLCJvZnNfd2F5XzIiOjIsImJydXRlX21vZGUiOiJEZWNyZWFzZSIsIm9mc18yIjowLCJzcG5hX3NwZWVkMiI6MTAsImVuYWJsZWQiOnRydWUsInlhd19yaWdodCI6MCwieHdheV9zbGlkZXIiOjMsImJvZHlfdHlwZSI6IlJhbmRvbSIsInh3YXlfaml0dGVyIjowLCJwaXRjaF90eXBlIjoiU3BpbiIsInJhbmFfc3dpdGNoIjpmYWxzZSwic3BuYSI6MCwib2ZzX3dheXNfMiI6WzE2LDM1LDIyLDAsMF0sImRlbGF5X2ZvcmNlIjpmYWxzZSwicmFuZG9tX2RlbGF5IjowLCJwaXRjaF9tb2RlMSI6LTEwLCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOjAsImRlbGF5IjoxLCJtYWluIjoiRGVmZW5zaXZlIiwicGl0Y2hfbW9kZTIiOjAsInJhbmEiOjAsIm9mc193YXlzX2RlbGF5XzIiOjIsInlhd19tb2RlIjpbIkppdHRlciJdLCJib2R5X2xlZnQiOjE4MCwiZHVyYXRpb25fYnJ1dGUiOjMyLCJob2xkX3RpY2tzIjowLCJ5YXdfZGVmIjoiSml0dGVyIiwid2F5cyI6OSwid2F5X2RlbCI6WzYsNSw0LDYsNSw0LDMsNCwzLDFdLCJhZGFwdGl2ZV9kZXN5bmMiOlsiQWRhcHRpdmUgRGVzeW5jIl0sImJvZHl5YXciOiJKaXR0ZXIiLCJkZWZfc3Bpbl9zcGVlZCI6MjAsIm9mc193YXlfMSI6MiwiZm9yY2VfbGMiOnRydWUsImJkX3R5cGUiOiJBZHZhbmNlZCIsInlhd19sZWZ0IjowLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsImRlbGF5X21ldGhvZCI6IkRlZmF1bHQifSx7InBpdGNoX3N0YXRpYyI6ODksImJvZHlfcmlnaHQiOjE0LCJvZnNfd2F5c18xIjpbLTE2LC0zLDAsMCwwXSwib2ZzX3RwXzEiOiJEZWZhdWx0IiwiZGVsYXlfZmx1YyI6NCwib2Zmc2V0IjoyMSwicGl0Y2hfc3BlZWQiOjMzLCJwaXRjaF9zbG93X2RlZiI6MTAsInlhd19qaXR0ZXIiOiJPZmYiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9lbiI6dHJ1ZSwib2ZzXzEiOi0xMSwic3BuYV9zcGVlZCI6MTAsInh3YXlfc2xpZGVyIjozLCJkZWxheV9zd2l0Y2giOlsiRmx1Y3R1YXRlIl0sInNwbmEyIjowLCJzd2l0Y2giOnRydWUsImJvZHlfc3RhdGljIjo0LCJhZGFwdGl2ZV9kZXN5bmMiOlsiRGVsYXkgT2ZmIl0sIm9mc193YXlfMiI6MiwiYnJ1dGVfbW9kZSI6IkRlY3JlYXNlIiwib2ZzXzIiOjI1LCJzcG5hX3NwZWVkMiI6MTAsIndheXMiOjgsImJvZHlfdHlwZSI6IkZsdWN0dWF0ZSIsImJkX3R5cGUiOiJBZHZhbmNlZCIsInlhd19yaWdodCI6MCwieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJKaXR0ZXIiLCJyYW5hX3N3aXRjaCI6dHJ1ZSwic3BuYSI6MCwib2ZzX3dheXNfMiI6WzMwLDI3LDAsMCwwXSwiZGVsYXlfZm9yY2UiOnRydWUsInJhbmRvbV9kZWxheSI6MCwicGl0Y2hfbW9kZTEiOi04OSwib2ZzX3dheXNfZGVsYXlfMSI6MiwieWF3aml0dGVyIjowLCJkZWxheSI6NiwibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjo4OSwicmFuYSI6MjgsIm9mc193YXlzX2RlbGF5XzIiOjIsInlhd19tb2RlIjp7fSwiYm9keV9sZWZ0IjoxODAsImR1cmF0aW9uX2JydXRlIjo1MywiaG9sZF90aWNrcyI6OSwieWF3X2RlZiI6IlNwaW4iLCJlbmFibGVkIjp0cnVlLCJ3YXlfZGVsIjpbNiw1LDcsOCw3LDgsNSw4LDIsMV0sInlhd19hbW91bnQiOjM2MCwiYm9keXlhdyI6IkppdHRlciIsImRlZl9zcGluX3NwZWVkIjo1MCwib2ZzX3dheV8xIjoyLCJmb3JjZV9sYyI6dHJ1ZSwicmFuYTIiOjE1LCJ5YXdfbGVmdCI6MCwicGl0Y2hfaml0dGVyX3NwZWVkIjoxNCwiZGVsYXlfbWV0aG9kIjoiRGVmYXVsdCJ9LHsicGl0Y2hfc3RhdGljIjowLCJib2R5X3JpZ2h0IjoxODAsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJvZmZzZXQiOi0zLCJwaXRjaF9zcGVlZCI6MTUsInBpdGNoX3Nsb3dfZGVmIjowLCJ5YXdfaml0dGVyIjoiT2ZmIiwib2ZzX3RwXzIiOiJEZWZhdWx0IiwiZGVmX2ppdHRlcl9zcGVlZCI6Miwic3BuYV9zd2l0Y2giOmZhbHNlLCJkZWZfZW4iOnRydWUsIm9mc18xIjotOSwic3BuYV9zcGVlZCI6MTAsImJkX3R5cGUiOiJBZHZhbmNlZCIsImRlbGF5X3N3aXRjaCI6e30sInNwbmEyIjowLCJzd2l0Y2giOnRydWUsImJvZHlfc3RhdGljIjowLCJhZGFwdGl2ZV9kZXN5bmMiOlsiQWRhcHRpdmUgRGVzeW5jIiwiRGVsYXkgT2ZmIl0sIm9mc193YXlfMiI6MiwiYnJ1dGVfbW9kZSI6IkFkYXB0aXZlIiwib2ZzXzIiOjM2LCJzcG5hX3NwZWVkMiI6MTAsIndheXMiOjMsImJvZHlfdHlwZSI6IlJhbmRvbSIsInJhbmEyIjowLCJ5YXdfcmlnaHQiOjAsInh3YXlfaml0dGVyIjowLCJwaXRjaF90eXBlIjoiU3BpbiIsInJhbmFfc3dpdGNoIjpmYWxzZSwic3BuYSI6MCwib2ZzX3dheXNfMiI6WzAsMCwwLDAsMF0sImRlbGF5X2ZvcmNlIjpmYWxzZSwicmFuZG9tX2RlbGF5IjowLCJwaXRjaF9tb2RlMSI6LTExLCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOjAsImRlbGF5IjoxLCJtYWluIjoiRGVmZW5zaXZlIiwicGl0Y2hfbW9kZTIiOjEyLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6e30sImJvZHlfbGVmdCI6LTczLCJkdXJhdGlvbl9icnV0ZSI6NDMsImhvbGRfdGlja3MiOjAsInlhd19kZWYiOiJKaXR0ZXIiLCJlbmFibGVkIjp0cnVlLCJ3YXlfZGVsIjpbMSwxLDEsMSwxLDEsMSwxLDEsMV0sInlhd19hbW91bnQiOjE4MCwiYm9keXlhdyI6IkppdHRlciIsImRlZl9zcGluX3NwZWVkIjoyMCwib2ZzX3dheV8xIjoyLCJmb3JjZV9sYyI6dHJ1ZSwieHdheV9zbGlkZXIiOjMsInlhd19sZWZ0IjowLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsImRlbGF5X21ldGhvZCI6IkRlZmF1bHQifSx7InBpdGNoX3N0YXRpYyI6LTcyLCJib2R5X3JpZ2h0Ijo5OSwib2ZzX3dheXNfMSI6WzAsMCwwLDAsMF0sIm9mc190cF8xIjoiRGVmYXVsdCIsImRlbGF5X2ZsdWMiOjEsIm9mZnNldCI6OSwicGl0Y2hfc3BlZWQiOjIwLCJwaXRjaF9zbG93X2RlZiI6MCwieWF3X2ppdHRlciI6Ik9mZiIsIm9mc190cF8yIjoiRGVmYXVsdCIsImRlZl9qaXR0ZXJfc3BlZWQiOjIsInNwbmFfc3dpdGNoIjpmYWxzZSwiZGVmX2VuIjp0cnVlLCJvZnNfMSI6Nywic3BuYV9zcGVlZCI6MTAsImJkX3R5cGUiOiJBZHZhbmNlZCIsImRlbGF5X3N3aXRjaCI6e30sInNwbmEyIjowLCJzd2l0Y2giOnRydWUsImJvZHlfc3RhdGljIjoxNCwiYWRhcHRpdmVfZGVzeW5jIjpbIkRlbGF5IE9mZiJdLCJvZnNfd2F5XzIiOjIsImJydXRlX21vZGUiOiJJbmNyZWFzZSIsIm9mc18yIjo0MCwic3BuYV9zcGVlZDIiOjEwLCJ3YXlzIjozLCJib2R5X3R5cGUiOiJTcGluIiwicmFuYTIiOjAsInlhd19yaWdodCI6MCwieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJTdGF0aWMiLCJyYW5hX3N3aXRjaCI6ZmFsc2UsInNwbmEiOjAsIm9mc193YXlzXzIiOlswLDAsMCwwLDBdLCJkZWxheV9mb3JjZSI6dHJ1ZSwicmFuZG9tX2RlbGF5IjowLCJwaXRjaF9tb2RlMSI6MCwib2ZzX3dheXNfZGVsYXlfMSI6MiwieWF3aml0dGVyIjowLCJkZWxheSI6MywibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjowLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6e30sImJvZHlfbGVmdCI6MzYsImR1cmF0aW9uX2JydXRlIjo0NiwiaG9sZF90aWNrcyI6MCwieWF3X2RlZiI6IlNwaW4iLCJlbmFibGVkIjp0cnVlLCJ3YXlfZGVsIjpbMSwxLDEsMSwxLDEsMSwxLDEsMV0sInlhd19hbW91bnQiOjM2MCwiYm9keXlhdyI6IkppdHRlciIsImRlZl9zcGluX3NwZWVkIjoyOSwib2ZzX3dheV8xIjoyLCJmb3JjZV9sYyI6dHJ1ZSwieHdheV9zbGlkZXIiOjMsInlhd19sZWZ0IjowLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsImRlbGF5X21ldGhvZCI6IkRlZmF1bHQifSx7InBpdGNoX3N0YXRpYyI6MCwiYm9keV9yaWdodCI6ODIsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJvZmZzZXQiOjAsInBpdGNoX3NwZWVkIjoyMCwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJDZW50ZXIiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9lbiI6dHJ1ZSwib2ZzXzEiOjAsInNwbmFfc3BlZWQiOjEwLCJiZF90eXBlIjoiQWR2YW5jZWQiLCJkZWxheV9zd2l0Y2giOnt9LCJzcG5hMiI6MCwic3dpdGNoIjpmYWxzZSwiYm9keV9zdGF0aWMiOjAsImFkYXB0aXZlX2Rlc3luYyI6e30sIm9mc193YXlfMiI6MiwiYnJ1dGVfbW9kZSI6IkFkYXB0aXZlIiwib2ZzXzIiOjAsInNwbmFfc3BlZWQyIjoxMCwid2F5cyI6MywiYm9keV90eXBlIjoiRHluYW1pYyIsInJhbmEyIjowLCJ5YXdfcmlnaHQiOjAsInh3YXlfaml0dGVyIjowLCJwaXRjaF90eXBlIjoiT2ZmIiwicmFuYV9zd2l0Y2giOmZhbHNlLCJzcG5hIjowLCJvZnNfd2F5c18yIjpbMCwwLDAsMCwwXSwiZGVsYXlfZm9yY2UiOmZhbHNlLCJyYW5kb21fZGVsYXkiOjAsInBpdGNoX21vZGUxIjowLCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOi0zMiwiZGVsYXkiOjEsIm1haW4iOiJEZWZlbnNpdmUiLCJwaXRjaF9tb2RlMiI6MCwicmFuYSI6MCwib2ZzX3dheXNfZGVsYXlfMiI6MiwieWF3X21vZGUiOlsiSml0dGVyIl0sImJvZHlfbGVmdCI6LTI4LCJkdXJhdGlvbl9icnV0ZSI6MzUsImhvbGRfdGlja3MiOjAsInlhd19kZWYiOiJTdGF0aWNbRlNdIiwiZW5hYmxlZCI6dHJ1ZSwid2F5X2RlbCI6WzEsMSwxLDEsMSwxLDEsMSwxLDFdLCJ5YXdfYW1vdW50Ijo5MCwiYm9keXlhdyI6IkppdHRlciIsImRlZl9zcGluX3NwZWVkIjoyMCwib2ZzX3dheV8xIjoyLCJmb3JjZV9sYyI6ZmFsc2UsInh3YXlfc2xpZGVyIjozLCJ5YXdfbGVmdCI6MCwicGl0Y2hfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJEZWZhdWx0In0seyJwaXRjaF9zdGF0aWMiOjAsImJvZHlfcmlnaHQiOjAsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJvZmZzZXQiOjAsInBpdGNoX3NwZWVkIjoyMCwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJPZmYiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJkZWZfZW4iOmZhbHNlLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9qaXR0ZXJfc3BlZWQiOjIsIm9mc18xIjowLCJzcG5hX3NwZWVkIjoxMCwieHdheV9zbGlkZXIiOjMsImRlbGF5X3N3aXRjaCI6e30sInNwbmEyIjowLCJzd2l0Y2giOmZhbHNlLCJib2R5X3N0YXRpYyI6MCwieWF3X2Ftb3VudCI6MCwib2ZzX3dheV8yIjoyLCJicnV0ZV9tb2RlIjoiRGlzYWJsZWQiLCJvZnNfMiI6MCwic3BuYV9zcGVlZDIiOjEwLCJlbmFibGVkIjpmYWxzZSwieWF3X3JpZ2h0IjowLCJiZF90eXBlIjoiR2FtZXNlbnNlIiwiYm9keV90eXBlIjoiRGVmYXVsdCIsInh3YXlfaml0dGVyIjowLCJwaXRjaF90eXBlIjoiT2ZmIiwicmFuYV9zd2l0Y2giOmZhbHNlLCJzcG5hIjowLCJvZnNfd2F5c18yIjpbMCwwLDAsMCwwXSwiZGVsYXlfZm9yY2UiOmZhbHNlLCJyYW5kb21fZGVsYXkiOjAsInBpdGNoX21vZGUxIjowLCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOjAsImRlbGF5IjoxLCJtYWluIjoiWWF3IiwicGl0Y2hfbW9kZTIiOjAsInJhbmEiOjAsIm9mc193YXlzX2RlbGF5XzIiOjIsInlhd19tb2RlIjp7fSwiYm9keV9sZWZ0IjowLCJkdXJhdGlvbl9icnV0ZSI6MCwiaG9sZF90aWNrcyI6MCwieWF3X2RlZiI6Ik9mZiIsIndheXMiOjMsIndheV9kZWwiOlsxLDEsMSwxLDEsMSwxLDEsMSwxXSwiYWRhcHRpdmVfZGVzeW5jIjp7fSwiYm9keXlhdyI6Ik9mZiIsImRlZl9zcGluX3NwZWVkIjoyMCwib2ZzX3dheV8xIjoyLCJmb3JjZV9sYyI6ZmFsc2UsInJhbmEyIjowLCJ5YXdfbGVmdCI6MCwicGl0Y2hfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJEZWZhdWx0In1dLCJDVCI6W3sicGl0Y2hfc3RhdGljIjowLCJib2R5X3JpZ2h0IjowLCJvZnNfd2F5c18xIjpbMCwwLDAsMCwwXSwib2ZzX3RwXzEiOiJEZWZhdWx0IiwiZGVsYXlfZmx1YyI6MSwicmFuYV9zd2l0Y2giOmZhbHNlLCJvZmZzZXQiOjAsInBpdGNoX3Nsb3dfZGVmIjowLCJ5YXdfaml0dGVyIjoiT2ZmIiwib2ZzX3RwXzIiOiJEZWZhdWx0IiwicGl0Y2hfaml0dGVyX3NwZWVkIjoyLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9lbiI6ZmFsc2UsInlhd19sZWZ0IjowLCJzcG5hX3NwZWVkIjoxMCwicmFuYTIiOjAsImRlbGF5X3N3aXRjaCI6e30sInNwbmEyIjowLCJmb3JjZV9sYyI6ZmFsc2UsIm9mc193YXlfMSI6MiwieHdheV9zbGlkZXIiOjMsImJvZHl5YXciOiJPZmYiLCJicnV0ZV9tb2RlIjoiRGlzYWJsZWQiLCJhZGFwdGl2ZV9kZXN5bmMiOnt9LCJzcG5hX3NwZWVkMiI6MTAsImVuYWJsZWQiOmZhbHNlLCJib2R5X3R5cGUiOiJEZWZhdWx0IiwieWF3X2Ftb3VudCI6MCwid2F5cyI6MywieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJPZmYiLCJwaXRjaF9zcGVlZCI6MjAsImhvbGRfdGlja3MiOjAsIm9mc193YXlzXzIiOlswLDAsMCwwLDBdLCJkZWxheV9mb3JjZSI6ZmFsc2UsImJvZHlfbGVmdCI6MCwiZGVsYXkiOjEsIm9mc193YXlzX2RlbGF5XzEiOjIsInlhd2ppdHRlciI6MCwicGl0Y2hfbW9kZTEiOjAsIm1haW4iOiJZYXciLCJwaXRjaF9tb2RlMiI6MCwicmFuYSI6MCwib2ZzX3dheXNfZGVsYXlfMiI6MiwieWF3X21vZGUiOnt9LCJyYW5kb21fZGVsYXkiOjAsImR1cmF0aW9uX2JydXRlIjowLCJzcG5hIjowLCJ5YXdfZGVmIjoiT2ZmIiwieWF3X3JpZ2h0IjowLCJ3YXlfZGVsIjpbMSwxLDEsMSwxLDEsMSwxLDEsMV0sIm9mc18yIjowLCJvZnNfd2F5XzIiOjIsImRlZl9zcGluX3NwZWVkIjoyMCwiYm9keV9zdGF0aWMiOjAsInN3aXRjaCI6ZmFsc2UsImJkX3R5cGUiOiJHYW1lc2Vuc2UiLCJvZnNfMSI6MCwiZGVmX2ppdHRlcl9zcGVlZCI6MiwiZGVsYXlfbWV0aG9kIjoiRGVmYXVsdCJ9LHsicGl0Y2hfc3RhdGljIjo4OSwiYm9keV9yaWdodCI6MzIsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJyYW5hX3N3aXRjaCI6ZmFsc2UsIm9mZnNldCI6MSwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJPZmYiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsInNwbmFfc3dpdGNoIjpmYWxzZSwiZGVmX2VuIjp0cnVlLCJ5YXdfbGVmdCI6MCwic3BuYV9zcGVlZCI6MTAsInJhbmEyIjowLCJkZWxheV9zd2l0Y2giOnt9LCJzcG5hMiI6MCwiZm9yY2VfbGMiOnRydWUsIm9mc193YXlfMSI6MiwieHdheV9zbGlkZXIiOjMsImJvZHl5YXciOiJKaXR0ZXIiLCJicnV0ZV9tb2RlIjoiQWRhcHRpdmUiLCJhZGFwdGl2ZV9kZXN5bmMiOlsiQWRhcHRpdmUgRGVzeW5jIiwiRGVsYXkgT2ZmIl0sInNwbmFfc3BlZWQyIjoxMCwiZW5hYmxlZCI6dHJ1ZSwiYm9keV90eXBlIjoiU3BpbiIsInlhd19hbW91bnQiOjM2MCwid2F5cyI6MywieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJTdGF0aWMiLCJwaXRjaF9zcGVlZCI6MjAsImhvbGRfdGlja3MiOjAsIm9mc193YXlzXzIiOlswLDAsMCwwLDBdLCJkZWxheV9mb3JjZSI6ZmFsc2UsImJvZHlfbGVmdCI6MTQ1LCJkZWxheSI6MSwib2ZzX3dheXNfZGVsYXlfMSI6MiwieWF3aml0dGVyIjowLCJwaXRjaF9tb2RlMSI6MCwibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjowLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6e30sInJhbmRvbV9kZWxheSI6MCwiZHVyYXRpb25fYnJ1dGUiOjQ3LCJzcG5hIjowLCJ5YXdfZGVmIjoiUmFuZG9tIiwieWF3X3JpZ2h0IjowLCJ3YXlfZGVsIjpbMSwxLDEsMSwxLDEsMSwxLDEsMV0sIm9mc18yIjozMiwib2ZzX3dheV8yIjoyLCJkZWZfc3Bpbl9zcGVlZCI6NTAsImJvZHlfc3RhdGljIjowLCJzd2l0Y2giOnRydWUsImJkX3R5cGUiOiJBZHZhbmNlZCIsIm9mc18xIjo0LCJkZWZfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJEZWZhdWx0In0seyJwaXRjaF9zdGF0aWMiOjAsImJvZHlfcmlnaHQiOjU3LCJvZnNfd2F5c18xIjpbMCwwLDAsMCwwXSwib2ZzX3RwXzEiOiJEZWZhdWx0IiwiZGVsYXlfZmx1YyI6MSwicmFuYV9zd2l0Y2giOmZhbHNlLCJvZmZzZXQiOjEwLCJwaXRjaF9zbG93X2RlZiI6MTAsInlhd19qaXR0ZXIiOiJDZW50ZXIiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsInNwbmFfc3dpdGNoIjpmYWxzZSwiZGVmX2VuIjp0cnVlLCJ5YXdfbGVmdCI6MCwic3BuYV9zcGVlZCI6MTAsInJhbmEyIjowLCJkZWxheV9zd2l0Y2giOlsiRGlzYWJsZSBvbiBGYWtlbGFncyJdLCJzcG5hMiI6MCwiZm9yY2VfbGMiOnRydWUsIm9mc193YXlfMSI6MiwieHdheV9zbGlkZXIiOjMsImJvZHl5YXciOiJKaXR0ZXIiLCJicnV0ZV9tb2RlIjoiQWRhcHRpdmUiLCJhZGFwdGl2ZV9kZXN5bmMiOnt9LCJzcG5hX3NwZWVkMiI6MTAsImVuYWJsZWQiOnRydWUsImJvZHlfdHlwZSI6IlJhbmRvbSIsInlhd19hbW91bnQiOjM2MCwid2F5cyI6NiwieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJSYW5kb20iLCJwaXRjaF9zcGVlZCI6MjAsImhvbGRfdGlja3MiOjAsIm9mc193YXlzXzIiOlswLDAsMCwwLDBdLCJkZWxheV9mb3JjZSI6dHJ1ZSwiYm9keV9sZWZ0IjotMTQsImRlbGF5IjoxLCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOi0zOSwicGl0Y2hfbW9kZTEiOi04OSwibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjo4OSwicmFuYSI6MCwib2ZzX3dheXNfZGVsYXlfMiI6MiwieWF3X21vZGUiOlsiSml0dGVyIl0sInJhbmRvbV9kZWxheSI6MCwiZHVyYXRpb25fYnJ1dGUiOjcwLCJzcG5hIjowLCJ5YXdfZGVmIjoiUmFuZG9tIiwieWF3X3JpZ2h0IjowLCJ3YXlfZGVsIjpbNCw2LDIsMyw3LDYsMSw4LDEsM10sIm9mc18yIjowLCJvZnNfd2F5XzIiOjIsImRlZl9zcGluX3NwZWVkIjoyMCwiYm9keV9zdGF0aWMiOjAsInN3aXRjaCI6ZmFsc2UsImJkX3R5cGUiOiJBZHZhbmNlZCIsIm9mc18xIjowLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJXYXlzIn0seyJwaXRjaF9zdGF0aWMiOjAsImJvZHlfcmlnaHQiOjE4MCwib2ZzX3dheXNfMSI6WzAsMCwwLDAsMF0sIm9mc190cF8xIjoiRGVmYXVsdCIsImRlbGF5X2ZsdWMiOjUsInJhbmFfc3dpdGNoIjpmYWxzZSwib2Zmc2V0IjoxNiwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJDZW50ZXIiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsInNwbmFfc3dpdGNoIjpmYWxzZSwiZGVmX2VuIjp0cnVlLCJ5YXdfbGVmdCI6MCwic3BuYV9zcGVlZCI6MTAsInJhbmEyIjowLCJkZWxheV9zd2l0Y2giOlsiRmx1Y3R1YXRlIl0sInNwbmEyIjowLCJmb3JjZV9sYyI6ZmFsc2UsIm9mc193YXlfMSI6MiwieHdheV9zbGlkZXIiOjMsImJvZHl5YXciOiJKaXR0ZXIiLCJicnV0ZV9tb2RlIjoiQWRhcHRpdmUiLCJhZGFwdGl2ZV9kZXN5bmMiOnt9LCJzcG5hX3NwZWVkMiI6MTAsImVuYWJsZWQiOnRydWUsImJvZHlfdHlwZSI6IkR5bmFtaWMiLCJ5YXdfYW1vdW50IjozNjAsIndheXMiOjUsInh3YXlfaml0dGVyIjowLCJwaXRjaF90eXBlIjoiU3BpbiIsInBpdGNoX3NwZWVkIjo1MCwiaG9sZF90aWNrcyI6MCwib2ZzX3dheXNfMiI6WzU0LDQyLDAsMCwwXSwiZGVsYXlfZm9yY2UiOmZhbHNlLCJib2R5X2xlZnQiOjEwLCJkZWxheSI6MSwib2ZzX3dheXNfZGVsYXlfMSI6MiwieWF3aml0dGVyIjowLCJwaXRjaF9tb2RlMSI6LTg5LCJtYWluIjoiRGVmZW5zaXZlIiwicGl0Y2hfbW9kZTIiOjg5LCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6WyJKaXR0ZXIiXSwicmFuZG9tX2RlbGF5IjowLCJkdXJhdGlvbl9icnV0ZSI6NDgsInNwbmEiOjAsInlhd19kZWYiOiJTcGluIiwieWF3X3JpZ2h0IjowLCJ3YXlfZGVsIjpbNCwzLDQsMyw0LDEsMSwxLDEsMV0sIm9mc18yIjoyNSwib2ZzX3dheV8yIjoyLCJkZWZfc3Bpbl9zcGVlZCI6NTAsImJvZHlfc3RhdGljIjowLCJzd2l0Y2giOnRydWUsImJkX3R5cGUiOiJBZHZhbmNlZCIsIm9mc18xIjotMTUsImRlZl9qaXR0ZXJfc3BlZWQiOjIsImRlbGF5X21ldGhvZCI6IldheXMifSx7InBpdGNoX3N0YXRpYyI6MCwiYm9keV9yaWdodCI6LTE4MCwib2ZzX3dheXNfMSI6WzAsMCwwLDAsMF0sIm9mc190cF8xIjoiRGVmYXVsdCIsImRlbGF5X2ZsdWMiOjEsInJhbmFfc3dpdGNoIjpmYWxzZSwib2Zmc2V0Ijo1LCJwaXRjaF9zbG93X2RlZiI6MCwieWF3X2ppdHRlciI6IkNlbnRlciIsIm9mc190cF8yIjoiRGVmYXVsdCIsInBpdGNoX2ppdHRlcl9zcGVlZCI6Miwic3BuYV9zd2l0Y2giOmZhbHNlLCJkZWZfaml0dGVyX3NwZWVkIjo4LCJ5YXdfbGVmdCI6MCwic3BuYV9zcGVlZCI6MTAsInh3YXlfc2xpZGVyIjozLCJkZWxheV9zd2l0Y2giOlsiSG9sZCB0aWNrcyJdLCJzcG5hMiI6MCwiZm9yY2VfbGMiOnRydWUsIm9mc193YXlfMSI6MiwiYmRfdHlwZSI6IkFkdmFuY2VkIiwiYm9keXlhdyI6IkppdHRlciIsImJydXRlX21vZGUiOiJEZWNyZWFzZSIsInlhd19hbW91bnQiOjE4MCwic3BuYV9zcGVlZDIiOjEwLCJ3YXlzIjo5LCJ5YXdfcmlnaHQiOjAsImFkYXB0aXZlX2Rlc3luYyI6WyJBZGFwdGl2ZSBEZXN5bmMiXSwiZW5hYmxlZCI6dHJ1ZSwieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJTcGluIiwicGl0Y2hfc3BlZWQiOjEyLCJob2xkX3RpY2tzIjowLCJvZnNfd2F5c18yIjpbMTYsMzUsMjIsMCwwXSwiZGVsYXlfZm9yY2UiOmZhbHNlLCJib2R5X2xlZnQiOjE4MCwiZGVsYXkiOjEsIm9mc193YXlzX2RlbGF5XzEiOjIsInlhd2ppdHRlciI6MCwicGl0Y2hfbW9kZTEiOi0xMCwibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjowLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6WyJKaXR0ZXIiXSwicmFuZG9tX2RlbGF5IjowLCJkdXJhdGlvbl9icnV0ZSI6MzIsInNwbmEiOjAsInlhd19kZWYiOiJKaXR0ZXIiLCJib2R5X3R5cGUiOiJSYW5kb20iLCJ3YXlfZGVsIjpbNiw1LDQsNiw1LDQsMyw0LDMsMV0sIm9mc18yIjowLCJvZnNfd2F5XzIiOjIsImRlZl9zcGluX3NwZWVkIjoyMCwiYm9keV9zdGF0aWMiOjAsInN3aXRjaCI6dHJ1ZSwicmFuYTIiOjAsIm9mc18xIjowLCJkZWZfZW4iOnRydWUsImRlbGF5X21ldGhvZCI6IkRlZmF1bHQifSx7InBpdGNoX3N0YXRpYyI6ODksImJvZHlfcmlnaHQiOjE0LCJvZnNfd2F5c18xIjpbLTE2LC0zLDAsMCwwXSwib2ZzX3RwXzEiOiJEZWZhdWx0IiwiZGVsYXlfZmx1YyI6NCwicmFuYV9zd2l0Y2giOnRydWUsIm9mZnNldCI6MjEsInBpdGNoX3Nsb3dfZGVmIjoxMCwieWF3X2ppdHRlciI6Ik9mZiIsIm9mc190cF8yIjoiRGVmYXVsdCIsInBpdGNoX2ppdHRlcl9zcGVlZCI6MTQsInNwbmFfc3dpdGNoIjpmYWxzZSwiZGVmX2VuIjp0cnVlLCJ5YXdfbGVmdCI6MCwic3BuYV9zcGVlZCI6MTAsImJkX3R5cGUiOiJBZHZhbmNlZCIsImRlbGF5X3N3aXRjaCI6WyJGbHVjdHVhdGUiXSwic3BuYTIiOjAsImZvcmNlX2xjIjp0cnVlLCJvZnNfd2F5XzEiOjIsInJhbmEyIjoxNSwiYm9keXlhdyI6IkppdHRlciIsImJydXRlX21vZGUiOiJEZWNyZWFzZSIsImFkYXB0aXZlX2Rlc3luYyI6WyJEZWxheSBPZmYiXSwic3BuYV9zcGVlZDIiOjEwLCJlbmFibGVkIjp0cnVlLCJib2R5X3R5cGUiOiJGbHVjdHVhdGUiLCJ5YXdfYW1vdW50IjozNjAsIndheXMiOjgsInh3YXlfaml0dGVyIjowLCJwaXRjaF90eXBlIjoiSml0dGVyIiwicGl0Y2hfc3BlZWQiOjMzLCJob2xkX3RpY2tzIjo5LCJvZnNfd2F5c18yIjpbMzAsMjcsMCwwLDBdLCJkZWxheV9mb3JjZSI6dHJ1ZSwiYm9keV9sZWZ0IjoxODAsImRlbGF5Ijo2LCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOjAsInBpdGNoX21vZGUxIjotODksIm1haW4iOiJEZWZlbnNpdmUiLCJwaXRjaF9tb2RlMiI6ODksInJhbmEiOjI4LCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6e30sInJhbmRvbV9kZWxheSI6MCwiZHVyYXRpb25fYnJ1dGUiOjUzLCJzcG5hIjowLCJ5YXdfZGVmIjoiU3BpbiIsInlhd19yaWdodCI6MCwid2F5X2RlbCI6WzYsNSw3LDgsNyw4LDUsOCwyLDFdLCJvZnNfMiI6MjUsIm9mc193YXlfMiI6MiwiZGVmX3NwaW5fc3BlZWQiOjUwLCJib2R5X3N0YXRpYyI6NCwic3dpdGNoIjp0cnVlLCJ4d2F5X3NsaWRlciI6Mywib2ZzXzEiOi0xMSwiZGVmX2ppdHRlcl9zcGVlZCI6MiwiZGVsYXlfbWV0aG9kIjoiRGVmYXVsdCJ9LHsicGl0Y2hfc3RhdGljIjowLCJib2R5X3JpZ2h0IjoxODAsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJyYW5hX3N3aXRjaCI6ZmFsc2UsIm9mZnNldCI6LTMsInBpdGNoX3Nsb3dfZGVmIjowLCJ5YXdfaml0dGVyIjoiT2ZmIiwib2ZzX3RwXzIiOiJEZWZhdWx0IiwicGl0Y2hfaml0dGVyX3NwZWVkIjoyLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9lbiI6dHJ1ZSwieWF3X2xlZnQiOjAsInNwbmFfc3BlZWQiOjEwLCJyYW5hMiI6MCwiZGVsYXlfc3dpdGNoIjp7fSwic3BuYTIiOjAsImZvcmNlX2xjIjp0cnVlLCJvZnNfd2F5XzEiOjIsInh3YXlfc2xpZGVyIjozLCJib2R5eWF3IjoiSml0dGVyIiwiYnJ1dGVfbW9kZSI6IkFkYXB0aXZlIiwiYWRhcHRpdmVfZGVzeW5jIjpbIkFkYXB0aXZlIERlc3luYyIsIkRlbGF5IE9mZiJdLCJzcG5hX3NwZWVkMiI6MTAsImVuYWJsZWQiOnRydWUsImJvZHlfdHlwZSI6IlJhbmRvbSIsInlhd19hbW91bnQiOjE4MCwid2F5cyI6MywieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJTcGluIiwicGl0Y2hfc3BlZWQiOjE1LCJob2xkX3RpY2tzIjowLCJvZnNfd2F5c18yIjpbMCwwLDAsMCwwXSwiZGVsYXlfZm9yY2UiOmZhbHNlLCJib2R5X2xlZnQiOi03MywiZGVsYXkiOjEsIm9mc193YXlzX2RlbGF5XzEiOjIsInlhd2ppdHRlciI6MCwicGl0Y2hfbW9kZTEiOi0xMSwibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjoxMiwicmFuYSI6MCwib2ZzX3dheXNfZGVsYXlfMiI6MiwieWF3X21vZGUiOnt9LCJyYW5kb21fZGVsYXkiOjAsImR1cmF0aW9uX2JydXRlIjo0Mywic3BuYSI6MCwieWF3X2RlZiI6IkppdHRlciIsInlhd19yaWdodCI6MCwid2F5X2RlbCI6WzEsMSwxLDEsMSwxLDEsMSwxLDFdLCJvZnNfMiI6MzYsIm9mc193YXlfMiI6MiwiZGVmX3NwaW5fc3BlZWQiOjIwLCJib2R5X3N0YXRpYyI6MCwic3dpdGNoIjp0cnVlLCJiZF90eXBlIjoiQWR2YW5jZWQiLCJvZnNfMSI6LTksImRlZl9qaXR0ZXJfc3BlZWQiOjIsImRlbGF5X21ldGhvZCI6IkRlZmF1bHQifSx7InBpdGNoX3N0YXRpYyI6LTcyLCJib2R5X3JpZ2h0Ijo5OSwib2ZzX3dheXNfMSI6WzAsMCwwLDAsMF0sIm9mc190cF8xIjoiRGVmYXVsdCIsImRlbGF5X2ZsdWMiOjEsInJhbmFfc3dpdGNoIjpmYWxzZSwib2Zmc2V0Ijo5LCJwaXRjaF9zbG93X2RlZiI6MCwieWF3X2ppdHRlciI6Ik9mZiIsIm9mc190cF8yIjoiRGVmYXVsdCIsInBpdGNoX2ppdHRlcl9zcGVlZCI6Miwic3BuYV9zd2l0Y2giOmZhbHNlLCJkZWZfZW4iOnRydWUsInlhd19sZWZ0IjowLCJzcG5hX3NwZWVkIjoxMCwicmFuYTIiOjAsImRlbGF5X3N3aXRjaCI6e30sInNwbmEyIjowLCJmb3JjZV9sYyI6dHJ1ZSwib2ZzX3dheV8xIjoyLCJ4d2F5X3NsaWRlciI6MywiYm9keXlhdyI6IkppdHRlciIsImJydXRlX21vZGUiOiJJbmNyZWFzZSIsImFkYXB0aXZlX2Rlc3luYyI6WyJEZWxheSBPZmYiXSwic3BuYV9zcGVlZDIiOjEwLCJlbmFibGVkIjp0cnVlLCJib2R5X3R5cGUiOiJTcGluIiwieWF3X2Ftb3VudCI6MzYwLCJ3YXlzIjozLCJ4d2F5X2ppdHRlciI6MCwicGl0Y2hfdHlwZSI6IlN0YXRpYyIsInBpdGNoX3NwZWVkIjoyMCwiaG9sZF90aWNrcyI6MCwib2ZzX3dheXNfMiI6WzAsMCwwLDAsMF0sImRlbGF5X2ZvcmNlIjp0cnVlLCJib2R5X2xlZnQiOjM2LCJkZWxheSI6Mywib2ZzX3dheXNfZGVsYXlfMSI6MiwieWF3aml0dGVyIjowLCJwaXRjaF9tb2RlMSI6MCwibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjowLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6e30sInJhbmRvbV9kZWxheSI6MCwiZHVyYXRpb25fYnJ1dGUiOjQ2LCJzcG5hIjowLCJ5YXdfZGVmIjoiU3BpbiIsInlhd19yaWdodCI6MCwid2F5X2RlbCI6WzEsMSwxLDEsMSwxLDEsMSwxLDFdLCJvZnNfMiI6NDAsIm9mc193YXlfMiI6MiwiZGVmX3NwaW5fc3BlZWQiOjI5LCJib2R5X3N0YXRpYyI6MTQsInN3aXRjaCI6dHJ1ZSwiYmRfdHlwZSI6IkFkdmFuY2VkIiwib2ZzXzEiOjcsImRlZl9qaXR0ZXJfc3BlZWQiOjIsImRlbGF5X21ldGhvZCI6IkRlZmF1bHQifSx7InBpdGNoX3N0YXRpYyI6MCwiYm9keV9yaWdodCI6ODIsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJyYW5hX3N3aXRjaCI6ZmFsc2UsIm9mZnNldCI6MCwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJDZW50ZXIiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsInNwbmFfc3dpdGNoIjpmYWxzZSwiZGVmX2VuIjp0cnVlLCJ5YXdfbGVmdCI6MCwic3BuYV9zcGVlZCI6MTAsInJhbmEyIjowLCJkZWxheV9zd2l0Y2giOnt9LCJzcG5hMiI6MCwiZm9yY2VfbGMiOmZhbHNlLCJvZnNfd2F5XzEiOjIsInh3YXlfc2xpZGVyIjozLCJib2R5eWF3IjoiSml0dGVyIiwiYnJ1dGVfbW9kZSI6IkFkYXB0aXZlIiwiYWRhcHRpdmVfZGVzeW5jIjp7fSwic3BuYV9zcGVlZDIiOjEwLCJlbmFibGVkIjp0cnVlLCJib2R5X3R5cGUiOiJEeW5hbWljIiwieWF3X2Ftb3VudCI6OTAsIndheXMiOjMsInh3YXlfaml0dGVyIjowLCJwaXRjaF90eXBlIjoiT2ZmIiwicGl0Y2hfc3BlZWQiOjIwLCJob2xkX3RpY2tzIjowLCJvZnNfd2F5c18yIjpbMCwwLDAsMCwwXSwiZGVsYXlfZm9yY2UiOmZhbHNlLCJib2R5X2xlZnQiOi0yOCwiZGVsYXkiOjEsIm9mc193YXlzX2RlbGF5XzEiOjIsInlhd2ppdHRlciI6LTMyLCJwaXRjaF9tb2RlMSI6MCwibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjowLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6WyJKaXR0ZXIiXSwicmFuZG9tX2RlbGF5IjowLCJkdXJhdGlvbl9icnV0ZSI6MzUsInNwbmEiOjAsInlhd19kZWYiOiJTdGF0aWNbRlNdIiwieWF3X3JpZ2h0IjowLCJ3YXlfZGVsIjpbMSwxLDEsMSwxLDEsMSwxLDEsMV0sIm9mc18yIjowLCJvZnNfd2F5XzIiOjIsImRlZl9zcGluX3NwZWVkIjoyMCwiYm9keV9zdGF0aWMiOjAsInN3aXRjaCI6ZmFsc2UsImJkX3R5cGUiOiJBZHZhbmNlZCIsIm9mc18xIjowLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJEZWZhdWx0In0seyJwaXRjaF9zdGF0aWMiOjAsImJvZHlfcmlnaHQiOjAsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJyYW5hX3N3aXRjaCI6ZmFsc2UsIm9mZnNldCI6MCwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJPZmYiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsInNwbmFfc3dpdGNoIjpmYWxzZSwiZGVmX2VuIjpmYWxzZSwieWF3X2xlZnQiOjAsInNwbmFfc3BlZWQiOjEwLCJyYW5hMiI6MCwiZGVsYXlfc3dpdGNoIjp7fSwic3BuYTIiOjAsImZvcmNlX2xjIjpmYWxzZSwib2ZzX3dheV8xIjoyLCJ4d2F5X3NsaWRlciI6MywiYm9keXlhdyI6Ik9mZiIsImJydXRlX21vZGUiOiJEaXNhYmxlZCIsImFkYXB0aXZlX2Rlc3luYyI6e30sInNwbmFfc3BlZWQyIjoxMCwiZW5hYmxlZCI6ZmFsc2UsImJvZHlfdHlwZSI6IkRlZmF1bHQiLCJ5YXdfYW1vdW50IjowLCJ3YXlzIjozLCJ4d2F5X2ppdHRlciI6MCwicGl0Y2hfdHlwZSI6Ik9mZiIsInBpdGNoX3NwZWVkIjoyMCwiaG9sZF90aWNrcyI6MCwib2ZzX3dheXNfMiI6WzAsMCwwLDAsMF0sImRlbGF5X2ZvcmNlIjpmYWxzZSwiYm9keV9sZWZ0IjowLCJkZWxheSI6MSwib2ZzX3dheXNfZGVsYXlfMSI6MiwieWF3aml0dGVyIjowLCJwaXRjaF9tb2RlMSI6MCwibWFpbiI6IllhdyIsInBpdGNoX21vZGUyIjowLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6e30sInJhbmRvbV9kZWxheSI6MCwiZHVyYXRpb25fYnJ1dGUiOjAsInNwbmEiOjAsInlhd19kZWYiOiJPZmYiLCJ5YXdfcmlnaHQiOjAsIndheV9kZWwiOlsxLDEsMSwxLDEsMSwxLDEsMSwxXSwib2ZzXzIiOjAsIm9mc193YXlfMiI6MiwiZGVmX3NwaW5fc3BlZWQiOjIwLCJib2R5X3N0YXRpYyI6MCwic3dpdGNoIjpmYWxzZSwiYmRfdHlwZSI6IkdhbWVzZW5zZSIsIm9mc18xIjowLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJEZWZhdWx0In1dfSwiaGl0Y2hhbmNlIjpbeyJvdnJfaGl0IjowLCJvdnJfYWlyX2hpdCI6MzEsImhvdCI6WzEsMCwifiJdfSx7Im92cl9oaXQiOjAsIm92cl9haXJfaGl0IjoyMywiaG90IjpbMiw4OCwifiJdfSx7Im92cl9oaXQiOjIzLCJvdnJfYWlyX2hpdCI6MzcsImhvdCI6WzIsODgsIn4iXX0seyJvdnJfaGl0IjozNSwib3ZyX2Fpcl9oaXQiOjQ1LCJob3QiOlsyLDg4LCJ+Il19LHsib3ZyX2hpdCI6MzksIm92cl9haXJfaGl0IjowLCJob3QiOlsyLDg4LCJ+Il19LHsib3ZyX2hpdCI6NDUsIm92cl9haXJfaGl0IjowLCJob3QiOlsyLDg4LCJ+Il19XSwiYWltdG9vbHMiOlt7Im11bHRpX2hpZ2giOjIzLCJkZWxheV9hZnRlcl9taXMiOjAsImJvZHlfaHAiOjgwLCJkZWxheV9sb3ciOjAsImRlbGF5X2xvd2VyX3RoYW5fWCI6MCwibXVsdGlfbGV0aGFsIjoyMywiZGVsYXlfbGV0aCI6MCwiZGVsYXlfbWlzc2VzIjoyLCJtdWx0aV9ocF90aGFuX3giOjIzLCJoaXRzY2FuX21pc3NlcyI6MiwiaGl0Y2hhbmNlX21pc3NlcyI6MiwiaGl0Y2hhbmNlX2xldGhhbCI6MCwic2FmZV9ocCI6ODAsImJvZHlfbWlzc2VzIjoyLCJoaXRzY2FuX2hpZ2giOjMsIm9wdGlvbnMiOiJBaW1ib3QiLCJtdWx0aV9hZnRlcl9taXNzIjoyMywiaGl0c2Nhbl9sb3ciOjIsIm11bHRpIjoiTG93ZXIgdGhhbiB5b3UiLCJoaXRzY2FuIjoiTG93ZXIgdGhhbiB5b3UiLCJkZWxheSI6IkhpZ2hlciB0aGFuIHlvdSIsImhpdGNoYW5jZV9oaWdoIjowLCJzYWZlX21pc3NlcyI6MiwiaGl0c2Nhbl9sb3dlcl90aGFuX1giOjAsIm11bHRpX2xvdyI6MjMsImhpdGNoYW5jZV9hZnRlcl9taXNzIjowLCJkZWxheV9oaWdoIjowLCJoaXRzY2FuX2FmdGVyX21pcyI6MCwiaGl0c2Nhbl9ocCI6ODAsIm11bHRpX2hwIjo4MCwiaGl0Y2hhbmNlX2hwX3RoYW5feCI6MCwiaGl0c2Nhbl9sZXRoIjoyLCJib2R5X3ByZWZlciI6WyJ+Il0sInNhZmVfcHJlZmVyIjpbIn4iXSwiaGl0Y2hhbmNlX2xvdyI6NjEsImhpdGNoYW5jZSI6Ikxvd2VyIHRoYW4geW91IiwiZGVsYXlfaHAiOjgwLCJoaXRjaGFuY2VfaHAiOjgwLCJtdWx0aV9taXNzZXMiOjJ9LHsibXVsdGlfaGlnaCI6NjQsImRlbGF5X2FmdGVyX21pcyI6MCwiYm9keV9ocCI6ODAsImRlbGF5X2xvdyI6MCwiZGVsYXlfbG93ZXJfdGhhbl9YIjowLCJtdWx0aV9sZXRoYWwiOjIzLCJkZWxheV9sZXRoIjowLCJkZWxheV9taXNzZXMiOjIsIm11bHRpX2hwX3RoYW5feCI6MjMsImhpdHNjYW5fbWlzc2VzIjoyLCJoaXRjaGFuY2VfbWlzc2VzIjoyLCJoaXRjaGFuY2VfbGV0aGFsIjowLCJzYWZlX2hwIjo4MCwiYm9keV9taXNzZXMiOjIsImhpdHNjYW5faGlnaCI6NCwib3B0aW9ucyI6IkFpbWJvdCIsIm11bHRpX2FmdGVyX21pc3MiOjIzLCJoaXRzY2FuX2xvdyI6MywibXVsdGkiOiJMb3dlciB0aGFuIHlvdSIsImhpdHNjYW4iOiJMb3dlciB0aGFuIHlvdSIsImRlbGF5IjoiSGlnaGVyIHRoYW4geW91IiwiaGl0Y2hhbmNlX2hpZ2giOjAsInNhZmVfbWlzc2VzIjoyLCJoaXRzY2FuX2xvd2VyX3RoYW5fWCI6MCwibXVsdGlfbG93Ijo1MywiaGl0Y2hhbmNlX2FmdGVyX21pc3MiOjAsImRlbGF5X2hpZ2giOjAsImhpdHNjYW5fYWZ0ZXJfbWlzIjowLCJoaXRzY2FuX2hwIjo4MCwibXVsdGlfaHAiOjgwLCJoaXRjaGFuY2VfaHBfdGhhbl94IjowLCJoaXRzY2FuX2xldGgiOjAsImJvZHlfcHJlZmVyIjpbIn4iXSwic2FmZV9wcmVmZXIiOlsiQWZ0ZXIgWCBNaXNzZXMiLCJ+Il0sImhpdGNoYW5jZV9sb3ciOjAsImhpdGNoYW5jZSI6IkhpZ2hlciB0aGFuIHlvdSIsImRlbGF5X2hwIjo4MCwiaGl0Y2hhbmNlX2hwIjo4MCwibXVsdGlfbWlzc2VzIjoyfSx7Im11bHRpX2hpZ2giOjc3LCJkZWxheV9hZnRlcl9taXMiOjAsImJvZHlfaHAiOjgwLCJkZWxheV9sb3ciOjAsImRlbGF5X2xvd2VyX3RoYW5fWCI6MCwibXVsdGlfbGV0aGFsIjoyMywiZGVsYXlfbGV0aCI6MCwiZGVsYXlfbWlzc2VzIjoyLCJtdWx0aV9ocF90aGFuX3giOjIzLCJoaXRzY2FuX21pc3NlcyI6MiwiaGl0Y2hhbmNlX21pc3NlcyI6MiwiaGl0Y2hhbmNlX2xldGhhbCI6MCwic2FmZV9ocCI6ODAsImJvZHlfbWlzc2VzIjoyLCJoaXRzY2FuX2hpZ2giOjQsIm9wdGlvbnMiOiJBaW1ib3QiLCJtdWx0aV9hZnRlcl9taXNzIjoyMywiaGl0c2Nhbl9sb3ciOjMsIm11bHRpIjoiSGlnaGVyIHRoYW4geW91IiwiaGl0c2NhbiI6IkhpZ2hlciB0aGFuIHlvdSIsImRlbGF5IjoiTG93ZXIgdGhhbiB5b3UiLCJoaXRjaGFuY2VfaGlnaCI6MCwic2FmZV9taXNzZXMiOjMsImhpdHNjYW5fbG93ZXJfdGhhbl9YIjowLCJtdWx0aV9sb3ciOjU5LCJoaXRjaGFuY2VfYWZ0ZXJfbWlzcyI6MCwiZGVsYXlfaGlnaCI6MCwiaGl0c2Nhbl9hZnRlcl9taXMiOjAsImhpdHNjYW5faHAiOjgwLCJtdWx0aV9ocCI6ODAsImhpdGNoYW5jZV9ocF90aGFuX3giOjAsImhpdHNjYW5fbGV0aCI6MCwiYm9keV9wcmVmZXIiOlsifiJdLCJzYWZlX3ByZWZlciI6WyJIaWdoZXIgdGhhbiB5b3UiLCJBZnRlciBYIE1pc3NlcyIsIn4iXSwiaGl0Y2hhbmNlX2xvdyI6NjEsImhpdGNoYW5jZSI6IkhpZ2hlciB0aGFuIHlvdSIsImRlbGF5X2hwIjo4MCwiaGl0Y2hhbmNlX2hwIjo4MCwibXVsdGlfbWlzc2VzIjowfSx7Im11bHRpX2hpZ2giOjc3LCJkZWxheV9hZnRlcl9taXMiOjEsImJvZHlfaHAiOjgwLCJkZWxheV9sb3ciOjAsImRlbGF5X2xvd2VyX3RoYW5fWCI6MCwibXVsdGlfbGV0aGFsIjoyMywiZGVsYXlfbGV0aCI6MCwiZGVsYXlfbWlzc2VzIjozLCJtdWx0aV9ocF90aGFuX3giOjIzLCJoaXRzY2FuX21pc3NlcyI6MiwiaGl0Y2hhbmNlX21pc3NlcyI6MiwiaGl0Y2hhbmNlX2xldGhhbCI6MCwic2FmZV9ocCI6ODAsImJvZHlfbWlzc2VzIjoyLCJoaXRzY2FuX2hpZ2giOjIsIm9wdGlvbnMiOiJBaW1ib3QiLCJtdWx0aV9hZnRlcl9taXNzIjoyMywiaGl0c2Nhbl9sb3ciOjAsIm11bHRpIjoiSGlnaGVyIHRoYW4geW91IiwiaGl0c2NhbiI6IkhpZ2hlciB0aGFuIHlvdSIsImRlbGF5IjoiTG93ZXIgdGhhbiB5b3UiLCJoaXRjaGFuY2VfaGlnaCI6MCwic2FmZV9taXNzZXMiOjMsImhpdHNjYW5fbG93ZXJfdGhhbl9YIjowLCJtdWx0aV9sb3ciOjIzLCJoaXRjaGFuY2VfYWZ0ZXJfbWlzcyI6MCwiZGVsYXlfaGlnaCI6MSwiaGl0c2Nhbl9hZnRlcl9taXMiOjAsImhpdHNjYW5faHAiOjgwLCJtdWx0aV9ocCI6ODAsImhpdGNoYW5jZV9ocF90aGFuX3giOjAsImhpdHNjYW5fbGV0aCI6MCwiYm9keV9wcmVmZXIiOlsifiJdLCJzYWZlX3ByZWZlciI6WyJMZXRoYWwiLCJBZnRlciBYIE1pc3NlcyIsIn4iXSwiaGl0Y2hhbmNlX2xvdyI6MCwiaGl0Y2hhbmNlIjoiSGlnaGVyIHRoYW4geW91IiwiZGVsYXlfaHAiOjgwLCJoaXRjaGFuY2VfaHAiOjgwLCJtdWx0aV9taXNzZXMiOjB9LHsibXVsdGlfaGlnaCI6MjMsImRlbGF5X2FmdGVyX21pcyI6MCwiYm9keV9ocCI6ODAsImRlbGF5X2xvdyI6MCwiZGVsYXlfbG93ZXJfdGhhbl9YIjowLCJtdWx0aV9sZXRoYWwiOjIzLCJkZWxheV9sZXRoIjowLCJkZWxheV9taXNzZXMiOjIsIm11bHRpX2hwX3RoYW5feCI6MjMsImhpdHNjYW5fbWlzc2VzIjoyLCJoaXRjaGFuY2VfbWlzc2VzIjoyLCJoaXRjaGFuY2VfbGV0aGFsIjowLCJzYWZlX2hwIjo4MCwiYm9keV9taXNzZXMiOjIsImhpdHNjYW5faGlnaCI6Mywib3B0aW9ucyI6IkFpbWJvdCIsIm11bHRpX2FmdGVyX21pc3MiOjIzLCJoaXRzY2FuX2xvdyI6MiwibXVsdGkiOiJIaWdoZXIgdGhhbiB5b3UiLCJoaXRzY2FuIjoiSGlnaGVyIHRoYW4geW91IiwiZGVsYXkiOiJIaWdoZXIgdGhhbiB5b3UiLCJoaXRjaGFuY2VfaGlnaCI6MCwic2FmZV9taXNzZXMiOjIsImhpdHNjYW5fbG93ZXJfdGhhbl9YIjowLCJtdWx0aV9sb3ciOjIzLCJoaXRjaGFuY2VfYWZ0ZXJfbWlzcyI6MCwiZGVsYXlfaGlnaCI6MCwiaGl0c2Nhbl9hZnRlcl9taXMiOjAsImhpdHNjYW5faHAiOjgwLCJtdWx0aV9ocCI6ODAsImhpdGNoYW5jZV9ocF90aGFuX3giOjAsImhpdHNjYW5fbGV0aCI6MCwiYm9keV9wcmVmZXIiOlsifiJdLCJzYWZlX3ByZWZlciI6WyJIaWdoZXIgdGhhbiB5b3UiLCJMb3dlciB0aGFuIHlvdSIsIn4iXSwiaGl0Y2hhbmNlX2xvdyI6MCwiaGl0Y2hhbmNlIjoiSGlnaGVyIHRoYW4geW91IiwiZGVsYXlfaHAiOjgwLCJoaXRjaGFuY2VfaHAiOjgwLCJtdWx0aV9taXNzZXMiOjJ9LHsibXVsdGlfaGlnaCI6ODEsImRlbGF5X2FmdGVyX21pcyI6MCwiYm9keV9ocCI6ODAsImRlbGF5X2xvdyI6MCwiZGVsYXlfbG93ZXJfdGhhbl9YIjowLCJtdWx0aV9sZXRoYWwiOjIzLCJkZWxheV9sZXRoIjowLCJkZWxheV9taXNzZXMiOjIsIm11bHRpX2hwX3RoYW5feCI6MjMsImhpdHNjYW5fbWlzc2VzIjoyLCJoaXRjaGFuY2VfbWlzc2VzIjoyLCJoaXRjaGFuY2VfbGV0aGFsIjowLCJzYWZlX2hwIjo4MCwiYm9keV9taXNzZXMiOjIsImhpdHNjYW5faGlnaCI6Mywib3B0aW9ucyI6IkFpbWJvdCIsIm11bHRpX2FmdGVyX21pc3MiOjIzLCJoaXRzY2FuX2xvdyI6MiwibXVsdGkiOiJMZXRoYWwiLCJoaXRzY2FuIjoiTGV0aGFsIiwiZGVsYXkiOiJMb3dlciB0aGFuIHlvdSIsImhpdGNoYW5jZV9oaWdoIjowLCJzYWZlX21pc3NlcyI6MSwiaGl0c2Nhbl9sb3dlcl90aGFuX1giOjAsIm11bHRpX2xvdyI6NzAsImhpdGNoYW5jZV9hZnRlcl9taXNzIjowLCJkZWxheV9oaWdoIjowLCJoaXRzY2FuX2FmdGVyX21pcyI6MCwiaGl0c2Nhbl9ocCI6ODAsIm11bHRpX2hwIjo4MCwiaGl0Y2hhbmNlX2hwX3RoYW5feCI6MCwiaGl0c2Nhbl9sZXRoIjowLCJib2R5X3ByZWZlciI6WyJIUCBsb3dlciB0aGFuIFgiLCJ+Il0sInNhZmVfcHJlZmVyIjpbIkFmdGVyIFggTWlzc2VzIiwifiJdLCJoaXRjaGFuY2VfbG93IjowLCJoaXRjaGFuY2UiOiJMb3dlciB0aGFuIHlvdSIsImRlbGF5X2hwIjo4MCwiaGl0Y2hhbmNlX2hwIjo4MCwibXVsdGlfbWlzc2VzIjoyfV0sInNjb3V0Ijp7Imp1bXBzdG9wX2hvdGtleSI6WzEsMTYsIn4iXSwianVtcHN0b3BfZGVsYXkiOmZhbHNlLCJqdW1wc3RvcF9kaXN0YW5jZSI6MzUwfX19",
              }
              ;
            else
              k.cfg_list[1][2] = "eyJkYXRhIjp7Im1lbnUiOnsiZHJhZyI6eyJob3RrZXkiOnsieSI6NTYzLCJ4Ijo0Mjh9LCJjcm9zc2hhaXIiOnsieSI6MTcxfSwic3BlY3RhdG9yIjp7InkiOjM4MCwieCI6Mjg5fSwib3V0cHV0Ijp7InkiOjIwMH0sImZlYXR1cmVfaW5kIjp7InkiOjUwN30sIndhdGVybWFyayI6eyJ5IjowLCJ4IjoxNTk0fSwid3QiOnsieSI6Nzc2LCJ4IjowLCJ3dF90eXBlIjoiRGVmYXVsdCJ9LCJkYW1hZ2UiOnsieSI6NzA2LCJ4IjoxMjg1fSwiZGVmZW5zaXZlIjp7InkiOjQwMCwieCI6OTEyfSwiYXJyb3dzIjp7IngiOjYxfSwidmVsb2NpdHkiOnsieSI6MzQ4LCJ4IjoxMzc5fX0sInZpc3VhbHMiOnsidWlfY29sb3I0IjoiI0IwQURGRkZGIiwidWlfY29sb3IyIjoiI0ZGRkZGRkZGIiwiY3JfY29sb3IzIjoiI0JDRkZCN0M5IiwiZGFtYWdlX2NvbG9yIjoiIzlCQTBDQ0ZGIiwiZGFtYWdlX2luZCI6dHJ1ZSwiY3VzdG9tX2luZF9nc19jb2xvcmNwIjoiI0ZGRkZGRkZGIiwidWlfY29sb3IxIjoiI0ZGRkZGRkZGIiwiY3JfY29sb3JfZ3JhZGllbnQiOiIyeCIsImFycm93c19zY29wZSI6WyJBbHBoYSIsIkxldmVsIiwifiJdLCJjcm9zc2hhaXIiOnRydWUsImN1c3RvbV9pbmRfZ3NfYmFjayI6MjUsInY0X21vZGUiOlsiQXJyb3dzIiwiRGVzeW5jIiwifiJdLCJjdXN0b21faW5kX2dzX3JlY3QxIjoxNSwiaG90a2V5X2l0ZW0iOlsiRG91YmxlIHRhcCIsIk9uIHNob3QgYW50aS1haW0iLCJPdmVycmlkZSBkYW1hZ2UiLCJTYWZlIHBvaW50IiwiRm9yY2UgYmFpbSIsIkR1Y2sgcGVlayBhc3Npc3QiLCJKdW1wIHNjb3V0IiwiRWRnZSB5YXciLCJRdWljayBwZWVrIGFzc2lzdCIsIlBpbmcgc3Bpa2UiLCJFZGdlIGp1bXAiLCJ+Il0sImFycm93c190eXBlIjoiVjQiLCJjcl9jb2xvcjEiOiIjOUE5QTlBRjUiLCJ1aV9jb2xvcjMiOiIjRkZGRkZGRkYiLCJkYW1hZ2Vfc2VsZWN0IjoiQm9sZCIsImN1c3RvbV9pbmRfZ3MiOnRydWUsImN1c3RvbV9pbmRfZ3NfcmVjdCI6NCwiY3JfY29sb3IyIjoiIzlBOUVGRkY1IiwiY3VzdG9tX2luZF9nc19zaXplIjoxMiwia2liaXRfbWFya2VyIjpbIn4iXSwid2F0ZXJfbWFpbiI6WyJXYXRlciIsIkJ1aWxkIiwiTmFtZSIsIlBpbmciLCJUaW1lIiwifiJdLCJraWJpdF9taXNzIjpmYWxzZSwidWlfY29sb3I1IjoiI0ZGRkZGRkZGIiwiY3VzdG9tX2luZF9nc19pY29uIjpmYWxzZSwiY3JfZGVmYXVsdF9jb2xvciI6IiM4RUZGNzFBRCIsImtpYml0X2NvbG9yMiI6IiM5Nzk0OTQzQyIsImFycm93cyI6dHJ1ZSwicGFub3JhbWFfYm94IjpbIkRhc2hib2FyZCBJY29uIiwiU2NvcmVib2FyZCBJY29uIiwiRGlzYWJsZSBibHVyIiwifiJdLCJjcl9jb2xvcl90eXBlIjoiR3JhZGllbnQiLCJjcm9zc2hhaXJfc2VsZWN0IjpbIkdsb3cgbW9kdWxlIiwiU3RhdGUiLCJEb3VibGUgdGFwIiwiT25zaG90IGFudGktYWltIiwiQm9keSBhaW0iLCJTYWZlIHBvaW50IiwiRHVjayBwZWVrIGFzc2lzdCIsIk1pbmltdW0gZGFtYWdlIG92ZXJyaWRlIiwiRnJlZXN0YW5kaW5nIiwifiJdLCJ1aV9jb2xvciI6Ik11bHRpLWNvbG9yIiwidHJhY2VyX2VuIjp0cnVlLCJ1aV9kZWZhdWx0X2NvbG9yIjoiIzg0QUJGRkZGIiwidWlfbWFpbiI6WyJWZWxvY2l0eSIsIn4iXSwibWVudV9zZWxlY3Rpb24iOiJNYWluIiwia2liaXRfY29sb3IiOiIjOTc5NDk0M0MiLCJkYW1hZ2VfYW5pbSI6dHJ1ZSwiZ2xvYmFsaXplX2RwaSI6dHJ1ZSwiYXJyb3dzX2NvbG9yIjoiIzAwMDAwMDhCIiwicmVjZW50X2NvbG9yIjoiIzkzOTRCMkZGIiwiY3JfY29sb3Jfc3BlZWQiOjEsImN1c3RvbV9pbmRfZ3NfY29sb3IiOmZhbHNlfSwiaW5mb3JtYXRpb24iOnsibGlzdCI6MiwiY29sb3IyIjoiIzVBNUE1QUZGIiwiY29sb3JfdHlwZSI6IkdyYWRpZW50IiwiY29sb3IxIjoiI0U4OTY5NkZGIiwiZGVmYXVsdF9jb2xvciI6IiNGRkZGRkZGRiIsImNvbG9yMyI6IiNGRkZGRkZGRiIsImNvbG9yX3NwZWVkIjoyLCJjb2xvcl9ncmFkaWVudCI6IjJ4IiwiY29sb3IiOiJTa2VldCJ9LCJtYWluIjoi7oSPIEluZm9ybWF0aW9uIiwicmFnZWJvdCI6eyJlc3BfY29sb3IiOiIjRkZGRkZGRkYiLCJhaV9ob3RrZXkiOlsxLDE4LCJ+Il0sIm1hZ2ljX2hpdGJveCI6WyJIZWFkIiwifiJdLCJyZXNvbHZlciI6dHJ1ZSwiYWlfcmlza19tb2RlIjoiQmFsYW5jZWQiLCJoaXRyYXRlIjpbIn4iXSwiYXV0b3N0b3AiOiJIZWxwZXIiLCJhdXRvX3RwX2hvdCI6WzIsMCwifiJdLCJlbl9mb3JjZXNob3RfaHQiOlswLDAsIn4iXSwiYWlfaGl0Ym94IjpbIkhlYWQiLCJTdG9tYWNoIiwiQXJtcyIsIkZlZXQiLCJ+Il0sIm1hZ2ljX2tleSI6WzIsMjAsIn4iXSwibm9zY29wZV9oaXQiOjQzLCJjb25kIjpbIn4iXSwiaGl0Y2hhbmNlX2ZvcmNlX3Nob3QiOi0xLCJub3Njb3BlX2Rpc3QiOjIwLCJhdXRvX3RwX29wdCI6WyJ+Il0sImVzcF9mb250IjoiU21hbGwiLCJ0YXJnZXQiOmZhbHNlLCJhaV9kbSI6MTMsIm5vc2NvcGVfd3AiOlsiQXV0byIsIn4iXSwid2VhcG9uIjpbIn4iXSwiYXV0b190cF9kZWxheSI6MCwiYXV0b190cF93cCI6WyJ+Il0sIm1haW5fY29tYm9ib3giOiJTY291dCIsImFpIjp0cnVlLCJhaV9kZWxheSI6MTMsImFpX3Zpc3VhbCI6dHJ1ZSwiZm9yY2Vfc2hvdF93ZWFwb24iOlsiUmV2b2x2ZXIiLCJBV1AiLCJ+Il0sIm1haW5fc3dpdGNoIjpmYWxzZSwiZW5fZm9yY2VzaG90Ijp0cnVlLCJlc3BfZmxhZ3MiOmZhbHNlLCJhaV93ZWFwb24iOlsiRGVhZ2xlIiwiU2NvdXQiLCJBd3AiLCJ+Il0sImFpX2hpdCI6NjUsImludGVyIjowLCJhdXRvX3RwX2Fpcl9jaGVjayI6ZmFsc2V9LCJtaXNjIjp7ImRyb3BfaG90a2V5IjpbMiw3NCwifiJdLCJkcm9wX25hZGVzIjp0cnVlLCJyOF9yb3VuZCI6dHJ1ZSwiYm9keV9sZWFuX3ZhbHVlIjo3NSwiZmlsdGVyX2NvbnNvbGUiOnRydWUsImFuaW1fZWxlbV9haXIiOjAsInJlbW92ZV9zbGVldmVzIjp0cnVlLCJjbGFudGFnIjpmYWxzZSwiYnV5Ym90X3V0aWxpdHkiOlsiS2V2bGFyIiwiS2V2bGFyXC9IZWxtZXQiLCJIRSBHcmVuYWRlIiwiU21va2UiLCJNb2xvdG92IiwiRGVmdXNlIGtpdCIsIlpldXMiLCJ+Il0sImppdHRlcl9zcGVlZCI6NzUsIm91dHB1dF9vdXRwdXQiOnRydWUsInN0YXRlIjpbIldoaWxlIGluIGFpciIsIkFkanVzdCBib2R5IGxlYW4iLCJ+Il0sInRoaXJkX3BlcnNvbiI6dHJ1ZSwidGhpcmRfcGVyc29uX21hZ2ljIjpmYWxzZSwibV9lbGVtZW50cyI6WyJMZWcgYnJlYWtlciIsIkFkanVzdCBib2R5IGxlYW4iLCJ+Il0sInZpZXdtb2RlbCI6dHJ1ZSwic2NvcGVfY29sb3IiOiIjQjhDNUZCQjMiLCJvcHBvc2l0ZV9oYW5kIjp0cnVlLCJjaGF0X3JldmVhbGVyIjp0cnVlLCJ2UyI6MzYsInNjb3BlX292ZXJsYXkiOnRydWUsInRoaXJkX3BlcnNvbl9zbGlkZXIiOjQxLCJ6UyI6MjAsInhTIjowLCJ5UyI6LTcsInRhYl9hbmltIjoiQW5pbWF0aW9uIGFkZG9ucyIsInNjb3BlX21vZGVfb3ZyIjoiVjIiLCJqaXR0ZXJfdmFsdWUiOjUwLCJjaGF0X3NwYW1tZXJfdHlwZSI6WyJLaWxsIiwifiJdLCJxdWlja3N3aXRjaCI6dHJ1ZSwic2NvcGVfZGlzYWJsZXJzIjpbIn4iXSwic2NvcGVfZ2FwIjoxMiwiYWltYm90X21pc3MiOiIjRkZCMkIyREIiLCJkcm9wX2l0ZW1zIjpbIk1vbG90b3YiLCJIRSBHcmVuYWRlIiwifiJdLCJzY29wZV9zaXplIjo2NSwiYWltYm90X29uIjpbIkhpdCIsIk1pc3MiLCJBbm90aGVyIiwifiJdLCJzY29wZV90aGlja25lc3MiOjEsImFzcGVjdF9yYXRpbyI6dHJ1ZSwiY2hhdF9zcGFtbWVyIjp0cnVlLCJvdXRwdXRfbG9nIjoiT3V0cHV0IiwiYW5pbV9haXIiOiJTdGF0aWMiLCJnYW1lX2NoZWNrIjp0cnVlLCJhaW1ib3RfaGl0IjoiI0IyQkJGRkRCIiwiZ2FtZV9saXN0IjpbIkZpeCBjaGFtcyBjb2xvciIsIkRpc2FibGUgZHluYW1pYyBsaWdodGluZyIsIkRpc2FibGUgZHluYW1pYyBzaGFkb3dzIiwiRGlzYWJsZSByYWdkb2xscyIsIkRpc2FibGUgZXllIGdsb3NzIiwiRGlzYWJsZSBibG9vbSIsIlJlZHVjZSBicmVha2FibGUgb2JqZWN0cyIsIn4iXSwiYWltYm90X29uMSI6WyJ+Il0sInNjb3BlX2FuaW1hdGlvbiI6WyJBbHBoYSIsIk92ZXJsYXkiLCJ+Il0sInByZWZpeF9zY3JlZW4iOmZhbHNlLCJhbmltX3dhbGsiOiJBZHZhbmNlZCBKaXR0ZXIiLCJ6b29tIjp0cnVlLCJvdXRwdXRfeCI6NCwiYnV5Ym90X3NlY29uZGFyeSI6IkRlYWdsZVwvUjgiLCJvdXRwdXRfZm9udCI6IkJvbGQiLCJtZW51Ijoi7oamIE1pc2MiLCJvdXRwdXRfeSI6MTAsImJsdWV0b290aCI6dHJ1ZSwic3BlZWRlYXJ0aCI6NSwiYXNwZWN0X3JhdGlvX3NsaWRlciI6MTI1LCJ6b29tX2FuaW0iOnRydWUsInpvb21fZm92IjoxMCwic2NvcGVfcG9zaXRpb24iOiJEZWZhdWx0IiwiYnV5Ym90X3ByaW1hcnkiOiJBV1AiLCJidXlib3QiOnRydWUsIm91dHB1dF9hbmltIjp0cnVlLCJmYXN0X2xhZGRlciI6dHJ1ZSwidmlld2luc2MiOnRydWV9LCJhbnRpYWltIjp7InBpdGNoX2ppdHRlcl9zcGVlZF9mbCI6MiwiZnJlZXN0YW5kaW5nX2Rpc2FibGVycyI6WyJXYWxraW5nIiwiQ3JvdWNoaW5nIiwiQWVyb2JpYyIsIk1hbnVhbHMiLCJ+Il0sImZha2VfbGltaXQiOjE1LCJtYW51YWxzX2ZvcndhcmQiOlsxLDAsIn4iXSwibWFudWFsc19kaXNhYmxlcnMiOlsifiJdLCJwaXRjaF9tb2RlMl9mbCI6MCwieWF3X2RpcmVjdGlvbiI6WyJGcmVlc3RhbmRpbmciLCJ+Il0sImNvbmRpdGlvbiI6IkFlcm9iaWMrIiwibWFudWFsc19sZWZ0IjpbMSwwLCJ+Il0sImF2b2lkIjozNTAsInNhZmVfaGVhZCI6Ik9mZmVuc2l2ZSIsIm1hbnVhbHNfcmlnaHQiOlsxLDAsIn4iXSwicGl0Y2hfbW9kZTFfZmwiOjAsImZyZWVzdGFuZGluZ19ob3RrZXkiOlsxLDE4LCJ+Il0sImZha2VfYW1vdW50IjoiRmx1Y3R1YXRlIiwiZmVhdHVyZXMiOlsiQXZvaWQgQmFja3N0YWIiLCJFLUJvbWIgRml4IiwifiJdLCJmbF9ob3QiOlsxLDAsIn4iXSwicGl0Y2hfc3BlZWRfZmwiOjIwLCJwaXRjaF9zbG93X2RlZl9mbCI6MCwiZWRnZV95YXciOlsxLDAsIn4iXSwibWFudWFsc19yZXNldCI6WzEsMCwifiJdLCJmYWtlX3ZhcmlhbmNlIjoyNSwic2VsZWN0aW9uIjoi7oqvIEJ1aWxkZXIiLCJwaXRjaF90eXBlX2ZsIjoiT2ZmIiwicGl0Y2hfc3RhdGljX2ZsIjowLCJoaWdoX2Rpc3RhbmNlX29wdGlvbnMiOlsifiJdLCJzaWRlX3N3aXRjaCI6IkNUIiwiZmFrZWVuYWJsZWQiOnRydWUsInNhZmUiOlsifiJdfX0sInNpZGVzX2RhdGEiOnsiVCI6W3sicGl0Y2hfc3RhdGljIjowLCJib2R5X3JpZ2h0IjowLCJvZnNfd2F5c18xIjpbMCwwLDAsMCwwXSwib2ZzX3RwXzEiOiJEZWZhdWx0IiwiZGVsYXlfZmx1YyI6MSwib2Zmc2V0IjowLCJwaXRjaF9zcGVlZCI6MjAsInBpdGNoX3Nsb3dfZGVmIjowLCJ5YXdfaml0dGVyIjoiT2ZmIiwib2ZzX3RwXzIiOiJEZWZhdWx0IiwiZGVmX2VuIjpmYWxzZSwic3BuYV9zd2l0Y2giOmZhbHNlLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJvZnNfMSI6MCwic3BuYV9zcGVlZCI6MTAsInh3YXlfc2xpZGVyIjozLCJkZWxheV9zd2l0Y2giOnt9LCJzcG5hMiI6MCwic3dpdGNoIjpmYWxzZSwiYm9keV9zdGF0aWMiOjAsInlhd19hbW91bnQiOjAsIm9mc193YXlfMiI6MiwiYnJ1dGVfbW9kZSI6IkRpc2FibGVkIiwib2ZzXzIiOjAsInNwbmFfc3BlZWQyIjoxMCwiZW5hYmxlZCI6ZmFsc2UsInlhd19yaWdodCI6MCwiYmRfdHlwZSI6IkdhbWVzZW5zZSIsImJvZHlfdHlwZSI6IkRlZmF1bHQiLCJ4d2F5X2ppdHRlciI6MCwicGl0Y2hfdHlwZSI6Ik9mZiIsInJhbmFfc3dpdGNoIjpmYWxzZSwic3BuYSI6MCwib2ZzX3dheXNfMiI6WzAsMCwwLDAsMF0sImRlbGF5X2ZvcmNlIjpmYWxzZSwicmFuZG9tX2RlbGF5IjowLCJwaXRjaF9tb2RlMSI6MCwib2ZzX3dheXNfZGVsYXlfMSI6MiwieWF3aml0dGVyIjowLCJkZWxheSI6MSwibWFpbiI6IllhdyIsInBpdGNoX21vZGUyIjowLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6e30sImJvZHlfbGVmdCI6MCwiZHVyYXRpb25fYnJ1dGUiOjAsImhvbGRfdGlja3MiOjAsInlhd19kZWYiOiJPZmYiLCJ3YXlzIjozLCJ3YXlfZGVsIjpbMSwxLDEsMSwxLDEsMSwxLDEsMV0sImFkYXB0aXZlX2Rlc3luYyI6e30sImJvZHl5YXciOiJPZmYiLCJkZWZfc3Bpbl9zcGVlZCI6MjAsIm9mc193YXlfMSI6MiwiZm9yY2VfbGMiOmZhbHNlLCJyYW5hMiI6MCwieWF3X2xlZnQiOjAsInBpdGNoX2ppdHRlcl9zcGVlZCI6MiwiZGVsYXlfbWV0aG9kIjoiRGVmYXVsdCJ9LHsicGl0Y2hfc3RhdGljIjo4OSwiYm9keV9yaWdodCI6MzIsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJvZmZzZXQiOjEsInBpdGNoX3NwZWVkIjoyMCwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJPZmYiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9lbiI6dHJ1ZSwib2ZzXzEiOjQsInNwbmFfc3BlZWQiOjEwLCJiZF90eXBlIjoiQWR2YW5jZWQiLCJkZWxheV9zd2l0Y2giOnt9LCJzcG5hMiI6MCwic3dpdGNoIjp0cnVlLCJib2R5X3N0YXRpYyI6MCwiYWRhcHRpdmVfZGVzeW5jIjpbIkFkYXB0aXZlIERlc3luYyIsIkRlbGF5IE9mZiJdLCJvZnNfd2F5XzIiOjIsImJydXRlX21vZGUiOiJBZGFwdGl2ZSIsIm9mc18yIjozMiwic3BuYV9zcGVlZDIiOjEwLCJ3YXlzIjozLCJib2R5X3R5cGUiOiJTcGluIiwicmFuYTIiOjAsInlhd19yaWdodCI6MCwieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJTdGF0aWMiLCJyYW5hX3N3aXRjaCI6ZmFsc2UsInNwbmEiOjAsIm9mc193YXlzXzIiOlswLDAsMCwwLDBdLCJkZWxheV9mb3JjZSI6ZmFsc2UsInJhbmRvbV9kZWxheSI6MCwicGl0Y2hfbW9kZTEiOjAsIm9mc193YXlzX2RlbGF5XzEiOjIsInlhd2ppdHRlciI6MCwiZGVsYXkiOjEsIm1haW4iOiJEZWZlbnNpdmUiLCJwaXRjaF9tb2RlMiI6MCwicmFuYSI6MCwib2ZzX3dheXNfZGVsYXlfMiI6MiwieWF3X21vZGUiOnt9LCJib2R5X2xlZnQiOjE0NSwiZHVyYXRpb25fYnJ1dGUiOjQ3LCJob2xkX3RpY2tzIjowLCJ5YXdfZGVmIjoiUmFuZG9tIiwiZW5hYmxlZCI6dHJ1ZSwid2F5X2RlbCI6WzEsMSwxLDEsMSwxLDEsMSwxLDFdLCJ5YXdfYW1vdW50IjozNjAsImJvZHl5YXciOiJKaXR0ZXIiLCJkZWZfc3Bpbl9zcGVlZCI6NTAsIm9mc193YXlfMSI6MiwiZm9yY2VfbGMiOnRydWUsInh3YXlfc2xpZGVyIjozLCJ5YXdfbGVmdCI6MCwicGl0Y2hfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJEZWZhdWx0In0seyJwaXRjaF9zdGF0aWMiOjAsImJvZHlfcmlnaHQiOjU3LCJvZnNfd2F5c18xIjpbMCwwLDAsMCwwXSwib2ZzX3RwXzEiOiJEZWZhdWx0IiwiZGVsYXlfZmx1YyI6MSwib2Zmc2V0IjoxMCwicGl0Y2hfc3BlZWQiOjIwLCJwaXRjaF9zbG93X2RlZiI6MTAsInlhd19qaXR0ZXIiOiJDZW50ZXIiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9lbiI6dHJ1ZSwib2ZzXzEiOjAsInNwbmFfc3BlZWQiOjEwLCJiZF90eXBlIjoiQWR2YW5jZWQiLCJkZWxheV9zd2l0Y2giOlsiRGlzYWJsZSBvbiBGYWtlbGFncyJdLCJzcG5hMiI6MCwic3dpdGNoIjpmYWxzZSwiYm9keV9zdGF0aWMiOjAsImFkYXB0aXZlX2Rlc3luYyI6e30sIm9mc193YXlfMiI6MiwiYnJ1dGVfbW9kZSI6IkFkYXB0aXZlIiwib2ZzXzIiOjAsInNwbmFfc3BlZWQyIjoxMCwid2F5cyI6NiwiYm9keV90eXBlIjoiUmFuZG9tIiwicmFuYTIiOjAsInlhd19yaWdodCI6MCwieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJSYW5kb20iLCJyYW5hX3N3aXRjaCI6ZmFsc2UsInNwbmEiOjAsIm9mc193YXlzXzIiOlswLDAsMCwwLDBdLCJkZWxheV9mb3JjZSI6dHJ1ZSwicmFuZG9tX2RlbGF5IjowLCJwaXRjaF9tb2RlMSI6LTg5LCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOi0zOSwiZGVsYXkiOjEsIm1haW4iOiJEZWZlbnNpdmUiLCJwaXRjaF9tb2RlMiI6ODksInJhbmEiOjAsIm9mc193YXlzX2RlbGF5XzIiOjIsInlhd19tb2RlIjpbIkppdHRlciJdLCJib2R5X2xlZnQiOi0xNCwiZHVyYXRpb25fYnJ1dGUiOjcwLCJob2xkX3RpY2tzIjowLCJ5YXdfZGVmIjoiUmFuZG9tIiwiZW5hYmxlZCI6dHJ1ZSwid2F5X2RlbCI6WzQsNiwyLDMsNyw2LDEsOCwxLDNdLCJ5YXdfYW1vdW50IjozNjAsImJvZHl5YXciOiJKaXR0ZXIiLCJkZWZfc3Bpbl9zcGVlZCI6MjAsIm9mc193YXlfMSI6MiwiZm9yY2VfbGMiOnRydWUsInh3YXlfc2xpZGVyIjozLCJ5YXdfbGVmdCI6MCwicGl0Y2hfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJXYXlzIn0seyJwaXRjaF9zdGF0aWMiOjAsImJvZHlfcmlnaHQiOjE4MCwib2ZzX3dheXNfMSI6WzAsMCwwLDAsMF0sIm9mc190cF8xIjoiRGVmYXVsdCIsImRlbGF5X2ZsdWMiOjUsIm9mZnNldCI6MTYsInBpdGNoX3NwZWVkIjo1MCwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJDZW50ZXIiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9lbiI6dHJ1ZSwib2ZzXzEiOi0xNSwic3BuYV9zcGVlZCI6MTAsImJkX3R5cGUiOiJBZHZhbmNlZCIsImRlbGF5X3N3aXRjaCI6WyJGbHVjdHVhdGUiXSwic3BuYTIiOjAsInN3aXRjaCI6dHJ1ZSwiYm9keV9zdGF0aWMiOjAsImFkYXB0aXZlX2Rlc3luYyI6e30sIm9mc193YXlfMiI6MiwiYnJ1dGVfbW9kZSI6IkFkYXB0aXZlIiwib2ZzXzIiOjI1LCJzcG5hX3NwZWVkMiI6MTAsIndheXMiOjUsImJvZHlfdHlwZSI6IkR5bmFtaWMiLCJyYW5hMiI6MCwieWF3X3JpZ2h0IjowLCJ4d2F5X2ppdHRlciI6MCwicGl0Y2hfdHlwZSI6IlNwaW4iLCJyYW5hX3N3aXRjaCI6ZmFsc2UsInNwbmEiOjAsIm9mc193YXlzXzIiOls1NCw0MiwwLDAsMF0sImRlbGF5X2ZvcmNlIjpmYWxzZSwicmFuZG9tX2RlbGF5IjowLCJwaXRjaF9tb2RlMSI6LTg5LCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOjAsImRlbGF5IjoxLCJtYWluIjoiRGVmZW5zaXZlIiwicGl0Y2hfbW9kZTIiOjg5LCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6WyJKaXR0ZXIiXSwiYm9keV9sZWZ0IjoxMCwiZHVyYXRpb25fYnJ1dGUiOjQ4LCJob2xkX3RpY2tzIjowLCJ5YXdfZGVmIjoiU3BpbiIsImVuYWJsZWQiOnRydWUsIndheV9kZWwiOls0LDMsNCwzLDQsMSwxLDEsMSwxXSwieWF3X2Ftb3VudCI6MzYwLCJib2R5eWF3IjoiSml0dGVyIiwiZGVmX3NwaW5fc3BlZWQiOjUwLCJvZnNfd2F5XzEiOjIsImZvcmNlX2xjIjpmYWxzZSwieHdheV9zbGlkZXIiOjMsInlhd19sZWZ0IjowLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsImRlbGF5X21ldGhvZCI6IldheXMifSx7InBpdGNoX3N0YXRpYyI6MCwiYm9keV9yaWdodCI6LTE4MCwib2ZzX3dheXNfMSI6WzAsMCwwLDAsMF0sIm9mc190cF8xIjoiRGVmYXVsdCIsImRlbGF5X2ZsdWMiOjEsIm9mZnNldCI6NSwicGl0Y2hfc3BlZWQiOjEyLCJwaXRjaF9zbG93X2RlZiI6MCwieWF3X2ppdHRlciI6IkNlbnRlciIsIm9mc190cF8yIjoiRGVmYXVsdCIsImRlZl9lbiI6dHJ1ZSwic3BuYV9zd2l0Y2giOmZhbHNlLCJkZWZfaml0dGVyX3NwZWVkIjo4LCJvZnNfMSI6MCwic3BuYV9zcGVlZCI6MTAsInJhbmEyIjowLCJkZWxheV9zd2l0Y2giOlsiSG9sZCB0aWNrcyJdLCJzcG5hMiI6MCwic3dpdGNoIjp0cnVlLCJib2R5X3N0YXRpYyI6MCwieWF3X2Ftb3VudCI6MTgwLCJvZnNfd2F5XzIiOjIsImJydXRlX21vZGUiOiJEZWNyZWFzZSIsIm9mc18yIjowLCJzcG5hX3NwZWVkMiI6MTAsImVuYWJsZWQiOnRydWUsInlhd19yaWdodCI6MCwieHdheV9zbGlkZXIiOjMsImJvZHlfdHlwZSI6IlJhbmRvbSIsInh3YXlfaml0dGVyIjowLCJwaXRjaF90eXBlIjoiU3BpbiIsInJhbmFfc3dpdGNoIjpmYWxzZSwic3BuYSI6MCwib2ZzX3dheXNfMiI6WzE2LDM1LDIyLDAsMF0sImRlbGF5X2ZvcmNlIjpmYWxzZSwicmFuZG9tX2RlbGF5IjowLCJwaXRjaF9tb2RlMSI6LTEwLCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOjAsImRlbGF5IjoxLCJtYWluIjoiRGVmZW5zaXZlIiwicGl0Y2hfbW9kZTIiOjAsInJhbmEiOjAsIm9mc193YXlzX2RlbGF5XzIiOjIsInlhd19tb2RlIjpbIkppdHRlciJdLCJib2R5X2xlZnQiOjE4MCwiZHVyYXRpb25fYnJ1dGUiOjMyLCJob2xkX3RpY2tzIjowLCJ5YXdfZGVmIjoiSml0dGVyIiwid2F5cyI6OSwid2F5X2RlbCI6WzYsNSw0LDYsNSw0LDMsNCwzLDFdLCJhZGFwdGl2ZV9kZXN5bmMiOlsiQWRhcHRpdmUgRGVzeW5jIl0sImJvZHl5YXciOiJKaXR0ZXIiLCJkZWZfc3Bpbl9zcGVlZCI6MjAsIm9mc193YXlfMSI6MiwiZm9yY2VfbGMiOnRydWUsImJkX3R5cGUiOiJBZHZhbmNlZCIsInlhd19sZWZ0IjowLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsImRlbGF5X21ldGhvZCI6IkRlZmF1bHQifSx7InBpdGNoX3N0YXRpYyI6ODksImJvZHlfcmlnaHQiOjE0LCJvZnNfd2F5c18xIjpbLTE2LC0zLDAsMCwwXSwib2ZzX3RwXzEiOiJEZWZhdWx0IiwiZGVsYXlfZmx1YyI6NCwib2Zmc2V0IjoyMSwicGl0Y2hfc3BlZWQiOjMzLCJwaXRjaF9zbG93X2RlZiI6MTAsInlhd19qaXR0ZXIiOiJPZmYiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9lbiI6dHJ1ZSwib2ZzXzEiOi0xMSwic3BuYV9zcGVlZCI6MTAsInh3YXlfc2xpZGVyIjozLCJkZWxheV9zd2l0Y2giOlsiRmx1Y3R1YXRlIl0sInNwbmEyIjowLCJzd2l0Y2giOnRydWUsImJvZHlfc3RhdGljIjo0LCJhZGFwdGl2ZV9kZXN5bmMiOlsiRGVsYXkgT2ZmIl0sIm9mc193YXlfMiI6MiwiYnJ1dGVfbW9kZSI6IkRlY3JlYXNlIiwib2ZzXzIiOjI1LCJzcG5hX3NwZWVkMiI6MTAsIndheXMiOjgsImJvZHlfdHlwZSI6IkZsdWN0dWF0ZSIsImJkX3R5cGUiOiJBZHZhbmNlZCIsInlhd19yaWdodCI6MCwieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJKaXR0ZXIiLCJyYW5hX3N3aXRjaCI6dHJ1ZSwic3BuYSI6MCwib2ZzX3dheXNfMiI6WzMwLDI3LDAsMCwwXSwiZGVsYXlfZm9yY2UiOnRydWUsInJhbmRvbV9kZWxheSI6MCwicGl0Y2hfbW9kZTEiOi04OSwib2ZzX3dheXNfZGVsYXlfMSI6MiwieWF3aml0dGVyIjowLCJkZWxheSI6NiwibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjo4OSwicmFuYSI6MjgsIm9mc193YXlzX2RlbGF5XzIiOjIsInlhd19tb2RlIjp7fSwiYm9keV9sZWZ0IjoxODAsImR1cmF0aW9uX2JydXRlIjo1MywiaG9sZF90aWNrcyI6OSwieWF3X2RlZiI6IlNwaW4iLCJlbmFibGVkIjp0cnVlLCJ3YXlfZGVsIjpbNiw1LDcsOCw3LDgsNSw4LDIsMV0sInlhd19hbW91bnQiOjM2MCwiYm9keXlhdyI6IkppdHRlciIsImRlZl9zcGluX3NwZWVkIjo1MCwib2ZzX3dheV8xIjoyLCJmb3JjZV9sYyI6dHJ1ZSwicmFuYTIiOjE1LCJ5YXdfbGVmdCI6MCwicGl0Y2hfaml0dGVyX3NwZWVkIjoxNCwiZGVsYXlfbWV0aG9kIjoiRGVmYXVsdCJ9LHsicGl0Y2hfc3RhdGljIjowLCJib2R5X3JpZ2h0IjoxODAsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJvZmZzZXQiOi0zLCJwaXRjaF9zcGVlZCI6MTUsInBpdGNoX3Nsb3dfZGVmIjowLCJ5YXdfaml0dGVyIjoiT2ZmIiwib2ZzX3RwXzIiOiJEZWZhdWx0IiwiZGVmX2ppdHRlcl9zcGVlZCI6Miwic3BuYV9zd2l0Y2giOmZhbHNlLCJkZWZfZW4iOnRydWUsIm9mc18xIjotOSwic3BuYV9zcGVlZCI6MTAsImJkX3R5cGUiOiJBZHZhbmNlZCIsImRlbGF5X3N3aXRjaCI6e30sInNwbmEyIjowLCJzd2l0Y2giOnRydWUsImJvZHlfc3RhdGljIjowLCJhZGFwdGl2ZV9kZXN5bmMiOlsiQWRhcHRpdmUgRGVzeW5jIiwiRGVsYXkgT2ZmIl0sIm9mc193YXlfMiI6MiwiYnJ1dGVfbW9kZSI6IkFkYXB0aXZlIiwib2ZzXzIiOjM2LCJzcG5hX3NwZWVkMiI6MTAsIndheXMiOjMsImJvZHlfdHlwZSI6IlJhbmRvbSIsInJhbmEyIjowLCJ5YXdfcmlnaHQiOjAsInh3YXlfaml0dGVyIjowLCJwaXRjaF90eXBlIjoiU3BpbiIsInJhbmFfc3dpdGNoIjpmYWxzZSwic3BuYSI6MCwib2ZzX3dheXNfMiI6WzAsMCwwLDAsMF0sImRlbGF5X2ZvcmNlIjpmYWxzZSwicmFuZG9tX2RlbGF5IjowLCJwaXRjaF9tb2RlMSI6LTExLCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOjAsImRlbGF5IjoxLCJtYWluIjoiRGVmZW5zaXZlIiwicGl0Y2hfbW9kZTIiOjEyLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6e30sImJvZHlfbGVmdCI6LTczLCJkdXJhdGlvbl9icnV0ZSI6NDMsImhvbGRfdGlja3MiOjAsInlhd19kZWYiOiJKaXR0ZXIiLCJlbmFibGVkIjp0cnVlLCJ3YXlfZGVsIjpbMSwxLDEsMSwxLDEsMSwxLDEsMV0sInlhd19hbW91bnQiOjE4MCwiYm9keXlhdyI6IkppdHRlciIsImRlZl9zcGluX3NwZWVkIjoyMCwib2ZzX3dheV8xIjoyLCJmb3JjZV9sYyI6dHJ1ZSwieHdheV9zbGlkZXIiOjMsInlhd19sZWZ0IjowLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsImRlbGF5X21ldGhvZCI6IkRlZmF1bHQifSx7InBpdGNoX3N0YXRpYyI6LTcyLCJib2R5X3JpZ2h0Ijo5OSwib2ZzX3dheXNfMSI6WzAsMCwwLDAsMF0sIm9mc190cF8xIjoiRGVmYXVsdCIsImRlbGF5X2ZsdWMiOjEsIm9mZnNldCI6OSwicGl0Y2hfc3BlZWQiOjIwLCJwaXRjaF9zbG93X2RlZiI6MCwieWF3X2ppdHRlciI6Ik9mZiIsIm9mc190cF8yIjoiRGVmYXVsdCIsImRlZl9qaXR0ZXJfc3BlZWQiOjIsInNwbmFfc3dpdGNoIjpmYWxzZSwiZGVmX2VuIjp0cnVlLCJvZnNfMSI6Nywic3BuYV9zcGVlZCI6MTAsImJkX3R5cGUiOiJBZHZhbmNlZCIsImRlbGF5X3N3aXRjaCI6e30sInNwbmEyIjowLCJzd2l0Y2giOnRydWUsImJvZHlfc3RhdGljIjoxNCwiYWRhcHRpdmVfZGVzeW5jIjpbIkRlbGF5IE9mZiJdLCJvZnNfd2F5XzIiOjIsImJydXRlX21vZGUiOiJJbmNyZWFzZSIsIm9mc18yIjo0MCwic3BuYV9zcGVlZDIiOjEwLCJ3YXlzIjozLCJib2R5X3R5cGUiOiJTcGluIiwicmFuYTIiOjAsInlhd19yaWdodCI6MCwieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJTdGF0aWMiLCJyYW5hX3N3aXRjaCI6ZmFsc2UsInNwbmEiOjAsIm9mc193YXlzXzIiOlswLDAsMCwwLDBdLCJkZWxheV9mb3JjZSI6dHJ1ZSwicmFuZG9tX2RlbGF5IjowLCJwaXRjaF9tb2RlMSI6MCwib2ZzX3dheXNfZGVsYXlfMSI6MiwieWF3aml0dGVyIjowLCJkZWxheSI6MywibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjowLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6e30sImJvZHlfbGVmdCI6MzYsImR1cmF0aW9uX2JydXRlIjo0NiwiaG9sZF90aWNrcyI6MCwieWF3X2RlZiI6IlNwaW4iLCJlbmFibGVkIjp0cnVlLCJ3YXlfZGVsIjpbMSwxLDEsMSwxLDEsMSwxLDEsMV0sInlhd19hbW91bnQiOjM2MCwiYm9keXlhdyI6IkppdHRlciIsImRlZl9zcGluX3NwZWVkIjoyOSwib2ZzX3dheV8xIjoyLCJmb3JjZV9sYyI6dHJ1ZSwieHdheV9zbGlkZXIiOjMsInlhd19sZWZ0IjowLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsImRlbGF5X21ldGhvZCI6IkRlZmF1bHQifSx7InBpdGNoX3N0YXRpYyI6MCwiYm9keV9yaWdodCI6ODIsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJvZmZzZXQiOjAsInBpdGNoX3NwZWVkIjoyMCwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJDZW50ZXIiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9lbiI6dHJ1ZSwib2ZzXzEiOjAsInNwbmFfc3BlZWQiOjEwLCJiZF90eXBlIjoiQWR2YW5jZWQiLCJkZWxheV9zd2l0Y2giOnt9LCJzcG5hMiI6MCwic3dpdGNoIjpmYWxzZSwiYm9keV9zdGF0aWMiOjAsImFkYXB0aXZlX2Rlc3luYyI6e30sIm9mc193YXlfMiI6MiwiYnJ1dGVfbW9kZSI6IkFkYXB0aXZlIiwib2ZzXzIiOjAsInNwbmFfc3BlZWQyIjoxMCwid2F5cyI6MywiYm9keV90eXBlIjoiRHluYW1pYyIsInJhbmEyIjowLCJ5YXdfcmlnaHQiOjAsInh3YXlfaml0dGVyIjowLCJwaXRjaF90eXBlIjoiT2ZmIiwicmFuYV9zd2l0Y2giOmZhbHNlLCJzcG5hIjowLCJvZnNfd2F5c18yIjpbMCwwLDAsMCwwXSwiZGVsYXlfZm9yY2UiOmZhbHNlLCJyYW5kb21fZGVsYXkiOjAsInBpdGNoX21vZGUxIjowLCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOi0zMiwiZGVsYXkiOjEsIm1haW4iOiJEZWZlbnNpdmUiLCJwaXRjaF9tb2RlMiI6MCwicmFuYSI6MCwib2ZzX3dheXNfZGVsYXlfMiI6MiwieWF3X21vZGUiOlsiSml0dGVyIl0sImJvZHlfbGVmdCI6LTI4LCJkdXJhdGlvbl9icnV0ZSI6MzUsImhvbGRfdGlja3MiOjAsInlhd19kZWYiOiJTdGF0aWNbRlNdIiwiZW5hYmxlZCI6dHJ1ZSwid2F5X2RlbCI6WzEsMSwxLDEsMSwxLDEsMSwxLDFdLCJ5YXdfYW1vdW50Ijo5MCwiYm9keXlhdyI6IkppdHRlciIsImRlZl9zcGluX3NwZWVkIjoyMCwib2ZzX3dheV8xIjoyLCJmb3JjZV9sYyI6ZmFsc2UsInh3YXlfc2xpZGVyIjozLCJ5YXdfbGVmdCI6MCwicGl0Y2hfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJEZWZhdWx0In0seyJwaXRjaF9zdGF0aWMiOjAsImJvZHlfcmlnaHQiOjAsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJvZmZzZXQiOjAsInBpdGNoX3NwZWVkIjoyMCwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJPZmYiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJkZWZfZW4iOmZhbHNlLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9qaXR0ZXJfc3BlZWQiOjIsIm9mc18xIjowLCJzcG5hX3NwZWVkIjoxMCwieHdheV9zbGlkZXIiOjMsImRlbGF5X3N3aXRjaCI6e30sInNwbmEyIjowLCJzd2l0Y2giOmZhbHNlLCJib2R5X3N0YXRpYyI6MCwieWF3X2Ftb3VudCI6MCwib2ZzX3dheV8yIjoyLCJicnV0ZV9tb2RlIjoiRGlzYWJsZWQiLCJvZnNfMiI6MCwic3BuYV9zcGVlZDIiOjEwLCJlbmFibGVkIjpmYWxzZSwieWF3X3JpZ2h0IjowLCJiZF90eXBlIjoiR2FtZXNlbnNlIiwiYm9keV90eXBlIjoiRGVmYXVsdCIsInh3YXlfaml0dGVyIjowLCJwaXRjaF90eXBlIjoiT2ZmIiwicmFuYV9zd2l0Y2giOmZhbHNlLCJzcG5hIjowLCJvZnNfd2F5c18yIjpbMCwwLDAsMCwwXSwiZGVsYXlfZm9yY2UiOmZhbHNlLCJyYW5kb21fZGVsYXkiOjAsInBpdGNoX21vZGUxIjowLCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOjAsImRlbGF5IjoxLCJtYWluIjoiWWF3IiwicGl0Y2hfbW9kZTIiOjAsInJhbmEiOjAsIm9mc193YXlzX2RlbGF5XzIiOjIsInlhd19tb2RlIjp7fSwiYm9keV9sZWZ0IjowLCJkdXJhdGlvbl9icnV0ZSI6MCwiaG9sZF90aWNrcyI6MCwieWF3X2RlZiI6Ik9mZiIsIndheXMiOjMsIndheV9kZWwiOlsxLDEsMSwxLDEsMSwxLDEsMSwxXSwiYWRhcHRpdmVfZGVzeW5jIjp7fSwiYm9keXlhdyI6Ik9mZiIsImRlZl9zcGluX3NwZWVkIjoyMCwib2ZzX3dheV8xIjoyLCJmb3JjZV9sYyI6ZmFsc2UsInJhbmEyIjowLCJ5YXdfbGVmdCI6MCwicGl0Y2hfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJEZWZhdWx0In1dLCJDVCI6W3sicGl0Y2hfc3RhdGljIjowLCJib2R5X3JpZ2h0IjowLCJvZnNfd2F5c18xIjpbMCwwLDAsMCwwXSwib2ZzX3RwXzEiOiJEZWZhdWx0IiwiZGVsYXlfZmx1YyI6MSwicmFuYV9zd2l0Y2giOmZhbHNlLCJvZmZzZXQiOjAsInBpdGNoX3Nsb3dfZGVmIjowLCJ5YXdfaml0dGVyIjoiT2ZmIiwib2ZzX3RwXzIiOiJEZWZhdWx0IiwicGl0Y2hfaml0dGVyX3NwZWVkIjoyLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9lbiI6ZmFsc2UsInlhd19sZWZ0IjowLCJzcG5hX3NwZWVkIjoxMCwicmFuYTIiOjAsImRlbGF5X3N3aXRjaCI6e30sInNwbmEyIjowLCJmb3JjZV9sYyI6ZmFsc2UsIm9mc193YXlfMSI6MiwieHdheV9zbGlkZXIiOjMsImJvZHl5YXciOiJPZmYiLCJicnV0ZV9tb2RlIjoiRGlzYWJsZWQiLCJhZGFwdGl2ZV9kZXN5bmMiOnt9LCJzcG5hX3NwZWVkMiI6MTAsImVuYWJsZWQiOmZhbHNlLCJib2R5X3R5cGUiOiJEZWZhdWx0IiwieWF3X2Ftb3VudCI6MCwid2F5cyI6MywieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJPZmYiLCJwaXRjaF9zcGVlZCI6MjAsImhvbGRfdGlja3MiOjAsIm9mc193YXlzXzIiOlswLDAsMCwwLDBdLCJkZWxheV9mb3JjZSI6ZmFsc2UsImJvZHlfbGVmdCI6MCwiZGVsYXkiOjEsIm9mc193YXlzX2RlbGF5XzEiOjIsInlhd2ppdHRlciI6MCwicGl0Y2hfbW9kZTEiOjAsIm1haW4iOiJZYXciLCJwaXRjaF9tb2RlMiI6MCwicmFuYSI6MCwib2ZzX3dheXNfZGVsYXlfMiI6MiwieWF3X21vZGUiOnt9LCJyYW5kb21fZGVsYXkiOjAsImR1cmF0aW9uX2JydXRlIjowLCJzcG5hIjowLCJ5YXdfZGVmIjoiT2ZmIiwieWF3X3JpZ2h0IjowLCJ3YXlfZGVsIjpbMSwxLDEsMSwxLDEsMSwxLDEsMV0sIm9mc18yIjowLCJvZnNfd2F5XzIiOjIsImRlZl9zcGluX3NwZWVkIjoyMCwiYm9keV9zdGF0aWMiOjAsInN3aXRjaCI6ZmFsc2UsImJkX3R5cGUiOiJHYW1lc2Vuc2UiLCJvZnNfMSI6MCwiZGVmX2ppdHRlcl9zcGVlZCI6MiwiZGVsYXlfbWV0aG9kIjoiRGVmYXVsdCJ9LHsicGl0Y2hfc3RhdGljIjo4OSwiYm9keV9yaWdodCI6MzIsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJyYW5hX3N3aXRjaCI6ZmFsc2UsIm9mZnNldCI6MSwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJPZmYiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsInNwbmFfc3dpdGNoIjpmYWxzZSwiZGVmX2VuIjp0cnVlLCJ5YXdfbGVmdCI6MCwic3BuYV9zcGVlZCI6MTAsInJhbmEyIjowLCJkZWxheV9zd2l0Y2giOnt9LCJzcG5hMiI6MCwiZm9yY2VfbGMiOnRydWUsIm9mc193YXlfMSI6MiwieHdheV9zbGlkZXIiOjMsImJvZHl5YXciOiJKaXR0ZXIiLCJicnV0ZV9tb2RlIjoiQWRhcHRpdmUiLCJhZGFwdGl2ZV9kZXN5bmMiOlsiQWRhcHRpdmUgRGVzeW5jIiwiRGVsYXkgT2ZmIl0sInNwbmFfc3BlZWQyIjoxMCwiZW5hYmxlZCI6dHJ1ZSwiYm9keV90eXBlIjoiU3BpbiIsInlhd19hbW91bnQiOjM2MCwid2F5cyI6MywieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJTdGF0aWMiLCJwaXRjaF9zcGVlZCI6MjAsImhvbGRfdGlja3MiOjAsIm9mc193YXlzXzIiOlswLDAsMCwwLDBdLCJkZWxheV9mb3JjZSI6ZmFsc2UsImJvZHlfbGVmdCI6MTQ1LCJkZWxheSI6MSwib2ZzX3dheXNfZGVsYXlfMSI6MiwieWF3aml0dGVyIjowLCJwaXRjaF9tb2RlMSI6MCwibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjowLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6e30sInJhbmRvbV9kZWxheSI6MCwiZHVyYXRpb25fYnJ1dGUiOjQ3LCJzcG5hIjowLCJ5YXdfZGVmIjoiUmFuZG9tIiwieWF3X3JpZ2h0IjowLCJ3YXlfZGVsIjpbMSwxLDEsMSwxLDEsMSwxLDEsMV0sIm9mc18yIjozMiwib2ZzX3dheV8yIjoyLCJkZWZfc3Bpbl9zcGVlZCI6NTAsImJvZHlfc3RhdGljIjowLCJzd2l0Y2giOnRydWUsImJkX3R5cGUiOiJBZHZhbmNlZCIsIm9mc18xIjo0LCJkZWZfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJEZWZhdWx0In0seyJwaXRjaF9zdGF0aWMiOjAsImJvZHlfcmlnaHQiOjU3LCJvZnNfd2F5c18xIjpbMCwwLDAsMCwwXSwib2ZzX3RwXzEiOiJEZWZhdWx0IiwiZGVsYXlfZmx1YyI6MSwicmFuYV9zd2l0Y2giOmZhbHNlLCJvZmZzZXQiOjEwLCJwaXRjaF9zbG93X2RlZiI6MTAsInlhd19qaXR0ZXIiOiJDZW50ZXIiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsInNwbmFfc3dpdGNoIjpmYWxzZSwiZGVmX2VuIjp0cnVlLCJ5YXdfbGVmdCI6MCwic3BuYV9zcGVlZCI6MTAsInJhbmEyIjowLCJkZWxheV9zd2l0Y2giOlsiRGlzYWJsZSBvbiBGYWtlbGFncyJdLCJzcG5hMiI6MCwiZm9yY2VfbGMiOnRydWUsIm9mc193YXlfMSI6MiwieHdheV9zbGlkZXIiOjMsImJvZHl5YXciOiJKaXR0ZXIiLCJicnV0ZV9tb2RlIjoiQWRhcHRpdmUiLCJhZGFwdGl2ZV9kZXN5bmMiOnt9LCJzcG5hX3NwZWVkMiI6MTAsImVuYWJsZWQiOnRydWUsImJvZHlfdHlwZSI6IlJhbmRvbSIsInlhd19hbW91bnQiOjM2MCwid2F5cyI6NiwieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJSYW5kb20iLCJwaXRjaF9zcGVlZCI6MjAsImhvbGRfdGlja3MiOjAsIm9mc193YXlzXzIiOlswLDAsMCwwLDBdLCJkZWxheV9mb3JjZSI6dHJ1ZSwiYm9keV9sZWZ0IjotMTQsImRlbGF5IjoxLCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOi0zOSwicGl0Y2hfbW9kZTEiOi04OSwibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjo4OSwicmFuYSI6MCwib2ZzX3dheXNfZGVsYXlfMiI6MiwieWF3X21vZGUiOlsiSml0dGVyIl0sInJhbmRvbV9kZWxheSI6MCwiZHVyYXRpb25fYnJ1dGUiOjcwLCJzcG5hIjowLCJ5YXdfZGVmIjoiUmFuZG9tIiwieWF3X3JpZ2h0IjowLCJ3YXlfZGVsIjpbNCw2LDIsMyw3LDYsMSw4LDEsM10sIm9mc18yIjowLCJvZnNfd2F5XzIiOjIsImRlZl9zcGluX3NwZWVkIjoyMCwiYm9keV9zdGF0aWMiOjAsInN3aXRjaCI6ZmFsc2UsImJkX3R5cGUiOiJBZHZhbmNlZCIsIm9mc18xIjowLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJXYXlzIn0seyJwaXRjaF9zdGF0aWMiOjAsImJvZHlfcmlnaHQiOjE4MCwib2ZzX3dheXNfMSI6WzAsMCwwLDAsMF0sIm9mc190cF8xIjoiRGVmYXVsdCIsImRlbGF5X2ZsdWMiOjUsInJhbmFfc3dpdGNoIjpmYWxzZSwib2Zmc2V0IjoxNiwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJDZW50ZXIiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsInNwbmFfc3dpdGNoIjpmYWxzZSwiZGVmX2VuIjp0cnVlLCJ5YXdfbGVmdCI6MCwic3BuYV9zcGVlZCI6MTAsInJhbmEyIjowLCJkZWxheV9zd2l0Y2giOlsiRmx1Y3R1YXRlIl0sInNwbmEyIjowLCJmb3JjZV9sYyI6ZmFsc2UsIm9mc193YXlfMSI6MiwieHdheV9zbGlkZXIiOjMsImJvZHl5YXciOiJKaXR0ZXIiLCJicnV0ZV9tb2RlIjoiQWRhcHRpdmUiLCJhZGFwdGl2ZV9kZXN5bmMiOnt9LCJzcG5hX3NwZWVkMiI6MTAsImVuYWJsZWQiOnRydWUsImJvZHlfdHlwZSI6IkR5bmFtaWMiLCJ5YXdfYW1vdW50IjozNjAsIndheXMiOjUsInh3YXlfaml0dGVyIjowLCJwaXRjaF90eXBlIjoiU3BpbiIsInBpdGNoX3NwZWVkIjo1MCwiaG9sZF90aWNrcyI6MCwib2ZzX3dheXNfMiI6WzU0LDQyLDAsMCwwXSwiZGVsYXlfZm9yY2UiOmZhbHNlLCJib2R5X2xlZnQiOjEwLCJkZWxheSI6MSwib2ZzX3dheXNfZGVsYXlfMSI6MiwieWF3aml0dGVyIjowLCJwaXRjaF9tb2RlMSI6LTg5LCJtYWluIjoiRGVmZW5zaXZlIiwicGl0Y2hfbW9kZTIiOjg5LCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6WyJKaXR0ZXIiXSwicmFuZG9tX2RlbGF5IjowLCJkdXJhdGlvbl9icnV0ZSI6NDgsInNwbmEiOjAsInlhd19kZWYiOiJTcGluIiwieWF3X3JpZ2h0IjowLCJ3YXlfZGVsIjpbNCwzLDQsMyw0LDEsMSwxLDEsMV0sIm9mc18yIjoyNSwib2ZzX3dheV8yIjoyLCJkZWZfc3Bpbl9zcGVlZCI6NTAsImJvZHlfc3RhdGljIjowLCJzd2l0Y2giOnRydWUsImJkX3R5cGUiOiJBZHZhbmNlZCIsIm9mc18xIjotMTUsImRlZl9qaXR0ZXJfc3BlZWQiOjIsImRlbGF5X21ldGhvZCI6IldheXMifSx7InBpdGNoX3N0YXRpYyI6MCwiYm9keV9yaWdodCI6LTE4MCwib2ZzX3dheXNfMSI6WzAsMCwwLDAsMF0sIm9mc190cF8xIjoiRGVmYXVsdCIsImRlbGF5X2ZsdWMiOjEsInJhbmFfc3dpdGNoIjpmYWxzZSwib2Zmc2V0Ijo1LCJwaXRjaF9zbG93X2RlZiI6MCwieWF3X2ppdHRlciI6IkNlbnRlciIsIm9mc190cF8yIjoiRGVmYXVsdCIsInBpdGNoX2ppdHRlcl9zcGVlZCI6Miwic3BuYV9zd2l0Y2giOmZhbHNlLCJkZWZfaml0dGVyX3NwZWVkIjo4LCJ5YXdfbGVmdCI6MCwic3BuYV9zcGVlZCI6MTAsInh3YXlfc2xpZGVyIjozLCJkZWxheV9zd2l0Y2giOlsiSG9sZCB0aWNrcyJdLCJzcG5hMiI6MCwiZm9yY2VfbGMiOnRydWUsIm9mc193YXlfMSI6MiwiYmRfdHlwZSI6IkFkdmFuY2VkIiwiYm9keXlhdyI6IkppdHRlciIsImJydXRlX21vZGUiOiJEZWNyZWFzZSIsInlhd19hbW91bnQiOjE4MCwic3BuYV9zcGVlZDIiOjEwLCJ3YXlzIjo5LCJ5YXdfcmlnaHQiOjAsImFkYXB0aXZlX2Rlc3luYyI6WyJBZGFwdGl2ZSBEZXN5bmMiXSwiZW5hYmxlZCI6dHJ1ZSwieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJTcGluIiwicGl0Y2hfc3BlZWQiOjEyLCJob2xkX3RpY2tzIjowLCJvZnNfd2F5c18yIjpbMTYsMzUsMjIsMCwwXSwiZGVsYXlfZm9yY2UiOmZhbHNlLCJib2R5X2xlZnQiOjE4MCwiZGVsYXkiOjEsIm9mc193YXlzX2RlbGF5XzEiOjIsInlhd2ppdHRlciI6MCwicGl0Y2hfbW9kZTEiOi0xMCwibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjowLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6WyJKaXR0ZXIiXSwicmFuZG9tX2RlbGF5IjowLCJkdXJhdGlvbl9icnV0ZSI6MzIsInNwbmEiOjAsInlhd19kZWYiOiJKaXR0ZXIiLCJib2R5X3R5cGUiOiJSYW5kb20iLCJ3YXlfZGVsIjpbNiw1LDQsNiw1LDQsMyw0LDMsMV0sIm9mc18yIjowLCJvZnNfd2F5XzIiOjIsImRlZl9zcGluX3NwZWVkIjoyMCwiYm9keV9zdGF0aWMiOjAsInN3aXRjaCI6dHJ1ZSwicmFuYTIiOjAsIm9mc18xIjowLCJkZWZfZW4iOnRydWUsImRlbGF5X21ldGhvZCI6IkRlZmF1bHQifSx7InBpdGNoX3N0YXRpYyI6ODksImJvZHlfcmlnaHQiOjE0LCJvZnNfd2F5c18xIjpbLTE2LC0zLDAsMCwwXSwib2ZzX3RwXzEiOiJEZWZhdWx0IiwiZGVsYXlfZmx1YyI6NCwicmFuYV9zd2l0Y2giOnRydWUsIm9mZnNldCI6MjEsInBpdGNoX3Nsb3dfZGVmIjoxMCwieWF3X2ppdHRlciI6Ik9mZiIsIm9mc190cF8yIjoiRGVmYXVsdCIsInBpdGNoX2ppdHRlcl9zcGVlZCI6MTQsInNwbmFfc3dpdGNoIjpmYWxzZSwiZGVmX2VuIjp0cnVlLCJ5YXdfbGVmdCI6MCwic3BuYV9zcGVlZCI6MTAsImJkX3R5cGUiOiJBZHZhbmNlZCIsImRlbGF5X3N3aXRjaCI6WyJGbHVjdHVhdGUiXSwic3BuYTIiOjAsImZvcmNlX2xjIjp0cnVlLCJvZnNfd2F5XzEiOjIsInJhbmEyIjoxNSwiYm9keXlhdyI6IkppdHRlciIsImJydXRlX21vZGUiOiJEZWNyZWFzZSIsImFkYXB0aXZlX2Rlc3luYyI6WyJEZWxheSBPZmYiXSwic3BuYV9zcGVlZDIiOjEwLCJlbmFibGVkIjp0cnVlLCJib2R5X3R5cGUiOiJGbHVjdHVhdGUiLCJ5YXdfYW1vdW50IjozNjAsIndheXMiOjgsInh3YXlfaml0dGVyIjowLCJwaXRjaF90eXBlIjoiSml0dGVyIiwicGl0Y2hfc3BlZWQiOjMzLCJob2xkX3RpY2tzIjo5LCJvZnNfd2F5c18yIjpbMzAsMjcsMCwwLDBdLCJkZWxheV9mb3JjZSI6dHJ1ZSwiYm9keV9sZWZ0IjoxODAsImRlbGF5Ijo2LCJvZnNfd2F5c19kZWxheV8xIjoyLCJ5YXdqaXR0ZXIiOjAsInBpdGNoX21vZGUxIjotODksIm1haW4iOiJEZWZlbnNpdmUiLCJwaXRjaF9tb2RlMiI6ODksInJhbmEiOjI4LCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6e30sInJhbmRvbV9kZWxheSI6MCwiZHVyYXRpb25fYnJ1dGUiOjUzLCJzcG5hIjowLCJ5YXdfZGVmIjoiU3BpbiIsInlhd19yaWdodCI6MCwid2F5X2RlbCI6WzYsNSw3LDgsNyw4LDUsOCwyLDFdLCJvZnNfMiI6MjUsIm9mc193YXlfMiI6MiwiZGVmX3NwaW5fc3BlZWQiOjUwLCJib2R5X3N0YXRpYyI6NCwic3dpdGNoIjp0cnVlLCJ4d2F5X3NsaWRlciI6Mywib2ZzXzEiOi0xMSwiZGVmX2ppdHRlcl9zcGVlZCI6MiwiZGVsYXlfbWV0aG9kIjoiRGVmYXVsdCJ9LHsicGl0Y2hfc3RhdGljIjowLCJib2R5X3JpZ2h0IjoxODAsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJyYW5hX3N3aXRjaCI6ZmFsc2UsIm9mZnNldCI6LTMsInBpdGNoX3Nsb3dfZGVmIjowLCJ5YXdfaml0dGVyIjoiT2ZmIiwib2ZzX3RwXzIiOiJEZWZhdWx0IiwicGl0Y2hfaml0dGVyX3NwZWVkIjoyLCJzcG5hX3N3aXRjaCI6ZmFsc2UsImRlZl9lbiI6dHJ1ZSwieWF3X2xlZnQiOjAsInNwbmFfc3BlZWQiOjEwLCJyYW5hMiI6MCwiZGVsYXlfc3dpdGNoIjp7fSwic3BuYTIiOjAsImZvcmNlX2xjIjp0cnVlLCJvZnNfd2F5XzEiOjIsInh3YXlfc2xpZGVyIjozLCJib2R5eWF3IjoiSml0dGVyIiwiYnJ1dGVfbW9kZSI6IkFkYXB0aXZlIiwiYWRhcHRpdmVfZGVzeW5jIjpbIkFkYXB0aXZlIERlc3luYyIsIkRlbGF5IE9mZiJdLCJzcG5hX3NwZWVkMiI6MTAsImVuYWJsZWQiOnRydWUsImJvZHlfdHlwZSI6IlJhbmRvbSIsInlhd19hbW91bnQiOjE4MCwid2F5cyI6MywieHdheV9qaXR0ZXIiOjAsInBpdGNoX3R5cGUiOiJTcGluIiwicGl0Y2hfc3BlZWQiOjE1LCJob2xkX3RpY2tzIjowLCJvZnNfd2F5c18yIjpbMCwwLDAsMCwwXSwiZGVsYXlfZm9yY2UiOmZhbHNlLCJib2R5X2xlZnQiOi03MywiZGVsYXkiOjEsIm9mc193YXlzX2RlbGF5XzEiOjIsInlhd2ppdHRlciI6MCwicGl0Y2hfbW9kZTEiOi0xMSwibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjoxMiwicmFuYSI6MCwib2ZzX3dheXNfZGVsYXlfMiI6MiwieWF3X21vZGUiOnt9LCJyYW5kb21fZGVsYXkiOjAsImR1cmF0aW9uX2JydXRlIjo0Mywic3BuYSI6MCwieWF3X2RlZiI6IkppdHRlciIsInlhd19yaWdodCI6MCwid2F5X2RlbCI6WzEsMSwxLDEsMSwxLDEsMSwxLDFdLCJvZnNfMiI6MzYsIm9mc193YXlfMiI6MiwiZGVmX3NwaW5fc3BlZWQiOjIwLCJib2R5X3N0YXRpYyI6MCwic3dpdGNoIjp0cnVlLCJiZF90eXBlIjoiQWR2YW5jZWQiLCJvZnNfMSI6LTksImRlZl9qaXR0ZXJfc3BlZWQiOjIsImRlbGF5X21ldGhvZCI6IkRlZmF1bHQifSx7InBpdGNoX3N0YXRpYyI6LTcyLCJib2R5X3JpZ2h0Ijo5OSwib2ZzX3dheXNfMSI6WzAsMCwwLDAsMF0sIm9mc190cF8xIjoiRGVmYXVsdCIsImRlbGF5X2ZsdWMiOjEsInJhbmFfc3dpdGNoIjpmYWxzZSwib2Zmc2V0Ijo5LCJwaXRjaF9zbG93X2RlZiI6MCwieWF3X2ppdHRlciI6Ik9mZiIsIm9mc190cF8yIjoiRGVmYXVsdCIsInBpdGNoX2ppdHRlcl9zcGVlZCI6Miwic3BuYV9zd2l0Y2giOmZhbHNlLCJkZWZfZW4iOnRydWUsInlhd19sZWZ0IjowLCJzcG5hX3NwZWVkIjoxMCwicmFuYTIiOjAsImRlbGF5X3N3aXRjaCI6e30sInNwbmEyIjowLCJmb3JjZV9sYyI6dHJ1ZSwib2ZzX3dheV8xIjoyLCJ4d2F5X3NsaWRlciI6MywiYm9keXlhdyI6IkppdHRlciIsImJydXRlX21vZGUiOiJJbmNyZWFzZSIsImFkYXB0aXZlX2Rlc3luYyI6WyJEZWxheSBPZmYiXSwic3BuYV9zcGVlZDIiOjEwLCJlbmFibGVkIjp0cnVlLCJib2R5X3R5cGUiOiJTcGluIiwieWF3X2Ftb3VudCI6MzYwLCJ3YXlzIjozLCJ4d2F5X2ppdHRlciI6MCwicGl0Y2hfdHlwZSI6IlN0YXRpYyIsInBpdGNoX3NwZWVkIjoyMCwiaG9sZF90aWNrcyI6MCwib2ZzX3dheXNfMiI6WzAsMCwwLDAsMF0sImRlbGF5X2ZvcmNlIjp0cnVlLCJib2R5X2xlZnQiOjM2LCJkZWxheSI6Mywib2ZzX3dheXNfZGVsYXlfMSI6MiwieWF3aml0dGVyIjowLCJwaXRjaF9tb2RlMSI6MCwibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjowLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6e30sInJhbmRvbV9kZWxheSI6MCwiZHVyYXRpb25fYnJ1dGUiOjQ2LCJzcG5hIjowLCJ5YXdfZGVmIjoiU3BpbiIsInlhd19yaWdodCI6MCwid2F5X2RlbCI6WzEsMSwxLDEsMSwxLDEsMSwxLDFdLCJvZnNfMiI6NDAsIm9mc193YXlfMiI6MiwiZGVmX3NwaW5fc3BlZWQiOjI5LCJib2R5X3N0YXRpYyI6MTQsInN3aXRjaCI6dHJ1ZSwiYmRfdHlwZSI6IkFkdmFuY2VkIiwib2ZzXzEiOjcsImRlZl9qaXR0ZXJfc3BlZWQiOjIsImRlbGF5X21ldGhvZCI6IkRlZmF1bHQifSx7InBpdGNoX3N0YXRpYyI6MCwiYm9keV9yaWdodCI6ODIsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJyYW5hX3N3aXRjaCI6ZmFsc2UsIm9mZnNldCI6MCwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJDZW50ZXIiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsInNwbmFfc3dpdGNoIjpmYWxzZSwiZGVmX2VuIjp0cnVlLCJ5YXdfbGVmdCI6MCwic3BuYV9zcGVlZCI6MTAsInJhbmEyIjowLCJkZWxheV9zd2l0Y2giOnt9LCJzcG5hMiI6MCwiZm9yY2VfbGMiOmZhbHNlLCJvZnNfd2F5XzEiOjIsInh3YXlfc2xpZGVyIjozLCJib2R5eWF3IjoiSml0dGVyIiwiYnJ1dGVfbW9kZSI6IkFkYXB0aXZlIiwiYWRhcHRpdmVfZGVzeW5jIjp7fSwic3BuYV9zcGVlZDIiOjEwLCJlbmFibGVkIjp0cnVlLCJib2R5X3R5cGUiOiJEeW5hbWljIiwieWF3X2Ftb3VudCI6OTAsIndheXMiOjMsInh3YXlfaml0dGVyIjowLCJwaXRjaF90eXBlIjoiT2ZmIiwicGl0Y2hfc3BlZWQiOjIwLCJob2xkX3RpY2tzIjowLCJvZnNfd2F5c18yIjpbMCwwLDAsMCwwXSwiZGVsYXlfZm9yY2UiOmZhbHNlLCJib2R5X2xlZnQiOi0yOCwiZGVsYXkiOjEsIm9mc193YXlzX2RlbGF5XzEiOjIsInlhd2ppdHRlciI6LTMyLCJwaXRjaF9tb2RlMSI6MCwibWFpbiI6IkRlZmVuc2l2ZSIsInBpdGNoX21vZGUyIjowLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6WyJKaXR0ZXIiXSwicmFuZG9tX2RlbGF5IjowLCJkdXJhdGlvbl9icnV0ZSI6MzUsInNwbmEiOjAsInlhd19kZWYiOiJTdGF0aWNbRlNdIiwieWF3X3JpZ2h0IjowLCJ3YXlfZGVsIjpbMSwxLDEsMSwxLDEsMSwxLDEsMV0sIm9mc18yIjowLCJvZnNfd2F5XzIiOjIsImRlZl9zcGluX3NwZWVkIjoyMCwiYm9keV9zdGF0aWMiOjAsInN3aXRjaCI6ZmFsc2UsImJkX3R5cGUiOiJBZHZhbmNlZCIsIm9mc18xIjowLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJEZWZhdWx0In0seyJwaXRjaF9zdGF0aWMiOjAsImJvZHlfcmlnaHQiOjAsIm9mc193YXlzXzEiOlswLDAsMCwwLDBdLCJvZnNfdHBfMSI6IkRlZmF1bHQiLCJkZWxheV9mbHVjIjoxLCJyYW5hX3N3aXRjaCI6ZmFsc2UsIm9mZnNldCI6MCwicGl0Y2hfc2xvd19kZWYiOjAsInlhd19qaXR0ZXIiOiJPZmYiLCJvZnNfdHBfMiI6IkRlZmF1bHQiLCJwaXRjaF9qaXR0ZXJfc3BlZWQiOjIsInNwbmFfc3dpdGNoIjpmYWxzZSwiZGVmX2VuIjpmYWxzZSwieWF3X2xlZnQiOjAsInNwbmFfc3BlZWQiOjEwLCJyYW5hMiI6MCwiZGVsYXlfc3dpdGNoIjp7fSwic3BuYTIiOjAsImZvcmNlX2xjIjpmYWxzZSwib2ZzX3dheV8xIjoyLCJ4d2F5X3NsaWRlciI6MywiYm9keXlhdyI6Ik9mZiIsImJydXRlX21vZGUiOiJEaXNhYmxlZCIsImFkYXB0aXZlX2Rlc3luYyI6e30sInNwbmFfc3BlZWQyIjoxMCwiZW5hYmxlZCI6ZmFsc2UsImJvZHlfdHlwZSI6IkRlZmF1bHQiLCJ5YXdfYW1vdW50IjowLCJ3YXlzIjozLCJ4d2F5X2ppdHRlciI6MCwicGl0Y2hfdHlwZSI6Ik9mZiIsInBpdGNoX3NwZWVkIjoyMCwiaG9sZF90aWNrcyI6MCwib2ZzX3dheXNfMiI6WzAsMCwwLDAsMF0sImRlbGF5X2ZvcmNlIjpmYWxzZSwiYm9keV9sZWZ0IjowLCJkZWxheSI6MSwib2ZzX3dheXNfZGVsYXlfMSI6MiwieWF3aml0dGVyIjowLCJwaXRjaF9tb2RlMSI6MCwibWFpbiI6IllhdyIsInBpdGNoX21vZGUyIjowLCJyYW5hIjowLCJvZnNfd2F5c19kZWxheV8yIjoyLCJ5YXdfbW9kZSI6e30sInJhbmRvbV9kZWxheSI6MCwiZHVyYXRpb25fYnJ1dGUiOjAsInNwbmEiOjAsInlhd19kZWYiOiJPZmYiLCJ5YXdfcmlnaHQiOjAsIndheV9kZWwiOlsxLDEsMSwxLDEsMSwxLDEsMSwxXSwib2ZzXzIiOjAsIm9mc193YXlfMiI6MiwiZGVmX3NwaW5fc3BlZWQiOjIwLCJib2R5X3N0YXRpYyI6MCwic3dpdGNoIjpmYWxzZSwiYmRfdHlwZSI6IkdhbWVzZW5zZSIsIm9mc18xIjowLCJkZWZfaml0dGVyX3NwZWVkIjoyLCJkZWxheV9tZXRob2QiOiJEZWZhdWx0In1dfSwiaGl0Y2hhbmNlIjpbeyJvdnJfaGl0IjowLCJvdnJfYWlyX2hpdCI6MzEsImhvdCI6WzEsMCwifiJdfSx7Im92cl9oaXQiOjAsIm92cl9haXJfaGl0IjoyMywiaG90IjpbMiw4OCwifiJdfSx7Im92cl9oaXQiOjIzLCJvdnJfYWlyX2hpdCI6MzcsImhvdCI6WzIsODgsIn4iXX0seyJvdnJfaGl0IjozNSwib3ZyX2Fpcl9oaXQiOjQ1LCJob3QiOlsyLDg4LCJ+Il19LHsib3ZyX2hpdCI6MzksIm92cl9haXJfaGl0IjowLCJob3QiOlsyLDg4LCJ+Il19LHsib3ZyX2hpdCI6NDUsIm92cl9haXJfaGl0IjowLCJob3QiOlsyLDg4LCJ+Il19XSwiYWltdG9vbHMiOlt7Im11bHRpX2hpZ2giOjIzLCJkZWxheV9hZnRlcl9taXMiOjAsImJvZHlfaHAiOjgwLCJkZWxheV9sb3ciOjAsImRlbGF5X2xvd2VyX3RoYW5fWCI6MCwibXVsdGlfbGV0aGFsIjoyMywiZGVsYXlfbGV0aCI6MCwiZGVsYXlfbWlzc2VzIjoyLCJtdWx0aV9ocF90aGFuX3giOjIzLCJoaXRzY2FuX21pc3NlcyI6MiwiaGl0Y2hhbmNlX21pc3NlcyI6MiwiaGl0Y2hhbmNlX2xldGhhbCI6MCwic2FmZV9ocCI6ODAsImJvZHlfbWlzc2VzIjoyLCJoaXRzY2FuX2hpZ2giOjMsIm9wdGlvbnMiOiJBaW1ib3QiLCJtdWx0aV9hZnRlcl9taXNzIjoyMywiaGl0c2Nhbl9sb3ciOjIsIm11bHRpIjoiTG93ZXIgdGhhbiB5b3UiLCJoaXRzY2FuIjoiTG93ZXIgdGhhbiB5b3UiLCJkZWxheSI6IkhpZ2hlciB0aGFuIHlvdSIsImhpdGNoYW5jZV9oaWdoIjowLCJzYWZlX21pc3NlcyI6MiwiaGl0c2Nhbl9sb3dlcl90aGFuX1giOjAsIm11bHRpX2xvdyI6MjMsImhpdGNoYW5jZV9hZnRlcl9taXNzIjowLCJkZWxheV9oaWdoIjowLCJoaXRzY2FuX2FmdGVyX21pcyI6MCwiaGl0c2Nhbl9ocCI6ODAsIm11bHRpX2hwIjo4MCwiaGl0Y2hhbmNlX2hwX3RoYW5feCI6MCwiaGl0c2Nhbl9sZXRoIjoyLCJib2R5X3ByZWZlciI6WyJ+Il0sInNhZmVfcHJlZmVyIjpbIn4iXSwiaGl0Y2hhbmNlX2xvdyI6NjEsImhpdGNoYW5jZSI6Ikxvd2VyIHRoYW4geW91IiwiZGVsYXlfaHAiOjgwLCJoaXRjaGFuY2VfaHAiOjgwLCJtdWx0aV9taXNzZXMiOjJ9LHsibXVsdGlfaGlnaCI6NjQsImRlbGF5X2FmdGVyX21pcyI6MCwiYm9keV9ocCI6ODAsImRlbGF5X2xvdyI6MCwiZGVsYXlfbG93ZXJfdGhhbl9YIjowLCJtdWx0aV9sZXRoYWwiOjIzLCJkZWxheV9sZXRoIjowLCJkZWxheV9taXNzZXMiOjIsIm11bHRpX2hwX3RoYW5feCI6MjMsImhpdHNjYW5fbWlzc2VzIjoyLCJoaXRjaGFuY2VfbWlzc2VzIjoyLCJoaXRjaGFuY2VfbGV0aGFsIjowLCJzYWZlX2hwIjo4MCwiYm9keV9taXNzZXMiOjIsImhpdHNjYW5faGlnaCI6NCwib3B0aW9ucyI6IkFpbWJvdCIsIm11bHRpX2FmdGVyX21pc3MiOjIzLCJoaXRzY2FuX2xvdyI6MywibXVsdGkiOiJMb3dlciB0aGFuIHlvdSIsImhpdHNjYW4iOiJMb3dlciB0aGFuIHlvdSIsImRlbGF5IjoiSGlnaGVyIHRoYW4geW91IiwiaGl0Y2hhbmNlX2hpZ2giOjAsInNhZmVfbWlzc2VzIjoyLCJoaXRzY2FuX2xvd2VyX3RoYW5fWCI6MCwibXVsdGlfbG93Ijo1MywiaGl0Y2hhbmNlX2FmdGVyX21pc3MiOjAsImRlbGF5X2hpZ2giOjAsImhpdHNjYW5fYWZ0ZXJfbWlzIjowLCJoaXRzY2FuX2hwIjo4MCwibXVsdGlfaHAiOjgwLCJoaXRjaGFuY2VfaHBfdGhhbl94IjowLCJoaXRzY2FuX2xldGgiOjAsImJvZHlfcHJlZmVyIjpbIn4iXSwic2FmZV9wcmVmZXIiOlsiQWZ0ZXIgWCBNaXNzZXMiLCJ+Il0sImhpdGNoYW5jZV9sb3ciOjAsImhpdGNoYW5jZSI6IkhpZ2hlciB0aGFuIHlvdSIsImRlbGF5X2hwIjo4MCwiaGl0Y2hhbmNlX2hwIjo4MCwibXVsdGlfbWlzc2VzIjoyfSx7Im11bHRpX2hpZ2giOjc3LCJkZWxheV9hZnRlcl9taXMiOjAsImJvZHlfaHAiOjgwLCJkZWxheV9sb3ciOjAsImRlbGF5X2xvd2VyX3RoYW5fWCI6MCwibXVsdGlfbGV0aGFsIjoyMywiZGVsYXlfbGV0aCI6MCwiZGVsYXlfbWlzc2VzIjoyLCJtdWx0aV9ocF90aGFuX3giOjIzLCJoaXRzY2FuX21pc3NlcyI6MiwiaGl0Y2hhbmNlX21pc3NlcyI6MiwiaGl0Y2hhbmNlX2xldGhhbCI6MCwic2FmZV9ocCI6ODAsImJvZHlfbWlzc2VzIjoyLCJoaXRzY2FuX2hpZ2giOjQsIm9wdGlvbnMiOiJBaW1ib3QiLCJtdWx0aV9hZnRlcl9taXNzIjoyMywiaGl0c2Nhbl9sb3ciOjMsIm11bHRpIjoiSGlnaGVyIHRoYW4geW91IiwiaGl0c2NhbiI6IkhpZ2hlciB0aGFuIHlvdSIsImRlbGF5IjoiTG93ZXIgdGhhbiB5b3UiLCJoaXRjaGFuY2VfaGlnaCI6MCwic2FmZV9taXNzZXMiOjMsImhpdHNjYW5fbG93ZXJfdGhhbl9YIjowLCJtdWx0aV9sb3ciOjU5LCJoaXRjaGFuY2VfYWZ0ZXJfbWlzcyI6MCwiZGVsYXlfaGlnaCI6MCwiaGl0c2Nhbl9hZnRlcl9taXMiOjAsImhpdHNjYW5faHAiOjgwLCJtdWx0aV9ocCI6ODAsImhpdGNoYW5jZV9ocF90aGFuX3giOjAsImhpdHNjYW5fbGV0aCI6MCwiYm9keV9wcmVmZXIiOlsifiJdLCJzYWZlX3ByZWZlciI6WyJIaWdoZXIgdGhhbiB5b3UiLCJBZnRlciBYIE1pc3NlcyIsIn4iXSwiaGl0Y2hhbmNlX2xvdyI6NjEsImhpdGNoYW5jZSI6IkhpZ2hlciB0aGFuIHlvdSIsImRlbGF5X2hwIjo4MCwiaGl0Y2hhbmNlX2hwIjo4MCwibXVsdGlfbWlzc2VzIjowfSx7Im11bHRpX2hpZ2giOjc3LCJkZWxheV9hZnRlcl9taXMiOjEsImJvZHlfaHAiOjgwLCJkZWxheV9sb3ciOjAsImRlbGF5X2xvd2VyX3RoYW5fWCI6MCwibXVsdGlfbGV0aGFsIjoyMywiZGVsYXlfbGV0aCI6MCwiZGVsYXlfbWlzc2VzIjozLCJtdWx0aV9ocF90aGFuX3giOjIzLCJoaXRzY2FuX21pc3NlcyI6MiwiaGl0Y2hhbmNlX21pc3NlcyI6MiwiaGl0Y2hhbmNlX2xldGhhbCI6MCwic2FmZV9ocCI6ODAsImJvZHlfbWlzc2VzIjoyLCJoaXRzY2FuX2hpZ2giOjIsIm9wdGlvbnMiOiJBaW1ib3QiLCJtdWx0aV9hZnRlcl9taXNzIjoyMywiaGl0c2Nhbl9sb3ciOjAsIm11bHRpIjoiSGlnaGVyIHRoYW4geW91IiwiaGl0c2NhbiI6IkhpZ2hlciB0aGFuIHlvdSIsImRlbGF5IjoiTG93ZXIgdGhhbiB5b3UiLCJoaXRjaGFuY2VfaGlnaCI6MCwic2FmZV9taXNzZXMiOjMsImhpdHNjYW5fbG93ZXJfdGhhbl9YIjowLCJtdWx0aV9sb3ciOjIzLCJoaXRjaGFuY2VfYWZ0ZXJfbWlzcyI6MCwiZGVsYXlfaGlnaCI6MSwiaGl0c2Nhbl9hZnRlcl9taXMiOjAsImhpdHNjYW5faHAiOjgwLCJtdWx0aV9ocCI6ODAsImhpdGNoYW5jZV9ocF90aGFuX3giOjAsImhpdHNjYW5fbGV0aCI6MCwiYm9keV9wcmVmZXIiOlsifiJdLCJzYWZlX3ByZWZlciI6WyJMZXRoYWwiLCJBZnRlciBYIE1pc3NlcyIsIn4iXSwiaGl0Y2hhbmNlX2xvdyI6MCwiaGl0Y2hhbmNlIjoiSGlnaGVyIHRoYW4geW91IiwiZGVsYXlfaHAiOjgwLCJoaXRjaGFuY2VfaHAiOjgwLCJtdWx0aV9taXNzZXMiOjB9LHsibXVsdGlfaGlnaCI6MjMsImRlbGF5X2FmdGVyX21pcyI6MCwiYm9keV9ocCI6ODAsImRlbGF5X2xvdyI6MCwiZGVsYXlfbG93ZXJfdGhhbl9YIjowLCJtdWx0aV9sZXRoYWwiOjIzLCJkZWxheV9sZXRoIjowLCJkZWxheV9taXNzZXMiOjIsIm11bHRpX2hwX3RoYW5feCI6MjMsImhpdHNjYW5fbWlzc2VzIjoyLCJoaXRjaGFuY2VfbWlzc2VzIjoyLCJoaXRjaGFuY2VfbGV0aGFsIjowLCJzYWZlX2hwIjo4MCwiYm9keV9taXNzZXMiOjIsImhpdHNjYW5faGlnaCI6Mywib3B0aW9ucyI6IkFpbWJvdCIsIm11bHRpX2FmdGVyX21pc3MiOjIzLCJoaXRzY2FuX2xvdyI6MiwibXVsdGkiOiJIaWdoZXIgdGhhbiB5b3UiLCJoaXRzY2FuIjoiSGlnaGVyIHRoYW4geW91IiwiZGVsYXkiOiJIaWdoZXIgdGhhbiB5b3UiLCJoaXRjaGFuY2VfaGlnaCI6MCwic2FmZV9taXNzZXMiOjIsImhpdHNjYW5fbG93ZXJfdGhhbl9YIjowLCJtdWx0aV9sb3ciOjIzLCJoaXRjaGFuY2VfYWZ0ZXJfbWlzcyI6MCwiZGVsYXlfaGlnaCI6MCwiaGl0c2Nhbl9hZnRlcl9taXMiOjAsImhpdHNjYW5faHAiOjgwLCJtdWx0aV9ocCI6ODAsImhpdGNoYW5jZV9ocF90aGFuX3giOjAsImhpdHNjYW5fbGV0aCI6MCwiYm9keV9wcmVmZXIiOlsifiJdLCJzYWZlX3ByZWZlciI6WyJIaWdoZXIgdGhhbiB5b3UiLCJMb3dlciB0aGFuIHlvdSIsIn4iXSwiaGl0Y2hhbmNlX2xvdyI6MCwiaGl0Y2hhbmNlIjoiSGlnaGVyIHRoYW4geW91IiwiZGVsYXlfaHAiOjgwLCJoaXRjaGFuY2VfaHAiOjgwLCJtdWx0aV9taXNzZXMiOjJ9LHsibXVsdGlfaGlnaCI6ODEsImRlbGF5X2FmdGVyX21pcyI6MCwiYm9keV9ocCI6ODAsImRlbGF5X2xvdyI6MCwiZGVsYXlfbG93ZXJfdGhhbl9YIjowLCJtdWx0aV9sZXRoYWwiOjIzLCJkZWxheV9sZXRoIjowLCJkZWxheV9taXNzZXMiOjIsIm11bHRpX2hwX3RoYW5feCI6MjMsImhpdHNjYW5fbWlzc2VzIjoyLCJoaXRjaGFuY2VfbWlzc2VzIjoyLCJoaXRjaGFuY2VfbGV0aGFsIjowLCJzYWZlX2hwIjo4MCwiYm9keV9taXNzZXMiOjIsImhpdHNjYW5faGlnaCI6Mywib3B0aW9ucyI6IkFpbWJvdCIsIm11bHRpX2FmdGVyX21pc3MiOjIzLCJoaXRzY2FuX2xvdyI6MiwibXVsdGkiOiJMZXRoYWwiLCJoaXRzY2FuIjoiTGV0aGFsIiwiZGVsYXkiOiJMb3dlciB0aGFuIHlvdSIsImhpdGNoYW5jZV9oaWdoIjowLCJzYWZlX21pc3NlcyI6MSwiaGl0c2Nhbl9sb3dlcl90aGFuX1giOjAsIm11bHRpX2xvdyI6NzAsImhpdGNoYW5jZV9hZnRlcl9taXNzIjowLCJkZWxheV9oaWdoIjowLCJoaXRzY2FuX2FmdGVyX21pcyI6MCwiaGl0c2Nhbl9ocCI6ODAsIm11bHRpX2hwIjo4MCwiaGl0Y2hhbmNlX2hwX3RoYW5feCI6MCwiaGl0c2Nhbl9sZXRoIjowLCJib2R5X3ByZWZlciI6WyJIUCBsb3dlciB0aGFuIFgiLCJ+Il0sInNhZmVfcHJlZmVyIjpbIkFmdGVyIFggTWlzc2VzIiwifiJdLCJoaXRjaGFuY2VfbG93IjowLCJoaXRjaGFuY2UiOiJMb3dlciB0aGFuIHlvdSIsImRlbGF5X2hwIjo4MCwiaGl0Y2hhbmNlX2hwIjo4MCwibXVsdGlfbWlzc2VzIjoyfV0sInNjb3V0Ijp7Imp1bXBzdG9wX2hvdGtleSI6WzEsMTYsIn4iXSwianVtcHN0b3BfZGVsYXkiOmZhbHNlLCJqdW1wc3RvcF9kaXN0YW5jZSI6MzUwfX19"
              ;
            end
            ;
            k.version = 2
            ;
            B.save_db()
            ;
          end
          ;
        else
          k = m
          ;
          B.save_db()
          ;
        end
        ;
      else
        k = m
        ;
        B.save_db()
        ;
      end
      ;
      if c and c.information and c.information.list then
        c.information.list:update(k.menu_list)
        ;
      end
      ;
      function B.save_db()
        if k then
          writefile("kitty.json", q.stringify(k))
          ;
        end
        ;
      end
      ;
      if (I == nil) or (I == "") then
        B.save_db()
        ;
      end
      ;
      local m = {
        menu = c,
        aimtools = tn,
        hitchance = p,
        scout = W,
      }
      ;
      local I = Z.setup(m)
      ;
      function B.merge_config_data(Z, m, R)
        if (not R) or (#R == 0) then
          return m
        end
        ;
        local n = Z
        ;
        for Z, Z in ipairs(R) do
          local R = string.lower(Z)
          ;
          if R == "ragebot" then
            if m.menu and m.menu.ragebot then
              n.menu.ragebot = m.menu.ragebot
              ;
            end
            ;
            if m.aimtools then
              n.aimtools = m.aimtools
              ;
            end
            ;
            if m.hitchance then
              n.hitchance = m.hitchance
              ;
            end
            ;
            if m.scout then
              n.scout = m.scout
              ;
            end
            ;
          elseif R == "anti-aim" then
            if m.menu and m.menu.antiaim then
              n.menu.antiaim = m.menu.antiaim
              ;
            end
            ;
            if m.sides_data then
              n.sides_data = m.sides_data
              ;
            end
            ;
          elseif R == "visuals" then
            if m.menu and m.menu.visuals then
              n.menu.visuals = m.menu.visuals
              ;
            end
            ;
            if m.menu and m.menu.drag then
              n.menu.drag = m.menu.drag
              ;
            end
            ;
          elseif R == "miscellaneous" then
            if m.menu and m.menu.misc then
              n.menu.misc = m.menu.misc
              ;
            end
            ;
          elseif R == "information" then
            if m.menu and m.menu.information then
              n.menu.information = m.menu.information
              ;
            end
            ;
            if m.menu and m.menu.spectator then
              n.menu.spectator = m.menu.spectator
              ;
            end
            ;
            if m.menu and m.menu.keybinds then
              n.menu.keybinds = m.menu.keybinds
              ;
            end
            ;
          end
          ;
        end
        ;
        return n
      end
      ;
      function B.filter_config_data(Z, m)
        if (not m) or (#m == 0) then
          return Z
        end
        ;
        local R = {
          menu = {
          },
        }
        ;
        for n, n in ipairs(m) do
          local m = string.lower(n)
          ;
          if m == "ragebot" then
            if Z.menu.ragebot then
              R.menu.ragebot = Z.menu.ragebot
              ;
            end
            ;
            if Z.aimtools then
              R.aimtools = Z.aimtools
              ;
            end
            ;
            if Z.hitchance then
              R.hitchance = Z.hitchance
              ;
            end
            ;
            if Z.scout then
              R.scout = Z.scout
              ;
            end
            ;
          elseif m == "anti-aim" then
            if Z.menu.antiaim then
              R.menu.antiaim = Z.menu.antiaim
              ;
            end
            ;
            if Z.sides_data then
              R.sides_data = Z.sides_data
              ;
            end
            ;
          elseif m == "visuals" then
            if Z.menu.visuals then
              R.menu.visuals = Z.menu.visuals
              ;
            end
            ;
            if Z.menu.drag then
              R.menu.drag = Z.menu.drag
              ;
            end
            ;
          elseif m == "miscellaneous" then
            if Z.menu.misc then
              R.menu.misc = Z.menu.misc
              ;
            end
            ;
          elseif m == "information" then
            if Z.menu.information then
              R.menu.information = Z.menu.information
              ;
            end
            ;
            if Z.menu.spectator then
              R.menu.spectator = Z.menu.spectator
              ;
            end
            ;
            if Z.menu.keybinds then
              R.menu.keybinds = Z.menu.keybinds
              ;
            end
            ;
          end
          ;
        end
        ;
        return R
      end
      ;
      function B.create_config(Z)
        if type(Z) ~= "string" then
          return 
        end
        ;
        if (Z == nil) or (Z == "") or (Z == " ") or (Z == "Default") then
          return 
        end
        ;
        for m = #k.menu_list, 1, -1.0 do
          if (m > 1) and (k.menu_list[m] == Z) then
            return 
          end
          ;
        end
        ;
        if #k.cfg_list > 9 then
          return 
        end
        ;
        local m = {
          Z,
          "",
        }
        ;
        table.insert(k.cfg_list, m)
        ;
        table.insert(k.menu_list, Z)
        ;
        B.save_db()
        ;
        (api.client_log)("Created config: " .. Z)
        ;
      end
      ;
      function B.remove_config(Z)
        if (Z < 1) or (Z > #k.cfg_list) then
          return 
        end
        ;
        if Z == 1 then
          return 
        end
        ;
        local m = k.cfg_list[Z][1]
        ;
        local R = E == Z
        ;
        table.remove(k.cfg_list, Z)
        ;
        table.remove(k.menu_list, Z)
        ;
        if R then
          E = nil
          ;
        elseif (E ~= nil) and (E > Z) then
          E = E - 1
          ;
        end
        ;
        B.save_db()
        ;
        (api.client_log)("Deleted config: " .. m)
        ;
      end
      ;
      function B.save_config(Z)
        if (Z < 1) or (Z > #k.cfg_list) then
          return 
        end
        ;
        P.save()
        ;
        local m = I:save()
        ;
        m.sides_data = P.deep_copy(Zn)
        ;
        local R = j:get()
        ;
        local n = B.filter_config_data(m, R)
        ;
        k.cfg_list[Z][2] = Q.encode(q.stringify(n))
        ;
        B.save_db()
        ;
        local m = ((#R > 0) and " (Partial)") or " (Full)"
        ;
        (api.client_log)("Saved config: " .. k.cfg_list[Z][1] .. m)
        ;
      end
      ;
      function B.load_config(Z)
        if (Z < 1) or (Z > #k.cfg_list) then
          return 
        end
        ;
        local m = k.cfg_list[Z][2]
        ;
        if (not m) or (m == "") then
          return 
        end
        ;
        local function R(n)
          local G = n:gsub("^\"(.*)\"$", "%1"):gsub("\\/", "/")
          ;
          local n, F = pcall(Q.decode, G)
          ;
          if (not n) or (not F) then
            return 
          end
          ;
          local n, n = pcall(q.parse, F)
          ;
          local G = (n and n.data and n.data) or n
          ;
          if G then
            if G.sides_data then
              Zn = P.deep_copy(G.sides_data)
              ;
            end
            ;
            local n = j:get()
            ;
            local F = I:save()
            ;
            local y = B.merge_config_data(F, G, n)
            ;
            I:load(y)
            ;
            P.load()
            ;
            (api.client_log)("Loaded config: " .. k.cfg_list[Z][1])
            ;
          end
          ;
        end
        ;
        R(m)
        ;
      end
      ;
      c.information.button_create:set_callback(function()
        B.create_config(c.information.name:get())
        ;
        c.information.list:update(k.menu_list)
        ;
      end)
      ;
      c.information.button_load:set_callback(function()
        local Z = c.information.list:get()
        ;
        if Z == -1.0 then
          return 
        end
        ;
        B.load_config(Z + 1)
        ;
        E = Z + 1
        ;
      end)
      ;
      c.information.button_save:set_callback(function()
        local Z = c.information.list:get()
        ;
        if Z == -1.0 then
          return 
        end
        ;
        i = true
        ;
      end)
      ;
      c.information.button_save_check:set_callback(function()
        local Z = c.information.list:get()
        ;
        if Z == -1.0 then
          return 
        end
        ;
        B.save_config(Z + 1)
        ;
        i = false
        ;
      end)
      ;
      c.information.button_delete:set_callback(function()
        local Z = c.information.list:get()
        ;
        if Z == -1.0 then
          return 
        end
        ;
        B.remove_config(Z + 1)
        ;
        if #k.menu_list > 0 then
          c.information.list:set(0)
          ;
        end
        ;
        c.information.list:update(k.menu_list)
        ;
      end)
      ;
      c.information.button_export:set_callback(function()
        local Z = c.information.list:get()
        ;
        if Z == -1.0 then
          return 
        end
        ;
        P.save()
        ;
        local Z = I:save()
        ;
        Z.sides_data = P.deep_copy(Zn)
        ;
        local m = j:get()
        ;
        local E = B.filter_config_data(Z, m)
        ;
        local Z = {
          data = E,
        }
        ;
        local m = Q.encode(q.stringify(Z))
        ;
        u.set("KittyHook_" .. m)
        ;
        (api.client_log)("Config exported to clipboard!")
        ;
      end)
      ;
      function B.win11_import_fix(Z)
        if not Z then
          return nil
        end
        ;
        local m = Z
        ;
        m = m:gsub("^\239\187\191", "")
        ;
        m = m:gsub("\226\128\139", "")
        ;
        m = m:gsub("\226\128\140", "")
        ;
        m = m:gsub("\226\128\141", "")
        ;
        m = m:gsub("\239\187\191", "")
        ;
        m = m:gsub("[%c]", "")
        ;
        m = m:gsub("\194\160", " ")
        ;
        m = m:match("^%s*(.-)%s*$")
        ;
        return m
      end
      ;
      c.information.button_import:set_callback(function()
        local Z = u.get()
        ;
        local m = B.win11_import_fix(Z)
        ;
        if (not m) or (not m:find("KittyHook_")) then
          (api.client_log)("Error: Invalid clipboard data")
          ;
          return 
        end
        ;
        local Z = m:gsub("KittyHook_", "")
        ;
        local m = Q.decode(Z)
        ;
        local Z = q.parse(m)
        ;
        if Z and Z.data then
          local m = Z.data
          ;
          if m.sides_data then
            Zn = P.deep_copy(m.sides_data)
            ;
          end
          ;
          local Z = j:get()
          ;
          local Q = I:save()
          ;
          local u = B.merge_config_data(Q, m, Z)
          ;
          I:load(u)
          ;
          P.load()
          ;
          (api.client_log)("Config imported successfully!")
          ;
        end
        ;
      end)
      ;
      c.information.list:update(k.menu_list)
      ;
      function B.paint()
        if not (api.ui_is_menu_open)() then
          return 
        end
        ;
        local Z = c.information.list:get()
        ;
        if (not Z) or (Z == -1.0) then
          return 
        end
        ;
        local m = Z + 1
        ;
        local Z = m == 1
        ;
        c.information.button_delete:set_enabled(not Z)
        ;
        c.information.button_save:set_enabled(not Z)
        ;
        c.information.button_export:set_enabled(not Z)
        ;
      end
      ;
      (api.client_set_event_callback)("paint_ui", B.paint)
      ;
    end
    ;
    do
      local function B()
        c.information.button_save:set_visible((c.main:get() == "\238\132\143 Information") and (not i))
        ;
        c.information.button_save_check:set_visible((c.main:get() == "\238\132\143 Information") and i)
        ;
        if i and ((not (api.ui_is_menu_open)()) or (c.main:get() ~= "\238\132\143 Information")) then
          i = false
          ;
        end
        ;
      end
      ;
      local function i()
        if (api.ui_is_menu_open)() then
          local Z = J.color(c.information.color:get(), c.information.color_type:get(), c.information.color_gradient:get(), {
            c.information.default_color:get(),
          }, {
            c.information.color1:get(),
          }, {
            c.information.color2:get(),
          }, {
            c.information.color3:get(),
          }, c.information.color_speed:get())
          ;
          c.lb_main:set(Z(a.build) .. " " .. Z("/") .. " " .. "\007FFFFFFFF" .. a.name)
          ;
          c.information.user:set(Z("User: ") .. "\r" .. a.name)
          ;
          c.information.build:set(Z("Build:") .. "\r" .. a.build:gsub("Kittyhook", ""))
          ;
          c.information.session:set(Z("Session Stats"))
          ;
          c.information.time:set(Z("Time: ") .. "\r" .. z.get_elapsed_time())
          ;
          c.information.kills:set(Z("Kills: ") .. "\r" .. v.killst)
          ;
          c.information.deaths:set(Z("Deaths: ") .. "\r" .. v.deathst)
          ;
          c.information.lb_color:set(Z("Color Settings"))
          ;
          c.information.lb_default_color:set(Z("Default Color"))
          ;
          c.information.lb_color1:set(Z("First Color"))
          ;
          c.information.lb_color2:set(Z("Second Color"))
          ;
          c.information.lb_color3:set(Z("Third Color"))
          ;
          A:set(Z("Configurations Settings"))
          ;
          x.label:set(Z("Hitchance Settings"))
          ;
          W.label:set(Z("JumpStop Settings"))
          ;
          c.ragebot.lb_auto_tp:set(Z("Automatic Teleport"))
          ;
          c.ragebot.lb_magic_key:set(Z("Magic Key Settings"))
          ;
          c.ragebot.lb_forceshot:set(Z("Force Shot"))
          ;
          c.ragebot.lb_auto_tp_wp:set(Z("Weapons"))
          ;
          c.ragebot.lb_auto_tp_opt:set(Z("Options"))
          ;
          c.ragebot.lb_main:set(Z("Rage Settings"))
          ;
          c.ragebot.lb_autostop:set(Z("Autostop Settings"))
          ;
          c.ragebot.lb_noscope:set(Z("Noscope Settings"))
          ;
          c.ragebot.lb_auto:set(Z("Auto OS Settings"))
          ;
          c.ragebot.lb_ai:set(Z("AI Peek Settings"))
          ;
          c.ragebot.main_label:set(Z("Aimtools"))
          ;
          c.ragebot.lb_inter:set(Z("Interpolation"))
          ;
          c.antiaim.label:set(Z("Anti-aim") .. " \rcondition")
          ;
          c.antiaim.lb_features:set(Z("Features"))
          ;
          c.antiaim.lb_safe:set(Z("Safe head overrides"))
          ;
          c.antiaim.lb_safe_head:set(Z("Safe head options"))
          ;
          c.antiaim.label_high:set(Z("High Distance State"))
          ;
          c.antiaim.lb_yaw_direction:set(Z("Yaw directions"))
          ;
          c.antiaim.lb_freestanding_disablers:set(Z("Freestanding disablers"))
          ;
          c.antiaim.lb_manuals_disablers:set(Z("Manuals disablers"))
          ;
          c.antiaim.fake_label:set(Z("FakeLag options"))
          ;
          c.antiaim.lb_flick_settings:set(Z("Flick Settings"))
          ;
          c.visuals.dpilb:set(Z("Globalize DPI"))
          ;
          c.visuals.lb_ui:set(Z("Solus UI"))
          ;
          c.visuals.ui_lb_default_color:set(Z("Color"))
          ;
          c.visuals.ui_lb_color1:set(Z("Watermark Color"))
          ;
          c.visuals.ui_lb_color2:set(Z("Keybinds Color"))
          ;
          c.visuals.ui_lb_color3:set(Z("Spectators Color"))
          ;
          c.visuals.ui_lb_color4:set(Z("Velocity Color"))
          ;
          c.visuals.ui_lb_color5:set(Z("Defensive Color"))
          ;
          c.visuals.lb_water:set(Z("Watermark Settings"))
          ;
          c.visuals.lb_hotkeys:set(Z("Override Keybinds"))
          ;
          c.visuals.lb_recent:set(Z("Recent Color"))
          ;
          c.visuals.lb_main:set(Z("Visuals Settings"))
          ;
          c.visuals.lb_selection:set(Z("Selection"))
          ;
          c.visuals.crosshair_label:set(Z("Crosshair indicator"))
          ;
          c.visuals.arrows_label:set(Z("Arrows"))
          ;
          c.visuals.damage_label:set(Z("Damage indicator"))
          ;
          c.visuals.cr_lb_default_color:set(Z("Default Color"))
          ;
          c.visuals.cr_lb_color1:set(Z("First Color"))
          ;
          c.visuals.cr_lb_color2:set(Z("Second Color"))
          ;
          c.visuals.cr_lb_color3:set(Z("Third Color"))
          ;
          c.visuals.custom_ind_gs_label:set(Z("Feature indicators"))
          ;
          c.visuals.panorama_lb:set(Z("Panorama Settings"))
          ;
          c.visuals.lb_world_to_screen:set(Z("Kibit marker"))
          ;
          c.visuals.tracer_lb:set(Z("Tracer world"))
          ;
          c.misc.shared_lb:set(Z("Shared Icons"))
          ;
          c.misc.lb_misc:set(Z("Misc Settings"))
          ;
          c.misc.lb_aimbot:set(Z("Aimbot Logs"))
          ;
          c.misc.lb_animbr:set(Z("Animation Settings"))
          ;
          c.misc.lb_earth:set(Z("Earthquake Settings"))
          ;
          c.misc.lb_other:set(Z("Other Settings"))
          ;
          c.misc.lb_view:set(Z("Viewmodel Settings"))
          ;
          c.misc.lb_scope:set(Z("Scope Settings"))
          ;
          c.misc.lb_buybot:set(Z("BuyBot Settings"))
          ;
          c.misc.lb_game:set(Z("Optimization game"))
          ;
          for m = 1, #N do
            Bn[m].state:set(Z(N[m]))
            ;
            Bn[m].label2:set("\rYaw " .. Z("Settings"))
            ;
            Bn[m].label5:set("\rYaw " .. Z("Features"))
            ;
            Bn[m].label6:set("\rJitter " .. Z("Mode"))
            ;
            Bn[m].label9:set(Z("Body ") .. "\rYaw")
            ;
            Bn[m].label11:set(Z("Other Settings - ") .. "\r" .. N[m])
            ;
            Bn[m].lb_brute:set(Z("Antibrute Settings"))
            ;
            Bn[m].ofs_lb_1:set(Z("Offset ") .. "\r" .. "Amount " .. Z("Left"))
            ;
            Bn[m].ofs_lb_2:set(Z("Offset ") .. "\r" .. "Amount " .. Z("Right"))
            ;
            Bn[m].offset_lb:set(Z("Offset ") .. "\rAmount")
            ;
          end
          ;
          for m = 1, #C do
            tn[m].hitscan_lb:set(Z("Hitscan Settings"))
            ;
            tn[m].delay_lb:set(Z("Delay Settings"))
            ;
            tn[m].multi_lb:set(Z("Multipoint Settings"))
            ;
            tn[m].hitchance_lb:set(Z("Hitchance Settings"))
            ;
            tn[m].body_prefer_lb:set(Z("Prefer body aim on"))
            ;
            tn[m].lb_bd_misses:set(Z("~ Misses"))
            ;
            tn[m].lb_bd_hp:set(Z("~ HP"))
            ;
            tn[m].lb_sf_misses:set(Z("~ Misses"))
            ;
            tn[m].lb_sf_hp:set(Z("~ HP"))
            ;
            tn[m].safe_prefer_lb:set(Z("Force safe point on"))
            ;
          end
          ;
          for m = 1, #S do
            p[m].label_ovr_hit:set(Z("Override hitchance"))
            ;
            p[m].label_ovr_air_hit:set(Z("Air hitchance"))
            ;
          end
          ;
        end
        ;
      end
      ;
      (api.client_set_event_callback)("paint_ui", i)
      ;
      (api.client_set_event_callback)("paint_ui", B)
      ;
    end
    ;
  end
end



-- Reconstructed KittyHook loader ABI.  Slot identities were recovered from the
-- target runtime's own call sites; they are not copied from another build.
local __kitty_api = {
    [7] = type(materialsystem) == "table" and __kitty_pick(materialsystem, "find_materials", __kitty_empty_table) or __kitty_empty_table,

    [18] = __kitty_numeric(__kitty_pick(globals, "absoluteframetime", __kitty_pick(globals, "frametime", nil)), 0),
    [20] = __kitty_numeric(__kitty_pick(globals, "chokedcommands", nil), 0),
    [23] = __kitty_numeric(__kitty_pick(globals, "tickcount", nil), 0),
    [26] = __kitty_numeric(__kitty_pick(globals, "curtime", nil), 0),
    [28] = __kitty_numeric(__kitty_pick(globals, "tickinterval", nil), 0),
    [30] = __kitty_numeric(__kitty_pick(globals, "realtime", nil), 0),
    [31] = __kitty_numeric(__kitty_pick(globals, "maxplayers", nil), 64),

    [32] = __kitty_pick(entity, "get_local_player", function() return nil end),
    [33] = __kitty_pick(entity, "is_enemy", __kitty_false),
    [34] = __kitty_bounding_box,
    [35] = __kitty_pick(entity, "get_all", __kitty_empty_table),
    [36] = __kitty_pick(entity, "set_prop", __kitty_noop),
    [37] = __kitty_pick(entity, "get_player_weapon", function() return nil end),
    [38] = __kitty_pick(entity, "get_steam64", function() return "0" end),
    [39] = __kitty_numeric3(__kitty_pick(entity, "hitbox_position", nil), 0, 0, 0),
    [40] = __kitty_pick(entity, "get_player_resource", function() return nil end),
    [41] = __kitty_esp_data,
    [42] = __kitty_pick(entity, "is_dormant", function() return true end),
    [43] = __kitty_player_name,
    [44] = __kitty_pick(entity, "get_game_rules", function() return nil end),
    [45] = __kitty_pick(entity, "get_classname", function() return nil end),
    [46] = __kitty_numeric3(__kitty_pick(entity, "get_origin", nil), 0, 0, 0),
    [47] = __kitty_get_prop,
    [49] = __kitty_pick(entity, "get_players", __kitty_empty_table),
    [50] = __kitty_pick(entity, "is_alive", __kitty_false),

    [52] = __kitty_pick(client, "current_threat", function() return nil end),
    [54] = __kitty_pick(client, "userid_to_entindex", function() return nil end),
    [56] = __kitty_set_event_callback,
    [57] = __kitty_numeric2(__kitty_pick(client, "screen_size", nil), 0, 0),
    [58] = __kitty_trace_bullet,
    [59] = __kitty_numeric(__kitty_pick(client, "timestamp", nil), 0),
    [60] = __kitty_pick(client, "color_log", __kitty_noop),
    [64] = __kitty_pick(client, "key_state", __kitty_false),
    [65] = __kitty_create_interface,
    [66] = __kitty_pick(client, "random_int", __kitty_random),
    [67] = __kitty_numeric(__kitty_pick(client, "latency", nil), 0),
    [68] = __kitty_set_clan_tag,
    [69] = __kitty_find_signature_startup_only,
    [70] = __kitty_pick(client, "log", __kitty_noop),
    [71] = __kitty_pick(client, "fire_event", __kitty_noop),
    [72] = __kitty_delay,
    [78] = __kitty_trace_line,
    [84] = __kitty_pick(client, "error_log", __kitty_noop),
    [85] = __kitty_visible,
    [86] = __kitty_pick(client, "exec", function() return false end),
    [88] = __kitty_set_cvar,
    [91] = __kitty_numeric3(__kitty_pick(client, "eye_position", nil), 0, 0, 0),
    [92] = __kitty_pick(client, "update_player_list", __kitty_noop),
    [93] = __kitty_numeric2(__kitty_pick(client, "camera_angles", nil), 0, 0),
    [95] = __kitty_unset_event_callback,
    [96] = __kitty_pick(client, "system_time", function() return 0, 0, 0, 0 end),

    [105] = __kitty_numeric2(__kitty_pick(ui, "mouse_position", nil), 0, 0),
    [108] = __kitty_pick(ui, "is_menu_open", __kitty_false),
    [113] = __kitty_numeric2(__kitty_pick(ui, "menu_size", nil), 0, 0),
    [115] = __kitty_numeric2(__kitty_pick(ui, "menu_position", nil), 0, 0),

    [125] = function(...) return __kitty_load_texture("load_svg", ...) end,
    [126] = __kitty_world_to_screen,
    [127] = function(...) return __kitty_renderer("circle_outline", ...) end,
    [128] = function(...) return __kitty_renderer("rectangle", ...) end,
    [129] = function(...) return __kitty_renderer("gradient", ...) end,
    [130] = function(...) return __kitty_renderer("circle", ...) end,
    [131] = function(...) return __kitty_renderer("text", ...) end,
    [132] = function(...) return __kitty_renderer("line", ...) end,
    [134] = function(...) return __kitty_load_texture("load_png", ...) end,
    [135] = function(...) return __kitty_renderer("triangle", ...) end,
    [136] = __kitty_measure_text,
    [137] = function(...) return __kitty_load_texture("load_rgba", ...) end,
    [138] = function(...) return __kitty_renderer("indicator", ...) end,
    [139] = function(...) return __kitty_renderer("texture", ...) end,
    [140] = __kitty_plist_get,
    [141] = __kitty_plist_set,
    [142] = __kitty_panorama_loadstring_offline,
    [143] = __kitty_panorama_open,

    [144] = math.ceil,
    [148] = math.cos,
    [150] = __kitty_random,
    [151] = math.max,
    [152] = __kitty_atan2,
    [154] = math.floor,
    [155] = math.sqrt,
    [156] = math.deg,
    [161] = math.abs,
    [162] = math.min,
    [163] = math.sin,
    [171] = math.rad
}
setmetatable(__kitty_api, {__index = function(_, slot)
    local missing = function(...)
        error("[KITTYHOOK OFFLINE] unmapped loader API slot " .. tostring(slot), 2)
    end
    rawset(__kitty_api, slot, missing)
    return missing
end})

local __kitty_initializer = __kitty_factory({[0] = __kitty_api})
if type(__kitty_initializer) ~= "function" then
    error("[KITTYHOOK OFFLINE] extracted runtime factory returned " .. type(__kitty_initializer), 0)
end

__kitty_log("[KITTYHOOK OFFLINE] direct runtime initializer starting")
local __kitty_ok, __kitty_result = xpcall(__kitty_initializer, function(err)
    return tostring(err)
end)
__kitty_initializing = false
if not __kitty_ok then
    __kitty_log("[KITTYHOOK OFFLINE] initialization failed: " .. tostring(__kitty_result), true)
    return nil
end
_G.__KITTYHOOK_OFFLINE_LOADED = true
__kitty_log("[KITTYHOOK OFFLINE] direct runtime loaded; external networking disabled")
return __kitty_result
