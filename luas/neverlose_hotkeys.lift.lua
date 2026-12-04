-- This file was deobfuscated by LD ( https://discord.gg/7W3swNRbDH )
local _v0 = pairs
local _v1 = setmetatable
local _v2 = next
local _v3 = type
local _v4 = tostring
local function _f0(_p0)
  local _t0 = {}
  for _k0, _v0 in _v2, _p0 do
    _t0[_k0] = _v0
  end
  return _t0
end
local _v5 = _f0(math)
local _v6 = _f0(ui)
local _v7 = _f0(renderer)
local _v8 = _f0(client)
local _v9 = _f0(entity)
local function _f1(_p0)
  local _v1 = 0
  for _k0 in _v0(_p0) do
    _v1 = _v1 + 1
  end
  return _v1
end
local function _f2(_p0, _p1, _p2)
  return _p0 + (_p1 - _p0) * _p2
end
local _v10 = _v7.rectangle
function _v7:rectangle(_p0, _p1, _p2, _p3, _p4, _p5, _p6, _p7)
  if not _p7 then
    _p7 = 0
  end
  if _p7 == 0 then
    _v10(self, _p0, _p1, _p2, _p3, _p4, _p5, _p6)
  else
    _v7.circle(self + _p7, _p0 + _p7, _p3, _p4, _p5, _p6, _p7, 180, 0.25)
    _v10(self + _p7, _p0, _p1 - _p7 - _p7, _p7, _p3, _p4, _p5, _p6)
    _v7.circle(self + _p1 - _p7, _p0 + _p7, _p3, _p4, _p5, _p6, _p7, 90, 0.25)
    _v10(self, _p0 + _p7, _p1, _p2 - _p7 - _p7, _p3, _p4, _p5, _p6)
    _v7.circle(self + _p7, _p0 + _p2 - _p7, _p3, _p4, _p5, _p6, _p7, 270, 0.25)
    _v10(self + _p7, _p0 + _p2 - _p7, _p1 - _p7 - _p7, _p7, _p3, _p4, _p5, _p6)
    _v7.circle(self + _p1 - _p7, _p0 + _p2 - _p7, _p3, _p4, _p5, _p6, _p7, 0, 0.25)
  end
end
local function _f3(_p0, _p1, _p2)
  local _v0 = _v4(_p0)
  local _v2 = _p1 or 0
  local _v3 = _p2 or 0
  local _t0 = {}
  local _t1 = {
    dragging = false,
    mouse_pos_x = 0,
    mouse_pos_y = 0,
    mouse_pos_diff_x = 0,
    mouse_pos_diff_y = 0,
    intersected = nil,
  }
  local function _f0()
    local _t0 = {
      _v6.new_slider("MISC", "Settings", ("%s:dragging_x"):format(_v0), -16384, 16384, _v2), _v6.new_slider("MISC", "Settings", ("%s:dragging_y"):format(_v0), -16384, 16384, _v3),
    }
    _v6.set_visible(_t0[1], false)
    _v6.set_visible(_t0[2], false)
    return _t0
  end
  _t1.reference = _f0()
  function _t0:intersects(_p0, _p1, _p2, _p3, _p4, _p5)
    local _v0
    if _p2 <= _p0 then
      if _p0 <= _p2 + _p4 then
        if _p3 <= _p1 then
          _v0 = _p1 <= _p3 + _p5
        else
          _v0 = false
        end
      else
        _v0 = false
      end
    else
      _v0 = false
    end
    return _v0
  end
  function _t0:get_position()
    return _v6.get(self.reference[1]), _v6.get(self.reference[2])
  end
  function _t0:is_dragging()
    return self.dragging
  end
  function _t0:update(_p0, _p1)
    local _v0, _v1 = _v6.mouse_position()
    local _v2, _v3 = _v6.menu_position()
    local _v4, _v7 = _v6.menu_size()
    local _v9, _v10 = self:get_position()
    local _v11 = _v6.is_menu_open() and _v8.key_state(1)
    local _v12 = self:intersects(_v0, _v1, _v9, _v10, _p0, _p1) and not self:intersects(_v0, _v1, _v2, _v3, _v4, _v7)
    local _v13 = self.mouse_pos_x
    self.mouse_pos_diff_y = -(self.mouse_pos_y - _v1)
    self.mouse_pos_diff_x = -(_v13 - _v0)
    if _v11 then
      if self.intersected == nil then
        self.intersected = _v12
      end
    end
    if _v11 then
      if self.intersected then
        self.dragging = true
      elseif not _v11 then
        self.dragging = false
        self.intersected = nil
      end
    elseif not _v11 then
      self.dragging = false
      self.intersected = nil
    end
    if self.dragging then
      local _v14, _v15 = _v8.screen_size()
      local _v16 = _p0 * 0.5
      local _v17 = _p1 * 0.5
      local _v18 = _v6.get(self.reference[1])
      local _v19 = self.mouse_pos_diff_x
      local _v20 = _v6.get(self.reference[2])
      local _v21 = self.mouse_pos_diff_y
      _v6.set(self.reference[1], _v5.max(-_v16, _v5.min(_v14 - _v16, _v18 + _v19)))
      _v6.set(self.reference[2], _v5.max(-_v17, _v5.min(_v15 - _v17, _v20 + _v21)))
    end
    self.mouse_pos_y = _v1
    self.mouse_pos_x = _v0
    return self:get_position(), self.dragging
  end
  return (_v1(_t0, {__index = _t1}))
end
local _v11 = _v7.load_svg("<svg width=\"20px\" height=\"20px\" viewBox=\"0 0 64 64\"><path d=\"M41.309,17.112c9.416,0.179 17.545,10.374 13.732,20.395c-2.105,5.532 -7.689,9.487 -13.732,9.602c-6.201,0.04 -12.402,0.04 -18.603,0c-9.653,-0.183 -17.944,-11.153 -13.383,-21.233c2.32,-5.128 7.685,-8.656 13.383,-8.764c6.201,-0.04 12.402,-0.04 18.603,0Zm-18.398,3.998c-7.151,0.046 -13.348,8.061 -9.944,15.586c1.694,3.744 5.614,6.334 9.789,6.413c6.168,0.039 12.335,0.039 18.503,0c6.934,-0.131 12.825,-7.661 10.043,-14.973c-1.54,-4.049 -5.615,-6.941 -10.044,-7.025c-6.115,-0.039 -12.231,-0.001 -18.347,-0.001Z\" fill = \"white\"/><circle cx=\"41.117\" cy=\"32.11\" r=\"8\" fill = \"white\"/></svg>", 20, 20)
local _v12 = _v7.load_svg("<svg width=\"17px\" height=\"17px\" viewBox=\"0 0 32 32\"><path fill = '#fff' d=\"M16 16.723c0.69 0 1.25-0.56 1.25-1.25v0-6.473c0-0.69-0.56-1.25-1.25-1.25s-1.25 0.56-1.25 1.25v0 6.473c0 0.69 0.56 1.25 1.25 1.25v0zM7 21.75h-5c-0.69 0-1.25 0.56-1.25 1.25s0.56 1.25 1.25 1.25v0h5c0.69 0 1.25-0.56 1.25-1.25s-0.56-1.25-1.25-1.25v0zM30 21.75h-5c-0.69 0-1.25 0.56-1.25 1.25s0.56 1.25 1.25 1.25v0h5c0.69 0 1.25-0.56 1.25-1.25s-0.56-1.25-1.25-1.25v0zM10.781 18.885c0.226-0.226 0.366-0.539 0.366-0.884s-0.14-0.658-0.366-0.884l-4.576-4.577c-0.226-0.226-0.539-0.366-0.884-0.366-0.69 0-1.25 0.56-1.25 1.25 0 0.345 0.14 0.658 0.366 0.884l4.576 4.578c0.226 0.226 0.539 0.365 0.884 0.365s0.657-0.14 0.884-0.365l-0 0zM27.564 12.539c-0.226-0.226-0.539-0.366-0.884-0.366s-0.658 0.14-0.884 0.366v0l-4.58 4.577c-0.227 0.226-0.367 0.539-0.367 0.884 0 0.69 0.559 1.25 1.25 1.25 0.001 0 0.001 0 0.002 0h-0c0.001 0 0.003 0 0.005 0 0.343 0 0.654-0.14 0.878-0.365l4.58-4.578c0.226-0.226 0.366-0.539 0.366-0.884s-0.14-0.657-0.365-0.884l0 0zM21 21.75h-10c-0.69 0-1.25 0.56-1.25 1.25s0.56 1.25 1.25 1.25v0h10c0.69 0 1.25-0.56 1.25-1.25s-0.56-1.25-1.25-1.25v0z\"></path></svg>", 17, 17)
local _v13 = _v7.load_svg("<svg width=\"48\" height=\"12\" viewBox=\"0 0 44 12\"><path id=\"Hotkeys\" d=\"M6.22412 9H4.94043V5.45508H1.32031V9H0.03125V1.14746H1.32031V4.35938H4.94043V1.14746H6.22412V9ZM13.7375 6.01367C13.7375 6.50781 13.673 6.94645 13.5441 7.32959C13.4152 7.71273 13.2272 8.03678 12.9802 8.30176C12.7331 8.56315 12.4359 8.76367 12.0886 8.90332C11.7412 9.03939 11.3492 9.10742 10.9123 9.10742C10.5041 9.10742 10.1299 9.03939 9.78975 8.90332C9.44958 8.76367 9.15417 8.56315 8.90352 8.30176C8.65645 8.03678 8.46488 7.71273 8.32881 7.32959C8.19274 6.94645 8.12471 6.50781 8.12471 6.01367C8.12471 5.3584 8.2375 4.80339 8.46309 4.34863C8.69225 3.8903 9.0181 3.54118 9.44063 3.30127C9.86315 3.06136 10.3662 2.94141 10.9499 2.94141C11.4978 2.94141 11.9812 3.06136 12.4001 3.30127C12.819 3.54118 13.1467 3.8903 13.383 4.34863C13.6193 4.80697 13.7375 5.36198 13.7375 6.01367ZM9.42451 6.01367C9.42451 6.44694 9.47643 6.81755 9.58027 7.12549C9.6877 7.43343 9.85241 7.66976 10.0744 7.83447C10.2964 7.99561 10.5829 8.07617 10.9338 8.07617C11.2847 8.07617 11.5712 7.99561 11.7932 7.83447C12.0152 7.66976 12.1781 7.43343 12.2819 7.12549C12.3858 6.81755 12.4377 6.44694 12.4377 6.01367C12.4377 5.5804 12.3858 5.21338 12.2819 4.9126C12.1781 4.60824 12.0152 4.37728 11.7932 4.21973C11.5712 4.05859 11.2829 3.97803 10.9284 3.97803C10.4056 3.97803 10.0243 4.15348 9.78438 4.50439C9.54447 4.85531 9.42451 5.3584 9.42451 6.01367ZM17.7006 8.08691C17.8653 8.08691 18.0282 8.07259 18.1894 8.04395C18.3505 8.01172 18.4973 7.97412 18.6298 7.93115V8.88721C18.4901 8.94808 18.3093 9 18.0873 9.04297C17.8653 9.08594 17.6343 9.10742 17.3944 9.10742C17.0578 9.10742 16.7553 9.05192 16.4867 8.94092C16.2182 8.82633 16.0051 8.63118 15.8476 8.35547C15.69 8.07975 15.6112 7.6984 15.6112 7.21143V4.01562H14.8002V3.45166L15.6703 3.00586L16.0839 1.73291H16.8788V3.0542H18.5814V4.01562H16.8788V7.19531C16.8788 7.49609 16.954 7.71989 17.1044 7.8667C17.2548 8.01351 17.4535 8.08691 17.7006 8.08691ZM21.4005 0.642578V4.68164C21.4005 4.86426 21.3933 5.06478 21.379 5.2832C21.3647 5.49805 21.3504 5.70036 21.336 5.89014H21.3629C21.456 5.76481 21.567 5.618 21.6959 5.44971C21.8284 5.28141 21.9537 5.1346 22.0719 5.00928L23.8873 3.0542H25.3375L22.9581 5.61084L25.4933 9H24.0108L22.1095 6.38965L21.4005 6.99658V9H20.1383V0.642578H21.4005ZM29.1126 2.94141C29.6425 2.94141 30.0973 3.05062 30.4769 3.26904C30.8564 3.48747 31.1482 3.7972 31.3523 4.19824C31.5564 4.59928 31.6585 5.0791 31.6585 5.6377V6.31445H27.6893C27.7036 6.89095 27.8576 7.33496 28.1512 7.64648C28.4484 7.95801 28.8637 8.11377 29.3973 8.11377C29.7768 8.11377 30.117 8.07796 30.4178 8.00635C30.7221 7.93115 31.0354 7.82194 31.3577 7.67871V8.70459C31.0605 8.84424 30.7579 8.94629 30.45 9.01074C30.1421 9.0752 29.7732 9.10742 29.3436 9.10742C28.7599 9.10742 28.2461 8.99463 27.8021 8.76904C27.3616 8.53988 27.0161 8.19971 26.7654 7.74854C26.5184 7.29736 26.3948 6.73698 26.3948 6.06738C26.3948 5.40137 26.5076 4.83561 26.7332 4.37012C26.9588 3.90462 27.2757 3.55013 27.6839 3.30664C28.0921 3.06315 28.5683 2.94141 29.1126 2.94141ZM29.1126 3.89209C28.7151 3.89209 28.3929 4.021 28.1458 4.27881C27.9023 4.53662 27.7591 4.91439 27.7161 5.41211H30.4231C30.4196 5.11491 30.3694 4.85173 30.2728 4.62256C30.1797 4.39339 30.0364 4.21436 29.8431 4.08545C29.6533 3.95654 29.4098 3.89209 29.1126 3.89209ZM32.4849 3.0542H33.8599L35.0791 6.44873C35.1328 6.6027 35.1812 6.75488 35.2241 6.90527C35.2707 7.05208 35.3101 7.1971 35.3423 7.34033C35.3781 7.48356 35.4067 7.62679 35.4282 7.77002H35.4604C35.4963 7.58382 35.5464 7.37614 35.6108 7.14697C35.6789 6.91423 35.7541 6.68148 35.8364 6.44873L37.0073 3.0542H38.3662L35.8149 9.81641C35.6681 10.2031 35.4873 10.5326 35.2725 10.8047C35.0612 11.0804 34.8105 11.2881 34.5205 11.4277C34.2305 11.571 33.8993 11.6426 33.5269 11.6426C33.3478 11.6426 33.1921 11.6318 33.0596 11.6104C32.9271 11.5924 32.8143 11.5728 32.7212 11.5513V10.5415C32.7964 10.5594 32.8913 10.5755 33.0059 10.5898C33.1204 10.6042 33.2386 10.6113 33.3604 10.6113C33.5859 10.6113 33.7811 10.5666 33.9458 10.4771C34.1105 10.3875 34.2502 10.2604 34.3647 10.0957C34.4793 9.93457 34.5742 9.75016 34.6494 9.54248L34.8589 8.98389L32.4849 3.0542ZM43.5646 7.30273C43.5646 7.69303 43.4698 8.02246 43.28 8.29102C43.0902 8.55957 42.8127 8.76367 42.4475 8.90332C42.0858 9.03939 41.6418 9.10742 41.1154 9.10742C40.7001 9.10742 40.342 9.07699 40.0412 9.01611C39.744 8.95882 39.4629 8.8693 39.1979 8.74756V7.65723C39.4808 7.78971 39.7977 7.9043 40.1486 8.00098C40.5031 8.09766 40.8379 8.146 41.153 8.146C41.5684 8.146 41.8674 8.08154 42.05 7.95264C42.2326 7.82015 42.3239 7.64469 42.3239 7.42627C42.3239 7.29736 42.2863 7.18278 42.2111 7.08252C42.1395 6.97868 42.0034 6.87305 41.8029 6.76562C41.606 6.65462 41.3159 6.52214 40.9328 6.36816C40.5568 6.21777 40.2399 6.06738 39.9821 5.91699C39.7243 5.7666 39.5292 5.58577 39.3967 5.37451C39.2642 5.15967 39.1979 4.88574 39.1979 4.55273C39.1979 4.02637 39.4056 3.62712 39.821 3.35498C40.2399 3.07926 40.7932 2.94141 41.4807 2.94141C41.8459 2.94141 42.1896 2.979 42.5119 3.0542C42.8378 3.12581 43.1564 3.23145 43.468 3.37109L43.0705 4.32178C42.802 4.20361 42.5316 4.10693 42.2595 4.03174C41.9909 3.95296 41.717 3.91357 41.4377 3.91357C41.1118 3.91357 40.863 3.9637 40.6911 4.06396C40.5228 4.16423 40.4387 4.30745 40.4387 4.49365C40.4387 4.6333 40.4798 4.75146 40.5622 4.84814C40.6446 4.94482 40.786 5.0415 40.9865 5.13818C41.1906 5.23486 41.4735 5.35482 41.8352 5.49805C42.1896 5.63411 42.4958 5.77734 42.7536 5.92773C43.015 6.07454 43.2155 6.25537 43.3552 6.47021C43.4948 6.68506 43.5646 6.96257 43.5646 7.30273Z\" fill=\"white\"/></svg>", 48, 12)
local function _f4(_p0, _p1, _p2, _p3, _p4, _p5)
  local _v0, _v1, _v2 = _v7.measure_text(nil, _p0)
  if _p5 then
    local _v3 = _v7.measure_text(nil, _p5)
    _v7.rectangle(_p1, _p2, _v3 + 8, 16, 0, 0, 0, _v5.floor(100 * _p3), 5)
    _v7.text(_p1 + 4, _p2 + 1, 255, 255, 255, _v5.floor(255 * _p3), nil, 0, _p5)
    _v7.rectangle(_p1 + _p4 + 12, _p2, _v0 + 9, 16, 0, 0, 0, _v5.floor(100 * _p3), 5)
    _v7.text(_p1 + _p4 + 17, _p2 + 1, 255, 255, 255, _v5.floor(255 * _p3), nil, 0, _p0)
  else
    _v7.rectangle(_p1, _p2, 22, 16, 0, 0, 0, _v5.floor(100 * _p3), 5)
    _v7.texture(_v11, _p1 + 1, _p2 - 2, 20, 20, 255, 255, 255, _v5.floor(255 * _p3), "f")
    _v7.rectangle(_p1 + _p4 + 12, _p2, _v0 + 9, 16, 0, 0, 0, _v5.floor(100 * _p3), 5)
    _v7.text(_p1 + _p4 + 17, _p2 + 1, 255, 255, 255, _v5.floor(255 * _p3), nil, 0, _p0)
  end
end
local _t0 = {
  ["Double Tap"] = {_v6.reference("RAGE", "Aimbot", "Double tap")},
  ["Hide Shots"] = {_v6.reference("AA", "Other", "On shot anti-aim")},
  ["Fake Latency"] = {_v6.reference("MISC", "Miscellaneous", "Ping spike")},
  ["Peek Assist"] = {_v6.reference("RAGE", "Other", "Quick peek assist")},
  ["Slow Walk"] = {_v6.reference("AA", "Other", "Slow motion")},
  ["Fake Duck"] = _v6.reference("RAGE", "Other", "Duck peek assist"),
  Freestanding = {_v6.reference("AA", "Anti-Aimbot angles", "Freestanding")},
  ["Min. Damage"] = {_v6.reference("RAGE", "Aimbot", "Minimum damage override")},
  ["Force Body"] = _v6.reference("RAGE", "Aimbot", "Force body aim"),
  ["Force Safe."] = _v6.reference("RAGE", "Aimbot", "Force safe point"),
  ["Edge Jump"] = {_v6.reference("MISC", "Movement", "Jump at edge")},
}
local _t1 = {}
local _t2 = {}
local _v14 = _f3("Hotkeys", 500, 400)
local _v15 = 0
local _t3 = {}
local _v16 = 0
local _v17 = 62
_v8.set_event_callback("paint_ui", function()
  _t1 = {
    ["Min. Damage"] = {_v6.get(_t0["Min. Damage"][3]), ""},
    ["Fake Latency"] = {_v6.get(_t0["Fake Latency"][3]), ""},
  }
  for _k0, _v1 in _v0(_t0) do
    _t2[_k0] = _v7.measure_text(nil, _k0)
  end
  local _v2 = _v9.get_local_player()
  local _v4 = _v6.is_menu_open()
  local _v8 = 8 * globals.frametime()
  local _v10 = false
  local _v11 = 62
  local _v18 = 0
  for _k1, _v19 in _v0(_t0) do
    local _v20 = _v3(_v19) == "table" and {_v6.get(_v19[2])} or {_v6.get(_v19)}
    local _v21 = _v3(_v19) ~= "table" and true or _v6.get(_v19[1])
    local _v22 = _v20[1]
    local _v24
    if _v21 then
      if _v22 then
        if _v20[2] == 0 then
          if _t3[_k1] then
            _v24 = _t3[_k1]
            _v24.active = false
            _v24.alpha = _v5.max(_v24.alpha - _v8, 0)
            if _v24.alpha == 0 then
              _t3[_k1] = nil
            end
          end
        elseif _v2 then
          _v10 = true
          _t3[_k1] = _t3[_k1] or {active = true, value = nil, offset = 0, dst = 0, alpha = 0}
          local _v23 = _t3[_k1]
          _v23.active = true
          _v23.value = _t1[_k1] and _t1[_k1][1] .. _t1[_k1][2] or nil
          _v23.offset = _t2[_k1]
          _v23.dst = _t1[_k1] and _v7.measure_text(nil, _v23.value) or 14
          _v23.alpha = _v5.min(_t3[_k1].alpha + _v8, 1)
        elseif _t3[_k1] then
          _v24 = _t3[_k1]
          _v24.active = false
          _v24.alpha = _v5.max(_v24.alpha - _v8, 0)
          if _v24.alpha == 0 then
            _t3[_k1] = nil
          end
        end
      elseif _t3[_k1] then
        _v24 = _t3[_k1]
        _v24.active = false
        _v24.alpha = _v5.max(_v24.alpha - _v8, 0)
        if _v24.alpha == 0 then
          _t3[_k1] = nil
        end
      end
    elseif _t3[_k1] then
      _v24 = _t3[_k1]
      _v24.active = false
      _v24.alpha = _v5.max(_v24.alpha - _v8, 0)
      if _v24.alpha == 0 then
        _t3[_k1] = nil
      end
    end
    if _t3[_k1] then
      _v18 = _v5.max(_v18, _t3[_k1].dst)
      _v11 = _v5.max(_v11, _t3[_k1].offset + _v18)
    end
  end
  if _v4 then
    if not _v10 then
      local _v25 = " "
      local _v26 = _v7.measure_text(nil, _v25)
      _v10 = true
      if _v11 < _v26 then
        if _v26 then
          _v11 = _v26
        end
      end
      _t3[_v25] = {
        active = true,
        offset = _v26,
        alpha = 1,
      }
    end
  end
  _v16 = _v18
  _v17 = _v11
  local _v27 = _f2(_v18, _v16, _v8)
  local _v28 = _f2(_v11, _v17, _v8)
  local _v29, _v30 = _v14:get_position()
  local _v31 = 23
  local _v32 = 24 + _v28
  _v7.rectangle(_v29, _v30, _v32, 19, 24, 22, 19, _v5.floor(255 * _v15), 6)
  _v7.texture(_v13, _v29 + 32, _v30 + 4, 48, 12, 255, 255, 255, _v5.floor(255 * _v15), "f")
  _v7.texture(_v12, _v29 + 5, _v30, 17, 17, 255, 255, 255, _v5.floor(255 * _v15), "f")
  for _k2, _v33 in _v0(_t3) do
    if _k2 == " " then
      break
    end
    _f4(_k2, _v29 + 1, _v30 + _v31, _v15 * _v33.alpha, _v27, _v33.value)
    _v31 = _v31 + 20
  end
  _v14:update(_v32, 18)
  if _f1(_t3) then
    if _v10 then
      _v15 = _v5.min(_v15 + _v8, 1)
    else
      _v15 = _v5.max(_v15 - _v8, 0)
    end
  else
    _v15 = _v5.max(_v15 - _v8, 0)
  end
  if _v4 then
    _t3[" "] = nil
  end
end)