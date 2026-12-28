import 'package:material_ui/material_ui.dart';

import 'coloring_theme.dart';

class StarterCatalog {
  static const List<ThemeInfo> themes = [
    ThemeInfo(
      id: ColoringThemeId.animals,
      title: 'Animals',
      icon: Icons.pets_rounded,
      color: Color(0xFFFF6B5B),
      backgroundColor: Color(0xFFFFEFEA),
    ),
    ThemeInfo(
      id: ColoringThemeId.dinosaurs,
      title: 'Dinosaurs',
      icon: Icons.cruelty_free_rounded,
      color: Color(0xFF06D6A0),
      backgroundColor: Color(0xFFE6FBF4),
    ),
    ThemeInfo(
      id: ColoringThemeId.vehicles,
      title: 'Vehicles',
      icon: Icons.directions_car_rounded,
      color: Color(0xFF3B82F6),
      backgroundColor: Color(0xFFEAF2FF),
    ),
    ThemeInfo(
      id: ColoringThemeId.ocean,
      title: 'Ocean',
      icon: Icons.water_rounded,
      color: Color(0xFF0EA5E9),
      backgroundColor: Color(0xFFE0F4FF),
    ),
    ThemeInfo(
      id: ColoringThemeId.space,
      title: 'Space',
      icon: Icons.rocket_launch_rounded,
      color: Color(0xFF8B5CF6),
      backgroundColor: Color(0xFFF3EEFF),
    ),
    ThemeInfo(
      id: ColoringThemeId.nature,
      title: 'Nature',
      icon: Icons.local_florist_rounded,
      color: Color(0xFFF59E0B),
      backgroundColor: Color(0xFFFFF7E0),
    ),
  ];

  static List<ColoringPageMeta> pagesForTheme(ColoringThemeId theme) =>
      pages.where((p) => p.theme == theme).toList();

  static ColoringPageMeta? findById(String id) {
    for (final page in pages) {
      if (page.id == id) return page;
    }
    return null;
  }

  static final List<ColoringPageMeta> pages = [
    // ==================== ANIMALS (5) ====================
    ColoringPageMeta(
      id: 'animal_cat',
      version: 1,
      title: 'Friendly Cat',
      theme: ColoringThemeId.animals,
      minAge: 3,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="bg" x="24" y="24" width="552" height="552" rx="24" />
    <ellipse id="body" cx="300" cy="410" rx="115" ry="125" />
    <ellipse id="belly" cx="300" cy="425" rx="68" ry="82" />
    <polygon id="ear_left" points="185,205 160,95 255,155" />
    <polygon id="ear_right" points="415,205 440,95 345,155" />
    <circle id="head" cx="300" cy="235" r="115" />
    <polygon id="nose" points="285,245 315,245 300,265" />
    <circle id="collar" cx="300" cy="340" r="24" />
    <path id="tail" d="M 405 470 Q 505 450 500 350 Q 495 310 465 320 Q 450 330 460 365 Q 465 420 395 435 Z" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <path d="M 405 470 Q 505 450 500 350 Q 495 310 465 320 Q 450 330 460 365 Q 465 420 395 435 Z" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="300" cy="410" rx="115" ry="125" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="300" cy="425" rx="68" ry="82" stroke="#1E293B" stroke-width="5" />
    <polygon points="185,205 160,95 255,155" stroke="#1E293B" stroke-width="7" />
    <polygon points="415,205 440,95 345,155" stroke="#1E293B" stroke-width="7" />
    <circle cx="300" cy="235" r="115" stroke="#1E293B" stroke-width="7" />
    <circle cx="255" cy="215" r="10" stroke="#1E293B" stroke-width="6" />
    <circle cx="345" cy="215" r="10" stroke="#1E293B" stroke-width="6" />
    <polygon points="285,245 315,245 300,265" stroke="#1E293B" stroke-width="6" />
    <path d="M 275 280 Q 300 300 325 280" stroke="#1E293B" stroke-width="6" />
    <line x1="165" y1="240" x2="225" y2="248" stroke="#1E293B" stroke-width="5" />
    <line x1="165" y1="265" x2="225" y2="262" stroke="#1E293B" stroke-width="5" />
    <line x1="375" y1="248" x2="435" y2="240" stroke="#1E293B" stroke-width="5" />
    <line x1="375" y1="262" x2="435" y2="265" stroke="#1E293B" stroke-width="5" />
    <circle cx="300" cy="340" r="24" stroke="#1E293B" stroke-width="6" />
  </g>
</svg>
''',
    ),
    ColoringPageMeta(
      id: 'animal_puppy',
      version: 1,
      title: 'Happy Puppy',
      theme: ColoringThemeId.animals,
      minAge: 3,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="bg" x="24" y="24" width="552" height="552" rx="24" />
    <ellipse id="body" cx="300" cy="420" rx="115" ry="110" />
    <ellipse id="ear_left" cx="170" cy="235" rx="45" ry="85" />
    <ellipse id="ear_right" cx="430" cy="235" rx="45" ry="85" />
    <circle id="head" cx="300" cy="220" r="110" />
    <ellipse id="snout" cx="300" cy="260" rx="58" ry="42" />
    <ellipse id="nose" cx="300" cy="245" rx="22" ry="15" />
    <rect id="tag" x="275" y="325" width="50" height="38" rx="12" />
    <circle id="paw_left" cx="235" cy="510" r="34" />
    <circle id="paw_right" cx="365" cy="510" r="34" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <ellipse cx="300" cy="420" rx="115" ry="110" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="170" cy="235" rx="45" ry="85" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="430" cy="235" rx="45" ry="85" stroke="#1E293B" stroke-width="7" />
    <circle cx="300" cy="220" r="110" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="300" cy="260" rx="58" ry="42" stroke="#1E293B" stroke-width="5" />
    <ellipse cx="300" cy="245" rx="22" ry="15" stroke="#1E293B" stroke-width="6" />
    <circle cx="255" cy="195" r="10" stroke="#1E293B" stroke-width="6" />
    <circle cx="345" cy="195" r="10" stroke="#1E293B" stroke-width="6" />
    <path d="M 275 280 Q 300 300 325 280" stroke="#1E293B" stroke-width="6" />
    <rect x="275" y="325" width="50" height="38" rx="12" stroke="#1E293B" stroke-width="6" />
    <circle cx="235" cy="510" r="34" stroke="#1E293B" stroke-width="6" />
    <circle cx="365" cy="510" r="34" stroke="#1E293B" stroke-width="6" />
  </g>
</svg>
''',
    ),
    ColoringPageMeta(
      id: 'animal_owl',
      version: 1,
      title: 'Cute Owl',
      theme: ColoringThemeId.animals,
      minAge: 3,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="bg" x="24" y="24" width="552" height="552" rx="24" />
    <rect id="branch" x="70" y="470" width="460" height="36" rx="18" />
    <ellipse id="body" cx="300" cy="300" rx="145" ry="170" />
    <ellipse id="belly" cx="300" cy="355" rx="92" ry="100" />
    <ellipse id="wing_left" cx="160" cy="325" rx="44" ry="95" />
    <ellipse id="wing_right" cx="440" cy="325" rx="44" ry="95" />
    <circle id="eye_left" cx="245" cy="215" r="46" />
    <circle id="eye_right" cx="355" cy="215" r="46" />
    <polygon id="beak" points="282,240 318,240 300,275" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <rect x="70" y="470" width="460" height="36" rx="18" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="300" cy="300" rx="145" ry="170" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="300" cy="355" rx="92" ry="100" stroke="#1E293B" stroke-width="5" />
    <ellipse cx="160" cy="325" rx="44" ry="95" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="440" cy="325" rx="44" ry="95" stroke="#1E293B" stroke-width="7" />
    <circle cx="245" cy="215" r="46" stroke="#1E293B" stroke-width="6" />
    <circle cx="355" cy="215" r="46" stroke="#1E293B" stroke-width="6" />
    <circle cx="245" cy="215" r="14" stroke="#1E293B" stroke-width="6" />
    <circle cx="355" cy="215" r="14" stroke="#1E293B" stroke-width="6" />
    <polygon points="282,240 318,240 300,275" stroke="#1E293B" stroke-width="6" />
  </g>
</svg>
''',
    ),
    ColoringPageMeta(
      id: 'animal_lion',
      version: 1,
      title: 'Little Lion',
      theme: ColoringThemeId.animals,
      minAge: 3,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="bg" x="24" y="24" width="552" height="552" rx="24" />
    <ellipse id="body" cx="300" cy="430" rx="105" ry="100" />
    <circle id="mane" cx="300" cy="235" r="145" />
    <circle id="ear_left" cx="195" cy="135" r="32" />
    <circle id="ear_right" cx="405" cy="135" r="32" />
    <circle id="face" cx="300" cy="235" r="95" />
    <polygon id="nose" points="285,245 315,245 300,265" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <ellipse cx="300" cy="430" rx="105" ry="100" stroke="#1E293B" stroke-width="7" />
    <circle cx="300" cy="235" r="145" stroke="#1E293B" stroke-width="7" />
    <circle cx="195" cy="135" r="32" stroke="#1E293B" stroke-width="7" />
    <circle cx="405" cy="135" r="32" stroke="#1E293B" stroke-width="7" />
    <circle cx="300" cy="235" r="95" stroke="#1E293B" stroke-width="7" />
    <circle cx="265" cy="215" r="9" stroke="#1E293B" stroke-width="6" />
    <circle cx="335" cy="215" r="9" stroke="#1E293B" stroke-width="6" />
    <polygon points="285,245 315,245 300,265" stroke="#1E293B" stroke-width="6" />
    <path d="M 275 280 Q 300 302 325 280" stroke="#1E293B" stroke-width="6" />
  </g>
</svg>
''',
    ),
    ColoringPageMeta(
      id: 'animal_elephant',
      version: 1,
      title: 'Baby Elephant',
      theme: ColoringThemeId.animals,
      minAge: 3,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="bg" x="24" y="24" width="552" height="552" rx="24" />
    <ellipse id="body" cx="300" cy="410" rx="125" ry="110" />
    <ellipse id="ear_left" cx="150" cy="230" rx="75" ry="105" />
    <ellipse id="ear_right" cx="450" cy="230" rx="75" ry="105" />
    <circle id="head" cx="300" cy="230" r="105" />
    <path id="trunk" d="M 280 250 L 320 250 L 320 350 Q 320 390 360 385 Q 385 380 380 355 L 355 355 Q 350 355 350 335 L 350 250 Z" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <ellipse cx="300" cy="410" rx="125" ry="110" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="150" cy="230" rx="75" ry="105" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="450" cy="230" rx="75" ry="105" stroke="#1E293B" stroke-width="7" />
    <circle cx="300" cy="230" r="105" stroke="#1E293B" stroke-width="7" />
    <path d="M 280 250 L 320 250 L 320 350 Q 320 390 360 385 Q 385 380 380 355 L 355 355 Q 350 355 350 335 L 350 250 Z" stroke="#1E293B" stroke-width="6" />
    <circle cx="255" cy="205" r="9" stroke="#1E293B" stroke-width="6" />
    <circle cx="345" cy="205" r="9" stroke="#1E293B" stroke-width="6" />
  </g>
</svg>
''',
    ),

    // ==================== DINOSAURS (5) ====================
    ColoringPageMeta(
      id: 'dino_bronto',
      version: 1,
      title: 'Brontosaurus',
      theme: ColoringThemeId.dinosaurs,
      minAge: 3,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="sky" x="24" y="24" width="552" height="440" rx="20" />
    <rect id="ground" x="24" y="450" width="552" height="126" rx="20" />
    <circle id="sun" cx="485" cy="105" r="45" />
    <rect id="leg_back" x="200" y="385" width="46" height="90" rx="14" />
    <rect id="leg_front" x="315" y="385" width="46" height="90" rx="14" />
    <path id="dino_body" d="M 105 385 Q 175 380 215 320 Q 275 265 345 310 Q 375 320 385 200 Q 395 125 455 125 Q 505 125 505 165 Q 505 205 445 205 Q 430 205 425 270 Q 420 390 360 410 L 185 410 Q 130 410 105 385 Z" />
    <circle id="spot_1" cx="255" cy="340" r="20" />
    <circle id="spot_2" cx="315" cy="355" r="16" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <line x1="24" y1="450" x2="576" y2="450" stroke="#1E293B" stroke-width="6" />
    <circle cx="485" cy="105" r="45" stroke="#1E293B" stroke-width="6" />
    <rect x="200" y="385" width="46" height="90" rx="14" stroke="#1E293B" stroke-width="7" />
    <rect x="315" y="385" width="46" height="90" rx="14" stroke="#1E293B" stroke-width="7" />
    <path d="M 105 385 Q 175 380 215 320 Q 275 265 345 310 Q 375 320 385 200 Q 395 125 455 125 Q 505 125 505 165 Q 505 205 445 205 Q 430 205 425 270 Q 420 390 360 410 L 185 410 Q 130 410 105 385 Z" stroke="#1E293B" stroke-width="7" />
    <circle cx="255" cy="340" r="20" stroke="#1E293B" stroke-width="5" />
    <circle cx="315" cy="355" r="16" stroke="#1E293B" stroke-width="5" />
    <circle cx="465" cy="155" r="7" stroke="#1E293B" stroke-width="5" />
  </g>
</svg>
''',
    ),
    ColoringPageMeta(
      id: 'dino_trex',
      version: 1,
      title: 'Friendly T-Rex',
      theme: ColoringThemeId.dinosaurs,
      minAge: 3,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="bg" x="24" y="24" width="552" height="552" rx="24" />
    <polygon id="spike_1" points="190,220 150,240 190,260" />
    <polygon id="spike_2" points="180,275 140,295 180,315" />
    <ellipse id="body" cx="275" cy="345" rx="95" ry="125" />
    <rect id="head" x="235" y="125" width="180" height="105" rx="36" />
    <rect id="leg_1" x="220" y="445" width="44" height="75" rx="14" />
    <rect id="leg_2" x="290" y="445" width="44" height="75" rx="14" />
    <ellipse id="belly" cx="310" cy="360" rx="45" ry="75" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <polygon points="190,220 150,240 190,260" stroke="#1E293B" stroke-width="6" />
    <polygon points="180,275 140,295 180,315" stroke="#1E293B" stroke-width="6" />
    <rect x="220" y="445" width="44" height="75" rx="14" stroke="#1E293B" stroke-width="7" />
    <rect x="290" y="445" width="44" height="75" rx="14" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="275" cy="345" rx="95" ry="125" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="310" cy="360" rx="45" ry="75" stroke="#1E293B" stroke-width="5" />
    <rect x="235" y="125" width="180" height="105" rx="36" stroke="#1E293B" stroke-width="7" />
    <circle cx="330" cy="165" r="9" stroke="#1E293B" stroke-width="6" />
    <path d="M 335 205 Q 375 215 405 195" stroke="#1E293B" stroke-width="6" />
  </g>
</svg>
''',
    ),
    ColoringPageMeta(
      id: 'dino_triceratops',
      version: 1,
      title: 'Triceratops',
      theme: ColoringThemeId.dinosaurs,
      minAge: 4,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="bg" x="24" y="24" width="552" height="552" rx="24" />
    <rect id="leg_back" x="155" y="385" width="48" height="90" rx="14" />
    <rect id="leg_front" x="285" y="385" width="48" height="90" rx="14" />
    <ellipse id="body" cx="250" cy="340" rx="125" ry="90" />
    <circle id="frill" cx="380" cy="260" r="85" />
    <ellipse id="head" cx="425" cy="290" rx="75" ry="58" />
    <polygon id="horn_1" points="420,245 475,180 445,255" />
    <polygon id="horn_2" points="470,270 525,245 485,290" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <rect x="155" y="385" width="48" height="90" rx="14" stroke="#1E293B" stroke-width="7" />
    <rect x="285" y="385" width="48" height="90" rx="14" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="250" cy="340" rx="125" ry="90" stroke="#1E293B" stroke-width="7" />
    <circle cx="380" cy="260" r="85" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="425" cy="290" rx="75" ry="58" stroke="#1E293B" stroke-width="7" />
    <polygon points="420,245 475,180 445,255" stroke="#1E293B" stroke-width="6" />
    <polygon points="470,270 525,245 485,290" stroke="#1E293B" stroke-width="6" />
    <circle cx="435" cy="278" r="8" stroke="#1E293B" stroke-width="5" />
  </g>
</svg>
''',
    ),
    ColoringPageMeta(
      id: 'dino_stego',
      version: 1,
      title: 'Stegosaurus',
      theme: ColoringThemeId.dinosaurs,
      minAge: 4,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="bg" x="24" y="24" width="552" height="552" rx="24" />
    <polygon id="plate_1" points="195,250 225,185 255,250" />
    <polygon id="plate_2" points="255,235 295,160 335,235" />
    <polygon id="plate_3" points="335,250 365,185 395,250" />
    <rect id="leg_1" x="195" y="385" width="46" height="85" rx="14" />
    <rect id="leg_2" x="345" y="385" width="46" height="85" rx="14" />
    <ellipse id="body" cx="295" cy="335" rx="135" ry="90" />
    <ellipse id="head" cx="455" cy="345" rx="52" ry="38" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <polygon points="195,250 225,185 255,250" stroke="#1E293B" stroke-width="6" />
    <polygon points="255,235 295,160 335,235" stroke="#1E293B" stroke-width="6" />
    <polygon points="335,250 365,185 395,250" stroke="#1E293B" stroke-width="6" />
    <rect x="195" y="385" width="46" height="85" rx="14" stroke="#1E293B" stroke-width="7" />
    <rect x="345" y="385" width="46" height="85" rx="14" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="295" cy="335" rx="135" ry="90" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="455" cy="345" rx="52" ry="38" stroke="#1E293B" stroke-width="7" />
    <circle cx="468" cy="336" r="7" stroke="#1E293B" stroke-width="5" />
  </g>
</svg>
''',
    ),
    ColoringPageMeta(
      id: 'dino_egg',
      version: 1,
      title: 'Dino Egg & Volcano',
      theme: ColoringThemeId.dinosaurs,
      minAge: 3,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="sky" x="24" y="24" width="552" height="552" rx="24" />
    <polygon id="volcano" points="320,460 400,220 470,220 550,460" />
    <ellipse id="egg" cx="205" cy="370" rx="85" ry="110" />
    <circle id="egg_spot_1" cx="185" cy="340" r="22" />
    <circle id="egg_spot_2" cx="235" cy="400" r="18" />
    <circle id="smoke" cx="435" cy="145" r="42" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <polygon points="320,460 400,220 470,220 550,460" stroke="#1E293B" stroke-width="7" />
    <circle cx="435" cy="145" r="42" stroke="#1E293B" stroke-width="6" />
    <ellipse cx="205" cy="370" rx="85" ry="110" stroke="#1E293B" stroke-width="7" />
    <circle cx="185" cy="340" r="22" stroke="#1E293B" stroke-width="5" />
    <circle cx="235" cy="400" r="18" stroke="#1E293B" stroke-width="5" />
    <path d="M 135 370 L 175 350 L 205 380 L 235 350 L 275 370" stroke="#1E293B" stroke-width="5" />
  </g>
</svg>
''',
    ),

    // ==================== VEHICLES (5) ====================
    ColoringPageMeta(
      id: 'vehicle_firetruck',
      version: 1,
      title: 'Fire Truck',
      theme: ColoringThemeId.vehicles,
      minAge: 3,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="sky" x="24" y="24" width="552" height="440" rx="20" />
    <rect id="road" x="24" y="450" width="552" height="126" rx="20" />
    <rect id="truck_body" x="85" y="245" width="320" height="165" rx="22" />
    <rect id="cab" x="395" y="280" width="125" height="130" rx="22" />
    <rect id="window" x="420" y="302" width="75" height="54" rx="12" />
    <rect id="ladder" x="110" y="195" width="265" height="36" rx="10" />
    <rect id="siren" x="435" y="246" width="36" height="34" rx="10" />
    <circle id="wheel_left" cx="175" cy="425" r="46" />
    <circle id="wheel_right" cx="435" cy="425" r="46" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <line x1="24" y1="450" x2="576" y2="450" stroke="#1E293B" stroke-width="6" />
    <rect x="110" y="195" width="265" height="36" rx="10" stroke="#1E293B" stroke-width="6" />
    <rect x="435" y="246" width="36" height="34" rx="10" stroke="#1E293B" stroke-width="6" />
    <rect x="85" y="245" width="320" height="165" rx="22" stroke="#1E293B" stroke-width="7" />
    <rect x="395" y="280" width="125" height="130" rx="22" stroke="#1E293B" stroke-width="7" />
    <rect x="420" y="302" width="75" height="54" rx="12" stroke="#1E293B" stroke-width="6" />
    <circle cx="175" cy="425" r="46" stroke="#1E293B" stroke-width="7" />
    <circle cx="175" cy="425" r="18" stroke="#1E293B" stroke-width="5" />
    <circle cx="435" cy="425" r="46" stroke="#1E293B" stroke-width="7" />
    <circle cx="435" cy="425" r="18" stroke="#1E293B" stroke-width="5" />
  </g>
</svg>
''',
    ),
    ColoringPageMeta(
      id: 'vehicle_rocket',
      version: 1,
      title: 'Rocket Ship',
      theme: ColoringThemeId.vehicles,
      minAge: 3,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="space" x="24" y="24" width="552" height="552" rx="24" />
    <polygon id="fin_left" points="225,355 155,445 225,430" />
    <polygon id="fin_right" points="375,355 445,445 375,430" />
    <polygon id="flame" points="255,435 345,435 300,535" />
    <ellipse id="rocket_body" cx="300" cy="285" rx="82" ry="160" />
    <polygon id="nose_cone" points="242,175 358,175 300,85" />
    <circle id="porthole" cx="300" cy="260" r="42" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <polygon points="225,355 155,445 225,430" stroke="#1E293B" stroke-width="7" />
    <polygon points="375,355 445,445 375,430" stroke="#1E293B" stroke-width="7" />
    <polygon points="255,435 345,435 300,535" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="300" cy="285" rx="82" ry="160" stroke="#1E293B" stroke-width="7" />
    <polygon points="242,175 358,175 300,85" stroke="#1E293B" stroke-width="7" />
    <circle cx="300" cy="260" r="42" stroke="#1E293B" stroke-width="6" />
  </g>
</svg>
''',
    ),
    ColoringPageMeta(
      id: 'vehicle_sailboat',
      version: 1,
      title: 'Sailboat',
      theme: ColoringThemeId.vehicles,
      minAge: 3,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="sky" x="24" y="24" width="552" height="390" rx="20" />
    <rect id="sea" x="24" y="400" width="552" height="176" rx="20" />
    <circle id="sun" cx="120" cy="115" r="48" />
    <polygon id="sail_main" points="295,110 295,350 450,350" />
    <polygon id="sail_front" points="280,145 280,350 160,350" />
    <polygon id="hull" points="130,365 470,365 425,445 175,445" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <line x1="24" y1="400" x2="576" y2="400" stroke="#1E293B" stroke-width="6" />
    <circle cx="120" cy="115" r="48" stroke="#1E293B" stroke-width="6" />
    <polygon points="295,110 295,350 450,350" stroke="#1E293B" stroke-width="7" />
    <polygon points="280,145 280,350 160,350" stroke="#1E293B" stroke-width="7" />
    <polygon points="130,365 470,365 425,445 175,445" stroke="#1E293B" stroke-width="7" />
  </g>
</svg>
''',
    ),
    ColoringPageMeta(
      id: 'vehicle_train',
      version: 1,
      title: 'Train Engine',
      theme: ColoringThemeId.vehicles,
      minAge: 3,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="bg" x="24" y="24" width="552" height="552" rx="24" />
    <rect id="chimney" x="150" y="165" width="48" height="80" rx="8" />
    <rect id="boiler" x="120" y="240" width="240" height="150" rx="20" />
    <rect id="cabin" x="350" y="180" width="140" height="210" rx="18" />
    <rect id="window" x="380" y="210" width="80" height="65" rx="12" />
    <circle id="wheel_1" cx="175" cy="415" r="40" />
    <circle id="wheel_2" cx="275" cy="415" r="40" />
    <circle id="wheel_3" cx="420" cy="415" r="52" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <rect x="150" y="165" width="48" height="80" rx="8" stroke="#1E293B" stroke-width="7" />
    <rect x="120" y="240" width="240" height="150" rx="20" stroke="#1E293B" stroke-width="7" />
    <rect x="350" y="180" width="140" height="210" rx="18" stroke="#1E293B" stroke-width="7" />
    <rect x="380" y="210" width="80" height="65" rx="12" stroke="#1E293B" stroke-width="6" />
    <circle cx="175" cy="415" r="40" stroke="#1E293B" stroke-width="7" />
    <circle cx="275" cy="415" r="40" stroke="#1E293B" stroke-width="7" />
    <circle cx="420" cy="415" r="52" stroke="#1E293B" stroke-width="7" />
  </g>
</svg>
''',
    ),
    ColoringPageMeta(
      id: 'vehicle_plane',
      version: 1,
      title: 'Propeller Plane',
      theme: ColoringThemeId.vehicles,
      minAge: 3,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="sky" x="24" y="24" width="552" height="552" rx="24" />
    <ellipse id="wing_top" cx="300" cy="215" rx="180" ry="38" />
    <ellipse id="fuselage" cx="300" cy="300" rx="145" ry="62" />
    <polygon id="tail" points="145,270 115,190 185,250" />
    <circle id="nose" cx="445" cy="300" r="36" />
    <ellipse id="propeller" cx="485" cy="300" rx="16" ry="95" />
    <circle id="window_1" cx="265" cy="295" r="22" />
    <circle id="window_2" cx="330" cy="295" r="22" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <ellipse cx="300" cy="215" rx="180" ry="38" stroke="#1E293B" stroke-width="7" />
    <polygon points="145,270 115,190 185,250" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="300" cy="300" rx="145" ry="62" stroke="#1E293B" stroke-width="7" />
    <circle cx="445" cy="300" r="36" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="485" cy="300" rx="16" ry="95" stroke="#1E293B" stroke-width="6" />
    <circle cx="265" cy="295" r="22" stroke="#1E293B" stroke-width="5" />
    <circle cx="330" cy="295" r="22" stroke="#1E293B" stroke-width="5" />
  </g>
</svg>
''',
    ),

    // ==================== OCEAN (5) ====================
    ColoringPageMeta(
      id: 'ocean_whale',
      version: 1,
      title: 'Smiling Whale',
      theme: ColoringThemeId.ocean,
      minAge: 3,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="water" x="24" y="24" width="552" height="552" rx="24" />
    <ellipse id="whale_body" cx="275" cy="335" rx="170" ry="110" />
    <polygon id="tail" points="425,335 520,255 505,335 520,415" />
    <ellipse id="belly" cx="255" cy="395" rx="115" ry="45" />
    <circle id="spout_1" cx="245" cy="145" r="24" />
    <circle id="spout_2" cx="305" cy="145" r="24" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <polygon points="425,335 520,255 505,335 520,415" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="275" cy="335" rx="170" ry="110" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="255" cy="395" rx="115" ry="45" stroke="#1E293B" stroke-width="5" />
    <circle cx="195" cy="315" r="10" stroke="#1E293B" stroke-width="6" />
    <path d="M 155 355 Q 195 378 235 355" stroke="#1E293B" stroke-width="6" />
    <circle cx="245" cy="145" r="24" stroke="#1E293B" stroke-width="5" />
    <circle cx="305" cy="145" r="24" stroke="#1E293B" stroke-width="5" />
    <path d="M 275 225 L 275 165" stroke="#1E293B" stroke-width="5" />
  </g>
</svg>
''',
    ),
    ColoringPageMeta(
      id: 'ocean_octopus',
      version: 1,
      title: 'Happy Octopus',
      theme: ColoringThemeId.ocean,
      minAge: 3,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="water" x="24" y="24" width="552" height="552" rx="24" />
    <rect id="tentacle_1" x="125" y="340" width="52" height="145" rx="26" />
    <rect id="tentacle_2" x="215" y="355" width="52" height="145" rx="26" />
    <rect id="tentacle_3" x="330" y="355" width="52" height="145" rx="26" />
    <rect id="tentacle_4" x="420" y="340" width="52" height="145" rx="26" />
    <circle id="head" cx="300" cy="245" r="125" />
    <circle id="bubble_1" cx="120" cy="130" r="24" />
    <circle id="bubble_2" cx="480" cy="150" r="18" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <rect x="125" y="340" width="52" height="145" rx="26" stroke="#1E293B" stroke-width="7" />
    <rect x="215" y="355" width="52" height="145" rx="26" stroke="#1E293B" stroke-width="7" />
    <rect x="330" y="355" width="52" height="145" rx="26" stroke="#1E293B" stroke-width="7" />
    <rect x="420" y="340" width="52" height="145" rx="26" stroke="#1E293B" stroke-width="7" />
    <circle cx="300" cy="245" r="125" stroke="#1E293B" stroke-width="7" />
    <circle cx="255" cy="230" r="12" stroke="#1E293B" stroke-width="6" />
    <circle cx="345" cy="230" r="12" stroke="#1E293B" stroke-width="6" />
    <path d="M 270 275 Q 300 300 330 275" stroke="#1E293B" stroke-width="6" />
    <circle cx="120" cy="130" r="24" stroke="#1E293B" stroke-width="5" />
    <circle cx="480" cy="150" r="18" stroke="#1E293B" stroke-width="5" />
  </g>
</svg>
''',
    ),
    ColoringPageMeta(
      id: 'ocean_turtle',
      version: 1,
      title: 'Sea Turtle',
      theme: ColoringThemeId.ocean,
      minAge: 3,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="water" x="24" y="24" width="552" height="552" rx="24" />
    <ellipse id="flipper_tl" cx="170" cy="215" rx="58" ry="30" />
    <ellipse id="flipper_tr" cx="430" cy="215" rx="58" ry="30" />
    <ellipse id="flipper_bl" cx="195" cy="435" rx="48" ry="28" />
    <ellipse id="flipper_br" cx="405" cy="435" rx="48" ry="28" />
    <circle id="head" cx="300" cy="145" r="56" />
    <ellipse id="shell" cx="300" cy="325" rx="125" ry="145" />
    <polygon id="shell_center" points="300,255 355,295 335,365 265,365 245,295" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <ellipse cx="170" cy="215" rx="58" ry="30" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="430" cy="215" rx="58" ry="30" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="195" cy="435" rx="48" ry="28" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="405" cy="435" rx="48" ry="28" stroke="#1E293B" stroke-width="7" />
    <circle cx="300" cy="145" r="56" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="300" cy="325" rx="125" ry="145" stroke="#1E293B" stroke-width="7" />
    <polygon points="300,255 355,295 335,365 265,365 245,295" stroke="#1E293B" stroke-width="6" />
    <circle cx="280" cy="132" r="7" stroke="#1E293B" stroke-width="5" />
    <circle cx="320" cy="132" r="7" stroke="#1E293B" stroke-width="5" />
  </g>
</svg>
''',
    ),
    ColoringPageMeta(
      id: 'ocean_fish',
      version: 1,
      title: 'Clownfish',
      theme: ColoringThemeId.ocean,
      minAge: 3,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="water" x="24" y="24" width="552" height="552" rx="24" />
    <polygon id="tail" points="165,300 75,215 75,385" />
    <ellipse id="fin_top" cx="305" cy="175" rx="70" ry="34" />
    <ellipse id="body" cx="315" cy="300" rx="155" ry="105" />
    <rect id="stripe_1" x="245" y="202" width="42" height="196" rx="16" />
    <rect id="stripe_2" x="340" y="202" width="42" height="196" rx="16" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <polygon points="165,300 75,215 75,385" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="305" cy="175" rx="70" ry="34" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="315" cy="300" rx="155" ry="105" stroke="#1E293B" stroke-width="7" />
    <rect x="245" y="202" width="42" height="196" rx="16" stroke="#1E293B" stroke-width="5" />
    <rect x="340" y="202" width="42" height="196" rx="16" stroke="#1E293B" stroke-width="5" />
    <circle cx="420" cy="280" r="11" stroke="#1E293B" stroke-width="6" />
    <path d="M 415 325 Q 435 335 452 320" stroke="#1E293B" stroke-width="6" />
  </g>
</svg>
''',
    ),
    ColoringPageMeta(
      id: 'ocean_crab',
      version: 1,
      title: 'Friendly Crab',
      theme: ColoringThemeId.ocean,
      minAge: 3,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="sand" x="24" y="24" width="552" height="552" rx="24" />
    <circle id="claw_left" cx="150" cy="175" r="52" />
    <circle id="claw_right" cx="450" cy="175" r="52" />
    <ellipse id="shell" cx="300" cy="345" rx="145" ry="105" />
    <circle id="eye_left" cx="245" cy="215" r="24" />
    <circle id="eye_right" cx="355" cy="215" r="24" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <line x1="205" y1="290" x2="155" y2="220" stroke="#1E293B" stroke-width="8" />
    <line x1="395" y1="290" x2="445" y2="220" stroke="#1E293B" stroke-width="8" />
    <circle cx="150" cy="175" r="52" stroke="#1E293B" stroke-width="7" />
    <circle cx="450" cy="175" r="52" stroke="#1E293B" stroke-width="7" />
    <circle cx="245" cy="215" r="24" stroke="#1E293B" stroke-width="6" />
    <circle cx="355" cy="215" r="24" stroke="#1E293B" stroke-width="6" />
    <ellipse cx="300" cy="345" rx="145" ry="105" stroke="#1E293B" stroke-width="7" />
    <path d="M 255 365 Q 300 395 345 365" stroke="#1E293B" stroke-width="6" />
    <line x1="165" y1="385" x2="95" y2="435" stroke="#1E293B" stroke-width="8" />
    <line x1="185" y1="415" x2="120" y2="475" stroke="#1E293B" stroke-width="8" />
    <line x1="435" y1="385" x2="505" y2="435" stroke="#1E293B" stroke-width="8" />
    <line x1="415" y1="415" x2="480" y2="475" stroke="#1E293B" stroke-width="8" />
  </g>
</svg>
''',
    ),

    // ==================== SPACE (5) ====================
    ColoringPageMeta(
      id: 'space_planet',
      version: 1,
      title: 'Ringed Planet',
      theme: ColoringThemeId.space,
      minAge: 3,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="cosmos" x="24" y="24" width="552" height="552" rx="24" />
    <circle id="planet" cx="300" cy="300" r="125" />
    <ellipse id="ring" cx="300" cy="315" rx="225" ry="48" />
    <circle id="moon" cx="120" cy="130" r="36" />
    <polygon id="star_1" points="480,95 495,130 530,130 502,152 512,185 480,165 448,185 458,152 430,130 465,130" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <circle cx="300" cy="300" r="125" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="300" cy="315" rx="225" ry="48" stroke="#1E293B" stroke-width="7" />
    <circle cx="120" cy="130" r="36" stroke="#1E293B" stroke-width="6" />
    <polygon points="480,95 495,130 530,130 502,152 512,185 480,165 448,185 458,152 430,130 465,130" stroke="#1E293B" stroke-width="6" />
  </g>
</svg>
''',
    ),
    ColoringPageMeta(
      id: 'space_moon',
      version: 1,
      title: 'Moon & Stars',
      theme: ColoringThemeId.space,
      minAge: 3,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="sky" x="24" y="24" width="552" height="552" rx="24" />
    <path id="moon" d="M 320 110 A 170 170 0 1 0 320 470 A 130 155 0 1 1 320 110 Z" />
    <polygon id="star_big" points="420,160 440,210 495,210 450,242 468,295 420,262 372,295 390,242 345,210 400,210" />
    <circle id="star_dot_1" cx="440" cy="390" r="24" />
    <circle id="star_dot_2" cx="135" cy="135" r="20" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <path d="M 320 110 A 170 170 0 1 0 320 470 A 130 155 0 1 1 320 110 Z" stroke="#1E293B" stroke-width="7" />
    <polygon points="420,160 440,210 495,210 450,242 468,295 420,262 372,295 390,242 345,210 400,210" stroke="#1E293B" stroke-width="6" />
    <circle cx="440" cy="390" r="24" stroke="#1E293B" stroke-width="6" />
    <circle cx="135" cy="135" r="20" stroke="#1E293B" stroke-width="6" />
  </g>
</svg>
''',
    ),
    ColoringPageMeta(
      id: 'space_alien',
      version: 1,
      title: 'Friendly Alien',
      theme: ColoringThemeId.space,
      minAge: 3,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="bg" x="24" y="24" width="552" height="552" rx="24" />
    <ellipse id="ufo_dome" cx="300" cy="245" rx="115" ry="110" />
    <ellipse id="ufo_body" cx="300" cy="315" rx="215" ry="58" />
    <circle id="alien_head" cx="300" cy="235" r="64" />
    <circle id="light_1" cx="170" cy="315" r="18" />
    <circle id="light_2" cx="300" cy="325" r="18" />
    <circle id="light_3" cx="430" cy="315" r="18" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <ellipse cx="300" cy="245" rx="115" ry="110" stroke="#1E293B" stroke-width="7" />
    <circle cx="300" cy="235" r="64" stroke="#1E293B" stroke-width="6" />
    <circle cx="275" cy="225" r="9" stroke="#1E293B" stroke-width="5" />
    <circle cx="325" cy="225" r="9" stroke="#1E293B" stroke-width="5" />
    <path d="M 280 258 Q 300 274 320 258" stroke="#1E293B" stroke-width="5" />
    <ellipse cx="300" cy="315" rx="215" ry="58" stroke="#1E293B" stroke-width="7" />
    <circle cx="170" cy="315" r="18" stroke="#1E293B" stroke-width="5" />
    <circle cx="300" cy="325" r="18" stroke="#1E293B" stroke-width="5" />
    <circle cx="430" cy="315" r="18" stroke="#1E293B" stroke-width="5" />
  </g>
</svg>
''',
    ),
    ColoringPageMeta(
      id: 'space_astronaut',
      version: 1,
      title: 'Astronaut Helmet',
      theme: ColoringThemeId.space,
      minAge: 3,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="bg" x="24" y="24" width="552" height="552" rx="24" />
    <rect id="suit" x="155" y="380" width="290" height="150" rx="40" />
    <rect id="chest_panel" x="235" y="425" width="130" height="75" rx="16" />
    <circle id="helmet" cx="300" cy="245" r="145" />
    <ellipse id="visor" cx="300" cy="250" rx="102" ry="82" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <rect x="155" y="380" width="290" height="150" rx="40" stroke="#1E293B" stroke-width="7" />
    <rect x="235" y="425" width="130" height="75" rx="16" stroke="#1E293B" stroke-width="6" />
    <circle cx="300" cy="245" r="145" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="300" cy="250" rx="102" ry="82" stroke="#1E293B" stroke-width="7" />
  </g>
</svg>
''',
    ),
    ColoringPageMeta(
      id: 'space_station',
      version: 1,
      title: 'Space Station',
      theme: ColoringThemeId.space,
      minAge: 4,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="bg" x="24" y="24" width="552" height="552" rx="24" />
    <rect id="solar_left" x="65" y="185" width="115" height="230" rx="14" />
    <rect id="solar_right" x="420" y="185" width="115" height="230" rx="14" />
    <rect id="beam" x="180" y="275" width="240" height="50" />
    <circle id="hub" cx="300" cy="300" r="82" />
    <circle id="window" cx="300" cy="300" r="36" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <rect x="65" y="185" width="115" height="230" rx="14" stroke="#1E293B" stroke-width="7" />
    <rect x="420" y="185" width="115" height="230" rx="14" stroke="#1E293B" stroke-width="7" />
    <rect x="180" y="275" width="240" height="50" stroke="#1E293B" stroke-width="7" />
    <circle cx="300" cy="300" r="82" stroke="#1E293B" stroke-width="7" />
    <circle cx="300" cy="300" r="36" stroke="#1E293B" stroke-width="6" />
  </g>
</svg>
''',
    ),

    // ==================== NATURE (5) ====================
    ColoringPageMeta(
      id: 'nature_flower',
      version: 1,
      title: 'Sunny Flower',
      theme: ColoringThemeId.nature,
      minAge: 3,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="bg" x="24" y="24" width="552" height="552" rx="24" />
    <rect id="stem" x="284" y="270" width="32" height="250" rx="12" />
    <ellipse id="leaf_left" cx="220" cy="405" rx="68" ry="32" />
    <ellipse id="leaf_right" cx="380" cy="435" rx="68" ry="32" />
    <circle id="petal_1" cx="300" cy="125" r="56" />
    <circle id="petal_2" cx="400" cy="195" r="56" />
    <circle id="petal_3" cx="365" cy="305" r="56" />
    <circle id="petal_4" cx="235" cy="305" r="56" />
    <circle id="petal_5" cx="200" cy="195" r="56" />
    <circle id="center" cx="300" cy="225" r="64" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <rect x="284" y="270" width="32" height="250" rx="12" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="220" cy="405" rx="68" ry="32" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="380" cy="435" rx="68" ry="32" stroke="#1E293B" stroke-width="7" />
    <circle cx="300" cy="125" r="56" stroke="#1E293B" stroke-width="7" />
    <circle cx="400" cy="195" r="56" stroke="#1E293B" stroke-width="7" />
    <circle cx="365" cy="305" r="56" stroke="#1E293B" stroke-width="7" />
    <circle cx="235" cy="305" r="56" stroke="#1E293B" stroke-width="7" />
    <circle cx="200" cy="195" r="56" stroke="#1E293B" stroke-width="7" />
    <circle cx="300" cy="225" r="64" stroke="#1E293B" stroke-width="7" />
    <circle cx="278" cy="212" r="7" stroke="#1E293B" stroke-width="5" />
    <circle cx="322" cy="212" r="7" stroke="#1E293B" stroke-width="5" />
    <path d="M 278 242 Q 300 262 322 242" stroke="#1E293B" stroke-width="6" />
  </g>
</svg>
''',
    ),
    ColoringPageMeta(
      id: 'nature_butterfly',
      version: 1,
      title: 'Butterfly',
      theme: ColoringThemeId.nature,
      minAge: 3,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="bg" x="24" y="24" width="552" height="552" rx="24" />
    <ellipse id="wing_tl" cx="195" cy="225" rx="105" ry="90" />
    <ellipse id="wing_tr" cx="405" cy="225" rx="105" ry="90" />
    <ellipse id="wing_bl" cx="215" cy="380" rx="85" ry="75" />
    <ellipse id="wing_br" cx="385" cy="380" rx="85" ry="75" />
    <circle id="spot_l" cx="185" cy="215" r="34" />
    <circle id="spot_r" cx="415" cy="215" r="34" />
    <rect id="body" x="280" y="165" width="40" height="270" rx="20" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <ellipse cx="195" cy="225" rx="105" ry="90" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="405" cy="225" rx="105" ry="90" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="215" cy="380" rx="85" ry="75" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="385" cy="380" rx="85" ry="75" stroke="#1E293B" stroke-width="7" />
    <circle cx="185" cy="215" r="34" stroke="#1E293B" stroke-width="5" />
    <circle cx="415" cy="215" r="34" stroke="#1E293B" stroke-width="5" />
    <rect x="280" y="165" width="40" height="270" rx="20" stroke="#1E293B" stroke-width="7" />
    <path d="M 290 165 Q 255 110 230 115" stroke="#1E293B" stroke-width="6" />
    <path d="M 310 165 Q 345 110 370 115" stroke="#1E293B" stroke-width="6" />
  </g>
</svg>
''',
    ),
    ColoringPageMeta(
      id: 'nature_mushroom',
      version: 1,
      title: 'Mushroom House',
      theme: ColoringThemeId.nature,
      minAge: 3,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="bg" x="24" y="24" width="552" height="552" rx="24" />
    <rect id="stem" x="195" y="300" width="210" height="210" rx="24" />
    <rect id="door" x="260" y="375" width="80" height="135" rx="36" />
    <path id="cap" d="M 100 315 Q 100 110 300 110 Q 500 110 500 315 Z" />
    <circle id="dot_1" cx="215" cy="200" r="30" />
    <circle id="dot_2" cx="340" cy="175" r="24" />
    <circle id="dot_3" cx="405" cy="250" r="28" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <rect x="195" y="300" width="210" height="210" rx="24" stroke="#1E293B" stroke-width="7" />
    <rect x="260" y="375" width="80" height="135" rx="36" stroke="#1E293B" stroke-width="6" />
    <path d="M 100 315 Q 100 110 300 110 Q 500 110 500 315 Z" stroke="#1E293B" stroke-width="7" />
    <circle cx="215" cy="200" r="30" stroke="#1E293B" stroke-width="5" />
    <circle cx="340" cy="175" r="24" stroke="#1E293B" stroke-width="5" />
    <circle cx="405" cy="250" r="28" stroke="#1E293B" stroke-width="5" />
  </g>
</svg>
''',
    ),
    ColoringPageMeta(
      id: 'nature_rainbow',
      version: 1,
      title: 'Rainbow & Clouds',
      theme: ColoringThemeId.nature,
      minAge: 3,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="sky" x="24" y="24" width="552" height="552" rx="24" />
    <path id="band_1" d="M 85 410 A 215 215 0 0 1 515 410 L 470 410 A 170 170 0 0 0 130 410 Z" />
    <path id="band_2" d="M 130 410 A 170 170 0 0 1 470 410 L 425 410 A 125 125 0 0 0 175 410 Z" />
    <path id="band_3" d="M 175 410 A 125 125 0 0 1 425 410 L 380 410 A 80 80 0 0 0 220 410 Z" />
    <ellipse id="cloud_left" cx="145" cy="430" rx="85" ry="52" />
    <ellipse id="cloud_right" cx="455" cy="430" rx="85" ry="52" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <path d="M 85 410 A 215 215 0 0 1 515 410 L 470 410 A 170 170 0 0 0 130 410 Z" stroke="#1E293B" stroke-width="7" />
    <path d="M 130 410 A 170 170 0 0 1 470 410 L 425 410 A 125 125 0 0 0 175 410 Z" stroke="#1E293B" stroke-width="7" />
    <path d="M 175 410 A 125 125 0 0 1 425 410 L 380 410 A 80 80 0 0 0 220 410 Z" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="145" cy="430" rx="85" ry="52" stroke="#1E293B" stroke-width="7" />
    <ellipse cx="455" cy="430" rx="85" ry="52" stroke="#1E293B" stroke-width="7" />
  </g>
</svg>
''',
    ),
    ColoringPageMeta(
      id: 'nature_tree',
      version: 1,
      title: 'Happy Tree',
      theme: ColoringThemeId.nature,
      minAge: 3,
      svgData: '''
<svg viewBox="0 0 600 600" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="sky" x="24" y="24" width="552" height="440" rx="20" />
    <rect id="grass" x="24" y="450" width="552" height="126" rx="20" />
    <rect id="trunk" x="255" y="300" width="90" height="175" rx="18" />
    <circle id="canopy_left" cx="215" cy="245" r="95" />
    <circle id="canopy_right" cx="385" cy="245" r="95" />
    <circle id="canopy_top" cx="300" cy="175" r="105" />
    <circle id="apple_1" cx="235" cy="215" r="22" />
    <circle id="apple_2" cx="355" cy="235" r="22" />
  </g>
  <g id="outlines">
    <rect x="24" y="24" width="552" height="552" rx="24" stroke="#1E293B" stroke-width="6" />
    <line x1="24" y1="450" x2="576" y2="450" stroke="#1E293B" stroke-width="6" />
    <rect x="255" y="300" width="90" height="175" rx="18" stroke="#1E293B" stroke-width="7" />
    <circle cx="215" cy="245" r="95" stroke="#1E293B" stroke-width="7" />
    <circle cx="385" cy="245" r="95" stroke="#1E293B" stroke-width="7" />
    <circle cx="300" cy="175" r="105" stroke="#1E293B" stroke-width="7" />
    <circle cx="235" cy="215" r="22" stroke="#1E293B" stroke-width="5" />
    <circle cx="355" cy="235" r="22" stroke="#1E293B" stroke-width="5" />
  </g>
</svg>
''',
    ),
  ];
}
