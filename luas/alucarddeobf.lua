-- deobfuscated and skadooshed by mr pompieru
local function numeric_for_iterator(first, last, step)
  return coroutine.wrap(function()
    for index = first, last, step do coroutine.yield(true, index) end
  end)
end
local function generic_for_iterator1()
  return coroutine.wrap(function(...)
    coroutine.yield()
    for key in ... do coroutine.yield(true, key) end
  end)
end
local function generic_for_iterator2()
  return coroutine.wrap(function(...)
    coroutine.yield()
    for key, value in ... do coroutine.yield(true, key, value) end
  end)
end
local function alucard_main()
  local function log(msg)
    if client and client.color_log then client.color_log(155, 155, 255, "[ALUCARD] " .. tostring(msg)) end
  end
  local clipboard = require("gamesense/clipboard")
  local base64 = require("gamesense/base64")
  local vector = require("vector");
            local tbl14 = {};
            local fn13 = _G.bit32 and _G.bit32.extract;
            local makeencoder, fn14, string_
            if not fn13 then
              if _G.bit then
                makeencoder = _G.bit.lshift;
                fn14 = _G.bit.rshift;
                string_ = _G.bit.band;
                function fn13(arg1_2, arg2_2, arg3)
                  return string_(fn14(arg1_2, arg2_2), makeencoder(1, arg3) - 1)
                end
              elseif _G._VERSION == "Lua 5.1" then
                function fn13(arg12, arg2_2, arg3)
                  local v87 = 0;
                  local v88 = 2 ^ arg2_2;
                  local v89 = numeric_for_iterator(0, arg3 - 1, 1);
                  while true do
            -- deobfuscated and skadooshed by mr pompieru
                    local v90, v91 = v89();
                    if not v90 then
                      break
                    end
                    local v92 = v88 + v88;
                    if v88 <= arg12 % v92 then
                      v87 = v87 + 2 ^ v91;
                    end
                    v88 = v92;
                  end
                  return v87
                end
              else
                fn13 = load("return function( v, from, width )\n    return ( v >> from ) & ((1 << width) - 1)\nend")();
              end
            end
            makeencoder = "makeencoder";
            function fn14(arg1_2, arg2_2, arg3)
            -- deobfuscated and skadooshed by mr pompieru
              local tbl23 = {};
              local pairs_ = pairs;
              local tbl24 = {nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, [0] = "A"};
              tbl24[1] = "B";
              tbl24[2] = "C";
              tbl24[3] = "D";
              tbl24[4] = "E";
              tbl24[5] = "F";
              tbl24[6] = "G";
              tbl24[7] = "H";
              tbl24[8] = "I";
              tbl24[9] = "J";
              tbl24[10] = "K";
              tbl24[11] = "L";
              tbl24[12] = "M";
              tbl24[13] = "N";
              tbl24[14] = "O";
              tbl24[15] = "P";
            -- deobfuscated and skadooshed by mr pompieru
              tbl24[16] = "Q";
              tbl24[17] = "R";
              tbl24[18] = "S";
              tbl24[19] = "T";
              tbl24[20] = "U";
              tbl24[21] = "V";
              tbl24[22] = "W";
              tbl24[23] = "X";
              tbl24[24] = "Y";
              tbl24[25] = "Z";
              tbl24[26] = "a";
              tbl24[27] = "b";
              tbl24[28] = "c";
              tbl24[29] = "d";
              tbl24[30] = "e";
              tbl24[31] = "f";
              tbl24[32] = "g";
              tbl24[33] = "h";
            -- deobfuscated and skadooshed by mr pompieru
              tbl24[34] = "i";
              tbl24[35] = "j";
              tbl24[36] = "k";
              tbl24[37] = "l";
              tbl24[38] = "m";
              tbl24[39] = "n";
              tbl24[40] = "o";
              tbl24[41] = "p";
              tbl24[42] = "q";
              tbl24[43] = "r";
              tbl24[44] = "s";
              tbl24[45] = "t";
              tbl24[46] = "u";
              tbl24[47] = "v";
              tbl24[48] = "w";
              tbl24[49] = "x";
              tbl24[50] = "y";
              tbl24[51] = "z";
            -- deobfuscated and skadooshed by mr pompieru
              tbl24[52] = "0";
              tbl24[53] = "1";
              tbl24[54] = "2";
              tbl24[55] = "3";
              tbl24[56] = "4";
              tbl24[57] = "5";
              tbl24[58] = "6";
              tbl24[59] = "7";
              tbl24[60] = "8";
              tbl24[61] = "9";
              tbl24[62] = arg1_2 or "+";
              tbl24[63] = arg2_2 or "/";
              tbl24[64] = arg3 or "=";
              local v87, v88, v89 = pairs_(tbl24);
              local v90 = generic_for_iterator2();
              v90(v87, v88, v89);
              while true do
                local v91, v92, v93 = v90();
            -- deobfuscated and skadooshed by mr pompieru
                if not v91 then
                  break
                end
                tbl23[v92] = v93:byte();
              end
              return tbl23
            end
            tbl14[makeencoder] = fn14;
            makeencoder = "makedecoder";
            function fn14(arg1_2, arg2_2, arg3)
              local tbl23 = {};
              local v87, v88, v89 = pairs(tbl14.makeencoder(arg1_2, arg2_2, arg3));
              local v90 = generic_for_iterator2();
              v90(v87, v88, v89);
              while true do
                local v91, v92, v93 = v90();
                if not v91 then
                  break
            -- deobfuscated and skadooshed by mr pompieru
                end
                tbl23[v93] = v92;
              end
              return tbl23
            end
            tbl14[makeencoder] = fn14;
            makeencoder = tbl14.makeencoder;
            makeencoder = makeencoder();
            fn14 = tbl14.makedecoder;
            fn14 = fn14();
            string_ = string;
            string_ = string_.char;
            local concat = table.concat;
            function tbl14.encode(arg12, arg2_2, arg3)
              local v87 = arg2_2 or makeencoder;
              local tbl23 = {};
              local v88 = 1;
              local v89 = #arg12;
            -- deobfuscated and skadooshed by mr pompieru
              local v90 = v89 % 3;
              local tbl24 = {};
              local v91 = numeric_for_iterator(1, v89 - v90, 3);
              while true do
                local v92, v93 = v91();
                if not v92 then
                  break
                end
                local v94, v95, v96 = arg12:byte(v93, v93 + 2);
                local v97 = v94 * 65536 + v95 * 256 + v96;
                local v98
                if arg3 then
                  v98 = tbl24[v97];
                  if not v98 then
                    v98 = string_(v87[fn13(v97, 18, 6)], v87[fn13(v97, 12, 6)], v87[fn13(v97, 6, 6)], v87[fn13(v97, 0, 6)]);
                    tbl24[v97] = v98;
                  end
                else
            -- deobfuscated and skadooshed by mr pompieru
                  v98 = string_(v87[fn13(v97, 18, 6)], v87[fn13(v97, 12, 6)], v87[fn13(v97, 6, 6)], v87[fn13(v97, 0, 6)]);
                end
                tbl23[v88] = v98;
                v88 = v88 + 1;
              end
              if v90 == 2 then
                local v99, v100 = arg12:byte(v89 - 1, v89);
                local v101 = v99 * 65536 + v100 * 256;
                tbl23[v88] = string_(v87[fn13(v101, 18, 6)], v87[fn13(v101, 12, 6)], v87[fn13(v101, 6, 6)], v87[64]);
              elseif v90 == 1 then
                local v102 = arg12:byte(v89) * 65536;
                tbl23[v88] = string_(v87[fn13(v102, 18, 6)], v87[fn13(v102, 12, 6)], v87[64], v87[64]);
              end
              return concat(tbl23)
            end
            function tbl14.decode(arg12, arg2_2, arg3)
              local v87 = arg2_2 or fn14;
              local v88 = "[^%w%+%/%=]";
            -- deobfuscated and skadooshed by mr pompieru
              if v87 then
                local v89 = nil;
                local v90 = nil;
                local v91, v92, v93 = pairs(v87);
                local v94 = generic_for_iterator2();
                v94(v91, v92, v93);
                while true do
                  local v95, v96, v97 = v94();
                  if not v95 then
                    break
                  end
                  if v97 == 62 then
                    v89 = v96;
                  elseif v97 == 63 then
                    v90 = v96;
                  end
                end
                v88 = ("[^%%w%%%s%%%s%%=]"):format(string_(v89), string_(v90));
            -- deobfuscated and skadooshed by mr pompieru
              end
              local v98 = arg12:gsub(v88, "");
              local v99 = arg3 and {};
              local tbl23 = {};
              local v100 = 1;
              local v101 = #v98;
              local v102 = v98:sub(-2) == "==" and 2 or v98:sub(-1) == "=" and 1 or 0;
              local v103 = numeric_for_iterator(1, v102 > 0 and v101 - 4 or v101, 4);
              while true do
                local v104, v105 = v103();
                if not v104 then
                  break
                end
                local v106, v107, v108, v109 = v98:byte(v105, v105 + 3);
                local v110
                if arg3 then
                  local v111 = v106 * 16777216 + v107 * 65536 + v108 * 256 + v109;
                  v110 = v99[v111];
            -- deobfuscated and skadooshed by mr pompieru
                  if not v110 then
                    local v112 = v87[v106] * 262144 + v87[v107] * 4096 + v87[v108] * 64 + v87[v109];
                    v110 = string_(fn13(v112, 16, 8), fn13(v112, 8, 8), fn13(v112, 0, 8));
                    v99[v111] = v110;
                  end
                else
                  local v113 = v87[v106] * 262144 + v87[v107] * 4096 + v87[v108] * 64 + v87[v109];
                  v110 = string_(fn13(v113, 16, 8), fn13(v113, 8, 8), fn13(v113, 0, 8));
                end
                tbl23[v100] = v110;
                v100 = v100 + 1;
              end
              if v102 == 1 then
                local v114, v115, v116 = v98:byte(v101 - 3, v101 - 1);
                local v117 = v87[v114] * 262144 + v87[v115] * 4096 + v87[v116] * 64;
                tbl23[v100] = string_(fn13(v117, 16, 8), fn13(v117, 8, 8));
              elseif v102 == 2 then
                local v118, v119 = v98:byte(v101 - 3, v101 - 2);
            -- deobfuscated and skadooshed by mr pompieru
                tbl23[v100] = string_(fn13(v87[v118] * 262144 + v87[v119] * 4096, 16, 8));
              end
              return concat(tbl23)
            end
            local function fn15()
              return clipboard.get() or ""
            end
            local function fn16(text)
              clipboard.set(tostring(text or ""))
            end
            local function fn17(arg1_2)
              return {ui.reference("aa", "anti-aimbot angles", arg1_2)}
            end
            local function fn18(arg1_2, arg22)
              if type(arg1_2) ~= "table" then return false end
              local v87 = generic_for_iterator2();
              v87(next, arg1_2, nil);
              while true do
            -- deobfuscated and skadooshed by mr pompieru
                local v88, v89, v90 = v87();
                if not v88 then
                  break
                end
                if v90 == arg22 then
                  return true
                end
              end
              return false
            end
            local function fn19(arg1_2)
              local v87 = "\7";
              local v88, v89, v90 = pairs(arg1_2);
              local v91 = generic_for_iterator2();
              v91(v88, v89, v90);
              while true do
                local v92, v93, v94 = v91();
                if not v92 then
            -- deobfuscated and skadooshed by mr pompieru
                  break
                end
                local v95 = "";
                while 0 < v94 do
                  local v96 = math.fmod(v94, 16) + 1;
                  v94 = math.floor(v94 / 16);
                  v95 = string.sub("0123456789ABCDEF", v96, v96) .. v95;
                end
                if string.len(v95) == 0 then
                  v95 = "00";
                elseif string.len(v95) == 1 then
                  v95 = "0" .. v95;
                end
                v87 = v87 .. v95;
              end
              return v87 .. "FF"
            end
            local tbl15 = {nil, nil, nil};
            -- deobfuscated and skadooshed by mr pompieru
            tbl15[1] = 0;
            tbl15[2] = 123;
            tbl15[3] = 155;
            local v71 = fn19(tbl15);
            local tbl16 = {nil, nil, nil};
            tbl16[1] = 55;
            tbl16[2] = 55;
            tbl16[3] = 55;
            local v72 = fn19(tbl16);
            local tbl17 = {nil, nil, nil};
            tbl17[1] = 111;
            tbl17[2] = 111;
            tbl17[3] = 111;
            local v73 = (((v71 .. "A") .. v72) .. " - ") .. fn19(tbl17);
            local tbl18 = {nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil};
            tbl18[1] = "Global";
            tbl18[2] = "Air";
            tbl18[3] = "Stand";
            -- deobfuscated and skadooshed by mr pompieru
            tbl18[4] = "Move";
            tbl18[5] = "Duck";
            tbl18[6] = "Move Duck";
            tbl18[7] = "Air Duck";
            tbl18[8] = "Slow Motion";
            tbl18[9] = "Fake Lag";
            tbl18[10] = "Freestand";
            tbl18[11] = "Manual";
            tbl18[12] = "Roll";
            local ALUCARD_DEFAULT_SETTINGS = {}
            do
              local ok, result = pcall(json.parse, "{\"Move\":{\"method\":\"Automatic\",\"Advanced\":{\"lby\":0,\"jitter\":0,\"jit\":\"Default\",\"yaw\":0},\"Dangerous\":{\"yawadd\":0,\"extra\":\"-\",\"jitter\":0,\"slider\":0,\"desync\":0},\"state\":\"Disabled\",\"Automatic\":{\"reset\":\"Public\"},\"Default\":{\"right\":0,\"lby\":0,\"jitter\":\"Center\",\"yaw\":0,\"limit\":60,\"selection\":\"-\",\"body\":\"Jitter\",\"left\":0,\"slider\":0}},\"Fake Lag\":{\"method\":\"Automatic\",\"Advanced\":{\"lby\":0,\"jitter\":0,\"jit\":\"Default\",\"yaw\":0},\"Dangerous\":{\"yawadd\":0,\"extra\":\"-\",\"jitter\":0,\"slider\":0,\"desync\":0},\"state\":\"Disabled\",\"Automatic\":{\"reset\":\"Public\"},\"Default\":{\"right\":0,\"lby\":0,\"jitter\":\"Center\",\"yaw\":0,\"limit\":60,\"selection\":\"-\",\"body\":\"Jitter\",\"left\":0,\"slider\":0}},\"Air Duck\":{\"method\":\"Automatic\",\"Advanced\":{\"lby\":0,\"jitter\":0,\"jit\":\"Default\",\"yaw\":0},\"Dangerous\":{\"yawadd\":0,\"extra\":\"-\",\"jitter\":0,\"slider\":0,\"desync\":0},\"state\":\"Disabled\",\"Automatic\":{\"reset\":\"Public\"},\"Default\":{\"right\":0,\"lby\":0,\"jitter\":\"Center\",\"yaw\":0,\"limit\":60,\"selection\":\"-\",\"body\":\"Jitter\",\"left\":0,\"slider\":0}},\"Stand\":{\"method\":\"Automatic\",\"Advanced\":{\"lby\":0,\"jitter\":0,\"jit\":\"Default\",\"yaw\":0},\"Dangerous\":{\"yawadd\":0,\"extra\":\"-\",\"jitter\":0,\"slider\":0,\"desync\":0},\"state\":\"Disabled\",\"Automatic\":{\"reset\":\"Public\"},\"Default\":{\"right\":0,\"lby\":0,\"jitter\":\"Center\",\"yaw\":0,\"limit\":60,\"selection\":\"-\",\"body\":\"Jitter\",\"left\":0,\"slider\":0}},\"Freestand\":{\"method\":\"Automatic\",\"Advanced\":{\"lby\":0,\"jitter\":0,\"jit\":\"Default\",\"yaw\":0},\"Dangerous\":{\"yawadd\":0,\"extra\":\"-\",\"jitter\":0,\"slider\":0,\"desync\":0},\"state\":\"Disabled\",\"Automatic\":{\"reset\":\"Public\"},\"Default\":{\"right\":0,\"lby\":0,\"jitter\":\"Center\",\"yaw\":0,\"limit\":60,\"selection\":\"-\",\"body\":\"Jitter\",\"left\":0,\"slider\":0}},\"Manual\":{\"method\":\"Automatic\",\"Advanced\":{\"lby\":0,\"jitter\":0,\"jit\":\"Default\",\"yaw\":0},\"Dangerous\":{\"yawadd\":0,\"extra\":\"-\",\"jitter\":0,\"slider\":0,\"desync\":0},\"state\":\"Disabled\",\"Automatic\":{\"reset\":\"Public\"},\"Default\":{\"right\":0,\"lby\":0,\"jitter\":\"Center\",\"yaw\":0,\"limit\":60,\"selection\":\"-\",\"body\":\"Jitter\",\"left\":0,\"slider\":0}},\"Global\":{\"method\":\"Automatic\",\"Advanced\":{\"lby\":0,\"jitter\":0,\"jit\":\"Default\",\"yaw\":0},\"Dangerous\":{\"yawadd\":0,\"extra\":\"-\",\"jitter\":0,\"slider\":0,\"desync\":0},\"state\":\"Disabled\",\"Automatic\":{\"reset\":\"Public\"},\"Default\":{\"right\":0,\"lby\":0,\"jitter\":\"Center\",\"yaw\":0,\"limit\":60,\"selection\":\"-\",\"body\":\"Jitter\",\"left\":0,\"slider\":0}},\"Move Duck\":{\"method\":\"Automatic\",\"Advanced\":{\"lby\":0,\"jitter\":0,\"jit\":\"Default\",\"yaw\":0},\"Dangerous\":{\"yawadd\":0,\"extra\":\"-\",\"jitter\":0,\"slider\":0,\"desync\":0},\"state\":\"Disabled\",\"Automatic\":{\"reset\":\"Public\"},\"Default\":{\"right\":0,\"lby\":0,\"jitter\":\"Center\",\"yaw\":0,\"limit\":60,\"selection\":\"-\",\"body\":\"Jitter\",\"left\":0,\"slider\":0}},\"Duck\":{\"method\":\"Automatic\",\"Advanced\":{\"lby\":0,\"jitter\":0,\"jit\":\"Default\",\"yaw\":0},\"Dangerous\":{\"yawadd\":0,\"extra\":\"-\",\"jitter\":0,\"slider\":0,\"desync\":0},\"state\":\"Disabled\",\"Automatic\":{\"reset\":\"Public\"},\"Default\":{\"right\":0,\"lby\":0,\"jitter\":\"Center\",\"yaw\":0,\"limit\":60,\"selection\":\"-\",\"body\":\"Jitter\",\"left\":0,\"slider\":0}},\"Air\":{\"method\":\"Automatic\",\"Advanced\":{\"lby\":0,\"jitter\":0,\"jit\":\"Default\",\"yaw\":0},\"Dangerous\":{\"yawadd\":0,\"extra\":\"-\",\"jitter\":0,\"slider\":0,\"desync\":0},\"state\":\"Disabled\",\"Automatic\":{\"reset\":\"Public\"},\"Default\":{\"right\":0,\"lby\":0,\"jitter\":\"Center\",\"yaw\":0,\"limit\":60,\"selection\":\"-\",\"body\":\"Jitter\",\"left\":0,\"slider\":0}},\"Slow Motion\":{\"method\":\"Automatic\",\"Advanced\":{\"lby\":0,\"jitter\":0,\"jit\":\"Default\",\"yaw\":0},\"Dangerous\":{\"yawadd\":0,\"extra\":\"-\",\"jitter\":0,\"slider\":0,\"desync\":0},\"state\":\"Disabled\",\"Automatic\":{\"reset\":\"Public\"},\"Default\":{\"right\":0,\"lby\":0,\"jitter\":\"Center\",\"yaw\":0,\"limit\":60,\"selection\":\"-\",\"body\":\"Jitter\",\"left\":0,\"slider\":0}},\"Roll\":{\"method\":\"Automatic\",\"Advanced\":{\"lby\":0,\"jitter\":0,\"jit\":\"Default\",\"yaw\":0},\"Dangerous\":{\"yawadd\":0,\"extra\":\"-\",\"jitter\":0,\"slider\":0,\"desync\":0},\"state\":\"Disabled\",\"Automatic\":{\"reset\":\"Public\"},\"Default\":{\"right\":0,\"lby\":0,\"jitter\":\"Center\",\"yaw\":0,\"limit\":60,\"selection\":\"-\",\"body\":\"Jitter\",\"left\":0,\"slider\":0}}}")
              if ok and type(result) == "table" then ALUCARD_DEFAULT_SETTINGS = result end
            end
            local v74 = nil;
            local tbl19 = {nade = 0, check = 0, fix = 0, tick = 0, last = 0, legs = false, menu = ui.new_combobox("aa", "anti-aimbot angles", v73 .. "A L U C A R D", "Visuals", "Options", "Settings"), options = {fs = ui.new_combobox("aa", "anti-aimbot angles", v73 .. "Freestanding", "-", "Default", "Advanced", "Extrapolate", "Damage", "Extra"), key = ui.new_hotkey("aa", "anti-aimbot angles", "freestand", true), disable = ui.new_multiselect("aa", "anti-aimbot angles", v73 .. "Disable Freestand", "Air", "Duck", "Stand"), list = ui.new_multiselect("aa", "anti-aimbot angles", v73 .. "Improvements", "At Targets", "Defensive", "Roll Settings", "Manual Keys", "Legs", "Animations", "Automatic Choke", "Disable On Use", "Enchantments"), defensive = ui.new_combobox("aa", "anti-aimbot angles", v73 .. "Defensive", "Force", "Extra", "Automatic"), enchance = ui.new_multiselect("aa", "anti-aimbot angles", v73 .. "Enchantments", "Tick Cycle", "View Manual", "Max Choke", "State Label", "Micromovement"), legs = ui.new_slider("aa", "anti-aimbot angles", v73 .. "Legs", 1, 10, 1), left = ui.new_hotkey("aa", "anti-aimbot angles", v73 .. "Left"), right = ui.new_hotkey("aa", "anti-aimbot angles", v73 .. "Right"), back = ui.new_hotkey("aa", "anti-aimbot angles", v73 .. "Back"), roll = ui.new_hotkey("aa", "anti-aimbot angles", v73 .. "Roll"), slider = ui.new_slider("aa", "anti-aimbot angles", "\nroll", -100, 100, 0), extra = ui.new_combobox("aa", "anti-aimbot angles", "\nroll\n", "Always", "Air", "Manual", "Air & Manual")}, visuals = {toggle = ui.new_combobox("aa", "anti-aimbot angles", v73 .. "Indicator", "-", "Keybinds"), textcolor = ui.new_label("aa", "anti-aimbot angles", v73 .. "Color"), color = ui.new_color_picker("aa", "anti-aimbot angles", v73 .. "Color Picker", 255, 255, 255, 255)}, aa = {visible = ui.new_combobox("aa", "anti-aimbot angles", v73 .. "Menu Items For Settings", "Public", "Private"), export = ui.new_button("aa", "anti-aimbot angles", "Export Settings", function()
              v74 = true;
            end), import = ui.new_button("aa", "anti-aimbot angles", "Import Settings", function()
            -- deobfuscated and skadooshed by mr pompieru
              v74 = false;
            end), reset = ui.new_button("aa", "anti-aimbot angles", "Reset Settings", function()
              v74 = "";
            end), antiaim = ui.new_combobox("aa", "anti-aimbot angles", "\nstate", tbl18), list = {}}};
            local tbl20 = {};
            local v75 = generic_for_iterator2();
            v75(next, tbl18, nil);
            while true do
              local v76, v77, v78 = v75();
              if not v76 then
                break
              end
              local v79 = v73:gsub("P", v78);
              tbl19.aa.list[v78] = {state = ui.new_combobox("aa", "anti-aimbot angles", "\ntoggle" .. v78, "Disabled", "Enabled"), method = ui.new_combobox("aa", "anti-aimbot angles", "\nmethod" .. v78, "Automatic", "Default", "Dangerous", "Advanced"), Default = {yaw = ui.new_slider("aa", "anti-aimbot angles", v79 .. "Yaw", -180, 180, 0), jitter = ui.new_combobox("aa", "anti-aimbot angles", v79 .. "Jitter", "Center", "Offset"), slider = ui.new_slider("aa", "anti-aimbot angles", "\njitter" .. v78, -180, 180, 0), body = ui.new_combobox("aa", "anti-aimbot angles", v79 .. "Body", "Jitter", "Static"), lby = ui.new_slider("aa", "anti-aimbot angles", "\nbody" .. v78, -180, 180, 0), selection = ui.new_combobox("aa", "anti-aimbot angles", v79 .. "Type", "-", "Force No Choke", "Await Next Tick", "Favor Center", "Force Next Always", "Always Update"), left = ui.new_slider("aa", "anti-aimbot angles", v79 .. "Left", -50, 50, 0), right = ui.new_slider("aa", "anti-aimbot angles", v79 .. "Right", -50, 50, 0)}, Dangerous = {jitter = ui.new_slider("aa", "anti-aimbot angles", v79 .. "Jitter\n", -100, 100, 0), desync = ui.new_slider("aa", "anti-aimbot angles", v79 .. "Desync\n", -100, 100, 0), yawadd = ui.new_slider("aa", "anti-aimbot angles", v79 .. "Yaw\n", -50, 50, 0), extra = ui.new_combobox("aa", "anti-aimbot angles", "\nextra" .. v78, "-", "Offset", "Random"), slider = ui.new_slider("aa", "anti-aimbot angles", "\nslider" .. v78, -25, 25, 0)}, Advanced = {jitter = ui.new_slider("aa", "anti-aimbot angles", v79 .. "Jitter\n", -50, 50, 0), yaw = ui.new_slider("aa", "anti-aimbot angles", v79 .. "Yaw\n", -75, 75, 0), lby = ui.new_slider("aa", "anti-aimbot angles", v79 .. "LBY\n", 0, 25, 0), jit = ui.new_combobox("aa", "anti-aimbot angles", "\nrnd" .. v78, "Default", "Simple", "Experimental")}, Automatic = {reset = ui.new_button("aa", "anti-aimbot angles", "Reset Automatic", function()
                tbl20 = {};
              end)}};
            end
            tbl19.aa.label = ui.new_label("aa", "anti-aimbot angles", v73 .. "Global");
            -- deobfuscated and skadooshed by mr pompieru
            ui.new_label("aa", "anti-aimbot angles", "BOOFED BY POMPIERU");
            local refs = {fakelag = ui.reference("aa", "fake lag", "limit"), var = ui.reference("aa", "fake lag", "variance"), legs = ui.reference("aa", "other", "leg movement"), slow = {ui.reference("aa", "other", "slow motion")}, dt = {ui.reference("rage", "aimbot", "double tap")}, hs = {ui.reference("aa", "other", "on shot anti-aim")}, fb = ui.reference("rage", "aimbot", "force body aim"), fd = ui.reference("rage", "other", "duck peek assist"), sp = ui.reference("rage", "aimbot", "force safe point"), refs = {enable = fn17("enabled"), pitch = fn17("pitch"), base = fn17("yaw base"), yaw = fn17("yaw"), jitter = fn17("yaw jitter"), body = fn17("body yaw"), fs = fn17("freestanding body yaw"), edge = fn17("edge yaw"), freestand = fn17("freestanding"), roll = fn17("roll")}};
            local function fn20(arg12, arg2_2, arg3)
              if not arg2_2 or ui.get(tbl19.options.fs) == "-" then
                ui.set(refs.refs.freestand[1], false);
              else
                ui.set(refs.refs.freestand[1], true);
              end
              if arg12 then
                ui.set(refs.refs.base[1], "local view");
              else
                ui.set(refs.refs.base[1], "at targets");
              end
              ui.set(refs.refs.freestand[2], "always on");
              ui.set(refs.refs.enable[1], true);
              ui.set(refs.refs.pitch[1], "default");
              ui.set(refs.refs.yaw[1], "180");
              ui.set(refs.refs.roll[1], 0);
            -- deobfuscated and skadooshed by mr pompieru
              ui.set(refs.refs.edge[1], false);
              ui.set(refs.refs.fs[1], false);
              if not arg3 then
                ui.set(refs.refs.yaw[2], 0);
                ui.set(refs.refs.jitter[1], "off");
                ui.set(refs.refs.jitter[2], 0);
                ui.set(refs.refs.body[1], "jitter");
                ui.set(refs.refs.body[2], 0);
              end
            end
            local function fn21(arg12)
              local refs2 = refs.refs;
              local v87 = generic_for_iterator2();
              v87(next, refs2, nil);
              while true do
                local v88, v89, v90 = v87();
                if not v88 then
                  break
            -- deobfuscated and skadooshed by mr pompieru
                end
                ui.set_visible(v90[1], arg12);
                if v90[2] ~= nil then
                  ui.set_visible(v90[2], arg12);
                end
              end
            end
            local function fn22(arg12, arg22, arg3, arg4)
              if arg4 == nil then
                return 0
              end
              return math.atan((arg22 - arg4) / (arg12 - arg3)) * 180 / 3.141592653589793
            end
            local function fn23(arg12, arg22)
              local v87 = math.sin(math.rad(arg22));
              local v88 = math.cos(math.rad(arg22));
              local v89 = math.sin(math.rad(arg12));
              local v90 = math.cos(math.rad(arg12));
            -- deobfuscated and skadooshed by mr pompieru
              return v90 * v88, v90 * v87, -v89
            end
            local function fn24(arg1_2)
              return (entity.get_prop(arg1_2, "m_flDuckAmount") or 0) > 0.1
            end
            local v80 = 0;
            local v81 = 0;
            local function fn25(arg12, arg22)
              if arg12 == nil then
                return false
              end
              local hx, hy, hz = entity.hitbox_position(arg22, 5);
              local origin_x, origin_y, origin_z = entity.get_prop(arg12, "m_vecOrigin");
              local v87, v88 = fn23(0, (fn22(hx, hy, origin_x, origin_y)));
              local v89 = hx + v87 * 55;
              local v90 = hy + v88 * 55;
              local v91 = hz + 55;
              local hit_ent, damage = client.trace_bullet(arg22, origin_x, origin_y, origin_z, v89, v90, v91, true);
            -- deobfuscated and skadooshed by mr pompieru
              if 0 < (damage or 0) then
                return true
              end
              local hit_ent2, damage2 = client.trace_bullet(arg12, origin_x, origin_y, origin_z, v89, v90, v91, true);
              if not (0 < (damage2 or 0)) then
                return false
              end
              return true
            end
            local function fn26(arg12, arg22)
              local v87 = math.sin(math.rad(arg22));
              local v88 = math.cos(math.rad(arg22));
              local v89 = math.sin(math.rad(arg12));
              local v90 = math.cos(math.rad(arg12));
              return v90 * v88, v90 * v87, -v89
            end
            local function fn27(arg12, arg22, arg3, arg4, arg5)
              local velocity_x, velocity_y, velocity_z = entity.get_prop(arg5, "m_vecVelocity");
            -- deobfuscated and skadooshed by mr pompieru
              local v87 = numeric_for_iterator(0, arg4, 1);
              while v87() do
                arg12 = arg12 + velocity_x * globals.tickinterval();
                arg22 = arg22 + velocity_y * globals.tickinterval();
                arg3 = arg3 + velocity_z * globals.tickinterval();
              end
              return arg12, arg22, arg3
            end
            local function fn28(arg1_2, arg2_2, arg3, arg4)
              return math.atan((arg2_2 - arg4) / (arg1_2 - arg3)) * 180 / 3.141592653589793
            end
            local function fn29(arg1_2)
              local velocity_x, velocity_y, velocity_z = entity.get_prop(arg1_2, "m_vecVelocity");
              if velocity_x == nil then
                return
              end
              velocity_x, velocity_y, velocity_z = velocity_x or 0, velocity_y or 0, velocity_z or 0
              return math.sqrt(velocity_x * velocity_x + velocity_y * velocity_y + velocity_z * velocity_z)
            -- deobfuscated and skadooshed by mr pompieru
            end
            local v82 = 0;
            local v83 = nil;
            local v84 = nil;
            local function fn30(arg12, ...)
              if arg12 == nil or entity.get_local_player() == nil then return nil end
              local origin_x, origin_y, origin_z = entity.get_prop(entity.get_local_player(), "m_vecOrigin");
              client.camera_angles();
              entity.hitbox_position(entity.get_local_player(), 0);
              local origin_x2, origin_y2, origin_z2 = entity.get_prop(arg12, "m_vecOrigin");
              local v87 = nil;
              local v88 = math.huge;
              if entity.is_alive(arg12) then
                local v89 = fn28(origin_x, origin_y, origin_x2, origin_y2);
                local v90, v91, v92 = pairs({...});
                local v93 = generic_for_iterator2();
                v93(v90, v91, v92);
                while true do
            -- deobfuscated and skadooshed by mr pompieru
                  local v94, v95, v96 = v93();
                  if not v94 then
                    break
                  end
                  local v97, v98 = fn26(0, v89 + v96);
                  local v99 = origin_x + v97 * 55;
                  local v100 = origin_y + v98 * 55;
                  local v101 = origin_z + 80;
                  local hit_ent, damage = client.trace_bullet(arg12, origin_x2, origin_y2, origin_z2 + 70, v99, v100, v101, true);
                  local hit_ent2, damage2 = client.trace_bullet(arg12, origin_x2, origin_y2, origin_z2 + 70, v99 + 12, v100, v101, true);
                  local hit_ent3, damage3 = client.trace_bullet(arg12, origin_x2, origin_y2, origin_z2 + 70, v99 - 12, v100, v101, true);
                  if damage < v88 then
                    v88 = damage;
                    if damage < damage2 then
                      v88 = damage2;
                    end
                    if damage < damage3 then
                      v88 = damage3;
            -- deobfuscated and skadooshed by mr pompieru
                    end
                    if 0 < origin_x - origin_x2 then
                      v87 = v96;
                    else
                      v87 = v96 * -1;
                    end
                  elseif damage == v88 then
                    return 0
                  end
                end
              end
              return v87
            end
            local function fn31(arg12, ...)
              if arg12 == nil or entity.get_local_player() == nil then return nil end
              local origin_x, origin_y, origin_z = entity.get_prop(arg12, "m_vecOrigin");
              client.camera_angles();
              local local_player = entity.get_local_player();
            -- deobfuscated and skadooshed by mr pompieru
              entity.hitbox_position(local_player, 0);
              local origin_x2, origin_y2, origin_z2 = entity.get_prop(local_player, "m_vecOrigin");
              local v87 = nil;
              local v88 = math.huge;
              local v89 = 0;
              local v90 = nil;
              local v91 = nil;
              local v92 = nil;
              if entity.is_alive(arg12) then
                local v93 = fn28(origin_x2, origin_y2, origin_x, origin_y);
                local v94, v95, v96 = pairs({...});
                local v97 = generic_for_iterator2();
                v97(v94, v95, v96);
                while true do
                  local v98, v99, v100 = v97();
                  if not v98 then
                    break
                  end
            -- deobfuscated and skadooshed by mr pompieru
                  local v101, v102 = fn26(0, v93 + v100);
                  local v103 = origin_x + v101 * 55;
                  local v104 = origin_y + v102 * 55;
                  local v105 = origin_z + 80;
                  local eye_x, eye_y, eye_z = client.eye_position();
                  local v106 = fn29(entity.get_local_player());
                  local v107 = v106 > 15;
                  local v108 = 11;
                  if v106 < 50 then
                    v108 = 90;
                  elseif 50 <= v106 and v106 < 120 then
                    v108 = 50;
                  elseif 120 <= v106 and v106 < 190 then
                    v108 = 40;
                  elseif 190 <= v106 then
                    v108 = 20;
                  end
                  if v107 then
            -- deobfuscated and skadooshed by mr pompieru
                    v90, v91, v92 = fn27(eye_x, eye_y, eye_z, v108, entity.get_local_player());
                    v89 = globals.curtime() + 1;
                  elseif v89 == 0 then
                    fn27(eye_x, eye_y, eye_z, v108, entity.get_local_player());
                  elseif v89 < globals.curtime() then
                    v89 = 0;
                    v90 = nil;
                    v91 = nil;
                    v92 = nil;
                  end
                  local hit_ent, damage = client.trace_bullet(local_player, origin_x2, origin_y2, origin_z2 + 70, v103, v104, v105, true);
                  local hit_ent2, damage2 = client.trace_bullet(local_player, origin_x2, origin_y2, origin_z2 + 70, v103 + 12, v104, v105, true);
                  local hit_ent3, damage3 = client.trace_bullet(local_player, origin_x2, origin_y2, origin_z2 + 70, v103 - 12, v104, v105, true);
                  if v90 ~= nil then
                    local hit_ent4
                    hit_ent4, damage = client.trace_bullet(local_player, v90, v91, v92 + 70, v103, v104, v105, true);
                    local hit_ent5
                    hit_ent5, damage2 = client.trace_bullet(local_player, v90, v91, v92 + 70, v103 + 12, v104, v105, true);
            -- deobfuscated and skadooshed by mr pompieru
                    local hit_ent6
                    hit_ent6, damage3 = client.trace_bullet(local_player, v90, v91, v92 + 70, v103 - 12, v104, v105, true);
                  end
                  if damage < v88 then
                    v88 = damage;
                    if damage < damage2 then
                      v88 = damage2;
                    end
                    if damage < damage3 then
                      v88 = damage3;
                    end
                    if 0 < origin_x2 - origin_x then
                      v87 = v100;
                    else
                      v87 = v100 * -1;
                    end
                  elseif damage == v88 then
                    return 0
            -- deobfuscated and skadooshed by mr pompieru
                  end
                end
              end
              return v87
            end
            local function fn32(arg12)
              local tbl23 = {frac = 0, check = false};
              local tbl24 = {frac = 0, check = false};
              if arg12 ~= nil and entity.is_alive(arg12) then
                local players = entity.get_players(true);
                if #players == 0 then
                  tbl23.check = true;
                  tbl24.check = true;
                end
                local v87 = numeric_for_iterator(1, #players, 1);
                while true do
                  local v88, v89 = v87();
                  if not v88 then
            -- deobfuscated and skadooshed by mr pompieru
                    break
                  end
                  local v90 = players[v89];
                  if entity.is_alive(v90) then
                    if not fn25(v90, arg12) then
                      v80 = 0;
                    elseif v81 ~= globals.tickcount() then
                      v80 = v80 + 1;
                      v81 = globals.tickcount();
                    end
                    if 25 < v80 then
                      tbl23.check = true;
                      tbl24.check = true;
                    end
                    local v91 = numeric_for_iterator(1, 9, 1);
                    while true do
                      local v92, v93 = v91();
                      if not v92 then
            -- deobfuscated and skadooshed by mr pompieru
                        break
                      end
                      local hx, hy, hz = entity.hitbox_position(arg12, 5);
                      local hx2, hy2, hz2 = entity.hitbox_position(v90, 5);
                      local v94, v95 = fn26(0, fn22(hx, hy, hx2, hy2) + v93 * 10);
                      local v96 = hx + v94 * 75;
                      local v97 = hy + v95 * 75;
                      local v98 = hz + 5;
                      if fn24(arg12) then
                        v98 = v98 - 11;
                      end
                      local fraction, hit_ent = client.trace_line(arg12, v96, v97, v98, hx2, hy2, hz2);
                      if tbl23.frac < fraction then
                        tbl23.frac = fraction;
                        v83 = fn30(v90, -90, 90);
                        v84 = fn31(v90, -90, 90);
                        if v83 ~= 0 and v83 ~= nil and v83 == 90 or v83 == -90 then
                          v82 = v83;
            -- deobfuscated and skadooshed by mr pompieru
                        elseif v84 ~= 0 and v84 ~= nil and v84 == 90 or v84 == -90 then
                          v82 = v84;
                        end
                      end
                      if hit_ent ~= 0 then
                        tbl23.check = true;
                      end
                    end
                    local v99 = numeric_for_iterator(1, 9, 1);
                    while true do
                      local v100, v101 = v99();
                      if not v100 then
                        break
                      end
                      local hx3, hy3, hz3 = entity.hitbox_position(arg12, 5);
                      local hx4, hy4, hz4 = entity.hitbox_position(v90, 5);
                      local v102, v103 = fn26(0, fn22(hx3, hy3, hx4, hy4) - v101 * 10);
                      local v104 = hx3 + v102 * 75;
            -- deobfuscated and skadooshed by mr pompieru
                      local v105 = hy3 + v103 * 75;
                      local v106 = hz3 + 5;
                      if fn24(arg12) then
                        v106 = v106 - 11;
                      end
                      local fraction2, hit_ent2 = client.trace_line(arg12, v104, v105, v106, hx4, hy4, hz4);
                      if tbl24.frac < fraction2 then
                        tbl24.frac = fraction2;
                        v83 = fn30(v90, -90, 90);
                        v84 = fn31(v90, -90, 90);
                        if v83 ~= 0 and v83 ~= nil and v83 == 90 or v83 == -90 then
                          v82 = v83;
                        elseif v84 ~= 0 and v84 ~= nil and v84 == 90 or v84 == -90 then
                          v82 = v84;
                        end
                      end
                      if hit_ent2 ~= 0 then
                        tbl24.check = true;
            -- deobfuscated and skadooshed by mr pompieru
                      end
                    end
                  end
                end
              end
              local v107 = 0;
              if tbl23.check and not tbl24.check then
                v107 = true;
              end
              if tbl24.check and not tbl23.check then
                v107 = false;
              end
              return {check = not tbl23.check or not tbl24.check, damage = v107, left = tbl23.frac, right = tbl24.frac}
            end
            local function fn33(arg1_2)
              return entity.get_prop(arg1_2, "m_flDuckAmount") > 0.1
            end
            local function fn34(arg1_2)
            -- deobfuscated and skadooshed by mr pompieru
              return bit.band(entity.get_prop(arg1_2, "m_fFlags") or 0, 1) == 0
            end
            local function fn35(arg1_2)
              local velocity_x, velocity_y, velocity_z = entity.get_prop(arg1_2, "m_vecVelocity");
              return math.sqrt(velocity_x * velocity_x + velocity_y * velocity_y + velocity_z * velocity_z)
            end
            local function fn36(arg12, cmd, arg3, arg4)
              local weapon = entity.get_player_weapon(arg12);
              if cmd.in_attack == 1 or cmd.in_attack2 == 1 or cmd.in_attack3 == 1 then
                local classname = entity.get_classname(weapon);
                if classname and classname:find("Grenade") then
                  tbl19.nade = arg3;
                elseif (entity.get_prop(weapon, "m_flNextPrimaryAttack") or 0) - 0.1 < globals.curtime() - globals.tickinterval() then
                  return false
                end
              end
              local f_throw_time = entity.get_prop(weapon, "m_fThrowTime");
              if tbl19.nade + 8 == arg3 or f_throw_time ~= nil and f_throw_time ~= 0 then
            -- deobfuscated and skadooshed by mr pompieru
                return false
              end
              if entity.get_prop(entity.get_game_rules(), "m_bFreezePeriod") == 1 then
                return false
              end
              if entity.get_prop(arg12, "m_MoveType") == 9 and arg4 ~= 0 then
                return false
              end
              if not fn18(ui.get(tbl19.options.list), "Disable On Use") or cmd.in_use ~= 1 then
                return true
              end
              return false
            end
            local function fn37(arg12, cmd, arg3)
              if arg3 ~= 0 and cmd.chokedcommands == 0 then
                if 1.01 < arg3 and arg3 < 5 or arg3 < 1.008 then
                  return false
                end
            -- deobfuscated and skadooshed by mr pompieru
                if arg3 < 50 and fn34(arg12) then
                  return false
                end
              end
              return true
            end
            local tbl21 = {left = 0, right = 0, back = 0, manual = 0, fs = 0, roll = 0};
            client.set_event_callback("weapon_fire", function(e)
              if client.userid_to_entindex(e.userid) == entity.get_local_player() and ui.get(refs.dt[1]) and ui.get(refs.dt[2]) then
                tbl19.last = globals.curtime() + 1.1;
              end
            end);
            local function fn38(arg12)
              local v87 = "Global";
              local v88 = bit.band(entity.get_prop(arg12[1], "m_fFlags"), bit.lshift(1, 0)) == 1 and arg12[4] == 0;
              if (fn34(arg12[1]) or arg12[4] == 1) and ui.get(tbl19.aa.list.Air.state) == "Enabled" then
                v87 = "Air";
              end
            -- deobfuscated and skadooshed by mr pompieru
              if (fn34(arg12[1]) or arg12[4] == 1) and arg12[3] and ui.get(tbl19.aa.list["Air Duck"].state) == "Enabled" then
                v87 = "Air Duck";
              end
              if v88 and ui.get(tbl19.aa.list.Stand.state) == "Enabled" then
                v87 = "Stand";
              end
              if v88 and 6.9 < arg12[2] and ui.get(tbl19.aa.list.Move.state) == "Enabled" then
                v87 = "Move";
              end
              if v88 and ui.get(refs.slow[1]) and ui.get(refs.slow[2]) and ui.get(tbl19.aa.list["Slow Motion"].state) == "Enabled" then
                v87 = "Slow Motion";
              end
              if v88 and arg12[3] and ui.get(tbl19.aa.list.Duck.state) == "Enabled" then
                v87 = "Duck";
              end
              if v88 and arg12[3] and 6.9 < arg12[2] and ui.get(tbl19.aa.list["Move Duck"].state) == "Enabled" then
                v87 = "Move Duck";
              end
              if (not ui.get(refs.dt[1]) or not ui.get(refs.dt[2])) and (not ui.get(refs.hs[1]) or not ui.get(refs.hs[2])) and ui.get(tbl19.aa.list["Fake Lag"].state) == "Enabled" then
                v87 = "Fake Lag";
              end
              if tbl21.fs ~= 0 and ui.get(tbl19.aa.list.Freestand.state) == "Enabled" then
                v87 = "Freestand";
              end
              if tbl21.manual ~= 0 and ui.get(tbl19.aa.list.Manual.state) == "Enabled" then
                v87 = "Manual";
              end
              if tbl21.roll ~= 0 and ui.get(tbl19.aa.list.Roll.state) == "Enabled" then
                v87 = "Roll";
              end
              return v87
            end
            local v85 = "Global";
            local tbl22 = {tick = 0, usercmd = 0, switch = false, cache = 0, oldtick = 0, jitter = false, option = false};
            client.set_event_callback("player_death", function(e)
              local player = client.userid_to_entindex(e.attacker);
            -- deobfuscated and skadooshed by mr pompieru
              if client.userid_to_entindex(e.userid) == entity.get_local_player() and e.headshot then
                tbl20[player] = {jitter = client.random_int(-40, -30), lby = client.random_int(25, 35), yaw = client.random_int(-45, -15)};
              end
            end);
            client.set_event_callback("setup_command", function(cmd)
              local local_player = entity.get_local_player();
              local tickcount = globals.tickcount();
              if local_player == nil or not entity.is_alive(local_player) then return end
              local v87 = fn35(local_player);
              local v88 = fn38;
              local tbl23 = {nil, nil, nil, nil};
              local v89 = fn33(local_player);
              local in_jump = cmd.in_jump;
              tbl23[1] = local_player;
              tbl23[2] = v87;
              tbl23[3] = v89;
              tbl23[4] = in_jump;
              v85 = v88(tbl23);
            -- deobfuscated and skadooshed by mr pompieru
              cmd.allow_send_packet = true;
              if fn18(ui.get(tbl19.options.list), "Manual Keys") then
                if ui.get(tbl19.options.left) and tbl21.left < tickcount then
                  tbl21.left = tickcount + 11;
                  if tbl21.manual == -90 then
                    tbl21.manual = 0;
                  else
                    tbl21.manual = -90;
                  end
                end
                if ui.get(tbl19.options.right) and tbl21.right < tickcount then
                  tbl21.right = tickcount + 11;
                  if tbl21.manual == 90 then
                    tbl21.manual = 0;
                  else
                    tbl21.manual = 90;
                  end
                end
            -- deobfuscated and skadooshed by mr pompieru
                if ui.get(tbl19.options.back) and tbl21.back < tickcount then
                  tbl21.back = tickcount + 11;
                  if tbl21.manual == 1 then
                    tbl21.manual = 0;
                  else
                    tbl21.manual = 1;
                  end
                end
              end
              if fn18(ui.get(tbl19.options.list), "Automatic Choke") and entity.get_prop(entity.get_game_rules(), "m_bIsValveDS") == 0 then
                ui.set(refs.var, 0);
                if ui.get(refs.fd) then
                  ui.set(refs.fakelag, 13);
                else
                  if 6.9 < v87 then
                    if not (bit.band(entity.get_prop(local_player, "m_fFlags"), bit.lshift(1, 0)) == 1 and ui.get(refs.slow[1]) and ui.get(refs.slow[2])) then
                      ui.set(refs.fakelag, 14);
                    elseif not ui.get(refs.hs[1]) or not ui.get(refs.hs[2]) or ui.get(refs.dt[1]) and ui.get(refs.dt[2]) then
            -- deobfuscated and skadooshed by mr pompieru
                      ui.set(refs.fakelag, 9);
                    else
                      ui.set(refs.fakelag, 7);
                    end
                  elseif not ui.get(refs.hs[1]) or not ui.get(refs.hs[2]) or ui.get(refs.dt[1]) and ui.get(refs.dt[2]) then
                    ui.set(refs.fakelag, 1);
                  else
                    ui.set(refs.fakelag, 6);
                  end
                  if cmd.quick_stop or cmd.no_choke then
                    ui.set(refs.fakelag, 5);
                  end
                end
              end
              if fn18(ui.get(tbl19.options.list), "Defensive") then
                if ui.get(tbl19.options.defensive) == "Force" then
                  cmd.force_defensive = true;
                elseif ui.get(tbl19.options.defensive) == "Automatic" and (cmd.quick_stop and not fn34(local_player) or cmd.weaponselect ~= 0) then
            -- deobfuscated and skadooshed by mr pompieru
                  cmd.force_defensive = true;
                end
                if ui.get(tbl19.options.defensive) == "Extra" then
                  cmd.force_defensive = cmd.quick_stop and not fn34(local_player) or cmd.weaponselect ~= 0 or cmd.no_choke;
                end
              end
              if fn18(ui.get(tbl19.options.list), "Enchantments") then
                if fn18(ui.get(tbl19.options.enchance), "Tick Cycle") then
                  if (cmd.command_number or 0) % 11 == 0 and globals.curtime() < tbl19.last and type(cmd.tick_count) == "number" then
                    cmd.tick_count = cmd.tick_count + 11
                  end
                end
                if fn18(ui.get(tbl19.options.enchance), "Micromovement") and (bit.band(entity.get_prop(local_player, "m_fFlags"), bit.lshift(1, 0)) == 1 and v87 < 1.1) and cmd.in_forward ~= 1 and cmd.in_moveleft ~= 1 and cmd.in_moveright ~= 1 and cmd.in_back ~= 1 then
                  cmd.sidemove = cmd.chokedcommands % 2 == 0 and 0.9 or -0.9;
                end
              end
              if fn18(ui.get(tbl19.options.list), "Roll Settings") and ui.get(tbl19.options.roll) then
                if ui.get(tbl19.options.extra) == "Always" then
            -- deobfuscated and skadooshed by mr pompieru
                  cmd.roll = ui.get(tbl19.options.slider);
                else
                  if (ui.get(tbl19.options.extra) == "Air" or ui.get(tbl19.options.extra) == "Air & Manual") and fn34(local_player) then
                    cmd.roll = ui.get(tbl19.options.slider);
                  end
                  if (ui.get(tbl19.options.extra) == "Manual" or ui.get(tbl19.options.extra) == "Air & Manual") and tbl21.manual ~= 0 then
                    cmd.roll = ui.get(tbl19.options.slider);
                  end
                end
              end
              if fn36(local_player, cmd, tickcount, v87) and fn37(local_player, cmd, v87) then
                local chokedcommands = cmd.chokedcommands;
                local v91 = chokedcommands % 2 == 0;
                local v92 = ui.get(refs.fakelag) % 2 == 0;
                local v93 = ({client.camera_angles()})[2];
                local threat = client.current_threat();
                if fn18(ui.get(tbl19.options.list), "At Targets") and not (tbl21 ~= 0 and fn18(ui.get(tbl19.options.list), "Enchantments") and fn18(ui.get(tbl19.options.enchance), "View Manual")) and threat ~= nil then
                  local vec = vector(client.eye_position());
            -- deobfuscated and skadooshed by mr pompieru
                  local v94 = vector(entity.get_origin(threat)) + vector(0, 0, 40);
                  local to = vec:to(v94);
                  local v95
                  v95, v93 = to:angles();
                end
                if not v92 then
                  if chokedcommands == tbl19.check or cmd.no_choke then
                    tbl19.fix = tickcount;
                    return nil
                  end
                  if tickcount < tbl19.fix + 1 then
                    return nil
                  end
                  tbl19.check = chokedcommands;
                elseif chokedcommands == ui.get(refs.fakelag) then
                  v91 = not v91;
                end
                local v96 = 0;
                if ui.get(tbl19.options.key) and not (fn33(local_player) and fn18(ui.get(tbl19.options.disable), "Duck")) and not (v87 < 1.1 and fn18(ui.get(tbl19.options.disable), "Stand")) then
                  local v97 = fn32(local_player);
                  if ui.get(tbl19.options.fs) == "Extrapolate" and (not fn34(local_player) or not fn18(ui.get(tbl19.options.disable), "Air")) then
                    v83 = fn30(threat, -90, 90);
                    v84 = fn31(threat, -90, 90);
                    if v83 ~= 0 and v83 ~= nil and v83 == 90 or v83 == -90 then
                      v96 = v83;
                    elseif v84 ~= 0 and v84 ~= nil and v84 == 90 or v84 == -90 then
                      v96 = v84;
                    end
                  elseif not v97.check or fn34(local_player) and fn18(ui.get(tbl19.options.disable), "Air") then
                    if ui.get(tbl19.options.fs) == "Extra" and (not fn34(local_player) or not fn18(ui.get(tbl19.options.disable), "Air")) then
                      v96 = v82;
                    end
                    if ui.get(tbl19.options.fs) == "Damage" and (not fn34(local_player) or not fn18(ui.get(tbl19.options.disable), "Air")) and not fn25(threat, local_player) then
                      v96 = v82;
                    end
                  else
            -- deobfuscated and skadooshed by mr pompieru
                    if v97.damage == 0 then
                      if v97.right < v97.left then
                        v96 = -90;
                      else
                        v96 = 90;
                      end
                    elseif v97.damage then
                      v96 = -90;
                    else
                      v96 = 90;
                    end
                    if v82 ~= v96 and ui.get(tbl19.options.fs) == "Advanced" then
                      v96 = v82;
                    end
                  end
                  v93 = v93 + v96;
                end
                if tbl21.manual ~= 0 then
            -- deobfuscated and skadooshed by mr pompieru
                  if ui.get(tbl19.options.fs) == "-" then
                    v96 = 0;
                  end
                  v93 = v93 + tbl21.manual - v96;
                elseif ui.get(tbl19.options.fs) == "-" then
                  v93 = v93 - v96;
                end
                tbl21.fs = v96;
                tbl21.roll = cmd.roll;
                if ui.get(tbl19.aa.list[v85].method) == "Default" then
                  tbl22.usercmd = cmd.chokedcommands;
                  tbl22.switch = not tbl22.switch;
                  tbl22.tick = tickcount;
                else
                  local v98
                  if ui.get(tbl19.aa.list[v85].method) == "Dangerous" then
                    local slider = ui.get(tbl19.aa.list[v85].Dangerous.slider);
                    if tbl22.option or ui.get(tbl19.aa.list[v85].Dangerous.extra) == "-" then
            -- deobfuscated and skadooshed by mr pompieru
                      slider = 0;
                    end
                    if ui.get(tbl19.aa.list[v85].Dangerous.extra) == "Random" then
                      local amount = ui.get(tbl19.aa.list[v85].Dangerous.slider) or 0
                      slider = client.random_int(math.min(0, amount), math.max(0, amount));
                    end
                    local v99
                    if v91 then
                      if tbl22.jitter then
                        v99 = v93 + ui.get(tbl19.aa.list[v85].Dangerous.desync) + 65;
                      else
                        v99 = v93 - ui.get(tbl19.aa.list[v85].Dangerous.desync) + 65;
                      end
                      tbl22.jitter = not tbl22.jitter;
                    elseif tbl22.jitter then
                      v99 = v93 + ui.get(tbl19.aa.list[v85].Dangerous.jitter) + 45 + slider;
                      tbl22.option = not tbl22.option;
                    else
            -- deobfuscated and skadooshed by mr pompieru
                      v99 = v93 - ui.get(tbl19.aa.list[v85].Dangerous.jitter) + 25 + slider;
                    end
                    v98 = v99 - 30 + ui.get(tbl19.aa.list[v85].Dangerous.yawadd);
                  elseif ui.get(tbl19.aa.list[v85].method) == "Automatic" then
                    if threat == nil then
                      threat = local_player;
                    end
                    if tbl20[threat] == nil then
                      tbl20[threat] = {jitter = client.random_int(-40, -30), lby = client.random_int(25, 35), yaw = client.random_int(-45, -15)};
                    end
                    if v91 then
                      local v100 = -111;
                      if cmd.chokedcommands == 0 and tbl22.option then
                        v100 = v100 + tbl20[threat].lby;
                      end
                      if tbl22.jitter then
                        v98 = v93 + v100 + tbl20[threat].yaw;
                      else
            -- deobfuscated and skadooshed by mr pompieru
                        v98 = v93 - v100 + tbl20[threat].yaw;
                      end
                      tbl22.jitter = not tbl22.jitter;
                    elseif tbl22.jitter then
                      v98 = v93 + tbl20[threat].jitter;
                      tbl22.option = not tbl22.option;
                    else
                      v98 = v93 - tbl20[threat].jitter;
                    end
                  elseif v91 then
                    local v101 = -111;
                    if cmd.chokedcommands == 0 then
                      if ui.get(tbl19.aa.list[v85].Advanced.jit) == "Default" then
                        v101 = v101 + client.random_int(0, ui.get(tbl19.aa.list[v85].Advanced.lby));
                      elseif ui.get(tbl19.aa.list[v85].Advanced.jit) == "Simple" then
                        v101 = v101 + ui.get(tbl19.aa.list[v85].Advanced.lby);
                      elseif tbl22.option then
                        v101 = v101 + ui.get(tbl19.aa.list[v85].Advanced.lby);
            -- deobfuscated and skadooshed by mr pompieru
                      end
                    end
                    if tbl22.jitter then
                      v98 = v93 + v101 + ui.get(tbl19.aa.list[v85].Advanced.yaw);
                    else
                      v98 = v93 - v101 + ui.get(tbl19.aa.list[v85].Advanced.yaw);
                    end
                    tbl22.jitter = not tbl22.jitter;
                  elseif tbl22.jitter then
                    v98 = v93 + ui.get(tbl19.aa.list[v85].Advanced.jitter);
                    tbl22.option = not tbl22.option;
                  else
                    v98 = v93 - ui.get(tbl19.aa.list[v85].Advanced.jitter);
                  end
                  cmd.pitch = 89;
                  cmd.yaw = v98 + 180;
                end
                if ui.get(tbl19.aa.list[v85].method) == "Default" then
                  cmd.allow_send_packet = not (fn18(ui.get(tbl19.options.list), "Enchantments") and fn18(ui.get(tbl19.options.enchance), "Max Choke"));
                else
                  cmd.allow_send_packet = false;
                end
              end
            end);
            client.set_event_callback("pre_render", function()
              local local_player = entity.get_local_player();
              if local_player ~= nil and entity.is_alive(local_player) then
                if fn18(ui.get(tbl19.options.list), "Legs") then
                  if tbl19.tick < globals.tickcount() then
                    tbl19.legs = not tbl19.legs;
                    tbl19.tick = globals.tickcount() + ui.get(tbl19.options.legs);
                  end
                  if tbl19.legs then
                    ui.set(refs.legs, "always slide");
                  else
                    ui.set(refs.legs, "never slide");
            -- deobfuscated and skadooshed by mr pompieru
                  end
                else
                  ui.set(refs.legs, "never slide");
                end
                if fn18(ui.get(tbl19.options.list), "Animations") then
                  if fn34(local_player) then
                    entity.set_prop(local_player, "m_flPoseParameter", 1, 6);
                  else
                    entity.set_prop(local_player, "m_flPoseParameter", 1, 0);
                  end
                end
              end
            end);
            local v86 = true;
            local function fn39(arg12, arg22, arg3, arg4)
              local v87 = globals.realtime() / 2 % 1.2 * 2 - 1.2;
              local v88 = "";
              local v89 = numeric_for_iterator(1, #arg12, 1);
            -- deobfuscated and skadooshed by mr pompieru
              while true do
                local v90, v91 = v89();
                if not v90 then
                  break
                end
                arg12:sub(v91, v91);
                local v92 = arg22;
                local v93 = arg3;
                local v94 = arg4;
                local v95 = v91 / #arg12 - v87;
                if 0 <= v95 and v95 <= 1.4 then
                  if 0.7 < v95 then
                    v95 = 1.4 - v95;
                  end
                  v92 = v92 + (55 - v92) * v95 / 0.8;
                  v93 = v93 + (55 - v93) * v95 / 0.8;
                  v94 = v94 + (55 - v94) * v95 / 0.8;
                end
            -- deobfuscated and skadooshed by mr pompieru
                local function byte(x) return math.floor(math.max(0, math.min(255, x or 0)) + 0.5) end
                v88 = v88 .. ("\7%02x%02x%02x%02x%s"):format(byte(v92), byte(v93), byte(v94), 255, arg12:sub(v91, v91));
              end
              return v88
            end
            client.set_event_callback("paint_ui", function()
              if entity.get_local_player() ~= nil and entity.is_alive(entity.get_local_player()) and ui.get(tbl19.visuals.toggle) ~= "-" then
                local r, g, b = ui.get(tbl19.visuals.color);
                local screen_w, screen_h = client.screen_size();
                local v87 = screen_w / 2;
                local v88 = screen_h / 2;
                local v89 = 1;
                renderer.text(v87, v88 + 15, r, g, b, 255, "c-", 0, fn39("ALUCARD", r, g, b));
                if ui.get(refs.dt[1]) and ui.get(refs.dt[2]) then
                  renderer.text(v87, v88 + 15 + v89 * 8, r, g, b, 255, "c-", 0, fn39("DT", r, g, b));
                  v89 = v89 + 1;
                end
                if ui.get(tbl19.options.fs) ~= "-" and ui.get(tbl19.options.key) then
            -- deobfuscated and skadooshed by mr pompieru
                  renderer.text(v87, v88 + 15 + v89 * 8, r, g, b, 255, "c-", 0, fn39("FS", r, g, b));
                  v89 = v89 + 1;
                end
                if ui.get(refs.hs[1]) and ui.get(refs.hs[2]) then
                  renderer.text(v87, v88 + 15 + v89 * 8, r, g, b, 255, "c-", 0, fn39("HIDE", r, g, b));
                  v89 = v89 + 1;
                end
                if ui.get(refs.sp) then
                  renderer.text(v87, v88 + 15 + v89 * 8, r, g, b, 255, "c-", 0, fn39("SAFE", r, g, b));
                  v89 = v89 + 1;
                end
                if ui.get(refs.fb) then
                  renderer.text(v87, v88 + 15 + v89 * 8, r, g, b, 255, "c-", 0, fn39("BAIM", r, g, b));
                end
              end
              local is_menu = ui.get(tbl19.menu) == "Visuals";
              local visuals = tbl19.visuals;
              local v90 = generic_for_iterator1();
            -- deobfuscated and skadooshed by mr pompieru
              v90(next, visuals, nil);
              while true do
                local v91, v92 = v90();
                if not v91 then
                  break
                end
                ui.set_visible(tbl19.visuals[v92], is_menu);
              end
              local set = ui.set;
              local label = tbl19.aa.label;
              local v93 = v73;
              local v94 = v85;
              local v95 = fn19;
              local tbl23 = {nil, nil, nil};
              tbl23[1] = 55;
              tbl23[2] = 55;
              tbl23[3] = 55;
              local v96 = v95(tbl23);
            -- deobfuscated and skadooshed by mr pompieru
              local v97 = fn19;
              local tbl24 = {nil, nil, nil};
              tbl24[1] = 111;
              tbl24[2] = 111;
              tbl24[3] = 111;
              set(label, ((((v93 .. v94) .. v96) .. " - ") .. v97(tbl24)) .. ui.get(tbl19.aa.list[v85].method));
              if v74 ~= nil then
                local function snapshot()
                  local saved = {}
                  for state_name, row in pairs(tbl19.aa.list) do
                    local values = {}
                    for name, value in pairs(row) do
                      if type(value) == "table" then
                        values[name] = {}
                        if name == "Automatic" then
                          values[name].reset = v86 and "Public" or "Private"
                        else
                          for field, ref in pairs(value) do
            -- deobfuscated and skadooshed by mr pompieru
                            if type(ref) ~= "function" then
                              local ok, result = pcall(ui.get, ref)
                              if ok then values[name][field] = result end
                            end
                          end
                        end
                      else
                        local ok, result = pcall(ui.get, value)
                        if ok then values[name] = result end
                      end
                    end
                    saved[state_name] = values
                  end
                  return saved
                end
                local function apply_config(data)
                  if type(data) ~= "table" then return false end
                  for state_name, row_values in pairs(data) do
            -- deobfuscated and skadooshed by mr pompieru
                    local row = tbl19.aa.list[state_name]
                    if row and type(row_values) == "table" then
                      for name, value in pairs(row_values) do
                        local control = row[name]
                        if name == "Automatic" and type(value) == "table" then
                          v86 = value.reset ~= "Private"
                        elseif type(control) == "table" and type(value) == "table" then
                          for field, val in pairs(value) do
                            if control[field] and type(val) ~= "function" then
                              pcall(ui.set, control[field], val)
                            end
                          end
                        elseif control and type(control) ~= "table" then
                          pcall(ui.set, control, value)
                        end
                      end
                    end
                  end
            -- deobfuscated and skadooshed by mr pompieru
                  return true
                end
                if v74 == true then
                  local ok, result = pcall(function()
                    return base64.encode(json.stringify(snapshot()))
                  end)
                  if ok then fn16(result) else log("Export failed: " .. tostring(result)) end
                elseif v74 == false then
                  local ok, result = pcall(function()
                    return json.parse(base64.decode(fn15()))
                  end)
                  if not ok or not apply_config(result) then
                    log("Invalid configuration in clipboard")
                  end
                elseif v74 == "" then
                  apply_config(ALUCARD_DEFAULT_SETTINGS)
                end
                v74 = nil
            -- deobfuscated and skadooshed by mr pompieru
              end
            end);
            client.set_event_callback("paint_ui", function()
              local is_menu = ui.get(tbl19.menu) == "Options";
              ui.set_visible(tbl19.options.key, is_menu);
              ui.set_visible(tbl19.options.fs, is_menu);
              ui.set_visible(tbl19.options.list, is_menu);
              ui.set_visible(tbl19.options.disable, is_menu and ui.get(tbl19.options.fs) ~= "-");
              ui.set_visible(tbl19.options.left, fn18(ui.get(tbl19.options.list), "Manual Keys") and is_menu);
              ui.set_visible(tbl19.options.right, fn18(ui.get(tbl19.options.list), "Manual Keys") and is_menu);
              ui.set_visible(tbl19.options.back, fn18(ui.get(tbl19.options.list), "Manual Keys") and is_menu);
              ui.set_visible(tbl19.options.roll, fn18(ui.get(tbl19.options.list), "Roll Settings") and is_menu);
              ui.set_visible(tbl19.options.slider, fn18(ui.get(tbl19.options.list), "Roll Settings") and is_menu);
              ui.set_visible(tbl19.options.extra, fn18(ui.get(tbl19.options.list), "Roll Settings") and is_menu);
              ui.set_visible(tbl19.options.defensive, fn18(ui.get(tbl19.options.list), "Defensive") and is_menu);
              ui.set_visible(tbl19.options.enchance, fn18(ui.get(tbl19.options.list), "Enchantments") and is_menu);
              ui.set_visible(tbl19.options.legs, fn18(ui.get(tbl19.options.list), "Legs") and is_menu);
              local is_menu2 = ui.get(tbl19.menu) == "Settings";
              ui.set_visible(tbl19.aa.label, is_menu2 and fn18(ui.get(tbl19.options.list), "Enchantments") and fn18(ui.get(tbl19.options.enchance), "State Label"));
              ui.set_visible(tbl19.aa.visible, is_menu2);
              ui.set_visible(tbl19.aa.export, is_menu2);
              ui.set_visible(tbl19.aa.reset, is_menu2);
              ui.set_visible(tbl19.aa.import, is_menu2);
              local v87 = is_menu2 and v86;
              ui.set_visible(tbl19.aa.antiaim, v87);
              local list = tbl19.aa.list;
              local v88 = generic_for_iterator1();
              v88(next, list, nil);
              while true do
                local v89, v90 = v88();
                if not v89 then
                  break
                end
                ui.set_visible(tbl19.aa.list[v90].state, v87 and ui.get(tbl19.aa.antiaim) == v90 and v90 ~= "Global");
                ui.set_visible(tbl19.aa.list[v90].method, v87 and ui.get(tbl19.aa.antiaim) == v90);
                local method = ui.get(tbl19.aa.list[v90].method);
            -- deobfuscated and skadooshed by mr pompieru
                local v91 = tbl19.aa.list[v90][method];
                local v92 = generic_for_iterator1();
                v92(next, v91, nil);
                while true do
                  local v93, v94 = v92();
                  if not v93 then
                    break
                  end
                  if method == "Default" and (v94 == "left" or v94 == "right") then
                    ui.set_visible(tbl19.aa.list[v90][method][v94], v87 and ui.get(tbl19.aa.antiaim) == v90 and ui.get(tbl19.aa.list[v90][method].selection) ~= "-");
                  elseif method == "Dangerous" and v94 == "slider" then
                    ui.set_visible(tbl19.aa.list[v90][method][v94], v87 and ui.get(tbl19.aa.antiaim) == v90 and ui.get(tbl19.aa.list[v90][method].extra) ~= "-");
                  else
                    ui.set_visible(tbl19.aa.list[v90][method][v94], v87 and ui.get(tbl19.aa.antiaim) == v90);
                  end
                end
                if method ~= "Default" then
                  local Default = tbl19.aa.list[v90].Default;
            -- deobfuscated and skadooshed by mr pompieru
                  local v95 = generic_for_iterator1();
                  v95(next, Default, nil);
                  while true do
                    local v96, v97 = v95();
                    if not v96 then
                      break
                    end
                    ui.set_visible(tbl19.aa.list[v90].Default[v97], false);
                  end
                end
                if method ~= "Dangerous" then
                  local Dangerous = tbl19.aa.list[v90].Dangerous;
                  local v98 = generic_for_iterator1();
                  v98(next, Dangerous, nil);
                  while true do
                    local v99, v100 = v98();
                    if not v99 then
                      break
            -- deobfuscated and skadooshed by mr pompieru
                    end
                    ui.set_visible(tbl19.aa.list[v90].Dangerous[v100], false);
                  end
                end
                if method ~= "Advanced" then
                  local Advanced = tbl19.aa.list[v90].Advanced;
                  local v101 = generic_for_iterator1();
                  v101(next, Advanced, nil);
                  while true do
                    local v102, v103 = v101();
                    if not v102 then
                      break
                    end
                    ui.set_visible(tbl19.aa.list[v90].Advanced[v103], false);
                  end
                end
                if method ~= "Automatic" then
                  local Automatic = tbl19.aa.list[v90].Automatic;
            -- deobfuscated and skadooshed by mr pompieru
                  local v104 = generic_for_iterator1();
                  v104(next, Automatic, nil);
                  while true do
                    local v105, v106 = v104();
                    if not v105 then
                      break
                    end
                    ui.set_visible(tbl19.aa.list[v90].Automatic[v106], false);
                  end
                end
                if not v86 then
                  ui.set_visible(tbl19.aa.list.Global.Automatic.reset, true);
                end
              end
              local is_method = ui.get(tbl19.aa.list[v85].method) == "Default";
              fn20(not fn18(ui.get(tbl19.options.list), "At Targets"), ui.get(tbl19.options.key), is_method);
              if is_method then
                local v107 = "Default";
            -- deobfuscated and skadooshed by mr pompieru
                local local_player = entity.get_local_player()
                local v108 = math.max(-60, math.min(60, math.floor(((local_player and entity.get_prop(local_player, "m_flPoseParameter", 11)) or 0.5) * 120 - 60 + 0.5)));
                if 0 < v108 and 60 < v108 then
                  v108 = 60;
                end
                if v108 < 0 and v108 < -60 then
                  v108 = -60;
                end
                local selection = ui.get(tbl19.aa.list[v85][v107].selection);
                local yaw = ui.get(tbl19.aa.list[v85][v107].yaw);
                if tbl21.manual ~= 0 then
                  yaw = yaw + tbl21.manual;
                  if 123 < yaw then
                    yaw = 123;
                  end
                  if yaw < -123 then
                    yaw = -123;
                  end
            -- deobfuscated and skadooshed by mr pompieru
                end
                if selection == "-" then
                  ui.set(refs.refs.yaw[2], yaw);
                else
                  if selection == "Always Update" and tbl22.switch ~= tbl22.cache then
                    ui.set(refs.refs.yaw[2], yaw);
                    if v108 < 1 then
                      ui.set(refs.refs.yaw[2], yaw + ui.get(tbl19.aa.list[v85][v107].left));
                    end
                    if 1 < v108 then
                      ui.set(refs.refs.yaw[2], yaw + ui.get(tbl19.aa.list[v85][v107].right));
                    end
                    tbl22.cache = tbl22.switch;
                  end
                  if selection == "Force Next Always" then
                    ui.set(refs.refs.yaw[2], yaw);
                    if v108 < 1 then
                      ui.set(refs.refs.yaw[2], yaw + ui.get(tbl19.aa.list[v85][v107].left));
            -- deobfuscated and skadooshed by mr pompieru
                    end
                    if 1 < v108 then
                      ui.set(refs.refs.yaw[2], yaw + ui.get(tbl19.aa.list[v85][v107].right));
                    end
                  end
                  if selection == "Force No Choke" and tbl22.usercmd == 0 then
                    ui.set(refs.refs.yaw[2], yaw);
                    if v108 < 1 then
                      ui.set(refs.refs.yaw[2], yaw + ui.get(tbl19.aa.list[v85][v107].left));
                    end
                    if 1 < v108 then
                      ui.set(refs.refs.yaw[2], yaw + ui.get(tbl19.aa.list[v85][v107].right));
                    end
                  end
                  if selection == "Favor Center" then
                    ui.set(refs.refs.yaw[2], yaw);
                    if tbl22.usercmd == 0 then
                      if v108 < 1 then
            -- deobfuscated and skadooshed by mr pompieru
                        ui.set(refs.refs.yaw[2], yaw + ui.get(tbl19.aa.list[v85][v107].left));
                      end
                      if 1 < v108 then
                        ui.set(refs.refs.yaw[2], yaw + ui.get(tbl19.aa.list[v85][v107].right));
                      end
                    end
                  end
                  if selection == "Await Next Tick" and tbl22.oldtick < tbl22.tick then
                    ui.set(refs.refs.yaw[2], yaw);
                    if v108 < 1 then
                      ui.set(refs.refs.yaw[2], yaw + ui.get(tbl19.aa.list[v85][v107].left));
                    end
                    if 1 < v108 then
                      ui.set(refs.refs.yaw[2], yaw + ui.get(tbl19.aa.list[v85][v107].right));
                    end
                    tbl22.oldtick = tbl22.tick + 1;
                  end
                end
            -- deobfuscated and skadooshed by mr pompieru
                ui.set(refs.refs.jitter[1], ui.get(tbl19.aa.list[v85][v107].jitter));
                ui.set(refs.refs.jitter[2], ui.get(tbl19.aa.list[v85][v107].slider));
                ui.set(refs.refs.body[1], ui.get(tbl19.aa.list[v85][v107].body));
                ui.set(refs.refs.body[2], ui.get(tbl19.aa.list[v85][v107].lby));
              end
              fn21(false);
            end);

            client.set_event_callback("shutdown", function()
              fn21(true)
            end)

end
alucard_main()
