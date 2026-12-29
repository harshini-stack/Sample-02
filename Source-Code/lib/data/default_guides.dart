import '../models/diy_guide.dart';
import '../models/maintenance_record.dart';

/// Built-in offline DIY car care guides.
const List<DiyGuide> defaultDiyGuides = [
  DiyGuide(
    id: 'guide-oil-change',
    title: 'Engine Oil & Filter Change',
    category: ServiceCategory.oil,
    difficulty: 'Beginner',
    estimatedMinutes: 45,
    tools: [
      'Socket wrench & drain plug socket',
      'Oil filter wrench',
      'Drain pan',
      'Funnel',
      'Jack & jack stands (or ramps)',
      'New oil & OEM/compatible filter',
    ],
    steps: [
      'Warm the engine for 3–5 minutes, then park on level ground and engage the parking brake.',
      'Lift the front safely and support the vehicle on rated jack stands.',
      'Place the drain pan under the oil pan, remove the drain plug, and let oil drain completely.',
      'Remove the old oil filter, lubricate the new filter gasket with fresh oil, and hand-tighten.',
      'Reinstall the drain plug with a new crush washer and torque to manufacturer spec.',
      'Refill with the recommended oil grade/volume, run the engine briefly, and verify no leaks.',
    ],
    safetyTip:
        'Never work under a car supported only by a jack. Always use rated jack stands and wheel chocks.',
  ),
  DiyGuide(
    id: 'guide-tire-pressure',
    title: 'Tire Pressure & Tread Check',
    category: ServiceCategory.tires,
    difficulty: 'Easy',
    estimatedMinutes: 15,
    tools: [
      'Digital or dial tire pressure gauge',
      'Air compressor / portable inflator',
      'Tread depth gauge (or coin)',
    ],
    steps: [
      'Check pressures when tires are cold (not driven for at least 3 hours).',
      'Find the recommended PSI/kPa on the driver-side door jamb sticker.',
      'Remove valve caps and measure each tire, including the spare.',
      'Inflate or release air to match the door-jamb specification.',
      'Inspect tread depth (replace below 2/32 in / 1.6 mm) and check for uneven wear or bulges.',
    ],
    safetyTip:
        'Do not inflate to the maximum PSI printed on the tire sidewall; use the vehicle door-jamb placard.',
  ),
  DiyGuide(
    id: 'guide-air-filter',
    title: 'Engine & Cabin Air Filter Replacement',
    category: ServiceCategory.filters,
    difficulty: 'Easy',
    estimatedMinutes: 20,
    tools: [
      'Replacement engine & cabin air filters',
      'Phillips screwdriver or 8mm/10mm socket (if clamped)',
      'Microfiber cloth',
    ],
    steps: [
      'Locate the engine air filter housing under the hood and release the clips or screws.',
      'Note the orientation of the old filter, remove it, and wipe dust from the airbox.',
      'Seat the new filter cleanly and re-secure all clips.',
      'For the cabin filter, open the glovebox, release the damper/stops, and slide out the old element.',
      'Insert the new cabin filter matching the airflow arrow direction.',
    ],
    safetyTip:
        'Ensure the engine is off and cool before opening the airbox, and keep debris out of the intake.',
  ),
  DiyGuide(
    id: 'guide-brake-inspect',
    title: 'Brake Pad & Rotor Visual Inspection',
    category: ServiceCategory.brakes,
    difficulty: 'Intermediate',
    estimatedMinutes: 35,
    tools: [
      'Lug wrench & torque wrench',
      'Jack & jack stands',
      'Flashlight',
      'Brake cleaner',
    ],
    steps: [
      'Loosen lug nuts slightly while the car is on the ground, then lift and support on jack stands.',
      'Remove the wheel to inspect the brake caliper, pads, and rotor.',
      'Check remaining pad material through the caliper window (replace if under 3 mm).',
      'Inspect rotor faces for deep grooves, heat cracks, or heavy rust lip.',
      'Reinstall the wheel and torque lug nuts in a star pattern to manufacturer spec.',
    ],
    safetyTip:
        'Avoid breathing brake dust; use brake cleaner instead of compressed air.',
  ),
  DiyGuide(
    id: 'guide-battery-check',
    title: 'Battery Terminal Cleaning & Voltage Test',
    category: ServiceCategory.battery,
    difficulty: 'Easy',
    estimatedMinutes: 20,
    tools: [
      'Digital multimeter',
      '10mm wrench',
      'Wire battery terminal brush',
      'Baking soda + water solution & dielectric grease',
    ],
    steps: [
      'With the engine off, measure resting voltage: 12.6V+ indicates a full charge.',
      'Start the engine and verify charging voltage is roughly 13.8V–14.4V.',
      'If terminals are corroded, disconnect the negative (-) terminal first, then positive (+).',
      'Brush away corrosion, rinse/dry thoroughly, and apply a light coat of terminal protectant.',
      'Reconnect positive (+) first, then negative (-), and tighten snugly.',
    ],
    safetyTip:
        'Always disconnect the negative terminal first and reconnect it last to prevent short circuits.',
  ),
  DiyGuide(
    id: 'guide-wiper-blades',
    title: 'Windshield Wiper Blade Replacement',
    category: ServiceCategory.wipers,
    difficulty: 'Easy',
    estimatedMinutes: 10,
    tools: [
      'Correct-length replacement wiper blades (driver & passenger)',
      'Microfiber towel',
      'Glass cleaner',
    ],
    steps: [
      'Lift the wiper arm away from the windshield and place a towel on the glass underneath.',
      'Press the release tab on the J-hook or pin adapter and slide off the worn blade.',
      'Align the new wiper blade connector and click it firmly onto the wiper arm.',
      'Lower the arm gently back onto the glass and test with washer fluid.',
    ],
    safetyTip:
        'Never let a bare metal wiper arm snap back onto the windshield; it can crack the glass.',
  ),
  DiyGuide(
    id: 'guide-coolant-check',
    title: 'Engine Coolant Level & Top-Up Check',
    category: ServiceCategory.fluids,
    difficulty: 'Easy',
    estimatedMinutes: 15,
    tools: [
      'OEM-spec premixed 50/50 coolant',
      'Funnel',
      'Clean rag',
      'Nitrile gloves & safety glasses',
    ],
    steps: [
      'Wait until the engine is completely cool before opening the hood.',
      'Inspect the translucent coolant overflow tank between the MIN and MAX marks.',
      'Check radiator hoses for cracks, bulges, or dried coolant residue.',
      'If low, remove the reservoir cap slowly and top up to MAX with the matching coolant type.',
    ],
    safetyTip:
        'Never open a hot radiator or pressurized coolant cap; scalding steam can cause severe burns.',
  ),
  DiyGuide(
    id: 'guide-vehicle-bulbs',
    title: 'Headlight & Brake Light Bulb Replacement',
    category: ServiceCategory.bulbs,
    difficulty: 'Easy',
    estimatedMinutes: 20,
    tools: [
      'Replacement OEM bulb (check owner manual)',
      'Clean nitrile gloves',
      'Trim/clip tool or screwdriver (if housing access requires)',
    ],
    steps: [
      'Turn off all lights and wait for the old bulb to cool completely.',
      'Access the rear of the headlamp or taillight housing and unplug the wiring harness.',
      'Twist or unclip the old bulb and remove it without forcing the socket.',
      'Wearing clean gloves, seat the new bulb, reconnect the harness, and test both beams/signals.',
    ],
    safetyTip:
        'Never touch halogen bulb glass with bare fingers; skin oils create hot spots that cause early failure.',
  ),
];
