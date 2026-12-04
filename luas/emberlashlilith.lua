-- skadooshed by pompieru as always
package.preload["emberlash_local_shop"] = function()
  local function respond(callback, body)
    if callback then callback(true, {status=200, body=json.stringify(body)}) end
  end
  local function inventory()
    return database.read("emberlash_local_inventory") or {balance=0, purchased_products={}}
  end
  local function catalog()
    return database.read("emberlash_local_products") or {}
  end
  return {
    get=function(path, options, callback)
      if path:match("/products/%d+") then
        local id=tonumber(path:match("/products/(%d+)"))
        for _,item in ipairs(catalog()) do
          if item.id==id then return respond(callback,{success=true,product=item}) end
        end
        return respond(callback,{success=false,error="Product not installed locally"})
      end
      if path:match("/products$") then return respond(callback,{success=true,products=catalog()}) end
      return respond(callback,{success=false,error="Unavailable local endpoint"})
    end,
    post=function(path, options, callback)
      if path:match("/products/user%-products$") then
        return respond(callback,{success=true,balance=inventory().balance,purchased_products=inventory().purchased_products})
      end
      return respond(callback,{success=false,error="Offline transaction unavailable"})
    end,
  }
end

-- skadooshed by pompieru
local __native_factory_f = function(U)
  local p = U[0];
  local defer = function(cb) client.set_event_callback("shutdown", cb) end
  local toticks = function(t) return math.floor((tonumber(t) or 0) / globals.tickinterval() + 0.5) end
  local totime = function(t) return (tonumber(t) or 0) * globals.tickinterval() end
  local _USER_NAME = "Pompieru"

  return function()
    local function U(m)
      local h, S = pcall(require, m);
      if not h then
        error("Failed to load library '" .. m .. "'");
      end
      return S
    end
    local m = U("ffi");
    local clipboard = (function()
      local found, lib = pcall(require, "gamesense/clipboard")
      if found and type(lib) == "table" and type(lib.get) == "function" and type(lib.set) == "function" then
        return lib
      end
      local user32, kernel32, initialized, failure
      local declarations = {
        "int __stdcall OpenClipboard(void*);",
        "int __stdcall CloseClipboard(void);",
        "int __stdcall EmptyClipboard(void);",
        "void* __stdcall SetClipboardData(unsigned int, void*);",
        "void* __stdcall GetClipboardData(unsigned int);",
        "int __stdcall IsClipboardFormatAvailable(unsigned int);",
        "void* __stdcall GetForegroundWindow(void);",
        "void* __stdcall GlobalAlloc(unsigned int, size_t);",
        "void* __stdcall GlobalLock(void*);",
        "int __stdcall GlobalUnlock(void*);",
        "void* __stdcall GlobalFree(void*);",
        "size_t __stdcall GlobalSize(void*);"
      }
      local function initialize()
        if initialized then return true end
        if failure then return nil, failure end
        for _, declaration in ipairs(declarations) do
          pcall(m.cdef, declaration)
        end
        local ok_user, u = pcall(m.load, "user32")
        local ok_kernel, k = pcall(m.load, "kernel32")
        if not ok_user or not ok_kernel then
          failure = "Windows clipboard API unavailable"
          return nil, failure
        end
        user32, kernel32, initialized = u, k, true
        return true
      end
      local function set(value)
        if type(value) ~= "string" or value:find("\0", 1, true) then
          return nil, "Clipboard only accepts text"
        end
        local ready, reason = initialize()
        if not ready then return nil, reason end
        local ok, result = pcall(function()
          local size = #value + 1
          local handle = kernel32.GlobalAlloc(2, size)
          if handle == nil then error("GlobalAlloc failed") end
          local ptr = kernel32.GlobalLock(handle)
          if ptr == nil then
            kernel32.GlobalFree(handle)
            error("GlobalLock failed")
          end
          m.copy(ptr, value, #value)
          m.cast("char*", ptr)[#value] = 0
          kernel32.GlobalUnlock(handle)
          local owner = user32.GetForegroundWindow()
          if owner == nil or user32.OpenClipboard(owner) == 0 then
            kernel32.GlobalFree(handle)
            error("Could not open Windows clipboard")
          end
          if user32.EmptyClipboard() == 0 then
            user32.CloseClipboard()
            kernel32.GlobalFree(handle)
            error("Could not clear Windows clipboard")
          end
          local written = user32.SetClipboardData(1, handle)
          user32.CloseClipboard()
          if written == nil then
            kernel32.GlobalFree(handle)
            error("Could not copy configuration to clipboard")
          end
          return true
        end)
        if not ok then return nil, tostring(result) end
        return result
      end
      local function get()
        local ready, reason = initialize()
        if not ready then return nil, reason end
        local ok, result, detail = pcall(function()
          if user32.OpenClipboard(nil) == 0 then
            return nil, "Could not open Windows clipboard"
          end
          if user32.IsClipboardFormatAvailable(1) == 0 then
            user32.CloseClipboard()
            return nil, "Clipboard contains no text"
          end
          local handle = user32.GetClipboardData(1)
          if handle == nil then
            user32.CloseClipboard()
            return nil, "Unable to read clipboard data"
          end
          local size = tonumber(kernel32.GlobalSize(handle)) or 0
          if size <= 0 or size > 4194304 then
            user32.CloseClipboard()
            return nil, "Clipboard text size is invalid"
          end
          local ptr = kernel32.GlobalLock(handle)
          if ptr == nil then
            user32.CloseClipboard()
            return nil, "Unable to lock clipboard text"
          end
          local value = m.string(ptr, size)
          local finish = value:find("\0", 1, true)
          if finish then value = value:sub(1, finish - 1) end
          kernel32.GlobalUnlock(handle)
          user32.CloseClipboard()
          return value
        end)
        if not ok then return nil, tostring(result) end
        return result, detail
      end
      return {get = get, set = set}
    end)()
    local h = U("vector");
    local S = U("gamesense/pui");
    local Y = U("gamesense/base64");
    local C = U("gamesense/antiaim_funcs");
    local i = U("gamesense/csgo_weapons");
    local v = U("gamesense/entity");
    local l = U("gamesense/trace");
    local Z = U("gamesense/surface");
    local _ = require("emberlash_local_shop")
    -- deobfuscated and skadooshed by mr pompieru
    local U = {};
    -- deobfuscated and skadooshed by mr pompieru
    do
      local c = {["lordmouse's emberlash renewed"] = {"Renewed", 1}, ["lordmouse's emberlash lilith"] = {"Lilith", 2}, ["lordmouse's emberlash supermegaprivate"] = {"Nightly", 3}, ["lordmouse's emberlash exclusive"] = {"Exclusive", 4}};
    -- deobfuscated and skadooshed by mr pompieru
      do
        local F = c["lordmouse's emberlash lilith"];
        U.build, U.level = F[1], F[2];
      end
      U.name = "Emberlash";
      U.version = "v3";
      U.username = _USER_NAME or "BOOFED BY POMPIERU";
    end
    -- deobfuscated and skadooshed by mr pompieru
    local c = {};
    c.rage = {aimbot = {enabled = {S.reference("rage", "aimbot", "enabled")}, target_selection = S.reference("rage", "aimbot", "target selection"), target_hitbox = S.reference("rage", "aimbot", "target hitbox"), mp_scale = S.reference("rage", "aimbot", "multi-point scale"), minimum_damage = S.reference("rage", "aimbot", "minimum damage"), minimum_damage_override = {S.reference("rage", "aimbot", "minimum damage override")}, minimum_hitchance = S.reference("rage", "aimbot", "minimum hit chance"), double_tap = {S.reference("rage", "aimbot", "double tap")}, double_tap_limit = S.reference("rage", "aimbot", "double tap fake lag limit"), force_body = S.reference("rage", "aimbot", "force body aim"), force_safe = S.reference("rage", "aimbot", "force safe point"), auto_scope = S.reference("rage", "aimbot", "automatic scope")}, other = {quick_peek = {S.reference("rage", "other", "quick peek assist")}, quick_peek_assist_mode = {S.reference("rage", "other", "quick peek assist mode")}, quick_peek_assist_distance = S.reference("rage", "other", "quick peek assist distance"), fake_duck = S.reference("rage", "other", "duck peek assist"), log_spread = S.reference("rage", "other", "log misses due to spread")}, ps = {S.reference("misc", "miscellaneous", "ping spike")}, log_hit = S.reference("misc", "miscellaneous", "log damage dealt"), log_purchases = S.reference("misc", "miscellaneous", "log weapon purchases")};
    c.aa = {angles = {enabled = S.reference("aa", "anti-aimbot angles", "enabled"), pitch = {S.reference("aa", "anti-aimbot angles", "pitch")}, yaw = {S.reference("aa", "anti-aimbot angles", "yaw")}, yaw_base = S.reference("aa", "anti-aimbot angles", "yaw base"), yaw_jitter = {S.reference("aa", "anti-aimbot angles", "yaw jitter")}, body_yaw = {S.reference("aa", "anti-aimbot angles", "body yaw")}, fs_body_yaw = S.reference("aa", "anti-aimbot angles", "freestanding body yaw"), edge_yaw = S.reference("aa", "anti-aimbot angles", "edge yaw"), freestanding = {S.reference("aa", "anti-aimbot angles", "freestanding")}, roll = S.reference("aa", "anti-aimbot angles", "roll")}, fakelag = {enabled = S.reference("aa", "fake lag", "enabled"), amount = S.reference("aa", "fake lag", "amount"), variance = S.reference("aa", "fake lag", "variance"), limit = S.reference("aa", "fake lag", "limit")}, other = {on_shot_anti_aim = {S.reference("aa", "other", "on shot anti-aim")}, slow_motion = {S.reference("aa", "other", "slow motion")}, fake_peek = {S.reference("aa", "other", "fake peek")}, leg_movement = S.reference("aa", "other", "leg movement")}};
    c.visuals = {scope = S.reference("visuals", "effects", "remove scope overlay"), thirdperson = S.reference("visuals", "effects", "force third person (alive)")};
    c.misc = {miscellaneous = {override_zoom_fov = S.reference("misc", "miscellaneous", "override zoom fov"), clan_tag_spammer = S.reference("misc", "miscellaneous", "clan tag spammer"), draw_console_output = S.reference("misc", "miscellaneous", "draw console output")}, settings = {menu_color = S.reference("misc", "settings", "menu color"), anti_untrusted = S.reference("misc", "settings", "anti-untrusted")}, movement = {air_strafe = S.reference("misc", "movement", "air strafe"), air_strafe_dir = S.reference("misc", "movement", "air strafe direction")}};
    c.player_list = {players = S.reference("players", "players", "player list"), force_body = S.reference("players", "adjustments", "force body yaw"), force_body_value = S.reference("players", "adjustments", "force body yaw value"), reset = S.reference("players", "players", "reset all")};
    defer(function()
      S.traverse(c, function(F)
        F:override();
        F:set_enabled(true);
        if F.hotkey then
          F.hotkey:set_enabled(true);
        end
      end);
    end);
    -- deobfuscated and skadooshed by mr pompieru
    local F = {};
    function F.rgba_to_hex(e, q, H, r)
      q = q or e;
      H = H or e;
      r = r or e;
      return string.format("%.2x%.2x%.2x%.2x", e, q, H, r)
    end
    function F.lerp_color(e, q, H)
      return {r = (e.r + ((q.r - e.r) * H)), g = (e.g + ((q.g - e.g) * H)), b = (e.b + ((q.b - e.b) * H)), a = (e.a + ((q.a - e.a) * H))}
    end
    function F.clamp(e, q, H)
      return p[162](p[151](e, q), H)
    end
    function F.normalize(e, q, H)
      local r = H - q;
      while e < q do
        e = e + r;
      end
      while e > H do
        e = e - r;
      end
      return e
    end
    function F.normalize_yaw(e)
      e = ((e % 360) + 360) % 360;
      return ((e > 180) and (e - 360)) or e
    end
    -- deobfuscated and skadooshed by mr pompieru
    local e = {};
    -- deobfuscated and skadooshed by mr pompieru
    do
      local q = {[0] = "Always on", [1] = "On hotkey", [2] = "Toggle", [3] = "Off hotkey"};
    -- deobfuscated and skadooshed by mr pompieru
      local H = {};
    -- deobfuscated and skadooshed by mr pompieru
      local r = {};
      local function j(T)
        local D, D, s = T:get_hotkey();
        return {(q[D] or "Off hotkey"), s}
      end
      local function q(T, D)
        if r[D] and H[D] then
          T:set_hotkey(table.unpack(H[D]));
          H[D] = nil;
          r[D] = false;
        end
      end
      local function T(D, s)
        if not r[s] then
          H[s] = j(D);
          D:set_hotkey("Always on");
          r[s] = true;
        end
      end
      function e.update(H, r, j)
        if (not H) or (not r) then
          return
        end
        if j then
          T(H, r);
        else
          q(H, r);
        end
      end
      function e.force(H, r)
        if H and r then
          T(H, r);
        end
      end
      function e.restore(H, r)
        if H and r then
          q(H, r);
        end
      end
    end
    local q = {RIGHT = 1, NONE = 0, LEFT = 2};
    local H = {NONE = -1, LEFT = 1, RIGHT = 2, FORWARD = 3};
    local r = {[3] = "CT"};
    local j = {[H.LEFT] = -90, [H.RIGHT] = 90, [H.FORWARD] = 180};
    local T = {"Standing", "Moving", "Walking", "Crouching", "Sneaking", "In air", "In air-crouch", "Freestanding", "Fake lag"};
    local D = false;
    -- deobfuscated and skadooshed by mr pompieru
    do
      local s, L = 0, 0;
      local function K()
        local W = p[32]();
        if (not W) or (not p[50](W)) then
          return
        end
        s = p[47](W, "m_fFlags") or 0;
      end
      local function W()
        local J = p[32]();
        if (not J) or (not p[50](J)) then
          return
        end
        L = p[47](J, "m_fFlags") or 0;
        D = (bit.band(s, 1) == 1) and (bit.band(L, 1) == 1);
      end
      p[56]("setup_command", K);
      p[56]("run_command", W);
    end
    -- deobfuscated and skadooshed by mr pompieru
    local s = {};
    -- deobfuscated and skadooshed by mr pompieru
    do
      s.state = "Global";
      s.additional_state = "Global";
      s.in_fake_lag = false;
      s.shifting_enough = false;
      s.send = false;
      s.hp = 100;
      s.weapon = "None";
      s.real_yaw = 0;
      s.body_yaw = 0;
      s.desync = 0;
      s.side = 1;
      s.use_active = false;
      function s.get_state(self)
        local L, K
        if self.in_fake_lag then
          K = "Fake lag";
        else
          local W = c.aa.angles.freestanding[1]:get() and c.aa.angles.freestanding[1].hotkey:get();
          if W then
            K = "Freestanding";
          else
            K = nil;
          end
        end
        if not self.on_ground then
          if self.in_duck then
            L = "In air-crouch";
          else
            L = "In air";
          end
        else
          local W = c.rage.other.fake_duck:get();
          if self.in_duck or W then
            if self.speed > 10 then
              L = "Sneaking";
            else
              L = "Crouching";
            end
          elseif self.speed > 10 then
            local W = c.aa.other.slow_motion[1]:get() and c.aa.other.slow_motion[1].hotkey:get();
            if W then
              L = "Walking";
            else
              L = "Moving";
            end
          else
            L = "Standing";
          end
        end
        if not K then
          K = L;
        end
        return L, K
      end
      local L = function()
        local K = p[32]();
        if not K then
          return nil
        end
        local W = p[37](K);
        if not W then
          return nil
        end
        local K = i(W);
        if not K then
          return nil
        end
        return K
      end;
      function s.get_weapon()
        local K = L();
        if K == nil then
          return "None"
        end
        local L = ({[0] = "Knife", [1] = "Pistols", [2] = "SMG", [3] = "Rifles", [4] = "Shotgun", [5] = "Sniper", [6] = "Machinegun", [7] = "C4", [9] = "Grenade", [11] = "Stackableitem", [12] = "Fists", [13] = "Breachcharge", [14] = "Bumpmine", [15] = "Tablet", [16] = "Melee", [19] = "Equipment"})[K.weapon_type_int];
        local W = K.console_name;
        local J = (W or "unknown"):gsub("weapon_", ""):gsub("_.*", "");
        if (L == "Knife") or (L == "Sniper") or (J == "deagle") or K.is_revolver then
          local W = J;
          if W == "ssg08" then
            return "SSG08"
          elseif W == "awp" then
            return "AWP"
          elseif (W == "revolver") or K.is_revolver then
            return "Revolver"
          elseif W == "deagle" then
            return "Deagle"
          elseif W == "bayonet" then
            return "Knife"
          elseif (W == "g3sg1") or (W == "scar20") then
            return "Auto snipers"
          else
            return W:sub(1, 1):upper() .. W:sub(2):lower()
          end
        else
          return L
        end
      end
      function s.get_game_use_state(self, L)
        if self.weapon == "C4" then
          return true
        end
        local K = h(p[46](L));
        local W = r[p[47](L, "m_iTeamNum")];
        local r = p[35]("CPlantedC4");
        for J = 1, #r do
          local y = r[J];
          local r = h(p[46](y));
          local J = p[47](y, "m_hDefuser");
          if (J == L) or ((W == "CT") and (r:dist(K) < 87.5)) then
            return true
          end
        end
        local r = p[35]("CHostage");
        for J = 1, #r do
          local y = r[J];
          local r = h(p[46](y));
          if (W == "CT") and (r:dist(K) < 80) then
            return true
          end
        end
        local r = h(p[91]());
        local K = h(p[93]());
        local W = h():init_from_angles(K.x, K.y, K.z);
        local K = r + (W * 80);
        local W, J = p[78](L, r.x, r.y, r.z, K.x, K.y, K.z);
        if W ~= 1 then
          if J == -1 then
            return false
          end
          local r = p[45](J);
          if not r then
            return false
          end
          if r == "CWorld" then
            return false
          end
          if r == "CCSPlayer" then
            return false
          end
          if r == "CFuncBrush" then
            return false
          end
        end
        return false
      end
      function s.is_in_fake_lag(self, r)
        local L = r.chokedcommands;
        if c.aa.fakelag.enabled:get() then
          if c.aa.fakelag.limit:get() > 1 then
            if c.rage.aimbot.double_tap[1]:get() and c.rage.aimbot.double_tap[1].hotkey:get() and (not c.rage.other.fake_duck:get()) then
              if L > c.rage.aimbot.double_tap_limit:get() then
                return true
              end
            elseif c.aa.other.on_shot_anti_aim[1]:get() and c.aa.other.on_shot_anti_aim[1].hotkey:get() and (not c.rage.other.fake_duck:get()) then
              if L > 1 then
                return true
              end
            elseif L ~= nil then
              return true
            end
          end
        end
        return false
      end
      function s.shifted_ticks(self)
        local r = p[32]();
        if r then
          local L = p[47](r, "m_nTickBase");
          local r = p[67]();
          local K = p[154]((((L - p[23]()) - 3) - (toticks(r) * 0.5)) + (0.5 * r * 10));
          local r = -14 + (c.rage.aimbot.double_tap_limit:get() - 1) + 3;
          self.shifting_enough = K <= r;
        end
      end
      function s.get_exploit_hotkey(self, r, L)
        r = ((r == nil) and true) or r;
        L = ((L == nil) and true) or L;
        local K = c.rage.other.fake_duck:get();
        if not K then
          local K = false;
          local W = false;
          if r then
            K = c.rage.aimbot.double_tap[1]:get() and c.rage.aimbot.double_tap[1].hotkey:get();
          end
          if L then
            W = c.aa.other.on_shot_anti_aim[1]:get() and c.aa.other.on_shot_anti_aim[1].hotkey:get();
          end
          if r and L then
            return K or W
          elseif r then
            return K
          elseif L then
            return W
          end
        end
        return false
      end
      function s.get_exploit(self)
        return self.shifting_enough
      end
      local function r(L)
        s.in_fake_lag = s:is_in_fake_lag(L);
        s:shifted_ticks(L);
      end
      local function L(K)
        local W = p[32]();
        if not W or not p[50](W) then return end
        local J = v(W):get_anim_state();
        if not J then return end
        s.on_ground = D;
        s.hit_in_ground = J.hit_in_ground_animation;
        s.in_duck = p[47](W, "m_flDuckAmount") == 1;
        do
          local J = {p[47](W, "m_vecVelocity")};
          local y = h(J[1] or 0, J[2] or 0, 0);
          s.speed = y:length();
        end
        s.hp = p[47](W, "m_iHealth");
        s.weapon = s:get_weapon();
        local J = h(p[93]());
        s.real_yaw = F.normalize_yaw((C.get_abs_yaw() - J.y) - 180);
        local J, y = s:get_state();
        s.state = J;
        s.additional_state = y;
        s.send = K.chokedcommands == 0;
        if s.send then
          s.body_yaw = C.get_body_yaw();
          s.desync = C.get_desync();
        end
        if s.desync > 0 then
          s.side = q.LEFT;
        elseif s.desync < 0 then
          s.side = q.RIGHT;
        else
          s.side = q.NONE;
        end
        s.use_active = s:get_game_use_state(W);
      end
      p[56]("setup_command", L);
      p[56]("run_command", r);
    end
    -- deobfuscated and skadooshed by mr pompieru
    local C = {};
    -- deobfuscated and skadooshed by mr pompieru
    do
      local r = m.typeof("        struct {\n            char\t\t pad_0000[8];\n            int32_t\tclient;\n            int32_t\taudible_mask;\n            uint32_t xuid_low;\n            uint32_t xuid_high;\n            void*\t\tvoice_data;\n            bool\t\t proximity;\n            bool\t\t caster;\n            char\t\t pad_001E[2];\n            int32_t\tformat;\n            int32_t\tsequence_bytes;\n            uint32_t section_number;\n            uint32_t uncompressed_sample_offset;\n            char\t\t pad_0030[4];\n            uint32_t has_bits;\n        } *\n    ");
      local L = {names = {gs = {long = "gamesense", color = "95B80CFF"}, nl = {long = "neverlose", color = "037696FF"}, nw = {long = "nixware", color = "FFFFFFFF"}, pd = {long = "pandora", color = "D4A9FFFF"}, pr = {long = "primordial", color = "E2B6C7FF"}, ot = {long = "onetap", color = "f7a414FF"}, ft = {long = "fatality", color = "f00657FF"}, pl = {long = "plaguecheat", color = "6BFF87FF"}, ev = {long = "ev0lve", color = "42B7FFFF"}, r7 = {long = "rifk7", color = "FF00FFFF"}, af = {long = "airflow", color = "8E76C0FF"}, wh = {long = "unknown", color = "9F9F9FFF"}}, colored_names = {gs = {short = "\7EAEAEAFFG\00795B80CFFS", long = "\7EAEAEAFFgame\00795B80CFFsense"}, nl = {short = "\007557FC6FFNL", long = "\7EAEAEAFFnever\007557FC6FFlose"}, nw = {short = "\7FFFFFFFFNW", long = "\7FFFFFFFFnixware"}, pd = {short = "\7D4A9FFFFPD", long = "\7D4A9FFFFpandora"}, pr = {short = "\7E2B6C7FFPR", long = "\7E2B6C7FFprimordial"}, ot = {short = "\7EAEAEAFFO\7f7a414FFT", long = "\7EAEAEAFFone\7f7a414FFtap"}, ft = {short = "\7f00657FFFT", long = "\7F00657FFfatality"}, pl = {short = "\0076BFF87FFPLG", long = "\0076BFF87FFplaguecheat"}, ev = {short = "\00742B7FFFFEV0", long = "\00742B7FFFFev0\7FFFFFFFFlve"}, r7 = {short = "\00700F600FFR\7FF00FFFF7", long = "\00700F600FFrifk\7FF00FFFF7"}, af = {short = "\0078E76C0FFAF", long = "\0078E76C0FFairflow"}, wh = {short = "unknown", long = "unknown"}}, users = {}};
      local K = {nl = {sig_count = {}, found = {}}, nw = {}, pd = {}, ot = {}, ft = {}, pl = {}, ev = {}, r7 = {}, af = {}, gs = {}};
      local function W(J, y)
        local P = {};
        for f = 1, #J do
          local u = J[f];
          if not P[u] then
            P[u] = true;
            for P = f + 4, #J do
              if (f % y) == 0 then
                if J[P] == u then
                  return true
                end
              elseif J[P] == u then
                return false
              end
            end
          end
        end
        return false
      end
      local J = {nl = function(y, P)
        if y.xuid_high == 0 then
          return
        end
        local f = ("%.02X"):format(m.cast("uint16_t*", m.cast("uintptr_t", y) + 22)[0]);
        if f == K.current_signature then
          K.nl.sig_count[P] = (K.nl.sig_count[P] or 0) + 1;
          if K.nl.sig_count[P] > 24 then
            K.nl.found[P] = 1;
            return true
          else
            K.nl.sig_count[P] = nil;
          end
        end
        if #K.nl.found > 3 then
          return false
        end
        if not K.nl[P] then
          K.nl[P] = {};
        end
        K.nl[P][#K.nl[P] + 1] = y.xuid_high;
        if #K.nl[P] > 24 then
          if W(K.nl[P], 4) and (y.xuid_high ~= 0) then
            K.current_signature = f;
            K.nl[P] = {};
            return true
          end
          table.remove(K.nl[P], 1);
        end
        return false
      end, nw = function(W, y)
        if not K.nw[y] then
          K.nw[y] = 0;
        end
        if K.nw[y] > 34 then
          K.nw[y] = nil;
          return true
        elseif W.xuid_high == 0 then
          K.nw[y] = K.nw[y] + 1;
        else
          K.nw[y] = 0;
        end
        return false
      end, pd = function(W, y)
        if not K.pd[y] then
          K.pd[y] = 0;
        end
        local P = ("%.02X"):format(m.cast("uint16_t*", m.cast("uintptr_t", W) + 16)[0]);
        if K.pd[y] > 24 then
          return true
        elseif (P == "695B") or (P == "1B39") then
          K.pd[y] = K.pd[y] + 1;
        else
          K.pd[y] = 0;
        end
        return false
      end, ot = function(W, y)
        if not K.ot[y] then
          K.ot[y] = {};
        end
        K.ot[y][#K.ot[y] + 1] = {sequence_bytes = W.sequence_bytes, xuid_low = W.xuid_low, section_number = W.section_number, umcompressed_sample_offset = W.uncompressed_sample_offset};
        if #K.ot[y] > 16 then
          local W = K.ot[y][1];
          for P = 2, #K.ot[y] do
            local f = K.ot[y][P];
            if (f.xuid_low ~= W.xuid_low) or (f.section_number ~= W.section_number) or (f.uncompressed_sample_offset ~= W.uncompressed_sample_offset) then
              table.remove(K.ot[y], 1);
              return false
            end
          end
          table.remove(K.ot[y], 1);
          return true
        end
        return false
      end, ft = function(W, y)
        if not K.ft[y] then
          K.ft[y] = 0;
        end
        local P = ("%.02X"):format(m.cast("uint16_t*", m.cast("uintptr_t", W) + 16)[0]);
        if K.ft[y] > 36 then
          return true
        elseif (P == "7FFA") or (P == "7FFB") then
          K.ft[y] = K.ft[y] + 1;
        end
        return false
      end, pl = function(W, y)
        if not K.pl[y] then
          K.pl[y] = 0;
        end
        if K.pl[y] > 24 then
          return true
        elseif ("%.02X"):format(m.cast("uint16_t*", m.cast("uintptr_t", W) + 44)[0]) == "7275" then
          K.pl[y] = K.pl[y] + 1;
        else
          K.pl[y] = 0;
        end
        return false
      end, ev = function(W, y)
        if not K.ev[y] then
          K.ev[y] = {};
        end
        K.ev[y][#K.ev[y] + 1] = W.xuid_high;
        if #K.ev[y] > 44 then
          for W = 1, #K.ev[y] - 4 do
            local P = K.ev[y][W];
            if ((K.ev[y][W + 1] + K.ev[y][W + 2]) == (K.ev[y][W] * 2)) and (K.ev[y][W + 4] == (P + 1)) then
              K.ev[y] = {};
              return true
            end
          end
          table.remove(K.ev[y], 1);
        end
        return false
      end, r7 = function(W, y)
        if not K.r7[y] then
          K.r7[y] = 0;
        end
        local P = ("%.02X"):format(m.cast("uint16_t*", m.cast("uintptr_t", W) + 16)[0]);
        if K.r7[y] > 24 then
          return true
        elseif (P == "234") or (P == "134") then
          K.r7[y] = K.r7[y] + 1;
        else
          K.r7[y] = 0;
        end
        return false
      end, af = function(W, y)
        if not K.af[y] then
          K.af[y] = 0;
        end
        if K.af[y] > 24 then
          return true
        elseif ("%.02X"):format(m.cast("uint16_t*", m.cast("uintptr_t", W) + 16)[0]) == "AFF1" then
          K.af[y] = K.af[y] + 1;
        else
          K.af[y] = 0;
        end
        return false
      end, gs = function(W, y)
        local P = ("%.02X"):format(m.cast("uint16_t*", m.cast("uintptr_t", W) + 22)[0]);
        local f = string.sub(W.sequence_bytes, 1, 4);
        if not K.gs[y] then
          K.gs[y] = {repeated = 0, packet = P, bytes = f};
        end
        if (f ~= K.gs[y].bytes) and (P ~= K.gs[y].packet) then
          K.gs[y].packet = P;
          K.gs[y].bytes = f;
          K.gs[y].repeated = K.gs[y].repeated + 1;
        else
          K.gs[y].repeated = 0;
        end
        if K.gs[y].repeated >= 36 then
          K.gs[y] = {repeated = 0, packet = P, bytes = f};
          return true
        end
        return false
      end};
      p[56]("voice", function(W)
        local y = m.cast(r, W.data);
        local r = (m.cast("char*", y) + 8)[0] + 1;
        if not L.users[r] then
          L.users[r] = {};
        end
        local W = L.users[r];
        for P, f in pairs(J) do
          do
            local J = W.cheat;
            if (W.cheat ~= P) and ((P ~= "nl") or ((W.cheat ~= "ev") and (W.cheat ~= "gs") and (W.cheat ~= "pl") and (W.cheat ~= "pd") and (W.cheat ~= "r7") and (W.cheat ~= "af") and (W.cheat ~= "ft"))) and ((P ~= "nw") or (W.cheat ~= "nl")) and ((P ~= "ev") or ((W.cheat ~= "pd") and (W.cheat ~= "nl") and (W.cheat ~= "ft"))) and ((P ~= "gs") or ((W.cheat ~= "ev") and (W.cheat ~= "ot") and (W.cheat ~= "pl") and (W.cheat ~= "pd") and (W.cheat ~= "r7") and (W.cheat ~= "ft"))) and ((P ~= "ot") or ((W.cheat ~= "nw") and (W.cheat ~= "ft") and (W.cheat ~= "pd") and (W.cheat ~= "pl"))) then
              if (P == "ft") and ((W.cheat == "nw") or (W.cheat == "pd")) then
                break
              end
              if f(y, r) then
                W.cheat = P;
              end
            end
          end
        end
      end);
      p[56]("player_connect_full", function(r)
        local W = p[54](r.userid);
        if W == p[32]() then
          L.users = {};
        else
          for r, r in pairs(L.users) do
            r[W] = {};
          end
        end
      end);
      function C.get_cheat(r)
        local W = (L.users[r] and L.users[r].cheat) or "unknown";
        local r = L.names[W] or {};
        local J = L.colored_names[W] or {};
        return {cheat_id = W, cheat_long = (r.long or "unknown"), cheat_short_colored = (J.short or "unknown"), cheat_long_colored = (J.long or "unknown"), cheat_color = (r.color or "9F9F9FFF")}
      end
      function C.has_data(r)
        return L.users[r] ~= nil
      end
      function C.clear_data(r)
        if L.users[r] == nil then
          return false
        end
        L.users[r] = nil;
        for L, L in pairs(K) do
          L[r] = nil;
        end
        return true
      end
    end
    -- deobfuscated and skadooshed by mr pompieru
    local r = {};
    -- deobfuscated and skadooshed by mr pompieru
    do
      r.peek_side = "none";
      r.last_tick_before_peek = false;
      r.enemy_in_dormant = false;
      r.show_last_tick = false;
      r.time_left = 0;
      r.threat_cheat = "unknown";
      r.state = "Searching";
    -- deobfuscated and skadooshed by mr pompieru
      do
        local L = nil;
        local K = nil;
        local W = {left_peek = nil, right_peek = nil, left_damage = 0, right_damage = 0};
        local J = {0, 2, 6};
        local y = {0, 2, 4, 6, 12};
        function r.get_freestand_direction()
          local P = v(p[52]());
          if P ~= nil then
            local f = h(p[91]());
            local u = h(P:get_origin());
            local P = u + h(0, 0, 40);
            local u = h(f:to(P):angles());
            return F.normalize(u.y + 180, -90, 90)
          end
          return 0
        end
        function r.is_peeking()
          local P = p[32]();
          if not P or not p[50](P) then
            L = nil;
            K = nil;
            return false
          end
          local f = p[52]();
          if (not f) or (f == 0) then
            L = nil;
            K = nil;
            return false
          end
          if (not p[50](f)) or p[42](f) then
            L = nil;
            K = nil;
            return false
          end
          local u = h(p[46](P));
          local M = h(p[46](f));
          local o = u:dist(M);
          if o > 4096 then
            K = 0;
            return false
          end
          local o = M - u;
          local u = h(p[93]());
          local M = p[156](p[152](o.y, o.x));
          local o = p[161](F.normalize(M - u.y, -180, 180));
          if o > 150 then
            K = 0;
            return false
          end
          local u = p[28]() * 8;
          local M = h(p[47](P, "m_vecVelocity"));
          local o = {};
          for X, X in ipairs(J) do
            local J = h(p[39](P, X));
            local b = h(J.x + (M.x * u), J.y + (M.y * u), J.z + (M.z * u));
            local u = b.x - J.x;
            local M = b.y - J.y;
            local t = b.z - J.z;
            local z = p[155]((u ^ 2) + (M ^ 2));
            local n
            if z > 12 then
              local G = u / (z + 9.9999999999999995e-07);
              local u = M / (z + 9.9999999999999995e-07);
              n = h(J.x + (G * 12), J.y + (u * 12), J.z + (t * (12 / z)));
            else
              n = b;
            end
            local u = l.line(J, n, {mask = 33636363, skip = P});
            local M
            if u.fraction >= 0.99 then
              M = n;
            else
              M = J;
            end
            o[X] = M;
          end
          local J = 0;
          for u, u in pairs(o) do
            for M, M in ipairs(y) do
              local y = h(p[39](f, M));
              if y and u then
                local M, M = p[58](P, u.x, u.y, u.z, y.x, y.y, y.z, f);
                if (M or 0) > (J or 0) then
                  J = M or 0;
                end
              end
            end
          end
          L = o;
          K = J or 0;
          return (J or 0) > 0
        end
        local function J(y, P)
          local f = 0;
          local u = {0, 2};
          local M = {4, 6, 12};
          for o, o in ipairs(u) do
            local u = h(p[39](y, o));
            if u then
              local o, o = p[58](p[32](), P.x, P.y, P.z, u.x, u.y, u.z, y);
              if o and (o > f) then
                f = o;
                if f > 30 then
                  return f
                end
              end
            end
          end
          if f < 30 then
            for u, u in ipairs(M) do
              local M = h(p[39](y, u));
              if M then
                local u, u = p[58](p[32](), P.x, P.y, P.z, M.x, M.y, M.z, y);
                if u and (u > f) then
                  f = u;
                end
              end
            end
          end
          return f
        end
        function r.get_peek_side(self)
          local y = p[32]();
          if not p[50](y) then
            return "none"
          end
          local P = self:is_peeking();
          if not P then
            return "none"
          end
          local P = p[52]();
          if (not P) or (P == 0) then
            return "none"
          end
          if (not p[50](P)) or p[42](P) then
            return "none"
          end
          local f = h(p[91]()) or h(p[39](y, 2));
          if not f then
            return "none"
          end
          local u = h(p[93]());
          local M = u.y;
          local u = p[171](M);
          local M = {-p[163](u), p[148](u), 0};
          local u = h(f.x + (M[1] * 24), f.y + (M[2] * 24), f.z);
          local o = h(f.x - (M[1] * 24), f.y - (M[2] * 24), f.z);
          local f = J(P, u) or 0;
          local M = J(P, o) or 0;
          local X = h(p[39](y, 0));
          local y = J(P, X) or 0;
          W.left_peek = u;
          W.right_peek = o;
          W.left_damage = f;
          W.right_damage = M;
          local J = f >= 1;
          local P = M >= 1;
          if (J or P) and ((J and P) or (y >= 1)) then
            return "both"
          end
          if J and (not P) then
            return "left"
          elseif P and (not J) then
            return "right"
          end
          return "none"
        end
        local J = false;
        local y = -1;
        function r.is_last_tick_before_peek(self)
          local P = p[23]();
          local f = J;
          local u = self:get_peek_side() ~= "none";
          if (not f) and u then
            y = P;
          end
          J = u;
          if (y ~= -1) and (y == P) then
            return true
          end
          return false
        end
        function r.debug_peek_points_paint()
          local J = p[32]();
          if (not J) or (not p[50](J)) then
            return
          end
          local y = p[52]();
          if (not y) or (y == 0) or (not p[50](y)) then
            return
          end
          if L then
            for P, f in pairs(L) do
              local L, u = p[126](f.x, f.y, f.z);
              if L and u then
                local f
                if K and (K > 0) then
                  f = {0, 255, 0, 220};
                else
                  f = {255, 0, 0, 220};
                end
                p[130](L, u, f[1], f[2], f[3], f[4], 5, 0, 1);
                local f = {[0] = "HEAD", [2] = "CHEST", [6] = "STOMACH"};
                if f[P] then
                  p[131](L + 8, u - 5, 255, 255, 255, 180, nil, 0, f[P]);
                end
              end
            end
          end
          local L = h(p[39](y, 0));
          if L then
            local P, f = p[126](L.x, L.y, L.z);
            if P and f then
              if K and (K > 0) then
                p[130](P, f, 255, 0, 0, 220, 8, 0, 1);
                p[131](P + 10, f, 255, 0, 0, 255, nil, 0, "THREAT");
              else
                p[130](P, f, 0, 0, 255, 220, 8, 0, 1);
                p[131](P + 10, f, 0, 0, 255, 255, nil, 0, "THREAT (SAFE)");
              end
            end
          end
          if W.left_peek and W.right_peek then
            local L, P = p[126](W.left_peek.x, W.left_peek.y, W.left_peek.z);
            if L and P then
              if W.left_damage > 0 then
                p[130](L, P, 0, 255, 255, 220, 10, 0, 1);
                p[131](L + 12, P - 8, 0, 255, 255, 255, nil, 0, "LEFT EXPOSED");
              else
                p[130](L, P, 120, 120, 120, 120, 10, 0, 1);
                p[131](L + 12, P - 8, 120, 120, 120, 180, nil, 0, "LEFT SAFE");
              end
              p[131](L + 12, P + 5, 255, 255, 255, 200, nil, 0, string.format("DMG: %.0f", W.left_damage));
            end
            local L, P = p[126](W.right_peek.x, W.right_peek.y, W.right_peek.z);
            if L and P then
              if W.right_damage > 0 then
                p[130](L, P, 255, 255, 0, 220, 10, 0, 1);
                p[131](L + 12, P - 8, 255, 255, 0, 255, nil, 0, "RIGHT EXPOSED");
              else
                p[130](L, P, 120, 120, 120, 120, 10, 0, 1);
                p[131](L + 12, P - 8, 120, 120, 120, 180, nil, 0, "RIGHT SAFE");
              end
              p[131](L + 12, P + 5, 255, 255, 255, 200, nil, 0, string.format("DMG: %.0f", W.right_damage));
            end
            if W.head_damage then
              local L = h(p[39](J, 0));
              if L then
                local P, f = p[126](L.x, L.y, L.z);
                if P and f then
                  if W.head_damage > 0 then
                    p[130](P, f, 255, 100, 0, 180, 7, 0, 1);
                  end
                  p[131](P + 10, f, 255, 255, 255, 200, nil, 0, string.format("HEAD: %.0f", W.head_damage));
                end
              end
            end
          end
          local L, W = p[57]();
          local P = L / 2;
          local L = W - 100;
          local W = r:get_peek_side();
          local f = string.format("PEEK STATUS: %s", W:upper());
          local u = ((W == "none") and {100, 255, 100, 255}) or {255, 100, 100, 255};
          p[131](P, L, u[1], u[2], u[3], u[4], "c", 0, f);
          if K then
            p[131](P, L + 15, 255, 255, 255, 255, "c", 0, string.format("BEST DAMAGE: %.0f", K));
          end
          local L = h(p[46](J));
          local K = h(p[46](y));
          if L and K then
            local W, J = p[126](L.x, L.y, L.z + 64);
            local L, y = p[126](K.x, K.y, K.z + 64);
            if W and J and L and y then
              p[132](W, J, L, y, 255, 255, 255, 100);
            end
          end
        end
      end
    -- deobfuscated and skadooshed by mr pompieru
      do
        local L = function(K, W)
          if (K == 0) and (W == 0) then
            return 0
          end
          return p[156](p[152](W, K))
        end;
        local function K(W, J, y, P, f)
          local u = {};
          local M = p[40]();
          local o = p[31]();
          local X = p[32]();
          for b = 1, o do
            if p[47](M, "m_bConnected", b) ~= 1 then
              goto K
            end
            if p[47](M, "m_bAlive", b) ~= 1 then
              goto K
            end
            if (not y) and (b == X) then
              goto K
            end
            if J then
              if (not W) and p[33](b) then
                goto K
              end
            elseif not p[33](b) then
              goto K
            end
            if (not P) and p[42](b) then
              goto K
            end
            if (not f) and (select(5, p[34](b)) <= 0) then
              goto K
            end
            u[#u + 1] = b;
            ::K::
          end
          return u
        end
        local W = function(J)
          while J > 180 do
            J = J - 360;
          end
          while J < -180 do
            J = J + 360;
          end
          return J
        end;
        local function J(y)
          local P = h(p[91]());
          local f = h(p[93]());
          local u = nil;
          local M = 180;
          for o = 1, #y do
            local X = y[o];
            local y = h(p[46](X));
            local o = p[161](W((L(P.x - y.x, P.y - y.y) - f.y) + 180));
            if o < M then
              M = o;
              u = X;
            end
          end
          return u
        end
        function r.is_enemy_in_dormant()
          local L = J(K(true, false, false, true, false));
          if (L ~= nil) and p[42](L) then
            return true
          end
          return false
        end
      end
    -- deobfuscated and skadooshed by mr pompieru
      local L = {};
    -- deobfuscated and skadooshed by mr pompieru
      do
        local K = {};
        L.debug = {state = "unknown", side = 1, current_delay_mode = "unknown", ticks_until_switch = 0, is_frozen = false, freeze_ticks_left = 0, freeze_chance = 0};
        local W = {last_tickbase = 0, jitter_counter = 0, sequence_history = {}, max_history = 10};
        local function J(y, P)
          local f = p[144](y / p[28]());
          local y = f + P;
          local P = (((y % 2) == 0) and 2) or 3;
          local y = (((W.jitter_counter % 5) == 0) and 1) or 0;
          return P + y
        end
        local function y(P)
          table.insert(W.sequence_history, 1, P);
          if #W.sequence_history > W.max_history then
            table.remove(W.sequence_history);
          end
        end
        local function P(f, u)
          local M = f[u .. "_delay_mode"];
          local o = f[u .. "_delay_value"];
          local X = f[u .. "_delay_min"];
          local b = f[u .. "_delay_max"];
          if M == "static" then
            return o
          elseif M == "random" then
            return p[150](X, b)
          elseif M == "fluctuate" then
            local t = (X + b) / 2;
            local z = (b - X) / 2;
            return p[154](t + (p[163](p[26]() * 2) * z))
          elseif M == "flick" then
            local t = u .. "_flick_timer";
            if f[t] > 0 then
              f[t] = f[t] - 1;
              return 1
            else
              f[t] = p[150](3, 6);
              return o
            end
          elseif M == "ways" then
            return o
          elseif M == "wave" then
            local t = u .. "_wave_time";
            f[t] = f[t] + 0.1;
            local z = (p[163](f[t]) * 0.5) + 0.5;
            return p[154](X + ((b - X) * z))
          elseif M == "pulse" then
            local t = u .. "_pulse_active";
            f[t] = not f[t];
            return (f[t] and X) or b
          elseif M == "adaptive" then
            local f = {X, b, o, X, b};
            local u = (W.jitter_counter % #f) + 1;
            return f[u]
          elseif M == "chaotic" then
            local f = (p[23]() * 997) + (W.jitter_counter * 7919);
            p[147](f);
            local f = {2, 1, 3, 1, 2};
            local u = p[150](1, 9);
            local M = 0;
            for t, z in ipairs(f) do
              M = M + z;
              if u <= M then
                return p[154](X + (((b - X) * (t - 1)) / (#f - 1)))
              end
            end
            return o
          end
          return o
        end
        local function f(u, M, o)
          if u.randomize_amount > 0 then
            local X = p[23]();
            local b = X;
            if o then
              local t = 0;
              for z = 1, #o do
                t = t + string.byte(o, z);
              end
              b = X + t;
            end
            p[147](b);
            local o = p[150](-u.randomize_amount, u.randomize_amount);
            return M + o
          end
          return M
        end
        local function u(M, o)
          o = o or {};
          K[M] = {left_delay_mode = (o.left_delay_mode or "static"), left_delay_value = (o.left_delay_value or 1), left_delay_min = (o.left_delay_min or 1), left_delay_max = (o.left_delay_max or 1), left_offset = (o.left_offset or 0), left_flick_timer = 0, left_wave_time = 0, left_pulse_active = false, right_delay_mode = (o.right_delay_mode or "static"), right_delay_value = (o.right_delay_value or 1), right_delay_min = (o.right_delay_min or 1), right_delay_max = (o.right_delay_max or 1), right_offset = (o.right_offset or 0), right_flick_timer = 0, right_wave_time = 0, right_pulse_active = false, randomize_amount = (o.randomize_amount or 0), base_offset = (o.base_offset or 0), freeze_chance = (o.freeze_chance or 0), freeze_time = (o.freeze_time or 0), freeze_cooldown = (o.freeze_cooldown or 0), is_frozen = false, freeze_until_tick = 0, last_freeze_tick = 0, last_switch_tick = 0, current_side = 1, next_switch_delay = (o.right_delay_value or 1), ways_pattern = {1, -1, 1, 1, -1, -1}, ways_index = 1, enemy_ping = 0};
          return K[M]
        end
        local function M(o)
          if (o.freeze_chance <= 0) or (o.freeze_time <= 0) then
            return false
          end
          local X = p[23]();
          local b = (X * 7919) + 31;
          p[147](b);
          local b = p[150](1, 10000);
          local t = o.freeze_chance * 100;
          local z = o.freeze_cooldown or 0;
          if z > 0 then
            local n = o.last_freeze_tick or 0;
            if (X - n) < z then
              return false
            end
          end
          local z = b <= t;
          if z then
            o.last_freeze_tick = X;
          end
          return z
        end
        function L.get(o, X, b)
          if not K[o] then
            u(o, X);
          end
          local u = K[o];
          if X then
            for t, z in pairs(X) do
              u[t] = z;
            end
          end
          if b.chokedcommands ~= 0 then
            return u.current_side
          end
          local X = p[23]();
          local t = p[32]();
          local z = p[47](t, "m_nTickBase");
          if (u.left_delay_mode == "adaptive") or (u.right_delay_mode == "adaptive") or (u.left_delay_mode == "chaotic") or (u.right_delay_mode == "chaotic") then
            if ((W.last_tickbase + J(u.enemy_ping or 0, b.chokedcommands)) < z) or (W.last_tickbase > z) then
              W.last_tickbase = z;
              W.jitter_counter = W.jitter_counter + 1;
            end
          end
          if u.is_frozen then
            if X >= u.freeze_until_tick then
              u.is_frozen = false;
            else
              L.debug.state = o;
              L.debug.side = u.current_side;
              L.debug.current_delay_mode = ((u.current_side == -1) and u.left_delay_mode) or u.right_delay_mode;
              L.debug.ticks_until_switch = u.next_switch_delay - (X - u.last_switch_tick);
              L.debug.is_frozen = u.is_frozen;
              L.debug.freeze_ticks_left = (u.is_frozen and (u.freeze_until_tick - X)) or 0;
              L.debug.freeze_chance = u.freeze_chance;
              return u.current_side
            end
          end
          if (X - u.last_switch_tick) >= u.next_switch_delay then
            if (u.left_delay_mode == "ways") or (u.right_delay_mode == "ways") then
              u.current_side = u.ways_pattern[u.ways_index];
              u.ways_index = (u.ways_index % #u.ways_pattern) + 1;
            else
              u.current_side = -u.current_side;
            end
            y(u.current_side);
            u.last_switch_tick = X;
            local J = ((u.current_side == -1) and "left") or "right";
            u.next_switch_delay = P(u, J);
            if M(u) then
              u.is_frozen = true;
              u.freeze_until_tick = X + u.freeze_time;
            end
          end
          L.debug.state = o;
          L.debug.side = u.current_side;
          L.debug.current_delay_mode = ((u.current_side == -1) and u.left_delay_mode) or u.right_delay_mode;
          L.debug.ticks_until_switch = u.next_switch_delay - (X - u.last_switch_tick);
          L.debug.is_frozen = u.is_frozen;
          L.debug.freeze_ticks_left = (u.is_frozen and (u.freeze_until_tick - X)) or 0;
          L.debug.freeze_chance = u.freeze_chance;
          return u.current_side
        end
        function L.get_offset(J)
          if not K[J] then
            return 0
          end
          local y = K[J];
          local J = y.current_side * y.base_offset;
          if (y.left_offset ~= 0) and (y.right_offset ~= 0) then
            J = ((y.current_side == -1) and y.left_offset) or y.right_offset;
          end
          local P = ((y.current_side == -1) and "left") or "right";
          return f(y, J, P)
        end
        function L.reset()
          for J, J in pairs(K) do
            J.last_switch_tick = 0;
            J.current_side = 1;
            J.ways_index = 1;
            J.left_flick_timer = 0;
            J.left_wave_time = 0;
            J.right_flick_timer = 0;
            J.left_right_time = 0;
            J.is_frozen = false;
            J.freeze_until_tick = 0;
          end
          W.last_tickbase = 0;
          W.jitter_counter = 0;
          W.sequence_history = {};
        end
      end
      function r.setup(self, K, W)
        r.peek_side = r:get_peek_side();
        r.last_tick_before_peek = r:is_last_tick_before_peek();
        r.enemy_in_dormant = r:is_enemy_in_dormant();
        local J = r._last_peek_tick_time or 0;
        local y = p[30]();
        if r.last_tick_before_peek then
          r._last_peek_tick_time, J = y, y;
          r.show_last_tick, r.time_left = true, 3;
        elseif J and ((y - J) <= 3) then
          r.show_last_tick = true;
          r.time_left = p[151](0, p[144](3 - (y - J)));
          if r.time_left <= 0 then
            r.show_last_tick = false;
            r.time_left = 0;
            r._last_peek_tick_time = nil;
          end
        else
          r.show_last_tick = false;
          r.time_left = 0;
          r._last_peek_tick_time = nil;
        end
        local J = {yaw_base = "At targets", yaw_offset = 0, yaw_jitter = "Off", jitter_offset = 0, body_yaw = "Opposite", body_yaw_angle = 0, fs_body_yaw = true};
        local y = p[32]();
        local P = h(p[46](y));
        local y = 0;
        local f = s.state;
        local function u(M, o, X)
          J.body_yaw = M;
          J.body_yaw_angle = o;
          J.fs_body_yaw = X or false;
        end
        local M = p[52]();
        if M then
          local o = C.get_cheat(M);
          r.threat_cheat = (o and o.cheat_long) or "unknown";
          r.state = string.format("Preset [%s]", r.threat_cheat);
          local o = p[47](M, "m_iPing") or 0;
          local X = h(p[46](M));
          y = p[144](P.z - X.z);
          if K == "Default" then
            if r.threat_cheat == "neverlose" then
              if f == "Moving" then
                if r.last_tick_before_peek then
                  if r.peek_side == "left" then
                    u("Static", 90);
                  elseif r.peek_side == "right" then
                    u("Static", -90);
                  else
                    u("Jitter", 180, true);
                  end
                elseif r.show_last_tick then
                  r.state = string.format("Dynamic [%s]", r.threat_cheat);
                  u("Jitter", 180, true);
                end
              elseif r.peek_side == "left" then
                u("Static", -90);
              elseif r.peek_side == "right" then
                u("Static", 90);
              elseif r.peek_side == "both" then
                u("Jitter", 180);
              end
            elseif r.threat_cheat == "gamesense" then
              if r.peek_side == "left" then
                u("Static", 90);
              elseif r.peek_side == "right" then
                u("Static", -90);
              elseif r.peek_side == "both" then
                u("Jitter", 180);
              end
            elseif r.peek_side == "left" then
              u("Static", -90);
            elseif r.peek_side == "right" then
              u("Static", 90);
            elseif r.peek_side == "both" then
              u("Jitter", 180);
            end
          elseif K == "Experimental" then
            if (s.additional_state == "Fake lag") or ((y > 120) and (s.hp > 93)) then
              r.state = ((s.additional_state == "Fake lag") and "Fake lag") or "Height advantage";
              u("Off", 0);
            else
              local K = {Standing = {left_delay_mode = "flick", left_delay_value = 3, right_delay_mode = "random", right_delay_min = 1, right_delay_max = 3, left_offset = -31, right_offset = 31}, Moving = (function()
                local y = {neverlose = {left_delay_mode = "adaptive", left_delay_value = 1, left_delay_min = 1, left_delay_max = 14, right_delay_mode = "adaptive", right_delay_value = 1, right_delay_min = 1, right_delay_max = 14, left_offset = -31, right_offset = 33, randomize_amount = 0, enemy_ping = o}, gamesense = {left_delay_mode = "chaotic", left_delay_value = 2, left_delay_min = 1, left_delay_max = 5, right_delay_mode = "chaotic", right_delay_value = 4, right_delay_min = 1, right_delay_max = 8, left_offset = -29, right_offset = 37, randomize_amount = 2, enemy_ping = o}, unknown = {left_offset = -26, right_offset = 32, randomize_amount = 2}};
                local P = r.threat_cheat;
                if (P ~= "neverlose") and (P ~= "gamesense") then
                  P = "unknown";
                end
                return y[P]
              end)(), Walking = {left_delay_mode = "ways", left_delay_value = 2, left_delay_min = 10, left_delay_max = 18, right_delay_mode = "wave", right_delay_value = 17, right_delay_min = 6, right_delay_max = 9, left_offset = -27, right_offset = 31, randomize_amount = 0}, Crouching = {left_offset = -21, right_offset = 34}, Sneaking = {left_offset = -21, right_offset = 34, randomize_amount = 9}, ["In air"] = (function()
                local y = {neverlose = {left_delay_mode = "adaptive", left_delay_value = 1, left_delay_min = 1, left_delay_max = 3, right_delay_mode = "adaptive", right_delay_value = 1, right_delay_min = 1, right_delay_max = 3, left_offset = -5, right_offset = -2, randomize_amount = 4, enemy_ping = o}, gamesense = {left_delay_mode = "adaptive", left_delay_value = 6, left_delay_min = 1, left_delay_max = 4, right_delay_mode = "adaptive", right_delay_value = 1, right_delay_min = 1, right_delay_max = 6, left_offset = -31, right_offset = 40, randomize_amount = 1, enemy_ping = o}, unknown = {left_delay_mode = "random", left_delay_min = 1, left_delay_max = 4, right_delay_mode = "random", right_delay_min = 1, right_delay_max = 3, base_offset = 3, randomize_amount = 0}};
                local P = r.threat_cheat;
                if (P ~= "neverlose") and (P ~= "gamesense") then
                  P = "unknown";
                end
                return y[P]
              end)(), ["In air-crouch"] = (function()
                local y = {neverlose = {left_delay_mode = "adaptive", left_delay_value = 1, left_delay_min = 1, left_delay_max = 3, right_delay_mode = "adaptive", right_delay_value = 1, right_delay_min = 1, right_delay_max = 3, left_offset = -36, right_offset = 44, randomize_amount = 8, enemy_ping = o}, gamesense = {left_delay_mode = "chaotic", left_delay_value = 3, left_delay_min = 1, left_delay_max = 6, right_delay_mode = "wave", right_delay_value = 4, left_offset = -27, right_offset = 38, randomize_amount = 3, enemy_ping = o}, unknown = {left_delay_mode = "adaptive", left_delay_value = 2, left_delay_min = 1, left_delay_max = 5, right_delay_mode = "adaptive", right_delay_value = 4, right_delay_min = 1, right_delay_max = 8, left_offset = -31, right_offset = 42, randomize_amount = 2, enemy_ping = o}};
                local P = r.threat_cheat;
                if (P ~= "neverlose") and (P ~= "gamesense") then
                  P = "unknown";
                end
                return y[P]
              end)()};
              local y = f;
              local P = y:lower():gsub("^%l", string.upper);
              local M = K[P];
              local K = L.get(y, M, W);
              u("Static", K * 90);
              local K = L.get_offset(y);
              J.yaw_offset = K;
            end
          end
        else
          r.state = "Searching";
        end
        if ((s.weapon == "Knife") or (s.weapon == "Taser")) and (f == "In air-crouch") then
          r.state = "Safe head";
          J.yaw_offset = 0;
          J.yaw_jitter = "Off";
          J.jitter_offset = 0;
          u("Off", 0);
        end
        return J
      end
      function r.push(self, K)
        K = K or {};
        c.aa.angles.enabled:override(true);
        local W = K.pitch or "Down";
        local J = K.pitch_angle or 0;
        c.aa.angles.pitch[1]:override(W);
        c.aa.angles.pitch[2]:override(F.clamp(J, -89, 89));
        local W = K.yaw_base or "At targets";
        c.aa.angles.yaw_base:override(W);
        local W = K.yaw or "180";
        local J = K.yaw_offset or 0;
        c.aa.angles.yaw[1]:override(W);
        c.aa.angles.yaw[2]:override(F.clamp(J, -180, 180));
        local W = K.yaw_jitter or "Off";
        local J = K.jitter_offset or 0;
        c.aa.angles.yaw_jitter[1]:override(W);
        c.aa.angles.yaw_jitter[2]:override(J);
        local W = K.body_yaw or "Off";
        local J = K.body_yaw_angle or 180;
        local y = K.fs_body_yaw or false;
        c.aa.angles.body_yaw[1]:override(W);
        c.aa.angles.body_yaw[2]:override(J);
        c.aa.angles.fs_body_yaw:override(y);
      end
      function r.cleanup()
      end
      local function K(W, J, y, P)
        return {name = W, value = J, color = (y or {255, 255, 255, 180}), b = (P or false)}
      end
      function r.debug()
        local W = p[32]();
        if not p[50](W) then
          return
        end
        local W = c.aa.angles;
        local J = {K("pitch", W.pitch[1]:get():lower()), K("pitch_angle", W.pitch[2]:get()), K("yaw", W.yaw[1]:get():lower()), K("offset", W.yaw[2]:get()), K("yaw_jitter", W.yaw_jitter[1]:get():lower()), K("jitter_offset", W.yaw_jitter[2]:get()), K("body_yaw_type", W.body_yaw[1]:get():lower()), K("body_yaw", string.format("%d (%d / %d\194\176)", W.body_yaw[2]:get(), s.body_yaw, s.desync)), K("fs_body_yaw", W.fs_body_yaw:get())};
        table.insert(J, {name = " ", color = {255, 255, 255, 255}, b = false});
        local W = p[52]();
        local y = L.debug;
        if W and y then
          local P = ((y.side == 1) and "right") or "left";
          local f = ((y.side == 1) and {255, 255, 0, 255}) or {0, 255, 255, 255};
          table.insert(J, K("inverter_state", y.state:lower() or "unknown", {200, 200, 200, 255}, false));
          table.insert(J, K("inverter_side", P, f, true));
          table.insert(J, K("current_delay_mode", y.current_delay_mode or "unknown", {255, 200, 100, 255}, false));
          table.insert(J, K("next_switch", string.format("%dt", y.ticks_until_switch or 0), {180, 180, 255, 255}, false));
          if y.is_frozen then
            table.insert(J, K("frozen", string.format("true (%dt left)", y.freeze_ticks_left or 0), {255, 100, 100, 255}, true));
          else
            table.insert(J, K("freeze_chance", string.format("%d%%", y.freeze_chance or 0), {160, 160, 160, 255}, false));
          end
          table.insert(J, {name = " ", color = {255, 255, 255, 255}, b = false});
        end
        table.insert(J, K("peeking", r.peek_side ~= "none", ((r.peek_side ~= "none") and {0, 255, 0, 255}) or {255, 0, 0, 255}, r.peek_side ~= "none"));
        table.insert(J, K("last_tick_before_peek", (r.show_last_tick and ("true (" .. r.time_left .. ")")) or "false", (r.show_last_tick and {155, 190, 220, 255}) or {200, 200, 200, 255}, r.show_last_tick));
        if r.peek_side ~= "none" then
          local y = {left = {0, 255, 255, 255}, right = {255, 255, 0, 255}, both = {128, 128, 255, 255}};
          table.insert(J, K("peek_side", r.peek_side, y[r.peek_side] or {255, 255, 255, 255}, r.peek_side ~= "none"));
        end
        local y = p[43](W);
        local P = y ~= "unknown";
        table.insert(J, K("target", y, (P and {195, 255, 155, 255}) or {160, 160, 160, 255}, P));
        if P then
          local y = C.get_cheat(W).cheat_long_colored or "unknown";
          table.insert(J, K("cheat", y, ((y ~= "unknown") and {255, 255, 255, 255}) or {160, 160, 160, 255}, y ~= "unknown"));
        end
        local C, C = p[57]();
        local K = (C / 2) + 30;
        for C, W in ipairs(J) do
          local J
          if W.name == " " then
            J = W.name;
          else
            J = string.format("%s: %s", W.name, tostring(W.value));
          end
          local y = W.color or {255, 255, 255, 255};
          p[131](20, K + ((C - 1) * 12), y[1], y[2], y[3], y[4], (W.b and "b") or "", 0, J);
        end
      end
      p[95]("paint", r.debug);
      p[56]("player_death", function(C)
        local K = p[54](C.userid);
        if K == p[32]() then
          L.reset();
        end
      end);
      p[56]("round_start", L.reset);
    end
    -- deobfuscated and skadooshed by mr pompieru
    local C = {};
    -- deobfuscated and skadooshed by mr pompieru
    local L = {};
    -- deobfuscated and skadooshed by mr pompieru
    do
      local storage_key = "emberlashkoxoxoxofam";
      local K = p[121](storage_key) or {};
      if type(K) ~= "table" then K = {} end
      local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
      local alphabet_index = {};
      for idx = 1, #alphabet do
        alphabet_index[alphabet:sub(idx, idx)] = idx - 1;
      end
      local function encode64(value)
        local out = {};
        for idx = 1, #value, 3 do
          local a, b, c = value:byte(idx, idx + 2);
          local n = a * 65536 + (b or 0) * 256 + (c or 0);
          out[#out + 1] = alphabet:sub(math.floor(n / 262144) % 64 + 1, math.floor(n / 262144) % 64 + 1);
          out[#out + 1] = alphabet:sub(math.floor(n / 4096) % 64 + 1, math.floor(n / 4096) % 64 + 1);
          out[#out + 1] = b and alphabet:sub(math.floor(n / 64) % 64 + 1, math.floor(n / 64) % 64 + 1) or "=";
          out[#out + 1] = c and alphabet:sub(n % 64 + 1, n % 64 + 1) or "=";
        end
        return table.concat(out);
      end
      local function decode64(value)
        if type(value) ~= "string" then return nil, "Invalid Base64 data" end
        value = value:gsub("%s", ""):gsub("-", "+"):gsub("_", "/");
        if #value == 0 or value:find("[^%w%+/%=]") then return nil, "Invalid Base64 characters" end
        local unpadded = value:gsub("=+$", "");
        if unpadded:find("=", 1, true) or #value - #unpadded > 2 or #unpadded % 4 == 1 then
          return nil, "Invalid Base64 padding"
        end
        value = unpadded .. string.rep("=", (4 - #unpadded % 4) % 4);
        local out = {};
        for idx = 1, #value, 4 do
          local a, b, c, d = value:sub(idx, idx), value:sub(idx + 1, idx + 1), value:sub(idx + 2, idx + 2), value:sub(idx + 3, idx + 3);
          if alphabet_index[a] == nil or alphabet_index[b] == nil then return nil, "Invalid Base64 sequence" end
          local n = alphabet_index[a] * 262144 + alphabet_index[b] * 4096 + (alphabet_index[c] or 0) * 64 + (alphabet_index[d] or 0);
          out[#out + 1] = string.char(math.floor(n / 65536) % 256);
          if c ~= "=" then out[#out + 1] = string.char(math.floor(n / 256) % 256) end
          if d ~= "=" then out[#out + 1] = string.char(n % 256) end
        end
        return table.concat(out);
      end
      local function valid_snapshot(value)
        return type(value) == "table" or (type(value) == "string" and #value > 0);
      end
      local function valid_name(value)
        return type(value) == "string" and #value > 0;
      end
      local function normalize(source, fallback, depth)
        depth = (depth or 0) + 1;
        if depth > 9 then return nil, "Too many legacy config layers" end
        if type(source) == "table" then
          if source.code == nil then
            if valid_name(fallback) then return {name = fallback, code = source} end
            return nil, "Configuration has no saved settings"
          end
          local name = valid_name(source.name) and source.name or fallback;
          if not valid_name(name) then return nil, "Configuration has no name" end
          local code = source.code;
          if type(code) == "table" then
            if code.code ~= nil and valid_name(code.name) then
              local inner, reason = normalize(code, name, depth);
              if not inner then return nil, reason end
              inner.name = name;
              return inner
            end
            return {name = name, code = code};
          end
          if type(code) == "string" then
            local trimmed = code:match("^%s*(.-)%s*$");
            if trimmed:sub(1, 11) == "emberlash::" then
              local inner, reason = normalize(code, name, depth);
              if not inner then return nil, reason end
              inner.name = name;
              return inner
            end
            if trimmed:sub(1, 1) == "{" then
              local ok, parsed = pcall(json.parse, trimmed);
              if ok and type(parsed) == "table" and valid_name(parsed.name) and parsed.code ~= nil then
                local inner, reason = normalize(parsed, name, depth);
                if not inner then return nil, reason end
                inner.name = name;
                return inner
              end
            end
            if #code == 0 then return nil, "Configuration contains empty settings" end
            return {name = name, code = code};
          end
          return nil, "Unsupported saved settings type";
        end
        if type(source) ~= "string" then return nil, "Unsupported config input" end
        local value = source:match("^%s*(.-)%s*$");
        local payload = value:match("^emberlash::(.-)::emberlash$");
        if payload then
          local decoded, reason = decode64(payload);
          if not decoded then return nil, reason end
          local ok, parsed = pcall(json.parse, decoded);
          if not ok then
            if valid_name(fallback) and #decoded > 0 then
              return {name = fallback, code = decoded};
            end
            return nil, "Legacy config payload contains invalid JSON"
          end
          return normalize(parsed, fallback, depth);
        end
        if value:find("emberlash::", 1, true) then return nil, "Invalid Emberlash config wrapper" end
        if value:sub(1, 1) == "{" or value:sub(1, 1) == "[" or value:sub(1, 1) == '"' then
          local ok, parsed = pcall(json.parse, value);
          if ok and (type(parsed) == "table" or type(parsed) == "string") then
            if type(parsed) == "table" and parsed.code == nil and not valid_name(fallback) then
              return nil, "Imported config is missing its name and settings"
            end
            return normalize(parsed, fallback, depth);
          end
          if not valid_name(fallback) then return nil, "Imported config contains invalid JSON" end
        end
        if value:match("^[%w%+/%=_%-]+$") and #value >= 8 then
          local decoded = decode64(value);
          if decoded then
            local ok, parsed = pcall(json.parse, decoded);
            if ok and type(parsed) == "table" and parsed.code ~= nil then
              return normalize(parsed, fallback, depth);
            end
          end
        end
        if valid_name(fallback) and #source > 0 then return {name = fallback, code = source} end
        return nil, "Unrecognized configuration format";
      end
      local function pack(record)
        if type(record) ~= "table" or not valid_name(record.name) or not valid_snapshot(record.code) then
          return nil, "Configuration cannot be exported"
        end
        local ok, serialized = pcall(json.stringify, record);
        if not ok or type(serialized) ~= "string" then
          return nil, "Could not encode configuration: " .. tostring(serialized)
        end
        return "emberlash::" .. encode64(serialized) .. "::emberlash";
      end
      local function persist()
        p[122](storage_key, K);
        p[123]();
      end
      function L.capture(self, name)
        if not valid_name(name) then return nil, "Config name is empty" end
        if type(C.save) ~= "function" then return nil, "PUI config is not initialized" end
        local ok, snapshot = pcall(C.save, C);
        if not ok then return nil, "PUI save failed: " .. tostring(snapshot) end
        if not valid_snapshot(snapshot) then return nil, "PUI returned no settings" end
        return {name = name, code = snapshot};
      end
      function L.export(self, name)
        local snapshot, reason = self:capture(name or "Untitled");
        if not snapshot then return nil, reason end
        return pack(snapshot);
      end
      function L.export_entry(self, idx)
        local entry = K[idx];
        if not entry then return nil, "No config is selected" end
        local parsed, reason = normalize(entry, type(entry) == "table" and entry.name or nil);
        if not parsed then return nil, reason end
        return pack(parsed);
      end
      function L.import(self, value)
        local parsed, reason = normalize(value, type(value) == "table" and value.name or nil);
        if not parsed then return nil, reason end
        if type(C.load) ~= "function" then return nil, "PUI config is not initialized" end
        local previous;
        if type(C.save) == "function" then
          local saved, result = pcall(C.save, C);
          if saved and valid_snapshot(result) then previous = result end
        end
        local ok, result, message = pcall(C.load, C, parsed.code);
        if not ok or result == false then
          if previous ~= nil then pcall(C.load, C, previous) end
          return nil, "PUI config load failed: " .. tostring(ok and (message or result) or result)
        end
        return parsed;
      end
      function L.get_configs()
        local names = {};
        for idx, entry in ipairs(K) do
          names[idx] = (type(entry) == "table" and valid_name(entry.name) and entry.name) or "Invalid saved config";
        end
        return names;
      end
      function L.get(self, idx)
        return K[idx];
      end
      function L.delete(self, idx)
        if not K[idx] then return false end
        table.remove(K, idx);
        persist();
        return true;
      end
      function L.create(self, name, data)
        if not valid_name(name) then return nil, "Config name is empty" end
        local parsed, reason = normalize(data, name);
        if not parsed then return nil, reason end
        K[#K + 1] = {name = name, code = parsed.code};
        persist();
        return #K;
      end
      function L.save(self, idx, data)
        if not K[idx] then return nil, "Config not found" end
        local name = type(K[idx]) == "table" and K[idx].name or nil;
        if not valid_name(name) then return nil, "Config has an invalid name" end
        local parsed, reason = normalize(data, name);
        if not parsed then return nil, reason end
        K[idx] = {name = name, code = parsed.code};
        persist();
        return true;
      end
      function L.create_from_encoded_data(self, encoded)
        local parsed, reason = normalize(encoded);
        if not parsed then return nil, reason end
        local original = parsed.name;
        local name = original;
        local suffix = 0;
        local names = self:get_configs();
        local function taken(candidate)
          for _, current in ipairs(names) do
            if candidate == current then return true end
          end
          return false;
        end
        while taken(name) do
          suffix = suffix + 1;
          name = original .. "(" .. suffix .. ")";
        end
        local idx, failure = self:create(name, parsed);
        if not idx then return nil, failure end
        parsed.name = name;
        return parsed, idx;
      end
      defer(persist);
    end
    local K = {aa = {angles = S.group("AA", "Anti-aimbot angles"), fake_lag = S.group("AA", "Fake lag"), other = S.group("AA", "Other")}};
    -- deobfuscated and skadooshed by mr pompieru
    local W = {};
    function W.lock(J, y, P)
      if U.level < (P or 2) then
        local P = function(f)
          p[72](0.1, function()
            f:set(y or false);
          end);
        end;
        J:set_callback(P, true);
        J:set_enabled(false);
      end
      return J
    end
    S.macros.gray = "\0073d3d3dff";
    S.macros.exploit = "\7abab61ff";
    S.macros.sub = " \0077d7d7dff\226\134\170\r ";
    S.macros.seperation = "\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128\226\148\128";
    -- deobfuscated and skadooshed by mr pompieru
    do
      W.space = K.aa.angles:label("\nspace");
      W.toggle = K.aa.angles:checkbox(string.format("\226\139\134\226\156\180\239\184\142\203\154\239\189\161\226\139\134 \11%s %s\r \7ce9f9fff[%s]", U.name:lower(), U.version, U.build:lower()));
      local function J(y)
        local P = c.aa.angles;
        if y:get() then
          P.yaw[2]:depend({P.yaw[1], 666}, {P.yaw[2], 666});
          P.pitch[2]:depend({P.pitch[1], 666}, {P.pitch[2], 666});
          P.yaw_jitter[1]:depend({P.yaw[1], 666}, {P.yaw[2], 666});
          P.yaw_jitter[2]:depend({P.yaw[1], 666}, {P.yaw[2], 666}, {P.yaw_jitter[1], 666}, {P.yaw_jitter[2], 666});
          P.body_yaw[2]:depend({P.body_yaw[1], 666});
          P.fs_body_yaw:depend({P.body_yaw[1], 666});
        end
      end
      W.toggle:set_callback(J);
      S.traverse({c.aa, W.space}, function(J)
        J:depend({W.toggle, false});
        if J.hotkey then
          J.hotkey:depend({W.toggle, false});
        end
      end);
    end
    W.tabs = {};
    W.tabs.main = K.aa.angles:combobox("\nTab", {"Home", "Settings", "Anti-aimbot angles", "\7b9ddf1ffGingerbread Shop! \226\139\134\226\128\162\226\157\133"});
    S.traverse(W.tabs, function(J)
      J:depend({W.toggle, true});
    end);
    W.configuration = {};
    W.configuration.space = K.aa.angles:label("\nspace");
    W.configuration.cant_export_reason1 = K.aa.fake_lag:label("You can't export your config because it");
    W.configuration.cant_export_reason1_1 = K.aa.fake_lag:label("only contains \11your personal settings");
    W.configuration.cant_export_reason1_2 = K.aa.fake_lag:label("and \11keybinds\r.");
    W.configuration.cant_export_reason2 = K.aa.other:label("Configs do not include \11shareable content\r.");
    W.configuration.cant_export_reason3 = K.aa.other:label("There is no benefit in sharing your");
    W.configuration.cant_export_reason3_1 = K.aa.other:label("config with others.");
    W.configuration.cant_export_reason4 = K.aa.other:label("Anti-aimbot angles config only stores your");
    W.configuration.cant_export_reason4_1 = K.aa.other:label("\11personal functions and binds\r.");
    -- deobfuscated and skadooshed by mr pompieru
    do
      local J = {list = {}, id = 1};
      local function y()
        local name = W.configuration.name:get();
        name = type(name) == "string" and name:match("^%s*(.-)%s*$") or "";
        if name == "" then name = "Config" end
        return name;
      end
      local function P()
        if #L:get_configs() == 0 then
          print("No configs available.");
          return nil
        end
        local entry = L:get(J.id);
        if not entry then print("Config not found.") end
        return entry
      end
      local function f()
        local entry = P();
        if not entry then return end
        local imported, reason = L:import(entry);
        if not imported then
          print("Config load failed: " .. tostring(reason));
          return
        end
        cvar.play:invoke_callback("ambient\\tones\\elev1");
        print("Config loaded successfully.");
      end
      local function u()
        local name = y();
        local snapshot, reason = L:capture(name);
        if not snapshot then
          print("Config save failed: " .. tostring(reason));
          return
        end
        local entry = L:get(J.id);
        local idx;
        if entry and entry.name == name then
          idx, reason = L:save(J.id, snapshot);
          if idx then idx = J.id end
        else
          idx, reason = L:create(name, snapshot);
        end
        if not idx then
          print("Config save failed: " .. tostring(reason));
          return
        end
        J.id = idx;
        cvar.play:invoke_callback("ambient\\tones\\elev1");
        print("Config saved successfully.");
      end
      local function M()
        if not P() then return end
        if L:delete(J.id) then
          J.id = math.max(1, math.min(J.id, #L:get_configs()));
          cvar.play:invoke_callback("ambient\\tones\\elev1");
          print("Config deleted successfully.");
        end
      end
      local function export_selected()
        local encoded, reason = L:export_entry(J.id);
        if not encoded then
          print("Config export failed: " .. tostring(reason));
          return
        end
        local ok, result, detail = pcall(clipboard.set, encoded);
        if not ok or result == false or (result == nil and detail ~= nil) then
          print("Config export failed: " .. tostring(ok and (detail or result) or result));
          return
        end
        print("Saved config copied to clipboard.");
      end
      local function import_clipboard()
        local ok, encoded, detail = pcall(clipboard.get);
        if not ok then
          print("Config import failed: " .. tostring(encoded));
          return
        end
        if type(encoded) ~= "string" or encoded == "" then
          print("Config import failed: " .. tostring(detail or "Clipboard is empty"));
          return
        end
        local imported, idx = L:create_from_encoded_data(encoded);
        if not imported then
          print("Invalid config data: " .. tostring(idx));
          return
        end
        J.id = idx;
        print("Config imported successfully.");
      end
      W.configuration.list = K.aa.angles:listbox("\nConfig list", ((#L:get_configs() > 0) and L:get_configs()) or {"Empty"});
      W.configuration.name = K.aa.angles:textbox("\nConfig name");
      W.configuration.save = K.aa.angles:button("Save", u);
      W.configuration.load = K.aa.angles:button("Load", f);
      W.configuration.delete = K.aa.angles:button("Delete", M);
      W.configuration.export = K.aa.angles:button("Export", export_selected);
      W.configuration.import = K.aa.angles:button("Import", import_clipboard);
      W.configuration.list:set_callback(function(control)
        local idx = (tonumber(control:get()) or 0) + 1;
        local count = #L:get_configs();
        if count == 0 then
          J.id = 1;
          return
        end
        J.id = math.max(1, math.min(idx, count));
        local entry = L:get(J.id);
        if entry and type(entry.name) == "string" then
          W.configuration.name:set(entry.name);
        end
      end);
      p[56]("paint_ui", function()
        if not S.is_menu_open() then return end
        local names = L:get_configs();
        local changed = #names ~= #J.list;
        if not changed then
          for idx, name in ipairs(names) do
            if J.list[idx] ~= name then changed = true; break end
          end
        end
        if changed then
          local wanted = math.max(1, math.min(J.id, #names));
          J.list = names;
          W.configuration.list:update(#names > 0 and names or {"Empty"});
          if #names > 0 then
            J.id = wanted;
            W.configuration.list:set(wanted - 1);
          else
            J.id = 1;
            W.configuration.list:set(0);
          end
          return
        end
        if #names > 0 then
          local selected = (tonumber(W.configuration.list:get()) or 0) + 1;
          selected = math.max(1, math.min(selected, #names));
          if J.id ~= selected then J.id = selected end
        end
      end);
      S.traverse(W.configuration, function(control)
        control:depend({W.toggle, true}, {W.tabs.main, "Home"});
      end);
    end
    W.information = {};
    W.information.name = K.aa.fake_lag:label(string.format("Welcome back, \11%s\r!", U.username));
    W.information.build = K.aa.fake_lag:label(string.format("You're using \11%s\r build of %s \11%s\r.", U.build, U.name, U.version));
    W.information.space = K.aa.fake_lag:label("\nspace");
    W.information.changelog = K.aa.fake_lag:label("Changelog:");
    W.information.log = K.aa.fake_lag:label("[\01118/12/25\r] - Added peek bot, resolver,");
    W.information.log_2 = K.aa.fake_lag:label("and other rage functions.");
    S.traverse(W.information, function(L)
      L:depend({W.toggle, true}, {W.tabs.main, "Settings"});
    end);
    W.statistics = {};
    W.statistics.label = K.aa.other:label("\11\238\139\188\r  Statistics");
    W.statistics.separation = K.aa.other:label("\12<gray>\12<seperation>");
    W.statistics.hours_played = K.aa.other:label("\12<gray>Hours played \226\151\166: \0110");
    W.statistics.times_loaded = K.aa.other:label("\12<gray>Times loaded \226\151\166: \0110");
    W.statistics.enemies_killed = K.aa.other:label("\12<gray>Enemies killed \226\151\166: \0110");
    W.statistics.hitrate = K.aa.other:label("\12<gray>Hitrate \226\151\166: \0110%");
    W.statistics.gingerbread_earned = K.aa.other:label("\12<gray>Gingerbread earned \226\151\166: \0110");
    S.traverse(W.statistics, function(L)
      L:depend({W.toggle, true}, {W.tabs.main, "Settings"});
    end);
    W.settings = {};
    W.settings.r_space = K.aa.angles:label("\nspace");
    W.settings.r_label = K.aa.angles:label("\11\238\132\174\r  Ragebot");
    W.settings.r_separation = K.aa.angles:label("\12<gray>\12<seperation>");
    W.settings.resolver = K.aa.angles:checkbox("\11\226\128\167\226\130\138\203\154 \226\152\129\239\184\143\226\139\133\226\153\161\240\147\130\131 \224\163\170 \214\180\214\182\214\184\226\152\190.\r  Resolver");
    W.settings.predict = K.aa.angles:checkbox("CVar manipulation");
    W.settings.aimbot_helper = K.aa.angles:checkbox("Aimbot helper");
    W.settings.aimbot_helper:set_enabled(false);
    W.settings.aimbot_helper_label = K.aa.angles:label("Will \11prefer/force\r body aim and");
    W.settings.aimbot_helper_label_2 = K.aa.angles:label("safe points if needed automatically.");
    W.settings.aimbot_helper_label:depend(W.settings.aimbot_helper);
    W.settings.aimbot_helper_label_2:depend(W.settings.aimbot_helper);
    W.settings.jump_scout = K.aa.angles:checkbox("Jump scout helper");
    W.settings.jump_scout_label = K.aa.angles:label("Will adjust your \11hit chance,");
    W.settings.jump_scout_label_2 = K.aa.angles:label("\11auto stop\r & etc automatically.");
    W.settings.jump_scout_label:depend(W.settings.jump_scout);
    W.settings.jump_scout_label_2:depend(W.settings.jump_scout);
    W.settings.ideal_tick = K.aa.angles:checkbox("Ideal tick", 0);
    W.settings.ideal_tick_settings = K.aa.angles:multiselect("\nIdeal tick settings", {"Double tap", "Freestanding", "Auto peek"});
    W.settings.ideal_tick_settings:depend(W.settings.ideal_tick);
    W.settings.swap_on_quick_peek = K.aa.angles:checkbox("Swap to knife with auto peek  [SSG-08]");
    W.settings.unsafe_recharge = K.aa.angles:checkbox("\12<exploit>Unsafe exploit recharge");
    W.settings.duck_peek_assist_fix = K.aa.angles:checkbox("Crouch with duck peek assist");
    W.settings.auto_exploit = K.aa.angles:checkbox("Auto exploit switch");
    W.settings.auto_exploit_states = K.aa.angles:multiselect("\nAuto exploit states", {"Standing", "Walking", "Crouching", "Sneaking"});
    W.settings.auto_exploit_avoid = K.aa.angles:multiselect("Auto exploit avoid", {"Pistols", "Desert eagle", "Auto snipers", "Desert eagle + Crouch"});
    S.traverse({W.settings.auto_exploit_states, W.settings.auto_exploit_avoid}, function(L)
      L:depend(W.settings.auto_exploit);
    end);
    W.settings.auto_teleport = K.aa.angles:checkbox("Auto break lag compensation", 0);
    W.settings.auto_teleport:set_enabled(false);
    W.settings.peek_bot = K.aa.angles:checkbox("Peek bot", 0);
    W.settings.dormant = K.aa.angles:checkbox("Break local player dormancy");
    W.settings.dormant:set_enabled(false);
    W.settings.dormant_mode = K.aa.angles:combobox("\nBreak local player dormancy mode", {"Ghost", "Random"});
    W.settings.dormant_mode:depend(W.settings.dormant);
    W.settings.v_space = K.aa.angles:label("\nspace");
    W.settings.v_label = K.aa.angles:label("\11\226\139\134\226\152\129\239\184\142\226\139\134\r  Visuals");
    W.settings.v_separation = K.aa.angles:label("\12<gray>\12<seperation>");
    W.settings.accent_label = K.aa.angles:label("Accent color");
    W.settings.accent = K.aa.angles:color_picker("Accent color", 159, 166, 205);
    W.settings.force_watermark = K.aa.angles:checkbox("Force branded watermark");
    W.settings.crosshair = K.aa.angles:checkbox("Crosshair indicators");
    W.settings.arrow = K.aa.angles:checkbox("Angle arrow");
    W.settings.scope = K.aa.angles:checkbox("Custom scope");
    W.settings.scope_color = K.aa.angles:color_picker("\nScope color", 159, 166, 205);
    W.settings.scope_color_2 = K.aa.angles:color_picker("\nScope color 2", 159, 166, 205, 0);
    W.settings.scope_exclude = K.aa.angles:multiselect("\nScope exclude", {"Top", "Bottom", "Left", "Right"});
    W.settings.scope_gap = K.aa.angles:slider("\nScope gap", 0, 100, 10, true, "\226\134\185");
    W.settings.scope_size = K.aa.angles:slider("\nScope size", 5, 400, 30, true, "%");
    S.traverse({W.settings.scope_color, W.settings.scope_color_2, W.settings.scope_exclude, W.settings.scope_gap, W.settings.scope_size}, function(L)
      L:depend(W.settings.scope);
    end);
    W.settings.zoom = K.aa.angles:checkbox("Animated zoom");
    W.settings.zoom_fov = K.aa.angles:slider("\nZoom FOV", 1, 100, 10, true, "%");
    W.settings.zoom_speed = K.aa.angles:slider("\nZoom speed", 1, 45, 10, true, "ms");
    S.traverse({W.settings.zoom_fov, W.settings.zoom_speed}, function(L)
      L:depend(W.settings.zoom);
    end);
    W.settings.damage = K.aa.angles:checkbox("Damage indicator");
    W.settings.damage:set_enabled(false);
    W.settings.watermark = K.aa.angles:checkbox("Watermark");
    W.settings.watermark:set_enabled(false);
    W.settings.keybinds = K.aa.angles:checkbox("Keybind list");
    W.settings.keybinds:set_enabled(false);
    W.settings.spectators = K.aa.angles:checkbox("Spectator list");
    W.settings.spectators:set_enabled(false);
    W.settings.panel = K.aa.angles:checkbox("Multi panel");
    W.settings.panel:set_enabled(false);
    W.settings.logger = K.aa.angles:checkbox("Event logger");
    W.settings.logger_on_screen = K.aa.angles:checkbox("\12<sub> On screen");
    W.settings.logger_on_screen:depend(W.settings.logger):set_enabled(false);
    W.settings.side = K.aa.angles:checkbox("Side indicators");
    W.settings.side:set_enabled(false);
    W.settings.markers = K.aa.angles:checkbox("Markers");
    W.settings.markers:set_enabled(false);
    W.settings.marker_list = K.aa.angles:multiselect("\nMarker list", {"On hit", "On miss", "Damage"});
    W.settings.marker_list:depend(W.settings.markers);
    W.settings.m_space = K.aa.angles:label("\nspace");
    W.settings.m_label = K.aa.angles:label("\11\238\132\149\r  Miscellaneous");
    W.settings.m_separation = K.aa.angles:label("\12<gray>\12<seperation>");
    W.settings.ratio = K.aa.angles:checkbox("Aspect ratio");
    W.settings.ratio_width = K.aa.angles:slider("\nWidth", 1, 195, 100, true, "%");
    W.settings.ratio_width:depend(W.settings.ratio);
    W.settings.viewmodel = K.aa.angles:checkbox("Viewmodel");
    W.settings.viewmodel_in_scope = K.aa.angles:checkbox("\12<sub> In scope");
    W.settings.viewmodel_center = K.aa.angles:checkbox("\12<sub> Center in scope");
    W.settings.viewmodel_center:depend(W.settings.viewmodel, W.settings.viewmodel_in_scope);
    W.settings.viewmodel_fov = K.aa.angles:slider("\nFOV", 0, 120, 68, true, "\194\176");
    W.settings.viewmodel_x = K.aa.angles:slider("\nX", -100, 100, 0, true, "u", 0.1);
    W.settings.viewmodel_y = K.aa.angles:slider("\nY", -100, 100, 0, true, "u", 0.1);
    W.settings.viewmodel_z = K.aa.angles:slider("\nZ", -100, 100, 0, true, "u", 0.1);
    S.traverse({W.settings.viewmodel_in_scope, W.settings.viewmodel_fov, W.settings.viewmodel_x, W.settings.viewmodel_y, W.settings.viewmodel_z}, function(L)
      L:depend(W.settings.viewmodel);
    end);
    W.settings.animation_breaker = K.aa.angles:checkbox("Animation breaker");
    W.settings.anim_in_moving = K.aa.angles:combobox("Moving", {"Off", "Static", "Jitter"});
    W.settings.anim_in_air = K.aa.angles:combobox("In air", {"Off", "Static", "Jitter", "Walking"});
    W.settings.anim_etc = K.aa.angles:multiselect("Add-ons", {"Zero pitch on land", "Disable balance adjustment", "Smooth yaw angles", "Smooth player animation"});
    S.traverse({W.settings.anim_in_moving, W.settings.anim_in_air, W.settings.anim_etc}, function(L)
      L:depend(W.settings.animation_breaker);
    end);
    W.settings.edge_stop = K.aa.angles:checkbox("Stop on edge", 0);
    W.settings.edge_stop:set_enabled(false);
    W.settings.optimization = K.aa.angles:checkbox("Optimization");
    W.settings.optimization:set_enabled(false);
    W.settings.trash_talk = K.aa.angles:checkbox("Trash talk");
    W.settings.trash_talk:set_enabled(false);
    W.settings.trash_talk_mode = K.aa.angles:combobox("\nTrash talk mode", {"Emberlash", "Aggressive"});
    W.settings.trash_talk_type = K.aa.angles:multiselect("\nTrash talk type", {"Kill", "Death", "Miss"});
    S.traverse({W.settings.trash_talk_mode, W.settings.trash_talk_type}, function(L)
      L:depend(W.settings.trash_talk);
    end);
    W.settings.clan_tag = K.aa.angles:checkbox("Clan tag spammer");
    S.traverse(W.settings, function(L)
      L:depend({W.toggle, true}, {W.tabs.main, "Settings"});
    end);
    W.aa = {};
    S.traverse(W.aa, function(L)
      L:depend({W.toggle, true}, {W.tabs.main, "Anti-aimbot angles"});
    end);
    W.angles = {};
    W.angles.space = K.aa.angles:label("\nspace");
    W.angles.type_label = K.aa.angles:label("Why are there two anti-aim types?");
    W.angles.type_label_2 = K.aa.angles:label("\12<gray>\226\128\162 \11Default\r: Most stable and reliable");
    W.angles.type_label_3 = K.aa.angles:label("semi-static angles.");
    W.angles.type_label_4 = K.aa.angles:label("\12<gray>\226\128\162 \11Experimental\r: Adaptive jitter");
    W.angles.type_label_5 = K.aa.angles:label("angles, more unpredictable, may be");
    W.angles.type_label_6 = K.aa.angles:label("luck-based or inconsistent.");
    W.angles.type = K.aa.angles:combobox("\nDefault anti-aim", {"Default", "Experimental"});
    W.angles.defensive = K.aa.angles:multiselect("Defensive anti-aim", {"Safe head", "Bait", "In air", "Walking", "Weapon events"});
    W.angles.unsafe = K.aa.angles:checkbox("\12<sub> \12<exploit>Unsafe states");
    W.angles.us_states = K.aa.angles:multiselect("\nUnsafe defensive anti-aim", {"Standing", "Manual angles", "Freestanding"});
    W.angles.us_states:depend(W.angles.unsafe);
    S.traverse(W.angles, function(L)
      L:depend({W.toggle, true}, {W.tabs.main, "Anti-aimbot angles"});
    end);
    W.hotkeys = {};
    W.hotkeys.space = K.aa.angles:label("\nspace");
    W.hotkeys.static = K.aa.angles:checkbox("Static manual angles");
    W.hotkeys.left = K.aa.angles:hotkey("Manual left");
    W.hotkeys.right = K.aa.angles:hotkey("Manual right");
    W.hotkeys.forward = K.aa.angles:hotkey("Manual forward");
    W.hotkeys.reset = K.aa.angles:hotkey("Manual reset");
    W.hotkeys.edge_yaw = K.aa.angles:hotkey("Edge yaw");
    W.hotkeys.freestanding = K.aa.angles:hotkey("Freestanding");
    W.hotkeys.disablers = K.aa.angles:multiselect("Freestanding state disablers", unpack({table.unpack(T, 1, #T - 2)}));
    S.traverse(W.hotkeys, function(T)
      T:depend({W.toggle, true}, {W.tabs.main, "Anti-aimbot angles"});
    end);
    W.addons = {};
    W.addons.anti_backstab = K.aa.fake_lag:checkbox("Anti-backstab");
    W.addons.legit_aa = K.aa.fake_lag:checkbox("Anti-aim on use");
    W.addons.fast_ladder = K.aa.fake_lag:checkbox("Fast ladder");
    W.addons.defensive_legs = K.aa.fake_lag:checkbox("\12<exploit>Leg movement exploit");
    W.addons.defensive_peek = K.aa.fake_lag:checkbox("\12<exploit>Defensive on peek fix");
    W.addons.defensive_peek_label = K.aa.fake_lag:label("\7FFAA00FFExperimental Feature!");
    W.addons.defensive_peek_label_2 = K.aa.fake_lag:label("May improve some peeking scenarios,");
    W.addons.defensive_peek_label_3 = K.aa.fake_lag:label("but can also create new issues or risks.");
    S.traverse({W.addons.defensive_peek_label, W.addons.defensive_peek_label_2, W.addons.defensive_peek_label_3}, function(T)
      T:depend(W.addons.defensive_peek);
    end);
    W.addons.shit_aa = K.aa.other:multiselect("PAKETA AA on", {"Warm-up", "If enemies dead"});
    W.addons.shit_aa:set_enabled(false);
    S.traverse(W.addons, function(T)
      T:depend({W.toggle, true}, {W.tabs.main, "Anti-aimbot angles"});
    end);
    W.shop = {};
    W.shop.space = K.aa.angles:label("\nspace");
    W.shop.balance = K.aa.fake_lag:label("Your balance: \0110 gingerbreads");
    W.shop.welcome = K.aa.other:label("Step into the \7b9ddf1ffGingerbread Shop\r, where");
    W.shop.welcome_1 = K.aa.other:label("winter magic awaits!");
    W.shop.space_2 = K.aa.other:label("\nspace");
    W.shop.welcome_2 = K.aa.other:label("Browse our frosty selection of exclusive");
    W.shop.welcome_3 = K.aa.other:label("treats, crafted to help you chill and");
    W.shop.welcome_4 = K.aa.other:label("outplay your foes in true snowbound style.");
    W.shop.welcome_5 = K.aa.other:label("But hurry\226\128\148\11lilith\r features will melt away");
    W.shop.welcome_6 = K.aa.other:label("when \7b9ddf1ffwinter\r comes to an end!");
    W.shop.space_3 = K.aa.other:label("\nspace");
    W.shop.welcome_7 = K.aa.other:label("Earn \11gingerbreads\r, brave the chill\226\128\148");
    W.shop.welcome_8 = K.aa.other:label("join the quest and rule the \7b9ddf1ffwinter\r!");
    W.shop.label = K.aa.angles:label("Products");
    W.shop.list = K.aa.angles:listbox("\nList", {"Empty"});
    W.shop.buy = K.aa.angles:button("Buy!");
    S.traverse(W.shop, function(T)
      T:depend({W.toggle, true}, {W.tabs.main, "\7b9ddf1ffGingerbread Shop! \226\139\134\226\128\162\226\157\133"});
    end);
    C = S.setup({W.settings, W.angles, W.hotkeys, W.addons});
    -- deobfuscated and skadooshed by mr pompieru
    local C = {};
    -- deobfuscated and skadooshed by mr pompieru
    do
      C.dev_url = "offline://emberlash";
      C.api_secret = "local";
      C.auth_secret = "local";
      local T
    -- deobfuscated and skadooshed by mr pompieru
      do
        local L, K, J, y, P, f, u, M, o, X, b = table.unpack or unpack, table.concat, string.byte, string.char, string.rep, string.sub, string.format, p[154], p[144], p[162], p[151];
        local t, z, n, G, Q, k, V
        function n(R, w)
          return (R * (2 ^ w)) % 4294967296
        end
        function G(R, w)
          R = (R % 4294967296) / (2 ^ w);
          return R - (R % 1)
        end
        function Q(R, w)
          R = (R % 4294967296) * (2 ^ w);
          local w = R % 4294967296;
          return w + ((R - w) / 4294967296)
        end
        function k(R, w)
          R = (R % 4294967296) / (2 ^ w);
          local w = R % 1;
          return (w * 4294967296) + (R - w)
        end
        local R = {};
        for w = 0, 65535 do
          local g = w % 256;
          local N = (w - g) / 256;
          local B = 0;
          local d = 1;
          while (g * N) ~= 0 do
            local x = g % 2;
            local I = N % 2;
            B = B + (x * I * d);
            g = (g - x) / 2;
            N = (N - I) / 2;
            d = d * 2;
          end
          R[w] = B;
        end
        local function w(g, N, B)
          local d = g % 4294967296;
          local x = N % 4294967296;
          local I = d % 256;
          local E = x % 256;
          local O = R[I + (E * 256)];
          g = d - I;
          N = (x - E) / 256;
          I = g % 65536;
          E = N % 256;
          O = O + (R[I + E] * 256);
          g = (g - I) / 256;
          N = (N - E) / 256;
          I = (g % 65536) + (N % 256);
          O = O + (R[I] * 65536);
          O = O + (R[((g + N) - I) / 256] * 16777216);
          if B then
            O = (d + x) - (B * O);
          end
          return O
        end
        function t(R, g)
          return w(R, g)
        end
        function z(R, g, N)
          if N then
            g = w(g, N, 2);
          end
          return w(R, g, 2)
        end
        function V(R)
          return u("%08x", R % 4294967296)
        end
        local u, R, w, g = {}, {}, {}, {};
        local N = {[224] = {}, [256] = g};
        local B, d = {[384] = {}, [512] = w}, {[384] = {}, [512] = g};
        local x = {};
        local function I(E, O, a, A, U5, p5)
          for m5 = U5, (p5 + U5) - 1, 64 do
            for U5 = 1, 16 do
              m5 = m5 + 4;
              local p5, h5, S5, Y5 = J(a, m5 - 3, m5);
              A[U5] = (((((p5 * 256) + h5) * 256) + S5) * 256) + Y5;
            end
            for a = 17, 64 do
              local U5, p5 = A[a - 15], A[a - 2];
              A[a] = z(k(U5, 7), Q(U5, 14), G(U5, 3)) + z(Q(p5, 15), Q(p5, 13), G(p5, 10)) + A[a - 7] + A[a - 16];
            end
            local a, U5, p5, m5, h5, S5, Y5, C5, i5 = E[1], E[2], E[3], E[4], E[5], E[6], E[7], E[8];
            for v5 = 1, 64 do
              i5 = z(k(h5, 6), k(h5, 11), Q(h5, 7)) + t(h5, S5) + t(-1 - h5, Y5) + C5 + O[v5] + A[v5];
              C5 = Y5;
              Y5 = S5;
              S5 = h5;
              h5 = i5 + m5;
              m5 = p5;
              p5 = U5;
              U5 = a;
              a = i5 + t(m5, p5) + t(a, z(m5, p5)) + z(k(a, 2), k(a, 13), Q(a, 10));
            end
            E[1], E[2], E[3], E[4] = (a + E[1]) % 4294967296, (U5 + E[2]) % 4294967296, (p5 + E[3]) % 4294967296, (m5 + E[4]) % 4294967296;
            E[5], E[6], E[7], E[8] = (h5 + E[5]) % 4294967296, (S5 + E[6]) % 4294967296, (Y5 + E[7]) % 4294967296, (C5 + E[8]) % 4294967296;
          end
        end
        local function Q(k, E, O, a, A, U5, p5, m5)
          for h5 = p5, (m5 + p5) - 1, 128 do
            for p5 = 1, 32 do
              h5 = h5 + 4;
              local m5, S5, Y5, C5 = J(A, h5 - 3, h5);
              U5[p5] = (((((m5 * 256) + S5) * 256) + Y5) * 256) + C5;
            end
            local J, A
            for p5 = 34, 160, 2 do
              local m5, h5, S5, Y5 = U5[p5 - 30], U5[p5 - 31], U5[p5 - 4], U5[p5 - 5];
              J = z(G(m5, 1) + n(h5, 31), G(m5, 8) + n(h5, 24), G(m5, 7) + n(h5, 25)) + z(G(S5, 19) + n(Y5, 13), n(S5, 3) + G(Y5, 29), G(S5, 6) + n(Y5, 26)) + U5[p5 - 14] + U5[p5 - 32];
              A = J % 4294967296;
              U5[p5 - 1] = z(G(h5, 1) + n(m5, 31), G(h5, 8) + n(m5, 24), G(h5, 7)) + z(G(Y5, 19) + n(S5, 13), n(Y5, 3) + G(S5, 29), G(Y5, 6)) + U5[p5 - 15] + U5[p5 - 33] + ((J - A) / 4294967296);
              U5[p5] = A;
            end
            local p5, m5, h5, S5, Y5, C5, i5, v5, l5 = k[1], k[2], k[3], k[4], k[5], k[6], k[7], k[8];
            local Z5, _5, c5, F5, e5, q5, H5, r5, j5 = E[1], E[2], E[3], E[4], E[5], E[6], E[7], E[8];
            for T5 = 1, 80 do
              local D5 = 2 * T5;
              J = z(G(Y5, 14) + n(e5, 18), G(Y5, 18) + n(e5, 14), n(Y5, 23) + G(e5, 9)) + t(Y5, C5) + t(-1 - Y5, i5) + v5 + O[T5] + U5[D5];
              l5 = J % 4294967296;
              j5 = z(G(e5, 14) + n(Y5, 18), G(e5, 18) + n(Y5, 14), n(e5, 23) + G(Y5, 9)) + t(e5, q5) + t(-1 - e5, H5) + r5 + a[T5] + U5[D5 - 1] + ((J - l5) / 4294967296);
              v5 = i5;
              r5 = H5;
              i5 = C5;
              H5 = q5;
              C5 = Y5;
              q5 = e5;
              J = l5 + S5;
              Y5 = J % 4294967296;
              e5 = j5 + F5 + ((J - Y5) / 4294967296);
              S5 = h5;
              F5 = c5;
              h5 = m5;
              c5 = _5;
              m5 = p5;
              _5 = Z5;
              J = l5 + t(S5, h5) + t(m5, z(S5, h5)) + z(G(m5, 28) + n(_5, 4), n(m5, 30) + G(_5, 2), n(m5, 25) + G(_5, 7));
              p5 = J % 4294967296;
              Z5 = j5 + t(F5, c5) + t(_5, z(F5, c5)) + z(G(_5, 28) + n(m5, 4), n(_5, 30) + G(m5, 2), n(_5, 25) + G(m5, 7)) + ((J - p5) / 4294967296);
            end
            J = k[1] + p5;
            A = J % 4294967296;
            k[1], E[1] = A, (E[1] + Z5 + ((J - A) / 4294967296)) % 4294967296;
            J = k[2] + m5;
            A = J % 4294967296;
            k[2], E[2] = A, (E[2] + _5 + ((J - A) / 4294967296)) % 4294967296;
            J = k[3] + h5;
            A = J % 4294967296;
            k[3], E[3] = A, (E[3] + c5 + ((J - A) / 4294967296)) % 4294967296;
            J = k[4] + S5;
            A = J % 4294967296;
            k[4], E[4] = A, (E[4] + F5 + ((J - A) / 4294967296)) % 4294967296;
            J = k[5] + Y5;
            A = J % 4294967296;
            k[5], E[5] = A, (E[5] + e5 + ((J - A) / 4294967296)) % 4294967296;
            J = k[6] + C5;
            A = J % 4294967296;
            k[6], E[6] = A, (E[6] + q5 + ((J - A) / 4294967296)) % 4294967296;
            J = k[7] + i5;
            A = J % 4294967296;
            k[7], E[7] = A, (E[7] + H5 + ((J - A) / 4294967296)) % 4294967296;
            J = k[8] + v5;
            A = J % 4294967296;
            k[8], E[8] = A, (E[8] + r5 + ((J - A) / 4294967296)) % 4294967296;
          end
        end
        do
          local function J(t, n, G, k)
            local E = {};
            local O = 0;
            local a = 0;
            local A = 1;
            for U5 = 1, k do
              local k = 0;
              for p5 = b(1, (U5 + 1) - #n), X(U5, #t) do
                k = k + (t[p5] * n[(U5 + 1) - p5]);
              end
              O = O + (k * G);
              local X = O % 16777216;
              E[U5] = X;
              O = M(O / 16777216);
              a = a + (X * A);
              A = A * 16777216;
            end
            return E, a
          end
          local X, b, t, n = 0, {4, 1, 2, -2, 2}, 4, {1};
          local G, k, E = g, w, 0;
          repeat
            t = t + b[t % 6];
            local O = 1;
            repeat
              O = O + b[O % 6];
              if (O * O) > t then
                X = X + 1;
                local b = t ^ 0.33333333333333;
                local a = J({M(b * 1099511627776)}, n, 1, 2);
                local A, U5 = J(a, J(a, a, 1, 4), -1, 4);
                local p5 = ((a[2] % 65536) * 65536) + M(a[1] / 256);
                local m5 = ((a[1] % 256) * 16777216) + M((U5 * 4.6259292692715e-18 * b) / t);
                R[X], u[X] = p5, m5;
                if X < 17 then
                  b = t ^ 0.5;
                  a = J({M(b * 1099511627776)}, n, 1, 2);
                  A, U5 = J(a, a, -1, 2);
                  p5 = ((a[2] % 65536) * 65536) + M(a[1] / 256);
                  m5 = ((a[1] % 256) * 16777216) + M((U5 * 7.62939453125e-06) / b);
                  N[224][X + E] = m5;
                  G[X + E], k[X + E] = p5, m5;
                  if X == 8 then
                    G, k, E = d[384], B[384], -8;
                  end
                end
                break
              end
            until (t % O) == 0
          until X > 79
        end
        for J = 224, 256, 32 do
          local X, b = {}, {};
          for t = 1, 8 do
            X[t] = z(w[t], 2779096485);
            b[t] = z(g[t], 2779096485);
          end
          Q(X, b, u, R, "SHA-512/" .. tonumber(J) .. "\128" .. P("\0", 115) .. "X", x, 0, 128);
          B[J] = X;
          d[J] = b;
        end
        local function J(X, b)
          local t, z, n = {L(N[X])}, 0, "";
          local function G(k)
            if k then
              if n then
                z = z + #k;
                local w = 0;
                if (n ~= "") and ((#n + #k) >= 64) then
                  w = 64 - #n;
                  I(t, R, n .. f(k, 1, w), x, 0, 64);
                  n = "";
                end
                local g = #k - w;
                local N = g % 64;
                I(t, R, k, x, w, g - N);
                n = n .. f(k, (#k + 1) - N);
                return G
              else
                error("Adding more chunks is not allowed after asking for final result", 2);
              end
            else
              if n then
                local k = {n, "\128", P("\0", ((-9 - z) % 64) + 1)};
                n = nil;
                z = z * 1.1102230246251999e-16;
                for n = 4, 10 do
                  z = (z % 1) * 256;
                  k[n] = y(M(z));
                end
                k = K(k);
                I(t, R, k, x, 0, #k);
                local z = X / 32;
                for X = 1, z do
                  t[X] = V(t[X]);
                end
                t = K(t, "", 1, z);
              end
              return t
            end
          end
          if b then
            return G(b)()
          else
            return G
          end
        end
        local function X(b, t)
          local z, n, G, k = 0, "", {L(B[b])}, {L(d[b])};
          local function L(w)
            if w then
              if n then
                z = z + #w;
                local g = 0;
                if (n ~= "") and ((#n + #w) >= 128) then
                  g = 128 - #n;
                  Q(G, k, u, R, n .. f(w, 1, g), x, 0, 128);
                  n = "";
                end
                local N = #w - g;
                local B = N % 128;
                Q(G, k, u, R, w, x, g, N - B);
                n = n .. f(w, (#w + 1) - B);
                return L
              else
                error("Adding more chunks is not allowed after asking for final result", 2);
              end
            else
              if n then
                local f = {n, "\128", P("\0", ((-17 - z) % 128) + 9)};
                n = nil;
                z = z * 1.1102230246251999e-16;
                for P = 4, 10 do
                  z = (z % 1) * 256;
                  f[P] = y(M(z));
                end
                f = K(f);
                Q(G, k, u, R, f, x, 0, #f);
                local y = o(b / 64);
                for P = 1, y do
                  G[P] = V(k[P]) .. V(G[P]);
                end
                k = nil;
                G = K(G, "", 1, y):sub(1, b / 4);
              end
              return G
            end
          end
          if t then
            return L(t)()
          else
            return L
          end
        end
        local L = {sha224 = function(K)
          return J(224, K)
        end, sha256 = function(K)
          return J(256, K)
        end, sha384 = function(K)
          return X(384, K)
        end, sha512 = function(K)
          return X(512, K)
        end, sha512_224 = function(K)
          return X(224, K)
        end, sha512_256 = function(K)
          return X(256, K)
        end};
        T = L.sha256;
      end
      local function L(K)
        local J = {};
        for y in pairs(K) do
          if y ~= "signature" then
            table.insert(J, y);
          end
        end
        table.sort(J);
        local y = "";
        for P, P in ipairs(J) do
          local J = K[P];
          if type(J) == "table" then
            y = y .. P .. json.stringify(J);
          else
            y = y .. P .. tostring(J);
          end
        end
        return y
      end
      local function K(J, y)
        return T(L(J) .. y)
      end
      local function T()
        return string.format("%d_%d", p[59](), p[66](100000, 999999))
      end
      local function L(J, y, P)
        local f = {data = Y.encode(json.stringify(y))};
        f.signature = K(f, C.api_secret);
        _.post(C.dev_url .. J, {headers = {Authorization = ("Bearer " .. C.auth_secret), ["Content-Type"] = "application/json"}, body = json.stringify(f)}, function(J, y)
          if J and (y.status == 200) then
            local J = json.parse(y.body);
            if P then
              P(J.success or false, J);
            end
          elseif P then
            P(false, {error = "Request failed"});
          end
        end);
      end
      function C.user_state_change(self, J, y)
        local P = {username = U.username, steamid = p[143]().MyPersonaAPI.GetXuid(), state = J};
        if (J == "connect") and y then
          P.server_ip = y;
        end
        local J = {data = Y.encode(json.stringify(P))};
        J.signature = K(J, self.api_secret);
        _.post(self.dev_url .. "/user-state-update", {headers = {["Content-Type"] = "application/json"}, body = json.stringify(J)}, function() end);
      end
      function C.add_balance(self, Y, J)
        L("/products/add-balance", {username = U.username, amount = Y, request_id = T()}, J);
      end
      function C.purchase_product(self, Y, T)
        L("/products/purchase", {username = U.username, product_id = Y}, T);
      end
      function C.get_user_products(self, Y)
        L("/products/user-products", {username = U.username}, Y);
      end
      function C.get_product_data(self, Y, T)
        _.get(self.dev_url .. "/products/" .. tostring(Y), {headers = {Authorization = ("Bearer " .. self.auth_secret)}}, function(Y, L)
          if Y and (L.status == 200) then
            local Y = json.parse(L.body);
            if T then
              T(Y.success or false, Y);
            end
          elseif T then
            T(false, {error = "Request failed"});
          end
        end);
      end
      function C.config_request(self, Y, T, L)
        local J = self.dev_url .. Y;
        if type(T) == "function" then
          L = T;
          _.get(J, {headers = {Authorization = ("Bearer " .. self.auth_secret)}}, function(Y, y)
            if Y and (y.status == 200) then
              L(json.parse(y.body));
            end
          end);
        elseif type(T) == "table" then
          T.timestamp = p[59]();
          T.signature = K(T, self.api_secret);
          _.post(J, {headers = {Authorization = ("Bearer " .. self.auth_secret), ["Content-Type"] = "application/json"}, body = json.stringify(T)}, function(Y, T)
            if Y and (T.status == 200) and L then
              L(json.parse(T.body));
            end
          end);
        else
          error("invalid arg");
        end
      end
    end
    -- deobfuscated and skadooshed by mr pompieru
    local Y = {};
    -- deobfuscated and skadooshed by mr pompieru
    do
    -- deobfuscated and skadooshed by mr pompieru
      local T = {};
      local L = 0;
    -- deobfuscated and skadooshed by mr pompieru
      local K = {};
      local J = true;
      local function y()
        W.shop.balance:set(string.format("Your balance: \11%d gingerbreads", L));
      end
      local function P()
        local f = {};
        if J then
          table.insert(f, "Loading products...");
        elseif #T == 0 then
          table.insert(f, "No products available");
        else
          local u, M, o, X = c.misc.settings.menu_color:get();
          for b, b in ipairs(T) do
            local t
            local z = K[b.id];
            if z then
              t = string.format("%s - \7%s\226\156\148 OWNED\r", b.name, F.rgba_to_hex(u, M, o, X));
            else
              t = string.format("%s - \7%s$%.2f\r", b.name, F.rgba_to_hex(u, M, o, X), b.price);
            end
            table.insert(f, t);
          end
        end
        W.shop.list:update(f);
      end
      function Y.refresh_products()
        J = true;
        _.get(C.dev_url .. "/products", {headers = {Authorization = ("Bearer " .. C.auth_secret)}}, function(_, f)
          if _ and (f.status == 200) then
            local _ = json.parse(f.body);
            if _.success and _.products then
              T = _.products;
              C:get_user_products(function(_, f)
                J = false;
                if _ then
                  K = {};
                  L = f.balance or 0;
                  if f.purchased_products then
                    for _, _ in ipairs(f.purchased_products) do
                      K[_] = true;
                    end
                  end
                  y();
                end
                P();
              end);
            else
              J = false;
              P();
            end
          else
            J = false;
            P();
          end
        end);
      end
      local function _()
        W.shop.list:get();
        local J = W.shop.list:get();
        local f = J + 1;
        if (f < 1) or (f > #T) then
          W.shop.buy:set_enabled(false);
          return
        end
        local J = T[f];
        if K[J.id] then
          W.shop.buy:set_enabled(false);
          return
        end
        if L < J.price then
          W.shop.buy:set_enabled(false);
          return
        end
        W.shop.buy:set_enabled(true);
      end
      local function J()
        local f = W.shop.list:get();
        local u = f + 1;
        if (u < 1) or (u > #T) then
          return
        end
        local f = T[u];
        if K[f.id] then
          print("[Shop] You already own: " .. f.name);
          return
        end
        if L < f.price then
          print("[Shop] Insufficient balance! Need $" .. f.price .. ", have $" .. L);
          return
        end
        print("[Shop] Purchasing: " .. f.name .. "...");
        C:purchase_product(f.id, function(T, u)
          if T then
            p[86]("play ambient\\machines\\zap3");
            print("[Shop] Successfully purchased: " .. f.name);
            K[f.id] = true;
            L = L - f.price;
            y();
            P();
            _();
            if u.product_data then
              print("[Shop] Product data: " .. u.product_data);
            end
          else
            print("[Shop] Purchase failed: " .. tostring(u));
          end
        end);
      end
      Y.refresh_products();
      W.shop.buy:set_callback(J);
      W.shop.list:set_callback(_, true);
    end
    -- deobfuscated and skadooshed by mr pompieru
    do
    -- deobfuscated and skadooshed by mr pompieru
      local Y = {};
    -- deobfuscated and skadooshed by mr pompieru
      do
        Y.current_side = -1;
        Y._pressed_states = {};
        S.traverse({W.hotkeys.left, W.hotkeys.right, W.hotkeys.forward, W.hotkeys.reset}, function(S)
          S:set_callback("On hotkey");
        end);
        local S = {left = H.LEFT, right = H.RIGHT, forward = H.FORWARD};
        function Y.update_hotkeys(self)
          for C, _ in pairs(S) do
            local S = W.hotkeys[C]:get();
            local T = self._pressed_states[C] or false;
            if S and (not T) then
              if self.current_side == _ then
                self.current_side = H.NONE;
              else
                self.current_side = _;
              end
            end
            self._pressed_states[C] = S;
          end
          local S = W.hotkeys.reset:get();
          local C = self._pressed_states.reset or false;
          if S and (not C) then
            self.current_side = H.NONE;
          end
          self._pressed_states.reset = S;
        end
        function Y.run(self, S, C)
          local _ = W.hotkeys.edge_yaw:get();
          local T = W.hotkeys.freestanding:get();
          local L = W.addons.legit_aa:get() and (S.in_use == 1);
          c.aa.angles.edge_yaw:override(_);
          c.aa.angles.freestanding[1]:override(T and (self.current_side == H.NONE) and (not W.hotkeys.disablers:get(s.state)) and (not L));
          c.aa.angles.freestanding[1]:set_hotkey("Always on");
          if self.current_side == H.NONE then
            return false, "Not enabled"
          end
          if (self.current_side < H.LEFT) or (self.current_side > H.FORWARD) then
            return false, "Invalid side"
          end
          C.yaw_base = "Local view";
          C.yaw = "180";
          C.yaw_offset = j[self.current_side];
          if W.hotkeys.static:get() then
            C.yaw_jitter = "Off";
            C.jitter_offset = 0;
            C.body_yaw = "Off";
            C.body_yaw_angle = 0;
          end
          return true
        end
      end
    -- deobfuscated and skadooshed by mr pompieru
      local S = {};
    -- deobfuscated and skadooshed by mr pompieru
      do
        local C = W.angles.defensive;
        S.in_defensive = false;
        S.ticks_left = 0;
        local _ = {max_tickbase = (p[161](p[63]("sv_maxusrcmdprocessticks")) - 1), tickbase_difference = 0, command_number = 0, choked_commands = 0};
        local function j(T)
          _.command_number = T.command_number;
          _.choked_commands = T.chokedcommands;
        end
        local function T(L)
          local K = p[32]();
          local J = p[47](K, "m_nTickBase");
          if L.command_number == _.command_number then
            S.ticks_left = F.clamp(p[161](J - _.tickbase_difference), 0, _.max_tickbase - _.choked_commands);
            _.tickbase_difference = p[151](J, _.tickbase_difference or 0);
            _.command_number = 0;
          end
          if not c.rage.other.fake_duck:get() then
            if (s:get_exploit_hotkey()) and (S.ticks_left > 1) and (S.ticks_left < _.max_tickbase) then
              S.in_defensive = true;
            else
              S.in_defensive = false;
            end
          else
            S.in_defensive = false;
          end
        end
        local function L()
          S.in_defensive = false;
          S.ticks_left = 0;
          _.tickbase_difference = 0;
          _.command_number = 0;
          _.choked_commands = 0;
        end
        local _ = {"STATIC_UP", "STATIC_DOWN", "STATIC_ZERO", "RANDOM", "OSCILLATE", "JITTER", "DISTORT", "SWAY", "UNPREDICTABLE", "STAIR", "WAVE_CHAOS", "SNAP_RANDOM", "PULSE", "SPIRAL", "DRIFT", "HEARTBEAT", "TRIANGLE", "GLITCH", "PENDULUM", "CHAOTIC_BLEND"};
        local K = {"STATIC_LEFT", "STATIC_RIGHT", "RANDOM", "SWAY", "JITTER", "DISTORT", "OSCILLATE", "STEP", "UNPREDICTABLE", "OSCILLATE_EDGES", "WAVE_CHAOS", "SPIN_ACCELERATE", "FAKE_JITTER", "ZONE_SWITCH", "SPIRAL_OUT", "RANDOM_HOLD", "SAWTOOTH", "SPRING", "DOUBLE_SWAY", "ADAPTIVE_CHAOS"};
        local function J(y)
          y = y or {};
          local P = p[23]();
          local f = y.mode or 1;
          if type(f) == "string" then
            for u, M in ipairs(_) do
              if M == f then
                f = u;
                break
              end
            end
          end
          local _ = y.speed or 1;
          local u = y.angle or 45;
          local M = y.max_angle or 89;
          local o = y.intensity or 1;
          if f == 1 then
            local y = p[162](M, 89);
            local X = p[66](-2, 2) * o;
            return p[151](-89, p[162](y + X, 89))
          elseif f == 2 then
            local y = -p[162](M, 89);
            local X = p[66](-2, 2) * o;
            return p[151](-89, p[162](y + X, 89))
          elseif f == 3 then
            local y = p[163](P * 0.005 * _) * 3 * o;
            return p[151](-5, p[162](y, 5))
          elseif f == 4 then
            local y = p[163](P * 0.02);
            local X = M * (0.7 + (0.3 * o));
            return p[66](-X, X) + (y * 10)
          elseif f == 5 then
            local y = 0.03 * _ * (1 + (p[163](P * 0.01) * 0.3));
            local X = u * (0.8 + (0.2 * p[163](P * 0.007)));
            return p[151](-M, p[162](X * p[163](P * y), M))
          elseif f == 6 then
            local y = (((P % 8) < 3) and 1.5) or 0.7;
            local X = u * y * o;
            return p[66](-X, X)
          elseif f == 7 then
            local y = (16 / _) + p[66](-3, 3);
            local X = P % y;
            if X < (y * 0.3) then
              return p[162](M, u) + p[66](-8, 8)
            elseif X < (y * 0.6) then
              return -p[162](M, u) + p[66](-8, 8)
            else
              return p[66](-u * 0.5, u * 0.5)
            end
          elseif f == 8 then
            local y = u * p[163](P * 0.08 * _);
            local X = u * 0.3 * p[163]((P * 0.023 * _) + (math.pi / 4));
            local b = u * 0.15 * p[163](P * 0.041);
            return p[151](-M, p[162](y + X + b, M))
          elseif f == 9 then
            local y = u * p[163]((P * 0.025 * _) + p[66](-8, 8));
            local X = p[66](-18, 18) * o;
            local b = (((P % 17) == 0) and p[66](-30, 30)) or 0;
            return p[151](-M, p[162](y + X + b, M))
          elseif f == 10 then
            local y = p[154](30 / _) + p[66](-5, 5);
            local X = (P / y) % 5;
            local y = {-u, (-u * 0.5), 0, (u * 0.5), u};
            local b = y[X + 1] or 0;
            local y = p[66](-3, 3);
            return p[151](-M, p[162](b + y, M))
          elseif f == 11 then
            local y = u * 0.5 * p[163](P * 0.032 * _);
            local X = u * 0.3 * p[163]((P * 0.051 * _) + 1.2);
            local b = u * 0.2 * p[163]((P * 0.077 * _) + 2.4);
            local t = p[66](-5, 5) * o;
            return p[151](-M, p[162](y + X + b + t, M))
          elseif f == 12 then
            local y = p[154](12 / _);
            if (P % y) == 0 then
              local y = {-M, -u, 0, u, M};
              return y[p[66](1, #y)]
            end
            return 0
          elseif f == 13 then
            local y = 4 * _;
            local X = (P * y) % 100;
            if X < 15 then
              return M
            elseif X < 30 then
              return -M
            elseif X < 45 then
              return u * 0.5
            else
              return -u * 0.3
            end
          elseif f == 14 then
            local y = 1 + ((P * 0.0001 * _) % 3);
            local X = 0.025 * _ * y;
            local y = u * (1 + (p[163](P * 0.008) * 0.4));
            return p[151](-M, p[162](y * p[163](P * X), M))
          elseif f == 15 then
            local y = (P / 8) % 360;
            local X = p[163](y * 0.1) * u;
            local y = p[66](-8, 8) * o;
            return p[151](-M, p[162](X + y, M))
          elseif f == 16 then
            local y = P % p[154](80 / _);
            if y < 8 then
              return u * 0.8
            elseif y < 16 then
              return -u * 0.4
            elseif y < 24 then
              return u * 0.6
            else
              return 0
            end
          elseif f == 17 then
            local y = 60 / _;
            local X = (P % y) / y;
            local y
            if X < 0.5 then
              y = u * ((X * 4) - 1);
            else
              y = u * (3 - (X * 4));
            end
            return p[151](-M, p[162](y, M))
          elseif f == 18 then
            if p[66](1, 100) < (15 * o) then
              return p[66](-M, M)
            end
            local y = u * p[163](P * 0.04 * _);
            if (P % 7) == 0 then
              return -y
            end
            return p[151](-M, p[162](y, M))
          elseif f == 19 then
            local y = 50 / _;
            local X = (u / 89) * math.pi * 0.5;
            local b = u * p[163]((p[155](0.98 / y) * P * 0.1 * _) + X);
            local y = 1 - ((P % 500) * 0.001);
            return p[151](-M, p[162](b * y, M))
          elseif f == 20 then
            local y = P * 0.01 * _;
            local _ = u * p[163](y * 3.14159);
            local f = u * 0.6 * p[163](y * 1.618);
            local X = u * 0.4 * p[148](y * 2.718);
            local y = p[66](-12, 12) * o;
            local u = (((P % 23) == 0) and p[66](-25, 25)) or 0;
            return p[151](-M, p[162](_ + f + X + y + u, M))
          end
          return 0
        end
        local function _(y)
          y = y or {};
          local P = p[23]();
          local f = y.mode or 1;
          if type(f) == "string" then
            for u, M in ipairs(K) do
              if M == f then
                f = u;
                break
              end
            end
          end
          local K = y.speed or 1;
          local u = y.angle or 90;
          local M = y.max_angle or 180;
          local o = y.intensity or 1;
          if f == 1 then
            local y = -p[162](u, M);
            local X = p[66](-3, 3) * o;
            return p[151](-180, p[162](y + X, 180))
          elseif f == 2 then
            local y = p[162](u, M);
            local X = p[66](-3, 3) * o;
            return p[151](-180, p[162](y + X, 180))
          elseif f == 3 then
            local y = ((P / 30) % 3) - 1;
            local X = y * M * 0.6;
            return X + p[66](-M * 0.4, M * 0.4)
          elseif f == 4 then
            local y = u * (0.7 + (0.3 * p[163](P * 0.011)));
            local X = 0.04 * K * (1 + (p[148](P * 0.007) * 0.2));
            return p[151](-M, p[162](y * p[163](P * X), M))
          elseif f == 5 then
            local y = (((P % 12) < 4) and 1.6) or 0.8;
            local X = u * y * o;
            return p[66](-X, X)
          elseif f == 6 then
            local y = (22 / K) + p[66](-4, 4);
            local X = P % y;
            if X < (y * 0.25) then
              return p[162](u, M) + p[66](-12, 12)
            elseif X < (y * 0.5) then
              return -p[162](u, M) + p[66](-12, 12)
            elseif X < (y * 0.75) then
              return p[66](-u * 0.7, u * 0.7)
            else
              return p[163](P * 0.15) * u * 0.5
            end
          elseif f == 7 then
            local y = u * p[163](P * 0.018 * K);
            local X = u * 0.3 * p[163]((P * 0.037 * K) + 0.5);
            return p[151](-M, p[162](y + X, M))
          elseif f == 8 then
            local y = 7 + ((P / 100) % 3);
            local X = p[154](14 / K) + p[66](-2, 2);
            local b = (2 * M) / y;
            local t = (P / X) % y;
            local y = p[66](-5, 5);
            return -M + (t * b) + y
          elseif f == 9 then
            local y = (P / 20) % 4;
            if y == 0 then
              return p[66](-M, M)
            elseif y == 1 then
              return u * p[163](P * 0.045 * K)
            elseif y == 2 then
              return p[66](-u, u) + (p[148](P * 0.03) * u * 0.3)
            else
              local y = (((P % 3) == 0) and p[66](-40, 40)) or 0;
              return y + (p[163](P * 0.02) * u * 0.5)
            end
          elseif f == 10 then
            local y = p[154](48 / K);
            local X = P % y;
            if X < 10 then
              return -M + ((X / 10) * 2 * M)
            elseif X < ((y / 2) - 10) then
              return M
            elseif X < ((y / 2) + 10) then
              return M - ((((X - (y / 2)) + 10) / 10) * 2 * M)
            elseif X < (y - 10) then
              return -M
            else
              return -M + ((((X - y) + 10) / 10) * 2 * M)
            end
          elseif f == 11 then
            local y = u * 0.6 * p[163](P * 0.028 * K);
            local X = u * 0.4 * p[163]((P * 0.047 * K) + 0.8);
            local b = u * 0.25 * p[163]((P * 0.063 * K) + 1.6);
            local t = p[66](-8, 8) * o;
            return p[151](-M, p[162](y + X + b + t, M))
          elseif f == 12 then
            local y = 1 + (P * 0.0002 * K);
            local X = ((P * y * K * 0.5) % 360) - 180;
            return p[151](-M, p[162](X, M))
          elseif f == 13 then
            local y = u * p[163](P * 0.035 * K);
            local X = p[66](-8, 8) * o;
            if (P % 5) == 0 then
              return y + (X * 2)
            end
            return y + X
          elseif f == 14 then
            local y = {-M, -u, 0, u, M};
            local X = p[154](25 / K);
            local b = ((P / X) % #y) + 1;
            local t = (P % X) / X;
            local X = y[b];
            local y = p[163](t * math.pi * 2) * 10 * o;
            return X + y
          elseif f == 15 then
            local y = 1 + ((P % 200) * 0.005);
            local o = P * 0.05 * K;
            local X = p[162](M, u * y);
            return X * p[163](o)
          elseif f == 16 then
            local y = p[154](18 / K);
            if (P % y) == 0 then
              return p[66](-M, M)
            end
            return 0
          elseif f == 17 then
            local y = 70 / K;
            local o = (P % y) / y;
            return -M + (o * 2 * M)
          elseif f == 18 then
            local y = 0.08 * K;
            local o = u * p[163](P * y);
            local y = p[160](0.998, P % 200);
            return p[151](-M, p[162](o * y, M))
          elseif f == 19 then
            local y = u * 0.7 * p[163](P * 0.031 * K);
            local o = u * 0.5 * p[163]((P * 0.019 * K) + (math.pi / 3));
            return p[151](-M, p[162](y + o, M))
          elseif f == 20 then
            local y = (P / 50) % 5;
            if y == 0 then
              return (u * p[163](P * 0.04 * K)) + p[66](-15, 15)
            elseif y == 1 then
              return p[66](-M, M)
            elseif y == 2 then
              return u * p[148](P * 0.055 * K) * p[163](P * 0.023)
            elseif y == 3 then
              local K = (P / 8) % 7;
              return -M + (K * ((2 * M) / 6))
            else
              return (u * p[163](P * 0.03)) + (u * 0.4 * p[148](P * 0.017))
            end
          end
          return 0
        end
        function S.run(self, K, y)
          if (not (W.angles.unsafe:get() and W.angles.us_states:get("Manual angles"))) and (Y.current_side ~= H.NONE) then
            return
          end
          local P = p[32]();
          local f = r:get_freestand_direction();
          if C:get("Bait") then
            if (s.state == "Crouching") or (s.state == "Sneaking") then
              K.force_defensive = true;
              if S.in_defensive then
                y.pitch_angle = p[66](-10, 10);
                y.body_yaw = "Static";
                y.yaw_jitter = "Off";
                y.jitter_offset = 0;
                if f < 0 then
                  y.yaw_offset = -90;
                  y.body_yaw_angle = -90;
                elseif f > 0 then
                  y.yaw_offset = 90;
                  y.body_yaw_angle = 90;
                end
                if (f == 0) or (f < -74) or (f > 74) then
                  y.yaw_jitter = "Center";
                  y.jitter_offset = 180;
                  y.pitch_angle = 0;
                  y.yaw_offset = 0;
                  y.body_yaw_angle = 0;
                  y.body_yaw = "Jitter";
                end
                y.pitch = "Custom";
                y.yaw = "180";
                y.fs_body_yaw = true;
              end
            end
          end
          if C:get("In air") then
            local u = h(p[46](P));
            local M = p[52]();
            if M then
              local o = h(p[46](M));
              p[144](u.z - o.z);
            end
            if s.state == "In air" then
              K.force_defensive = true;
              if S.in_defensive then
                y.pitch = "Custom";
                y.yaw = "180";
                y.body_yaw = "Jitter";
                y.body_yaw_angle = 0;
                y.fs_body_yaw = true;
                y.pitch_angle = J({mode = "HEARTBEAT", speed = 1.2, angle = -45, max_angle = 89, intensity = 1.45});
                y.yaw_offset = _({mode = "SWAY", speed = 0.85, angle = -140, max_angle = 180, intensity = 1.15});
              end
            elseif s.state == "In air-crouch" then
              K.force_defensive = true;
              if S.in_defensive then
                y.pitch = "Custom";
                y.yaw = "180";
                y.body_yaw = "Jitter";
                y.body_yaw_angle = 0;
                y.fs_body_yaw = false;
                if r.threat_cheat == "neverlose" then
                  y.pitch_angle = J({mode = "JITTER", speed = 2.5, angle = 45, max_angle = 75, intensity = 1.25});
                  y.yaw_offset = 0;
                  y.yaw_jitter = "Center";
                  y.jitter_offset = 180;
                else
                  y.pitch_angle = J({mode = "CHAOTIC_BLEND", speed = 2.5, angle = 20, max_angle = 45, intensity = 1.25});
                  y.yaw_offset = _({mode = "SAWTOOTH", speed = 2.3, angle = 110, max_angle = 175, intensity = 1.1});
                end
              end
            end
          end
          if C:get("Walking") then
            if s.state == "Walking" then
              K.force_defensive = true;
              if S.in_defensive then
                if f < 0 then
                  y.yaw_offset = -90;
                else
                  y.yaw_offset = 90;
                end
                y.pitch = "Custom";
                y.pitch_angle = p[66](-10, 10);
                y.yaw = "180";
                y.body_yaw = "Opposite";
                y.body_yaw_angle = 0;
                y.fs_body_yaw = true;
              end
            end
          end
          if W.angles.unsafe:get() then
            if (s.state == "Standing") and W.angles.us_states:get("Standing") then
              K.force_defensive = true;
              if S.in_defensive then
                if f < 0 then
                  y.yaw_offset = -90;
                  y.body_yaw_angle = -90;
                else
                  y.yaw_offset = 90;
                  y.body_yaw_angle = 90;
                end
                y.pitch = "Custom";
                y.pitch_angle = p[66](-10, 10);
                y.yaw = "180";
                y.body_yaw = "Static";
                y.fs_body_yaw = false;
              end
            end
            if (Y.current_side ~= H.NONE) and W.angles.us_states:get("Manual angles") then
              K.force_defensive = false;
              if S.in_defensive then
                if Y.current_side == H.LEFT then
                  y.pitch = "Custom";
                  y.pitch_angle = 0;
                  y.yaw = "180";
                  y.yaw_offset = 90;
                  y.body_yaw = "Opposite";
                  y.body_yaw_angle = 0;
                  y.fs_body_yaw = true;
                elseif Y.current_side == H.RIGHT then
                  y.pitch = "Custom";
                  y.pitch_angle = 0;
                  y.yaw = "180";
                  y.yaw_offset = -90;
                  y.body_yaw = "Opposite";
                  y.body_yaw_angle = 0;
                  y.fs_body_yaw = true;
                end
              end
            end
            if (s.additional_state == "Freestanding") and W.angles.us_states:get("Freestanding") then
              K.force_defensive = false;
              if S.in_defensive then
                if f < 0 then
                  y.yaw_offset = -90;
                else
                  y.yaw_offset = 90;
                end
                y.pitch = "Custom";
                y.pitch_angle = -89;
                y.yaw = "180";
                y.body_yaw = "Opposite";
                y.body_yaw_angle = 0;
                y.fs_body_yaw = true;
              end
            end
          end
          if C:get("Weapon events") then
            local _ = p[37](P);
            local H = p[47](_, "m_bInReload") == 1;
            if H then
              K.force_defensive = true;
              if S.in_defensive then
                y.pitch = "Custom";
                y.pitch_angle = -45;
                y.yaw = "Spin";
                y.yaw_offset = 25;
                y.body_yaw = "Jitter";
                y.body_yaw_angle = 45;
                y.fs_body_yaw = true;
              end
            end
          end
          if C:get("Safe head") then
            if s.state == "In air-crouch" then
              if (s.weapon == "Knife") or (s.weapon == "Taser") then
                K.force_defensive = true;
                if S.in_defensive then
                  y.pitch = "Custom";
                  y.pitch_angle = 0;
                  y.yaw = "180";
                  y.yaw_offset = 180;
                  if r.peek_side == "left" then
                    y.body_yaw = "Static";
                    y.body_yaw_angle = -90;
                  elseif r.peek_side == "right" then
                    y.body_yaw = "Static";
                    y.body_yaw_angle = 90;
                  else
                    y.body_yaw = "Jitter";
                    y.body_yaw_angle = 180;
                  end
                  y.fs_body_yaw = false;
                end
              end
            end
          end
        end
        p[56]("run_command", j);
        p[56]("predict_command", T);
        p[56]("level_init", L);
        p[56]("round_start", L);
        p[56]("round_end", L);
        p[56]("player_death", function(C)
          local _ = p[54](C.userid);
          if _ == p[32]() then
            L();
          end
        end);
      end
    -- deobfuscated and skadooshed by mr pompieru
      local C = {};
      function C.run(_)
        local H = p[49](true);
        local j = p[32]();
        local T = h(p[47](j, "m_vecOrigin"));
        for L = 1, #H do
          local K = h(p[47](H[L], "m_vecOrigin"));
          local J = p[37](H[L]);
          if (p[45](J) == "CKnife") and (T:dist(K) <= 389) then
            local T = h(p[91]());
            local K = h(p[39](H[L], 4));
            local J, y = p[78](H[L], K.x, K.y, K.z, T.x, T.y, T.z);
            if (y == j) or (J == 1) then
              _.pitch = "Down";
              _.yaw_base = "At targets";
              _.yaw = "180";
              _.yaw_offset = 180;
              _.yaw_jitter = "Off";
              _.jitter_offset = 0;
              _.body_yaw = "Static";
              _.body_yaw_angle = 69;
            end
          end
        end
      end
    -- deobfuscated and skadooshed by mr pompieru
      local _ = {};
      function _.run(H, j)
        if H.in_use == 0 then
          return false
        end
        if s.use_active then
          return false
        end
        H.force_defensive = false;
        j.pitch = "Off";
        j.yaw_base = "Local view";
        j.yaw = "180";
        j.yaw_offset = 180;
        H.in_use = 0;
        return true
      end
    -- deobfuscated and skadooshed by mr pompieru
      local H = {};
      function H.run(j)
        local T = p[32]();
        p[93]();
        local L = p[47](T, "m_MoveType");
        local K = p[37](T);
        local T = p[47](K, "m_fThrowTime");
        if (L == 9) and (K ~= nil) and ((T == nil) or (T == 0)) then
          if j.forwardmove > 0 then
            if j.pitch < 45 then
              j.pitch = 89;
              j.in_moveright = 1;
              j.in_moveleft = 0;
              j.in_forward = 0;
              j.in_back = 1;
              if j.sidemove == 0 then
                j.yaw = j.yaw + 90;
              end
              if j.sidemove < 0 then
                j.yaw = j.yaw + 150;
              end
              if j.sidemove > 0 then
                j.yaw = j.yaw + 30;
              end
            end
          elseif j.forwardmove < 0 then
            j.pitch = 89;
            j.in_moveleft = 1;
            j.in_moveright = 0;
            j.in_forward = 1;
            j.in_back = 0;
            if j.sidemove == 0 then
              j.yaw = j.yaw + 90;
            end
            if j.sidemove > 0 then
              j.yaw = j.yaw + 150;
            end
            if j.sidemove < 0 then
              j.yaw = j.yaw + 30;
            end
          end
        end
      end
    -- deobfuscated and skadooshed by mr pompieru
      local j = {};
      function j.run(T)
        if S.in_defensive and (not T.force_defensive) then
          local T = "Never slide";
          if (c.aa.other.leg_movement:get() == "Never slide") or (c.aa.other.leg_movement:get() == "Off") then
            T = "Always slide";
          end
          c.aa.other.leg_movement:override(T);
        else
          c.aa.other.leg_movement:override();
        end
      end
    -- deobfuscated and skadooshed by mr pompieru
      local T = {};
      function T.run(L)
        if not c.rage.other.fake_duck:get() then
          if c.rage.aimbot.double_tap[1]:get() and c.rage.aimbot.double_tap[1].hotkey:get() and (r.peek_side ~= "none") and (r.peek_side ~= "both") then
            L.force_defensive = true;
            if S.ticks_left > 1 then
              L.no_choke = false;
              L.allow_send_packet = false;
            end
          end
        end
      end
      local function L(K)
        local J = W.angles.type:get();
        local y = r:setup(J, K);
        Y:update_hotkeys();
        Y:run(K, y);
        S:run(K, y);
        if W.addons.anti_backstab:get() then
          C.run(y);
        end
        if W.addons.legit_aa:get() then
          _.run(K, y);
        end
        if W.addons.fast_ladder:get() then
          H.run(K);
        end
        if W.addons.defensive_legs:get() then
          j.run(K);
        end
        if W.addons.defensive_peek:get() then
          T.run(K);
        end
        r:push(y);
      end
    -- deobfuscated and skadooshed by mr pompieru
      do
        local S = W.toggle;
        local function Y()
          if S:get() then
            p[56]("setup_command", L);
          else
            p[95]("setup_command", L);
          end
        end
        S:set_callback(Y, true);
      end
    end
    -- deobfuscated and skadooshed by mr pompieru
    local S = {};
    -- deobfuscated and skadooshed by mr pompieru
    do
      local Y = {last_time_counter = 0, hours_played = 0, times_loaded = 0, enemies_killed = 0, shots_hit = 0, shots_missed = 0};
      local function C()
        for _ in pairs(Y) do
          Y[_] = p[121]("mr_emberlash_stats_" .. _) or 0;
        end
      end
      local function _(H)
        if H then
          p[122]("mr_emberlash_stats_" .. H, Y[H]);
          return
        end
        for H in pairs(Y) do
          p[122]("mr_emberlash_stats_" .. H, Y[H]);
        end
      end
      function S.add_kill(H)
        if p[38](p[54](H.userid)) == 0 then
          return
        end
        Y.enemies_killed = Y.enemies_killed + 1;
        _("enemies_killed");
        S.update_ui();
      end
      function S.add_hit(H)
        if p[38](H.target) == 0 then
          return
        end
        Y.shots_hit = Y.shots_hit + 1;
        _("shots_hit");
        S.update_ui();
      end
      function S.add_miss(H)
        if p[38](H.target) == 0 then
          return
        end
        Y.shots_missed = Y.shots_missed + 1;
        _("shots_missed");
        S.update_ui();
      end
      function S.add_playtime()
        local H = p[30]();
        if S.last_time_counter == 0 then
          S.last_time_counter = H;
        end
        if (H - Y.last_time_counter) > 30 then
          Y.hours_played = Y.hours_played + ((H - Y.last_time_counter) / 3600);
          Y.last_time_counter = H;
          _("hours_played");
        end
      end
      function S.get_hitrate()
        local H = Y.shots_hit + Y.shots_missed;
        if H == 0 then
          return 100
        end
        return (Y.shots_hit / H) * 100
      end
      function S.update_ui()
        W.statistics.hours_played:set(string.format("\12<gray>Hours played \226\151\166: \11%.2f", Y.hours_played));
        W.statistics.times_loaded:set("\12<gray>Times loaded \226\151\166: \11" .. Y.times_loaded);
        W.statistics.enemies_killed:set("\12<gray>Enemies killed \226\151\166: \11" .. Y.enemies_killed);
        W.statistics.hitrate:set(string.format("\12<gray>Hitrate \226\151\166: \11%.1f%%", S.get_hitrate()));
      end
      C();
      Y.times_loaded = Y.times_loaded + 1;
      _("times_loaded");
      S.update_ui();
      p[56]("aim_hit", function(Y)
        S.add_hit(Y);
      end);
      p[56]("aim_miss", function(Y)
        S.add_miss(Y);
      end);
      p[56]("player_death", function(Y)
        if p[54](Y.attacker) == p[32]() then
          S.add_kill(Y);
        end
      end);
      p[56]("paint_ui", function()
        S.add_playtime();
      end);
    end
    -- deobfuscated and skadooshed by mr pompieru
    local S = {};
    -- deobfuscated and skadooshed by mr pompieru
    do
    -- deobfuscated and skadooshed by mr pompieru
      do
        local Y = W.settings.resolver;
        local C = vtable_bind("client.dll", "VClientEntityList003", 3, "void*(__thiscall*)(void*, int)");
        local _ = m.typeof("            struct {\n                char pad0[0x18];\n                float anim_update_timer;\n                char pad1[0xC];\n                float started_moving_time;\n                float last_move_time;\n                char pad2[0x10];\n                float last_lby_time;\n                char pad3[0x8];\n                float run_amount;\n                char pad4[0x10];\n                void* entity;\n                void* active_weapon;\n                void* last_active_weapon;\n                float last_client_side_animation_update_time;\n                int last_client_side_animation_update_framecount;\n                float eye_timer;\n                float eye_angles_y;\n                float eye_angles_x;\n                float goal_feet_yaw;\n                float current_feet_yaw;\n                float torso_yaw;\n                float last_move_yaw;\n                float lean_amount;\n                char pad5[0x4];\n                float feet_cycle;\n                float feet_yaw_rate;\n                char pad6[0x4];\n                float duck_amount;\n                float landing_duck_amount;\n                char pad7[0x4];\n                float current_origin[3];\n                float last_origin[3];\n                float velocity_x;\n                float velocity_y;\n                char pad8[0x4];\n                float unknown_float1;\n                char pad9[0x8];\n                float unknown_float2;\n                float unknown_float3;\n                float unknown;\n                float m_velocity;\n                float jump_fall_velocity;\n                float clamped_velocity;\n                float feet_speed_forwards_or_sideways;\n                float feet_speed_unknown_forwards_or_sideways;\n                float last_time_started_moving;\n                float last_time_stopped_moving;\n                bool on_ground;\n                bool hit_in_ground_animation;\n                char pad10[0x4];\n                float time_since_in_air;\n                float last_origin_z;\n                float head_from_ground_distance_standing;\n                float stop_to_full_running_fraction;\n                char pad11[0x4];\n                float magic_fraction;\n                char pad12[0x3C];\n                float world_force;\n                char pad13[0x1CA];\n                float min_yaw;\n                float max_yaw;\n            }**\n        ");
        local function H(j)
          if not j then
            return nil
          end
          local T = C(j);
          if not T then
            return nil
          end
          local j = m.cast(_, m.cast("char*", m.cast("void***", T)) + 39264);
          if (j == nil) or (j[0] == nil) then
            return nil
          end
          return j[0]
        end
        local function _(j)
          local T = C(j);
          if not T then
            return 0
          end
          return m.cast("float*", m.cast("uintptr_t", T) + 620)[0]
        end
        local function C(j)
          if not j then
            return 60
          end
          local T = F.clamp(j.feet_speed_forwards_or_sideways, 0, 1);
          local L = (((j.stop_to_full_running_fraction * -0.3) - 0.2) * T) + 1;
          local K = j.duck_amount;
          if K > 0 then
            L = L + (K * T * (0.5 - L));
          end
          return F.clamp(L, 0.5, 1) * 60
        end
        local j = {};
        local function T(L)
          local K = {};
          K.player = L;
          K.last_simtime = 0;
          K.origin = h(p[46](L));
          K.broke_lc = false;
          K.in_defensive = false;
          K.ticks_left = 0;
          K.max_tickbase = p[161](p[63]("sv_maxusrcmdprocessticks")) - 1;
          K.tickbase_difference = 0;
          function K.update()
            local J = toticks(p[47](K.player, "m_flSimulationTime"));
            local y = J;
            local J = h(p[46](K.player));
            local P = p[47](K.player, "m_nTickBase");
            local f = y - K.last_simtime;
            if P then
              if f < 0 then
                local u = p[161](f);
                K.ticks_left = F.clamp(u, 0, K.max_tickbase);
                K.tickbase_difference = P;
              else
                if K.tickbase_difference > 0 then
                  local u = p[161](P - K.tickbase_difference);
                  K.ticks_left = F.clamp(u, 0, K.max_tickbase);
                end
                K.tickbase_difference = p[151](P, K.tickbase_difference or 0);
              end
              K.in_defensive = (K.ticks_left > 1) and (K.ticks_left < K.max_tickbase);
            else
              K.in_defensive = false;
              K.ticks_left = 0;
            end
            if f >= 0 then
              K.broke_lc = (K.origin - J):length2dsqr() > 4096;
              K.origin = J;
            end
            K.last_simtime = y;
          end
          j[L] = K;
          return K
        end
        local function L(K, J)
          p[141](K, "Force body yaw", J.force_body_yaw);
          p[141](K, "Force body yaw value", J.yaw_value);
        end
        local function K(J, y)
          if not J.angle_history then
            J.angle_history = {};
            J.delay_history = {};
            J.cached_delay = nil;
            J.delay_consistency = 0;
            J.last_update_tick = y;
            return nil
          end
          local P = y - J.last_update_tick;
          J.last_update_tick = y;
          if (P >= 2) and (P < 10) then
            table.insert(J.delay_history, P);
            if #J.delay_history > 8 then
              table.remove(J.delay_history, 1);
            end
            if #J.delay_history >= 3 then
              local y = 0;
              local f = true;
              local u = J.delay_history[1];
              for M = 1, #J.delay_history do
                y = y + J.delay_history[M];
                if p[161](J.delay_history[M] - u) > 1 then
                  f = false;
                end
              end
              if f and (u > 2) then
                J.cached_delay = u;
                J.delay_consistency = p[162](J.delay_consistency + 1, 5);
              else
                J.delay_consistency = p[151](J.delay_consistency - 1, 0);
                if J.delay_consistency == 0 then
                  J.cached_delay = nil;
                end
              end
            end
          elseif P <= 2 then
            J.delay_consistency = p[151]((J.delay_consistency or 0) - 1, 0);
            if J.delay_consistency == 0 then
              J.cached_delay = nil;
              J.delay_history = {};
            end
          end
          return J.cached_delay
        end
        local function J(y, P)
          if (not y.angle_history) or (#y.angle_history < (P + 1)) then
            return nil
          end
          local f = #y.angle_history - P;
          if (f >= 1) and (f <= #y.angle_history) then
            return y.angle_history[f]
          end
          return nil
        end
        local function y(P, f, u, u)
          local M = p[161](f);
          if M < 5 then
            P.static_ticks = (P.static_ticks or 0) + 1;
            if P.static_ticks >= 3 then
              return "S"
            end
          else
            P.static_ticks = 0;
          end
          if M > 30 then
            P.jitter_ticks = (P.jitter_ticks or 0) + 1;
            if P.jitter_ticks >= 2 then
              local f = K(P, u);
              if f and (P.delay_consistency >= 3) then
                return "DJ"
              end
              return "J"
            end
          else
            P.jitter_ticks = p[151]((P.jitter_ticks or 0) - 1, 0);
          end
          return "S"
        end
        local function K(P)
          local f = p[38](P);
          if f == 0 then
            return
          end
          local f = j[P] or T(P);
          f.update();
          local T = H(P);
          if not T then
            return
          end
          local H = p[47](P, "m_flSimulationTime");
          local u = _(P);
          local _ = select(2, p[47](P, "m_angEyeAngles"));
          if (not _) or (not H) then
            return
          end
          local M = toticks(H);
          local o = S[P];
          if not o then
            o = {last_yaw = _, last_simtime = H, side = 1, jitter_ticks = 0, static_ticks = 0, no_update_ticks = 0, resolve_yaw = 0, last_resolve_yaw = 0, aa_state = "S", angle_history = {}, delay_history = {}, cached_delay = nil, delay_consistency = 0, last_update_tick = M};
            S[P] = o;
            return
          end
          if (H == o.last_simtime) or (H == u) then
            o.no_update_ticks = (o.no_update_ticks or 0) + 1;
            local u = ((f.defensive ~= nil) and f.defensive) or false;
            L(P, {force_body_yaw = (not u), yaw_value = o.last_resolve_yaw});
            p[92]();
            return
          end
          o.no_update_ticks = 0;
          local u = F.normalize_yaw(_ - o.last_yaw);
          local X = C(T);
          table.insert(o.angle_history, _);
          if #o.angle_history > 16 then
            table.remove(o.angle_history, 1);
          end
          o.aa_state = y(o, u, X, M);
          if (o.aa_state == "DJ") and o.cached_delay then
            local C = J(o, o.cached_delay);
            if C then
              local T = F.normalize_yaw(_ - C);
              if p[161](T) > 30 then
                o.side = ((T > 0) and 1) or -1;
              end
              local C = p[161](T);
              local T = F.clamp(C / X, 0.15, 1);
              o.resolve_yaw = o.side * X * T;
            else
              if p[161](u) > 30 then
                o.side = ((u > 0) and 1) or -1;
              end
              local C = p[161](u);
              local T = F.clamp(C / X, 0.15, 1);
              o.resolve_yaw = o.side * X * T;
            end
          else
            if p[161](u) > 30 then
              o.side = ((u > 0) and 1) or -1;
            end
            local C = p[161](u);
            local T = F.clamp(C / X, 0.15, 1);
            o.resolve_yaw = o.side * X * T;
          end
          o.last_resolve_yaw = o.resolve_yaw;
          local C = ((f.defensive ~= nil) and f.defensive) or false;
          local T = ((f.broke_lc ~= nil) and f.broke_lc) or false;
          L(P, {force_body_yaw = (not C), yaw_value = o.resolve_yaw});
          p[92]();
          o.last_yaw = _;
          o.last_simtime = H;
        end
        local function C()
          for _ in pairs(S) do
            if p[33](_) then
              L(_, {force_body_yaw = false, yaw_value = 0});
            end
          end
          p[92]();
        end
        local _
        local function H()
          local T = p[32]();
          if (not T) or (not p[50](T)) then
            C();
            return
          end
          local C = p[52]();
          if C ~= nil then
            _ = C;
          end
          if (not C) or (not p[50](C)) then
            if _ then
              L(_, {force_body_yaw = false, yaw_value = 0});
            end
            return
          end
          if p[42](C) then
            L(C, {force_body_yaw = false, yaw_value = 0});
            return
          end
          K(C);
        end
        local function C()
          j = {};
          S = {};
        end
        do
          local function _(j)
            local T = W.toggle:get() and j:get();
            if not T then
              C();
              c.player_list.reset:set(true);
            end
            if T then
              p[56]("net_update_end", H);
              p[56]("round_prestart", C);
            else
              p[95]("net_update_end", H);
              p[95]("round_prestart", C);
            end
          end
          Y:set_callback(_, true);
        end
      end
    -- deobfuscated and skadooshed by mr pompieru
      do
        local Y = W.settings.predict;
        local function C()
          cvar.cl_interpolate:set_int(0);
          cvar.cl_interp_ratio:set_int(1);
        end
        do
          local function _(H)
            local j = W.toggle:get() and H:get();
            if not j then
              cvar.cl_interpolate:set_int(1);
              cvar.cl_interp_ratio:set_int(2);
            end
            if j then
              p[56]("pre_render", C);
            else
              p[95]("pre_render", C);
            end
          end
          Y:set_callback(_, true);
        end
      end
    -- deobfuscated and skadooshed by mr pompieru
      do
        local Y = W.settings.aimbot_helper;
        local function C()
        end
        do
          local function _(H)
            local j = W.toggle:get() and H:get();
            if not j then
            end
            if j then
              p[56]("setup_command", C);
            else
              p[95]("setup_command", C);
            end
          end
          Y:set_callback(_, true);
        end
      end
    -- deobfuscated and skadooshed by mr pompieru
      do
        local Y = W.settings.jump_scout;
        local function C(_)
          local H = p[162](_, 1350);
          local _ = 55 - (22 * (H / 1350));
          return p[154](_ + 0.5)
        end
        local function _(H)
          local j = p[32]();
          if (not p[50](j)) or (s.weapon ~= "SSG08") then
            c.rage.aimbot.target_selection:override();
            c.rage.aimbot.mp_scale:override();
            c.rage.aimbot.minimum_hitchance:override();
            return
          end
          local T = p[47](j, "m_bIsScoped") == 1;
          if not T then
            c.rage.aimbot.target_selection:override();
            c.rage.aimbot.mp_scale:override();
            c.rage.aimbot.minimum_hitchance:override();
            return
          end
          if (not s.on_ground) or (H.in_jump == 1) then
            c.rage.aimbot.target_selection:override("Best hit chance");
            c.rage.aimbot.mp_scale:override(24);
            local T = 60;
            local L = p[52]();
            if L then
              local K = h(p[46](j));
              local J = h(p[46](L));
              local L = (K - J):length();
              if L < 1350 then
                T = C(L);
              end
            end
            c.rage.aimbot.minimum_hitchance:override(T);
          elseif s.hit_in_ground then
            c.rage.aimbot.target_selection:override("Best hit chance");
            c.rage.aimbot.mp_scale:override();
            c.rage.aimbot.minimum_hitchance:override();
          else
            c.rage.aimbot.target_selection:override("Highest damage");
            c.rage.aimbot.mp_scale:override();
            c.rage.aimbot.minimum_hitchance:override();
          end
          local C = p[47](j, "m_MoveType");
          if (s.speed < 10) and (not s.on_ground) and (C ~= 9) then
            c.misc.movement.air_strafe_dir:override({"Movement keys"});
            H.in_speed = 1;
            H.quick_stop = true;
            H.in_duck = 1;
          else
            c.misc.movement.air_strafe_dir:override();
          end
        end
        do
          local function C(H)
            local j = W.toggle:get() and H:get();
            if not j then
              c.rage.aimbot.target_selection:override();
              c.rage.aimbot.mp_scale:override();
              c.rage.aimbot.minimum_hitchance:override();
            end
            if j then
              p[56]("setup_command", _);
            else
              p[95]("setup_command", _);
            end
          end
          Y:set_callback(C, true);
        end
      end
    -- deobfuscated and skadooshed by mr pompieru
      do
        local Y = W.settings.ideal_tick;
        local C = W.settings.ideal_tick_settings;
        local _ = c.rage.aimbot.double_tap[1];
        local H = c.aa.angles.freestanding[1];
        local j = c.rage.other.quick_peek[1];
        local function T()
          local L = Y.hotkey:get();
          if L then
            e.update(_, "double_tap", C:get("Double tap"));
            if C:get("Freestanding") then
              H:override(true);
            end
            e.update(j, "auto_peek", C:get("Auto peek"));
          else
            if C:get("Double tap") then
              e.restore(_, "double_tap");
            end
            if C:get("Auto peek") then
              e.restore(j, "auto_peek");
            end
          end
        end
        do
          local function C(H)
            local L = W.toggle:get() and H:get();
            if not L then
              e.restore(_, "double_tap");
              e.restore(j, "auto_peek");
            end
            if L then
              p[56]("setup_command", T);
            else
              p[95]("setup_command", T);
            end
          end
          Y:set_callback(C, true);
        end
      end
    -- deobfuscated and skadooshed by mr pompieru
      do
        local Y = W.settings.swap_on_quick_peek;
        local C = c.rage.other.quick_peek[1];
        local _ = 0;
        local H = 0;
        local j = 0;
        local T = 0;
        local L = 0;
        local K = 1;
        local function J()
          return (p[30]() - L) >= 0.05
        end
        local function y(P)
          if (K == P) or (not J()) then
            return
          end
          p[86](((P == 1) and "slot1") or "slot3");
          K = P;
          L = p[30]();
        end
        local function L()
          return C:get() and C.hotkey:get()
        end
        local function C(K)
          if K then
            y(1);
          end
          _ = 0;
          H = 0;
          j = 0;
          T = 0;
        end
        local function K()
          if s.weapon ~= "SSG08" then
            j = 0;
            T = 0;
            return false
          end
          local J = p[32]();
          if not J then
            return false
          end
          local P = p[37](J);
          if not P then
            return false
          end
          local f = p[47](P, "m_bInReload") == 1;
          if f then
            j = 0;
            T = 0;
            return false
          end
          local f = p[47](P, "m_flNextPrimaryAttack");
          local P = p[47](J, "m_nTickBase");
          if (not f) or (not P) then
            return false
          end
          local J = false;
          if j ~= 0 then
            if (f > j) and (P > T) then
              J = true;
            end
          end
          j = f;
          T = P;
          return J
        end
        local function j()
          local T = p[32]();
          if (not T) or (not p[50](T)) then
            C(false);
            return
          end
          if not L() then
            C(true);
            return
          end
          if _ == 0 then
            if K() then
              y(3);
              _ = 1;
              H = p[30]();
            end
          elseif _ == 1 then
            if (p[30]() - H) >= 0.35 then
              y(1);
              C(false);
            end
          end
        end
        do
          local function _(H)
            local T = W.toggle:get() and H:get();
            if not T then
              C(true);
            end
            if T then
              p[56]("setup_command", j);
            else
              p[95]("setup_command", j);
            end
          end
          Y:set_callback(_, true);
        end
      end
    -- deobfuscated and skadooshed by mr pompieru
      local Y = {};
    -- deobfuscated and skadooshed by mr pompieru
      do
        local C = W.settings.unsafe_recharge;
        Y.timer = p[23]();
        Y.ticks = 14;
        local function _()
          local H = p[52]();
          if not H then
            return
          end
          local H = p[32]();
          if (not H) or (not p[50](H)) then
            c.rage.aimbot.enabled[1]:set_hotkey("Always on");
            return
          end
          local j = c.rage.aimbot.double_tap[1]:get() and c.rage.aimbot.double_tap[1].hotkey:get() and (not c.rage.other.fake_duck:get());
          local T = c.aa.other.on_shot_anti_aim[1]:get() and c.aa.other.on_shot_anti_aim[1].hotkey:get() and (not c.rage.other.fake_duck:get());
          local L = p[37](H);
          if not L then
            return
          end
          Y.ticks = (i(L).is_revolver and 17) or 14;
          if j or T then
            if p[23]() >= (Y.timer + Y.ticks) then
              c.rage.aimbot.enabled[1]:set_hotkey("Always on");
            else
              c.rage.aimbot.enabled[1]:set_hotkey("On hotkey");
            end
          else
            Y.timer = p[23]();
            c.rage.aimbot.enabled[1]:set_hotkey("Always on");
          end
        end
        local function i()
          Y.timer = p[23]();
        end
        do
          local function Y(H)
            local j = W.toggle:get() and H:get();
            if not j then
              c.rage.aimbot.enabled[1]:set_hotkey("Always on");
            end
            if j then
              p[56]("setup_command", _);
              p[56]("round_start", i);
            else
              p[95]("setup_command", _);
              p[95]("round_start", i);
            end
          end
          C:set_callback(Y, true);
        end
      end
    -- deobfuscated and skadooshed by mr pompieru
      do
        local Y = W.settings.duck_peek_assist_fix;
        local C = {[0] = "Always on", [1] = "On hotkey", [2] = "Toggle", [3] = "Off hotkey"};
        local i = nil;
        local _ = false;
        local function H(j)
          local T = {j:get()};
          if j:get_type() == "hotkey" then
            return {(C[T[2]] or "Off hotkey"), T[3]}
          end
          return T
        end
        local function C(j)
          local T = p[32]();
          if (not T) or (not p[50](T)) then
            return
          end
          local L = (j.in_duck == 1) and (p[47](T, "m_flDuckAmount") > 0.8);
          local j, T = c.rage.other.fake_duck:get();
          if (j == nil) or (T == nil) then
            return
          end
          if L and j and (not _) then
            i = H(c.rage.other.fake_duck);
            local H = (((T == 2) or (T == 3)) and "On hotkey") or "Off hotkey";
            c.rage.other.fake_duck:set(H);
            _ = true;
          elseif (not L) and _ and i then
            c.rage.other.fake_duck:set(table.unpack(i));
            i = nil;
            _ = false;
          end
        end
        do
          local function i(_)
            local H = W.toggle:get() and _:get();
            if H then
              p[56]("setup_command", C);
            else
              p[95]("setup_command", C);
            end
          end
          Y:set_callback(i, true);
        end
      end
    -- deobfuscated and skadooshed by mr pompieru
      do
        local Y = W.settings.auto_exploit;
        local C = W.settings.auto_exploit_states;
        local i = W.settings.auto_exploit_avoid;
        local _ = c.rage.aimbot.double_tap[1];
        local H = c.aa.other.on_shot_anti_aim[1];
        local function j()
          if s.additional_state == "Fake lag" then
            return false
          end
          if not C:get(s.state) then
            return false
          end
          if i:get("Pistols") and (s.weapon == "Pistols") then
            return false
          end
          if i:get("Desert eagle") and (s.weapon == "Deagle") then
            return false
          end
          if i:get("Auto snipers") and (s.weapon == "Auto snipers") then
            return false
          end
          if i:get("Desert eagle + Crouch") and (s.weapon == "Deagle") and ((s.state == "Crouching") or (s.state == "Sneaking")) then
            return false
          end
          return true
        end
        local function C()
          local i = j();
          if i then
            _:override(false);
            e.restore(_, "double_tap");
            e.force(H, "on_shot");
          else
            _:override();
            e.restore(H, "on_shot");
            e.restore(_, "double_tap");
          end
        end
        do
          local function i(j)
            local T = W.toggle:get() and j:get();
            if not T then
              _:override();
              e.restore(_, "double_tap");
              e.restore(H, "on_shot");
            end
            if T then
              p[56]("setup_command", C);
            else
              p[95]("setup_command", C);
            end
          end
          Y:set_callback(i, true);
        end
      end
    -- deobfuscated and skadooshed by mr pompieru
      do
        local Y = W.settings.peek_bot;
        local C = 0;
        local i = 255;
        local function _(H, j, T, L, K)
          local J, y, P = p[47](H, "m_vecVelocity");
          return T + (p[28]() * J * j), L + (p[28]() * y * j), K + (p[28]() * P * j)
        end
        local function H(j)
          if not j then
            return false
          end
          return bit.band(p[47](j, "m_fFlags"), 1) == 0
        end
        local function j(T)
          if (not p[50](T)) or p[42](T) then
            return false
          end
          local L = p[47](T, "m_flDuckAmount");
          local K = p[47](T, "m_flDuckSpeed");
          local J = p[47](T, "m_fFlags");
          return (L > 0.1) and (L < 0.9) and (K > 1) and (bit.band(J, 4) == 4)
        end
        local function T(L, K, J)
          return L + ((K - L) * J)
        end
        local function L(K, J, y, P, f, u, M, o, X)
          local b = X or 24;
          local X, t
          local z, n
          for G = 0, 360, 360 / b do
            local b = p[171](G);
            local G, Q = (P * p[148](b)) + K, (P * p[163](b)) + J;
            local K, J = p[126](G, Q, y);
            if not z then
              z, n = K, J;
            end
            if K and X then
              p[132](K, J, X, t, f, u, M, o);
            end
            X, t = K, J;
          end
          if z and X then
            p[132](X, t, z, n, f, u, M, o);
          end
        end
        local function K(J, y, P, f, u, M, o, X, b)
          for t = 1, b do
            local z = f + (t * 3);
            local f = p[154](X * (1 - (t / (b + 1))));
            L(J, y, P, z, u, M, o, f, 32);
          end
        end
        local function L(J, y, P, f, u, M, o, X, b, t)
          for z = 0, 20 do
            local n = z / 20;
            local G = T(J, f, n);
            local J = T(y, u, n);
            local y = T(P, M, n);
            local P = p[163]((C * 2) + (n * 10)) * 5;
            local f, u = p[126](G + P, J + P, y);
            if (z > 0) and f and last_sx then
              local J = p[154](t * (0.7 + (0.3 * p[163]((C * 3) + (n * 15)))));
              p[132](last_sx, last_sy, f, u, o, X, b, J);
            end
            last_sx, last_sy = f, u;
          end
        end
        local J = {is_active = false, anchor_vec = nil, start_view = nil, max_peek_distance = 0};
        local y = {};
        local P = {};
        local f = 0;
        local u = false;
        local M = nil;
        local o = false;
        local X = false;
        local function b()
          if c.rage.aimbot.minimum_damage_override[1]:get() and c.rage.aimbot.minimum_damage_override[1].hotkey:get() then
            f = c.rage.aimbot.minimum_damage_override[2]:get();
          else
            f = c.rage.aimbot.minimum_damage:get();
          end
        end
        local function t(z, n)
          local G = n - z;
          if (G.x == 0) and (G.y == 0) then
            return ((G.z > 0) and -90) or 90, 0
          end
          return p[156](p[152](-G.z, G:length2d())), p[156](p[152](G.y, G.x))
        end
        local function z(n, G, Q, k)
          local V = 90 + k.y + n;
          return Q + h(G * p[148](p[171](V)), G * p[163](p[171](V)), 0)
        end
        local function n(G, Q, k, V)
          local R = {};
          Q = p[151](2, p[154](Q));
          local w = 360 / Q;
          for Q = 0, 360 - w, w do
            table.insert(R, z(Q, G, k, V));
          end
          return R
        end
        local function z(G, Q, k, V)
          local R = h(Q.x, Q.y, 0);
          local Q = (h(G.x, G.y, 0) - R) / k;
          local w = (h(V.x, V.y, 0) - R):length();
          local V = {};
          for g = 1, k do
            local k = R + (Q * g);
            if k:length() < w then
              table.insert(V, h(k.x, k.y, G.z));
            end
          end
          return V
        end
        local function G(Q, k)
          local V = p[32]();
          if not V then
            return nil, 1
          end
          local R = {V};
          for V, V in ipairs(p[49](false)) do
            if not p[33](V) then
              table.insert(R, V);
            end
          end
          local V = k.z;
          local w = h(k.x, k.y, V);
          local g = h(Q.x, Q.y, V);
          local Q = l.line(w, g, {skip = R});
          local l = Q.fraction;
          local Q = w + ((g - w) * l);
          return h(Q.x, Q.y, k.z), l
        end
        local function l(Q, k)
          local V = {};
          if (not Q) or (not k) then
            return V
          end
          local R = {};
          for w = 1, 3 do
            local g = 20 * w;
            local w = n(g, 2, Q, k);
            for n, n in ipairs(w) do
              table.insert(R, n);
            end
          end
          for n, n in pairs(R) do
            local k, R = G(n, Q);
            if k then
              table.insert(V, {endpos = k, ideal = n, fraction = R});
            end
          end
          return V
        end
        local function n(G, Q)
          local k = {};
          for V, V in pairs(G) do
            table.insert(k, V.endpos);
            for G, G in pairs(z(V.ideal, Q, 2, V.endpos)) do
              table.insert(k, G);
            end
          end
          return k
        end
        local function z()
          local G = {};
          local Q = {Head = 0, Chest = 5, Stomach = 3, Arms = {13, 14, 15, 16, 17, 18}, Legs = {7, 8, 9, 10}, Feet = {11, 12}};
          if c.rage.aimbot.force_body:get() then
            if c.rage.aimbot.target_hitbox:get("Chest") then
              table.insert(G, Q.Chest);
            end
            if c.rage.aimbot.target_hitbox:get("Stomach") then
              table.insert(G, Q.Stomach);
            end
          else
            if c.rage.aimbot.target_hitbox:get("Head") then
              table.insert(G, Q.Head);
            end
            if c.rage.aimbot.target_hitbox:get("Chest") then
              table.insert(G, Q.Chest);
            end
            if c.rage.aimbot.target_hitbox:get("Stomach") then
              table.insert(G, Q.Stomach);
            end
            if c.rage.aimbot.target_hitbox:get("Arms") then
              for k, k in ipairs(Q.Arms) do
                table.insert(G, k);
              end
            end
            if c.rage.aimbot.target_hitbox:get("Legs") then
              for k, k in ipairs(Q.Legs) do
                table.insert(G, k);
              end
            end
            if c.rage.aimbot.target_hitbox:get("Feet") then
              for k, k in ipairs(Q.Feet) do
                table.insert(G, k);
              end
            end
          end
          return G
        end
        local function G()
          if (s.weapon == "Knife") or (s.weapon == "Taser") then
            return true
          end
          return false
        end
        local function Q(k, V)
          local R = p[32]();
          local w, g, N = p[46](R);
          local R, R = t(h(w, g, N), V);
          k.in_forward = 1;
          k.in_back = 0;
          k.in_moveleft = 0;
          k.in_moveright = 0;
          k.in_speed = 0;
          k.forwardmove = 450;
          k.sidemove = 0;
          k.move_yaw = R;
        end
        local function t()
          local k = p[32]();
          if (not k) or (not p[50](k)) then
            return
          end
          local V, R, w = p[46](k);
          table.insert(y, h(V, R, w));
          if #y > 20 then
            table.remove(y, 1);
          end
          local k, V = p[93]();
          table.insert(P, h(k, V, 0));
          if #P > 20 then
            table.remove(P, 1);
          end
        end
        local function P()
          if (not J.is_active) or (not J.anchor_vec) then
            return nil
          end
          local k = p[32]();
          if not k then
            return nil
          end
          local V, R, w = p[46](k);
          local k = h(V, R, w);
          local V = J.anchor_vec;
          local R = J.max_peek_distance;
          local w = k:dist(V);
          if w <= R then
            return k
          else
            local w = (k - V):normalized();
            return V + (w * R)
          end
        end
        local function k(V)
          local R = p[32]();
          t();
          if (not R) or (not p[50](R)) or (not Y:get()) or G() then
            if J.is_active then
              J.is_active = false;
              u = false;
              M = nil;
              o = false;
              c.rage.other.quick_peek_assist_mode[1]:override();
              e.restore(c.rage.other.quick_peek[1], "auto_peek");
            end
            return
          end
          if Y.hotkey:get() then
            if not J.is_active then
              J.is_active = true;
              o = false;
              e.force(c.rage.other.quick_peek[1], "auto_peek");
              local t = (H(R) and 0) or 13;
              local G = p[151](1, #y - t);
              if #y > 0 then
                J.anchor_vec = y[G];
              else
                local y, t, G = p[46](R);
                J.anchor_vec = h(y, t, G);
              end
              local y, t, G = p[46](R);
              local w = h(y, t, G);
              J.max_peek_distance = J.anchor_vec:dist(w);
              local y, t = p[93]();
              J.start_view = h(y, t, 0);
            end
            local y = P();
            if not y then
              if J.is_active then
                J.is_active = false;
                u = false;
                M = nil;
                o = false;
                c.rage.other.quick_peek_assist_mode[1]:override();
                e.restore(c.rage.other.quick_peek[1], "auto_peek");
              end
              return
            end
            local t = y:clone();
            local G, G, G = p[47](R, "m_vecViewOffset[2]");
            local w = G or 64;
            t.z = (t.z + w) - 4;
            local G = l(t, J.start_view);
            local w = n(G, t);
            local t = z();
            local z = {};
            local n = {p[52]()};
            if (#n > 0) and (n[1] ~= nil) and y and (#t > 0) then
              for G, G in pairs(w) do
                for w, w in pairs(n) do
                  if w and (not p[42](w)) and (not j(w)) then
                    for j, j in pairs(t) do
                      local t, n, g = p[39](w, j);
                      if t then
                        local j, N, B = _(w, 0, t, n, g);
                        local _, _ = p[58](R, G.x, G.y, G.z, j, N, B);
                        if _ and ((_ >= f) or (_ >= p[47](w, "m_iHealth"))) then
                          table.insert(z, {vec = G, enemy_vec = h(j, N, B), damage = _, target = w});
                        end
                      end
                    end
                  end
                end
              end
            end
            if #z > 0 then
              table.sort(z, function(_, j)
                return _.vec:dist(y) < j.vec:dist(y)
              end);
              u = true;
              M = z[1];
            else
              u = false;
              M = nil;
            end
            if u and (not H(R)) and M then
              X = true;
              o = (V.in_forward ~= 0) or (V.in_back ~= 0) or (V.in_moveleft ~= 0) or (V.in_moveright ~= 0);
              local _ = p[37](R);
              if not _ then
                return
              end
              local H = p[47](_, "m_flNextPrimaryAttack") or 0;
              local _ = p[47](R, "m_flNextAttack") or 0;
              local j = p[26]();
              local y = (j >= H) and (j >= _);
              local _ = s:get_exploit();
              if y and _ and (not o) then
                Q(V, M.vec);
                c.rage.other.quick_peek_assist_mode[1]:override();
              end
            else
              local _, H, j = p[46](R);
              local y = h(_, H, j);
              local _ = y:dist(J.anchor_vec);
              if (_ > 5) and X then
                c.rage.other.quick_peek_assist_mode[1]:override({"Retreat on shot", "Retreat on key release"});
              else
                c.rage.other.quick_peek_assist_mode[1]:override();
              end
            end
          elseif J.is_active then
            J.is_active = false;
            J.anchor_vec = nil;
            J.start_view = nil;
            J.max_peek_distance = 0;
            u = false;
            M = nil;
            o = false;
            X = false;
            c.rage.other.quick_peek_assist_mode[1]:override();
            e.restore(c.rage.other.quick_peek[1], "auto_peek");
          end
        end
        local function _()
          b();
          C = p[30]() * 2;
          local e = (p[163](C * 2) + 1) / 2;
          i = p[154](T(0, 255, e));
          if (not Y:get()) or (not J.is_active) then
            return
          end
          local C = p[32]();
          if (not C) or (not p[50](C)) then
            return
          end
          local e = P();
          if not e then
            return
          end
          local H
          H = J.start_view;
          if not H then
            return
          end
          local j = e:clone();
          local e, e, e = p[47](C, "m_vecViewOffset[2]");
          local C = e or 64;
          j.z = (j.z + C) - 4;
          local C, e, T = W.settings.accent:get();
          l(j, H);
          if u and M then
            local l = M.vec;
            local H = M.enemy_vec;
            local j = M.damage;
            L(l.x, l.y, l.z, H.x, H.y, H.z, C, e, T, 200);
            local l = p[126](H:unpack());
            if l then
              K(H.x, H.y, H.z, 10, C, e, T, i, 4);
            end
          end
        end
        do
          local function C(i)
            local l = W.toggle:get() and i:get();
            if l then
              p[56]("paint", _);
              p[56]("setup_command", k);
            else
              p[95]("paint", _);
              p[95]("setup_command", k);
            end
          end
          Y:set_callback(C, true);
        end
      end
    end
    -- deobfuscated and skadooshed by mr pompieru
    local Y = {};
    -- deobfuscated and skadooshed by mr pompieru
    do
      local function C(i, l, _, e)
        return ((_ * i) / e) + l
      end
      local function i()
        return p[18]()
      end
      local function l(_, e, H, j, T)
        if j <= 0 then
          return H
        end
        if j >= T then
          return H
        end
        e = _(j, e, H - e, T);
        if type(e) == "number" then
          if p[161](H - e) < 0.001 then
            return H
          end
          local _ = e % 1;
          if _ < 0.001 then
            return p[154](e)
          end
          if _ > 0.999 then
            return p[144](e)
          end
        end
        return e
      end
      function Y.interp(_, e, H, j)
        j = j or C;
        if type(e) == "boolean" then
          e = (e and 1) or 0;
        end
        return l(j, _, e, i(), H)
      end
    end
    -- deobfuscated and skadooshed by mr pompieru
    do
      local C = {W.settings.crosshair, W.settings.watermark};
      local i = 0;
      local function l()
        if not W.toggle:get() then
          return false
        end
        for _, _ in ipairs(C) do
          if (not W.settings.force_watermark:get()) and _:get() then
            return false
          end
        end
        return true
      end
      local function _()
        local e, e = p[57]();
        local H, j, T = W.settings.accent:get();
        local L = (l() and 255) or 0;
        i = Y.interp(i, L, 0.15);
        if i > 0 then
          p[136]("b", string.format("%s %s %s / %s", U.name, U.build, U.version, U.username));
          p[131](20, (e / 2) + 11, 255, 255, 255, p[154](i), "b", 0, string.format("\7%s%s %s %s\7%s / %s", F.rgba_to_hex(H, j, T, i), U.name, U.build, U.version, F.rgba_to_hex(255, 255, 255, i), U.username));
        end
      end
    -- deobfuscated and skadooshed by mr pompieru
      do
        local e = false;
        local function H()
          if l() or (i > 0) then
            if not e then
              p[56]("paint", _);
              e = true;
            end
          elseif e then
            if i < 1 then
              p[95]("paint", _);
              e = false;
              i = 0;
            end
          end
        end
        for i, i in ipairs(C) do
          i:set_callback(H, true);
        end
        W.toggle:set_callback(H, true);
      end
    end
    -- deobfuscated and skadooshed by mr pompieru
    do
      local C = W.settings.crosshair;
      local i = 0;
      local l = 0;
      local _ = 0;
    -- deobfuscated and skadooshed by mr pompieru
      local e = {};
      local function H(j, T, L, K, J, y, P, f, u)
        local M = p[30]() * J * 0.17;
        local J = #K;
        if J == 0 then
          return
        end
        local o = {""};
        local X = (p[163](M) + 1) * 0.5;
        local b = 0.22 + (0.12 * p[163](M * 1.7));
        for t = 1, J do
          local z = K:sub(t, t);
          local K = (t - 1) / (((J > 1) and (J - 1)) or 1);
          local J = (M * 2) + (K * math.pi * 2);
          local t = (p[163](J) + 1) * 0.5;
          local n = p[161](K - X);
          local K = p[151](0, 1 - (n / b));
          local X = F.lerp_color(y, P, t);
          local y = F.lerp_color(X, f, K * 0.65);
          local P = F.lerp_color(y, u, p[161](p[163]((J * 0.5) + (M * 0.9))) * 0.5);
          if K > 0.9 then
            P.r = p[162](255, P.r + (18 * (K - 0.9) * 10));
            P.g = p[162](255, P.g + (16 * (K - 0.9) * 10));
            P.b = p[162](255, P.b + (12 * (K - 0.9) * 10));
          end
          local K = F.rgba_to_hex(p[151](0, p[162](P.r + 0.5, 255)), p[151](0, p[162](P.g + 0.5, 255)), p[151](0, p[162](P.b + 0.5, 255)), p[151](0, p[162](L, 255)));
          o[#o + 1] = "\7";
          o[#o + 1] = K;
          o[#o + 1] = z;
        end
        local F = table.concat(o);
        p[131](j, T, 255, 255, 255, L, "cb", 0, F);
      end
      local F = {alpha = 0, offset_y = 0, add_x = 0, width_progress = 0, progress = 0, max_time = 3, height = 2, base_offset = 7.99};
      local function j(T, L, K, J)
        local y = p[151](0, p[162](1, T / F.max_time));
        local P = T > 0;
        F.alpha = Y.interp(F.alpha, (P and 255) or 0, 0.1);
        F.offset_y = Y.interp(F.offset_y, (P and F.base_offset) or 0, 0.1);
        F.width_progress = Y.interp(F.width_progress, P, 0.1);
        F.progress = Y.interp(F.progress, y, 0.1);
        if F.alpha > 1 then
          local T = (L and ((K / 2) + J + 0.99)) or 0;
          F.add_x = Y.interp(F.add_x, T, 0.05);
        end
      end
      local function T(L, K, J, y, P, f, u)
        if F.alpha < 1 then
          return
        end
        local M = J * F.width_progress;
        local J = (K / 2) + _ + F.offset_y;
        local K = (((L / 2) + F.add_x) - (M / 2)) + 1;
        local L = K + (M * F.progress);
        p[128](K, J - 1, M, F.height + 1, 0, 0, 0, F.alpha * 0.5 * (u / 255));
        for M = 0, F.height - 1 do
          p[132](K, J + M, L, J + M, y, P, f, F.alpha * (u / 255));
        end
      end
      local function L(K)
        for J, y in ipairs(K) do
          if not e[J] then
            e[J] = {add_x = 0, alpha = 0, color_r = 255, color_g = 255, color_b = 255};
          end
          local K = e[J];
          K.name = y.name;
          K.value = y.value;
          K.target_color = y.color;
          K.use_gradient = y.use_gradient or false;
          K.gradient_colors = y.gradient_colors;
          K.measure = p[136]("cb", y.name) + 0.99;
          local J = (K.value and 255) or 0;
          K.alpha = Y.interp(K.alpha, J, 0.05);
          K.color_r = Y.interp(K.color_r, y.color[1], 0.1);
          K.color_g = Y.interp(K.color_g, y.color[2], 0.1);
          K.color_b = Y.interp(K.color_b, y.color[3], 0.1);
        end
      end
      local function K(J, y, P, f, u)
        local M = p[154](10 + (F.width_progress * 6) + 0.5);
        for o, o in ipairs(e) do
          if o.alpha > 1 then
            local e = (P and ((o.measure / 2) + f)) or 0;
            o.add_x = Y.interp(o.add_x, e, 0.05);
            local e = (J / 2) + o.add_x;
            local J = (y / 2) + _ + M;
            local y = o.alpha * (u / 255);
            if o.use_gradient then
              local P, f, u, X
              if o.gradient_colors then
                P = o.gradient_colors.col1_start;
                f = o.gradient_colors.col1_end;
                u = o.gradient_colors.col2_start;
                X = o.gradient_colors.col2_end;
              else
                P = {r = 255, g = 100, b = 100, a = y};
                f = {r = 255, g = 200, b = 200, a = y};
                u = {r = 255, g = 255, b = 255, a = y};
                X = {r = 255, g = 220, b = 220, a = y};
              end
              H(e, J, y, o.name, 12.5, P, f, u, X);
            else
              p[131](e, J, o.color_r, o.color_g, o.color_b, y, "cb", 0, o.name);
            end
            M = M + 11;
          end
        end
      end
      local function e()
        local H = W.toggle:get() and C:get();
        local J = p[32]();
        local y = (H and p[50](J) and 255) or 0;
        i = Y.interp(i, y, 0.15);
        if (not H) and (i < 1) then
          return
        end
        local H, y = p[57]();
        local P, f, u = W.settings.accent:get();
        local M = p[136]("cb", U.name:lower());
        local o = p[47](J, "m_bIsScoped") == 1;
        local J = (o and ((M / 2) + 5)) or 0;
        l = Y.interp(l, J, 0.05);
        local J = (W.settings.arrow:get() and 49.99) or 20;
        _ = Y.interp(_, J, 0.05);
        p[131]((H / 2) + l, (y / 2) + _, P, f, u, i, "cb", 0, U.name:lower());
        local J = r.time_left or 0;
        j(J, o, M, 5);
        T(H, y, M, P, f, u, i);
        local j = c.rage.aimbot.double_tap[1]:get() and c.rage.aimbot.double_tap[1].hotkey:get();
        local T = c.aa.other.on_shot_anti_aim[1]:get() and c.aa.other.on_shot_anti_aim[1].hotkey:get();
        local J = s:get_exploit();
        local M = "exploit";
        local X = {255, 255, 255};
        local b = false;
        if j and T then
          M = "exploit [!!!]";
          X = {196, 127, 109};
        elseif T then
          X = {230, 255, 132};
        end
        if (j or T) and (not J) then
          M = "exploit charging";
          b = true;
        end
        local J = {{name = U.build:lower(), value = true, color = {255, 255, 255}, use_gradient = true, gradient_colors = {col1_start = {r = P, g = f, b = u, a = i}, col1_end = {r = P, g = f, b = u, a = i}, col2_start = {r = 255, g = 255, b = 255, a = i}, col2_end = {r = 255, g = 255, b = 255, a = i}}}, {name = r.state:lower(), value = true, color = {255, 255, 255}, use_gradient = false}, {name = M, value = (j or T), color = X, use_gradient = b}, {name = "safe", value = c.rage.aimbot.force_safe:get(), color = {255, 255, 255}, use_gradient = false}, {name = "body", value = c.rage.aimbot.force_body:get(), color = {255, 255, 255}, use_gradient = false}};
        L(J);
        K(H, y, o, 5, i);
      end
    -- deobfuscated and skadooshed by mr pompieru
      do
        local H = false;
        local function r()
          i = 0;
          l = 0;
          _ = 0;
          F.alpha = 0;
          F.offset_y = 0;
          F.add_x = 0;
          F.width_progress = 0;
          F.progress = 0;
        end
        local function l(_)
          local F = W.toggle:get() and _:get();
          if F or (i > 0) then
            if not H then
              p[56]("paint", e);
              H = true;
            end
          elseif H and (i < 1) then
            p[95]("paint", e);
            H = false;
            r();
          end
        end
        C:set_callback(l, true);
      end
    end
    -- deobfuscated and skadooshed by mr pompieru
    do
      local C = W.settings.arrow;
      local i = 0;
      local l = 0;
      local _ = 0;
      local F = nil;
      local function e()
        local H = W.toggle:get() and C:get();
        local r = p[32]();
        local j = (H and p[50](r) and 255) or 0;
        i = Y.interp(i, j, 0.15);
        if (not H) and (i < 1) then
          return
        end
        if not s.real_yaw then
          return
        end
        local H, r, j = W.settings.accent:get();
        local T = s.side;
        F = F or T;
        local F = ((T == q.LEFT) and 1) or 0;
        local L = ((T == q.RIGHT) and 1) or 0;
        l = Y.interp(l, F, 0.18);
        _ = Y.interp(_, L, 0.18);
        local F = {255, 255, 255};
        local q = {p[154]((H * l) + (F[1] * (1 - l))), p[154]((r * l) + (F[2] * (1 - l))), p[154]((j * l) + (F[3] * (1 - l))), i};
        local T = {p[154]((H * _) + (F[1] * (1 - _))), p[154]((r * _) + (F[2] * (1 - _))), p[154]((j * _) + (F[3] * (1 - _))), i};
        local F = s.real_yaw;
        local H = p[171](F - 1);
        local r = p[171](F + 1);
        local F, j = p[57]();
        local L = h((F / 2) + 1, j / 2);
        local h = p[171](24);
        p[135](L.x + (28 * p[163](H)), L.y + (28 * p[148](H)), L.x + (40 * p[163](H)), L.y + (40 * p[148](H)), L.x + (24 * p[163](H - h)), L.y + (24 * p[148](H - h)), q[1], q[2], q[3], q[4]);
        p[135](L.x + (28 * p[163](r)), L.y + (28 * p[148](r)), L.x + (40 * p[163](r)), L.y + (40 * p[148](r)), L.x + (24 * p[163](r + h)), L.y + (24 * p[148](r + h)), T[1], T[2], T[3], T[4]);
      end
    -- deobfuscated and skadooshed by mr pompieru
      do
        local h = false;
        local function F(q)
          local H = W.toggle:get() and q:get();
          if H or (i > 0) then
            if not h then
              p[56]("paint", e);
              h = true;
            end
          elseif h then
            if i < 1 then
              p[95]("paint", e);
              h = false;
              i = 0;
              l = 0;
              _ = 0;
            end
          end
        end
        C:set_callback(F, true);
      end
    end
    -- deobfuscated and skadooshed by mr pompieru
    do
      local h = W.settings.scope;
      local C = 0;
      local i = 0;
      local function l()
        c.visuals.scope:override(true);
      end
      local function _()
        local F = p[32]();
        if (not F) or (not p[50](F)) then
          return
        end
        local e = p[37](F);
        if e == nil then
          return
        end
        c.visuals.scope:override(false);
        local q = p[47](e, "m_zoomLevel");
        local e = p[47](F, "m_bIsScoped") == 1;
        local H = p[47](F, "m_bResumeZoom") == 1;
        local F = q ~= nil;
        local r = F and (q > 0) and e and (not H);
        local F = (r and 255) or 0;
        local e = (r and W.settings.scope_size:get()) or 0;
        C = Y.interp(C, F, 0.22);
        i = Y.interp(i, e, 0.15);
        local F = C;
        local e = i;
        if (F < 1) or (e < 1) then
          return
        end
        local q, H = p[57]();
        local r = W.settings.scope_gap:get();
        local j = {W.settings.scope_color:get()};
        local T, L, K = j[1], j[2], j[3];
        local J = j[4] * (F / 255);
        local j = {W.settings.scope_color_2:get()};
        local y, P, f = j[1], j[2], j[3];
        local u = j[4] * (F / 255);
        q, H = q / 2, H / 2;
        if not W.settings.scope_exclude:get("Left") then
          p[129](q - r, H, -e * (F / 255), 1, T, L, K, J, y, P, f, u, true);
        end
        if not W.settings.scope_exclude:get("Right") then
          p[129](q + r, H, e * (F / 255), 1, T, L, K, J, y, P, f, u, true);
        end
        if not W.settings.scope_exclude:get("Top") then
          p[129](q, H - r, 1, -e * (F / 255), T, L, K, J, y, P, f, u, false);
        end
        if not W.settings.scope_exclude:get("Bottom") then
          p[129](q, H + r, 1, e * (F / 255), T, L, K, J, y, P, f, u, false);
        end
      end
    -- deobfuscated and skadooshed by mr pompieru
      do
        local function F(e)
          local q = W.toggle:get() and e:get();
          if not q then
            C = 0;
            i = 0;
          end
          if q then
            p[56]("paint_ui", l);
            p[56]("paint", _);
          else
            p[95]("paint_ui", l);
            p[95]("paint", _);
            c.visuals.scope:override();
          end
        end
        h:set_callback(F, true);
      end
    end
    -- deobfuscated and skadooshed by mr pompieru
    do
      local h = W.settings.zoom;
      local C = 0;
      local function i(l)
        local _ = p[32]();
        if (not _) or (not p[50](_)) then
          return
        end
        local F, e = W.settings.zoom_fov:get(), W.settings.zoom_speed:get();
        local q = p[47](_, "m_bIsScoped") == 1;
        C = Y.interp(C, (q and F) or 0, e / 100);
        l.fov = l.fov - C;
      end
    -- deobfuscated and skadooshed by mr pompieru
      do
        local function l(_)
          local F = W.toggle:get() and _:get();
          if not F then
            C = 0;
          end
          if F then
            p[56]("override_view", i);
            c.misc.miscellaneous.override_zoom_fov:set_enabled(false);
            c.misc.miscellaneous.override_zoom_fov:override(0);
          else
            p[95]("override_view", i);
            c.misc.miscellaneous.override_zoom_fov:set_enabled(true);
            c.misc.miscellaneous.override_zoom_fov:override();
          end
        end
        h:set_callback(l, true);
      end
    end
    -- deobfuscated and skadooshed by mr pompieru
    do
      local h = W.settings.logger;
    -- deobfuscated and skadooshed by mr pompieru
      local C = {};
    -- deobfuscated and skadooshed by mr pompieru
      do
        local i = Z.create_font("Lucida Console", 10, 400, {128});
        local l = {};
        function C.count_lines()
          local _ = 0;
          for F, F in ipairs(l) do
            if F.newline then
              _ = _ + 1;
            end
          end
          return _
        end
        function C.remove_line()
          while true do
            local _ = table.remove(l, 1);
            if _.newline then
              break
            end
          end
        end
        local function _(F)
          local e = {text = F.text, r = F.r, g = F.g, b = F.b, a = F.a, time = p[26](), newline = (F.text:sub(-1) ~= "\0")};
          table.insert(l, e);
          if C.count_lines() > 6 then
            C.remove_line();
          end
        end
        local function C()
          local F = 8;
          local e = 5;
          local q = p[26]();
          for H = #l, 1, -1 do
            local r = l[H];
            local j = q - r.time;
            if j > 8 then
              table.remove(l, H);
            end
          end
          if #l == 0 then
            return
          end
          local H = 1;
          while H <= #l do
            local r = l[H];
            local l = q - r.time;
            local q = r.a or 255;
            if l < 0.2 then
              q = p[154]((l / 0.2) * (r.a or 255));
            elseif l > 7.8 then
              local j = 8 - l;
              q = p[154]((j / 0.2) * (r.a or 255));
            end
            if q < 0 then
              q = 0;
            end
            if q > 255 then
              q = 255;
            end
            Z.draw_text(F, e, r.r, r.g, r.b, q, i, r.text);
            local l, q = Z.get_text_size(i, r.text);
            if r.newline then
              e = e + q + 1;
              F = 8;
            else
              F = F + l;
            end
            H = H + 1;
          end
        end
        do
          local i = c.misc.miscellaneous.draw_console_output;
          local function l(Z)
            local F = W.toggle:get() and Z:get();
            if F then
              p[56]("output", _);
              p[56]("paint", C);
              i:override(false);
              i:set_enabled(false);
            else
              p[95]("output", _);
              p[95]("paint", C);
              i:override();
              i:set_enabled(true);
            end
          end
          h:set_callback(l, true);
        end
      end
      local C = "spread";
      local i = {"generic", "head", "chest", "stomach", "left arm", "right arm", "left leg", "right leg", "neck", "?", "gear"};
      local l = {hc = 0, bt = 0, predicted_dmg = 0, predicted_hitgroup = 0, calc_dmg = 0};
      local function Z(_)
        if not W.settings.resolver:get() then
          return nil
        end
        if S[_] then
          return {yaw = p[154](S[_].last_resolve_yaw), state = (S[_].aa_state or "U")}
        end
        return nil
      end
      local function S(_)
        l.hc = p[154](_.hit_chance);
        l.bt = p[23]() - _.tick;
        l.predicted_dmg = _.damage;
        l.predicted_hitgroup = _.hitgroup;
      end
      local function _(F)
        local e = i[F.hitgroup + 1] or "?";
        local q = p[43](F.target);
        local H = F.damage;
        local r = p[47](F.target, "m_iHealth");
        local j = l.hc;
        local T = l.bt;
        local L = i[l.predicted_hitgroup + 1] or "?";
        local L = "";
        if l.predicted_dmg > H then
          l.calc_dmg = l.predicted_dmg - H;
          L = "-" .. tostring(l.calc_dmg);
        elseif l.predicted_dmg < H then
          l.calc_dmg = H - l.predicted_dmg;
          L = "+" .. tostring(l.calc_dmg);
        elseif l.predicted_dmg == H then
          L = "+0";
        end
        local K = Z(F.target);
        local F = "";
        if K then
          F = string.format(" (%s: %d\194\176)", K.state, K.yaw);
        end
        local K, J, y = W.settings.accent:get();
        p[60](K, J, y, string.format("%s \0", U.name:lower()));
        if r == 0 then
          p[60](255, 255, 255, string.format("did -%d (%s) in %s (%d%%) to %s (%dms/%dt)%s", H, L, e, j, q, tonumber(totime(T) * 1000), T, F));
        else
          p[60](255, 255, 255, string.format("did -%d (%s) in %s (%d%%) to %s (hp left: %d | %dms/%dt)%s", H, L, e, j, q, r, tonumber(totime(T) * 1000), T, F));
        end
      end
      local function F(e)
        local q = i[e.hitgroup + 1] or "?";
        local i = p[43](e.target);
        local H = l.hc;
        local r = l.bt;
        local l = Z(e.target);
        local Z = "";
        if l and (e.reason ~= "spread") then
          Z = string.format(" (%s: %d\194\176)", l.state, l.yaw);
        end
        if e.reason == "?" then
          C = (l and "resolver") or "unknown";
        else
          C = e.reason;
        end
        p[60](255, 0, 50, string.format("%s \0", U.name:lower()));
        p[60](255, 255, 255, string.format("missed shot due to %s (%d%%) (target: %s | group: %s | %dms/%dt)%s", C, H, i, q, tonumber(totime(r) * 1000), r, Z));
      end
    -- deobfuscated and skadooshed by mr pompieru
      do
        local function C(i)
          local l = W.toggle:get() and i:get();
          if l then
            p[56]("aim_fire", S);
            p[56]("aim_hit", _);
            p[56]("aim_miss", F);
          else
            p[95]("aim_fire", S);
            p[95]("aim_hit", _);
            p[95]("aim_miss", F);
          end
        end
        h:set_callback(C, true);
      end
    end
    -- deobfuscated and skadooshed by mr pompieru
    do
      local h = W.settings.ratio;
      local S = W.settings.ratio_width;
      local C = 0;
      local function i(l)
        local Z, _ = p[57]();
        local F = (Z * l) / _;
        C = Y.interp(C, F, 0.15);
        if l == 1 then
          C = 0;
        end
        p[88]("r_aspectratio", tonumber(C));
      end
      local function l()
        p[88]("r_aspectratio", 0);
      end
      local function Z()
        if W.toggle:get() and h:get() then
          local _ = 2 - (S:get() * 0.01);
          i(_);
        else
          l();
        end
      end
    -- deobfuscated and skadooshed by mr pompieru
      do
        local function S(i)
          local _ = W.toggle:get() and i:get();
          if not _ then
            C = 0;
            return
          end
          if _ then
            p[56]("paint", Z);
          else
            p[95]("paint", Z);
          end
        end
        h:set_callback(S);
        p[56]("shutdown", l);
      end
    end
    -- deobfuscated and skadooshed by mr pompieru
    do
      local h = W.settings.viewmodel;
      local S, C = W.settings.viewmodel_in_scope, W.settings.viewmodel_center;
      local i, l, Z, _ = W.settings.viewmodel_fov, W.settings.viewmodel_x, W.settings.viewmodel_y, W.settings.viewmodel_z;
      local F, e, q, H = 68, 2.5, 0, -1.5;
      local r = p[69]("client_panorama.dll", "\1395\204\204\204\204\255\16\15\183\192");
      local j = m.cast("void****", m.cast("char*", r) + 2)[0];
      local m = vtable_thunk(2, "            struct {\n                char         __pad_0x0000[0x1cd];                   // 0x0000\n                bool         hide_vm_scope;                // 0x01d1\n            }\n        *(__thiscall*)(void*, unsigned int)");
      local function r()
        F = Y.interp(F, i:get(), 0.15);
        e = Y.interp(e, l:get() / 10, 0.15);
        q = Y.interp(q, Z:get() / 10, 0.15);
        H = Y.interp(H, _:get() / 10, 0.15);
        if C:get() and (p[47](p[32](), "m_bIsScoped") == 1) then
          e = Y.interp(e, -9, 0.15);
          q = Y.interp(q, -1, 0.15);
          H = Y.interp(H, -3.5, 0.15);
        end
        p[88]("viewmodel_fov", F);
        p[88]("viewmodel_offset_x", e);
        p[88]("viewmodel_offset_y", q);
        p[88]("viewmodel_offset_z", H);
      end
      local function C()
        local i = p[47](p[37](p[32]()), "m_iItemDefinitionIndex");
        if (not j) or (not i) then
          return
        end
        local l = m(j, i);
        l.hide_vm_scope = not S:get();
      end
    -- deobfuscated and skadooshed by mr pompieru
      do
        local function m(S)
          local i = W.toggle:get() and S:get();
          if not i then
            p[88]("viewmodel_fov", 68);
            p[88]("viewmodel_offset_x", 2.5);
            p[88]("viewmodel_offset_y", 0);
            p[88]("viewmodel_offset_z", -1.5);
          end
          if i then
            p[56]("paint", r);
            p[56]("run_command", C);
          else
            p[95]("paint", r);
            p[95]("run_command", C);
          end
        end
        h:set_callback(m, true);
      end
    end
    do
      local m = W.settings.animation_breaker;
      local h = W.settings.anim_in_moving;
      local S = W.settings.anim_in_air;
      local C = W.settings.anim_etc;
      local i = 0;
      local l = 0;
      local function Z(_)
        l = _.command_number;
      end
      local function _()
        local F = v(p[32]());
        if not p[50](p[32]()) then
          return
        end
        local v = F:get_anim_state();
        local e = (p[30]() * 0.5) % 1;
        if (h:get() ~= "Off") and D then
          local q = ((c.aa.other.leg_movement:get() == "Never slide") and 7) or 0;
          local H = (((p[23]() % 4) > 1) and q) or 1;
          if h:get() == "Static" then
            F:set_prop("m_flPoseParameter", 1, q);
          elseif h:get() == "Jitter" then
            c.aa.other.leg_movement:override((((l % 3) == 0) and "off") or "always slide");
            F:set_prop("m_flPoseParameter", (((p[23]() % 4) > 1) and 0.5) or 1, H);
            if s.speed < 1 then
              F:set_prop("m_flPoseParameter", p[87](0.4, 0.8), 7);
            end
          end
        end
        if (S:get() ~= "Off") and (not D) then
          local h = (((p[23]() % 4) > 1) and 7) or 6;
          if S:get() == "Static" then
            F:set_prop("m_flPoseParameter", 1, 6);
          elseif S:get() == "Jitter" then
            F:set_prop("m_flPoseParameter", 1, h);
          elseif S:get() == "Walking" then
            F:get_anim_overlay(6).weight = 1;
            F:get_anim_overlay(7).cycle = e;
            F:get_anim_overlay(6).cycle = e;
          end
        end
        if C:get("Zero pitch on land") and v.hit_in_ground_animation and (v.magic_fraction == 1) and D then
          F:set_prop("m_flPoseParameter", 0.5, 12);
        end
        if C:get("Disable balance adjustment") then
          F:get_anim_overlay(3).weight = 0;
          F:get_anim_overlay(3).cycle = 0;
          F:get_anim_overlay(3).sequence = 979;
        end
        if C:get("Smooth yaw angles") then
          i = Y.interp(i, F:get_prop("m_flPoseParameter", 11), 0.15);
          F:set_prop("m_flPoseParameter", i, 11);
        end
        if C:get("Smooth player animation") then
          F:get_anim_overlay(12).cycle = e;
          F:get_anim_overlay(7).cycle = e;
          F:get_anim_overlay(6).cycle = e;
        end
      end
      do
        local function h(S)
          local Y = W.toggle:get() and S:get();
          if Y then
            p[56]("run_command", Z);
            p[56]("pre_render", _);
          else
            p[95]("run_command", Z);
            p[95]("pre_render", _);
          end
        end
        m:set_callback(h, true);
      end
    end
    do
      local m = W.settings.clan_tag;
      local h = "";
      local function S(Y)
        return p[154]((Y / p[28]()) + 0.5)
      end
      local function Y(C)
        local i = tostring(C);
        local C = #i;
        p[28]();
        local v = p[23]() + S(p[67]());
        local l = C;
        local Z = S(3.525666 / l);
        local S = p[154](v / Z) % l;
        if C > 0 then
          local C = i:sub(S + 1);
          local v = i:sub(1, S);
          return C .. v
        else
          return i
        end
      end
      local function S()
        if m:get() then
          local C = string.format("%s.lua ", U.name:lower());
          local U = Y(C);
          if U ~= h then
            p[68](U);
          end
          h = U;
        end
      end
      local function U()
        local Y = p[32]();
        if (Y ~= nil) and (not p[50](Y)) and ((p[23]() % 2) == 0) then
          S();
        end
      end
      local function Y(C)
        if C.chokedcommands == 0 then
          S();
        end
      end
      do
        local function S(C)
          local i = W.toggle:get() and C:get();
          if not i then
            h = "";
            p[68]("\0");
          end
          if i then
            p[56]("paint", U);
            p[56]("run_command", Y);
            c.misc.miscellaneous.clan_tag_spammer:override(false);
            c.misc.miscellaneous.clan_tag_spammer:set_enabled(false);
          else
            p[95]("paint", U);
            p[95]("run_command", Y);
            c.misc.miscellaneous.clan_tag_spammer:override();
            c.misc.miscellaneous.clan_tag_spammer:set_enabled(true);
          end
        end
        m:set_callback(S, true);
      end
    end


  end
end

local function __player_health(ent) return (entity.get_prop(ent, "m_iHealth") or 0) end
local function __get_cvar(name)
  local cv = cvar and cvar[name]
  return cv and tonumber(cv:get_string()) or nil
end
local function __set_cvar(name, value)
  local cv = cvar and cvar[name]
  if cv then
    if type(value)=="number" then cv:set_float(value) else cv:set_string(tostring(value)) end
  end
end
local function __unknown_18() error("Emberlash: unresolved loader API slot 18 (animation easing)", 2) end
local function __resolve(path)
  local scope, name = path:match("^([%w_]+)%.([%w_]+)$")
  local root = ({client=client, entity=entity, globals=globals, renderer=renderer,
    database=database, math=math, plist=plist, panorama=panorama})[scope]
  local value = root and root[name]
  if type(value) ~= "function" then
    return function(...) error("Emberlash: required GameSense API unavailable: " .. path, 2) end
  end
  return value
end
local __api = {}
__api[18] = __resolve("globals.frametime")
__api[23] = __resolve("globals.tickcount")
__api[26] = __resolve("globals.realtime")
__api[28] = __resolve("globals.tickinterval")
__api[30] = __resolve("globals.curtime")
__api[31] = __resolve("globals.maxplayers")
__api[32] = __resolve("entity.get_local_player")
__api[33] = __resolve("entity.is_enemy")
__api[34] = __resolve("entity.get_player_info")
__api[35] = __resolve("entity.get_all")
__api[37] = __resolve("entity.get_player_weapon")
__api[38] = __player_health
__api[39] = __resolve("entity.hitbox_position")
__api[40] = __resolve("entity.get_player_resource")
__api[42] = __resolve("entity.is_dormant")
__api[43] = __resolve("entity.get_player_name")
__api[45] = __resolve("entity.get_classname")
__api[46] = __resolve("entity.get_origin")
__api[47] = __resolve("entity.get_prop")
__api[49] = __resolve("entity.get_players")
__api[50] = __resolve("entity.is_alive")
__api[52] = __resolve("client.current_threat")
__api[54] = __resolve("client.userid_to_entindex")
__api[56] = __resolve("client.set_event_callback")
__api[57] = __resolve("client.screen_size")
__api[58] = __resolve("client.trace_bullet")
__api[59] = __resolve("client.unix_time")
__api[60] = __resolve("client.color_log")
__api[63] = __get_cvar
__api[66] = __resolve("client.random_int")
__api[67] = __resolve("client.latency")
__api[68] = __resolve("client.set_clan_tag")
__api[69] = __resolve("client.find_signature")
__api[72] = __resolve("client.delay_call")
__api[78] = __resolve("client.trace_line")
__api[86] = __resolve("client.exec")
__api[87] = __resolve("client.random_float")
__api[88] = __set_cvar
__api[91] = __resolve("client.eye_position")
__api[92] = __resolve("client.update_player_list")
__api[93] = __resolve("client.camera_angles")
__api[95] = __resolve("client.unset_event_callback")
__api[121] = __resolve("database.read")
__api[122] = __resolve("database.write")
__api[123] = __resolve("database.flush")
__api[126] = __resolve("renderer.world_to_screen")
__api[128] = __resolve("renderer.rectangle")
__api[129] = __resolve("renderer.gradient")
__api[130] = __resolve("renderer.circle_outline")
__api[131] = __resolve("renderer.text")
__api[132] = __resolve("renderer.line")
__api[135] = __resolve("renderer.triangle")
__api[136] = __resolve("renderer.measure_text")
__api[141] = __resolve("plist.set")
__api[143] = __resolve("panorama.open")
__api[144] = __resolve("math.floor")
__api[147] = __resolve("math.randomseed")
__api[148] = __resolve("math.cos")
__api[150] = __resolve("math.random")
__api[151] = __resolve("math.max")
__api[152] = __resolve("math.atan2")
__api[154] = __resolve("math.floor")
__api[155] = __resolve("math.sqrt")
__api[156] = __resolve("math.deg")
__api[160] = __resolve("math.pow")
__api[161] = __resolve("math.abs")
__api[162] = __resolve("math.min")
__api[163] = __resolve("math.sin")
__api[171] = __resolve("math.rad")

__native_factory_f({[0]=__api})()
