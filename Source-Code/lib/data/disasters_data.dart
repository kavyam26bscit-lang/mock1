import 'package:material_ui/material_ui.dart';

import '../models/disaster.dart';

const List<Disaster> disastersData = [
  Disaster(
    id: 'earthquake',
    name: 'Earthquake',
    subtitle: 'Sudden shaking of the ground caused by tectonic plate movement',
    category: DisasterCategory.geological,
    icon: Icons.waves,
    severityScale: 'Moment Magnitude Scale (Mw) / Modified Mercalli Intensity',
    summary:
        'An earthquake is the sudden release of strain energy in the Earth\'s crust, generating seismic waves that shake the ground. Earthquakes can trigger secondary hazards such as tsunamis, landslides, liquefaction, and structural fires.',
    causes: [
      'Sudden slip along tectonic plate boundaries or intraplate faults',
      'Volcanic magma movement beneath the crust',
      'Human-induced seismicity from deep mining, reservoir impoundment, or fluid injection',
    ],
    warningSigns: [
      'Foreshocks (smaller tremors preceding a major quake)',
      'Sudden ground rumbling or rolling motion',
      'Early-warning alerts from seismic monitoring networks',
    ],
    beforeSteps: [
      'Secure heavy furniture, water heaters, and appliances to wall studs.',
      'Identify safe spots in each room: under sturdy tables or against interior walls.',
      'Prepare a 72-hour emergency kit with water, food, flashlight, and first-aid supplies.',
      'Learn how to shut off gas, water, and electricity mains.',
    ],
    duringSteps: [
      'DROP to your hands and knees before shaking knocks you down.',
      'COVER your head and neck under a sturdy desk or table, away from windows.',
      'HOLD ON to your shelter until shaking stops completely.',
      'If outdoors, move to an open area away from buildings, trees, and power lines.',
    ],
    afterSteps: [
      'Expect aftershocks and be ready to Drop, Cover, and Hold On again.',
      'Check yourself and others for injuries; avoid moving seriously injured people.',
      'Inspect for gas leaks, electrical damage, and structural cracks before re-entering.',
      'Use text messages instead of voice calls to keep emergency lines open.',
    ],
    keyFacts: [
      'Around 500,000 detectable earthquakes occur globally each year; ~100,000 are felt.',
      'The 1960 Valdivia earthquake in Chile (Mw 9.5) is the strongest ever recorded.',
      'Each whole-number increase on the magnitude scale represents ~31.6x more energy released.',
    ],
    historicalEvents: [
      HistoricalEvent(
        title: 'Great East Japan Earthquake',
        year: '2011',
        location: 'Tohoku, Japan',
        impact: 'Mw 9.1 quake and tsunami; over 19,700 lives lost and major infrastructure damage.',
      ),
      HistoricalEvent(
        title: 'Valdivia Earthquake',
        year: '1960',
        location: 'Southern Chile',
        impact: 'Mw 9.5 — largest instrumentally recorded earthquake in history.',
      ),
    ],
  ),
  Disaster(
    id: 'tsunami',
    name: 'Tsunami',
    subtitle: 'Series of massive ocean waves triggered by underwater disturbances',
    category: DisasterCategory.hydrological,
    icon: Icons.tsunami,
    severityScale: 'Tsunami Intensity Scale / Wave Run-up Height (meters)',
    summary:
        'A tsunami is a series of long-wavelength ocean waves caused by the rapid displacement of a large volume of water. Unlike wind waves, tsunamis involve the entire water column and can travel across entire ocean basins at jetliner speeds.',
    causes: [
      'Undersea megathrust earthquakes displacing the seafloor',
      'Submarine landslides or coastal rockfalls into the ocean',
      'Underwater volcanic eruptions or caldera collapses',
    ],
    warningSigns: [
      'Strong or long-lasting coastal earthquake shaking',
      'Sudden, unusual recession of ocean water exposing the seafloor',
      'Loud roaring sound coming from the ocean',
      'Official tsunami warning sirens or emergency broadcasts',
    ],
    beforeSteps: [
      'Know your local tsunami evacuation zones and highest-ground routes.',
      'Practice walking evacuation routes to high ground (at least 30 m / 100 ft elevation).',
      'Keep a grab-and-go emergency bag ready near the door.',
    ],
    duringSteps: [
      'Move immediately to high ground or inland—do not wait for an official siren if you feel strong shaking.',
      'Never go to the beach to watch a receding ocean.',
      'If caught in water, grab onto a floating object and let the current carry you.',
    ],
    afterSteps: [
      'Stay on high ground until authorities declare an official all-clear; waves arrive in series hours apart.',
      'Avoid floodwaters, which may contain debris, downed power lines, and sewage.',
      'Listen to emergency radio for shelter and safe-water updates.',
    ],
    keyFacts: [
      'In deep ocean, tsunami waves can travel at 800 km/h (500 mph) with heights under 1 meter.',
      'As they reach shallow coastal waters, waves slow down and grow dramatically in height.',
      'The first wave is often not the largest; subsequent waves can arrive for hours.',
    ],
    historicalEvents: [
      HistoricalEvent(
        title: 'Indian Ocean Tsunami',
        year: '2004',
        location: 'Sumatra, Indonesia & 14 countries',
        impact: 'Triggered by a Mw 9.1–9.3 quake; over 227,000 fatalities across the Indian Ocean.',
      ),
    ],
  ),
  Disaster(
    id: 'hurricane',
    name: 'Hurricane / Cyclone',
    subtitle: 'Intense rotating tropical storm system with destructive winds and rain',
    category: DisasterCategory.meteorological,
    icon: Icons.cyclone,
    severityScale: 'Saffir-Simpson Hurricane Wind Scale (Category 1–5)',
    summary:
        'Hurricanes, typhoons, and cyclones are the same meteorological phenomenon: warm-core tropical cyclones that form over warm ocean waters. They bring extreme sustained winds, torrential rainfall, inland flooding, and life-threatening storm surges.',
    causes: [
      'Warm ocean surface temperatures (at least 26.5°C / 80°F) fueling evaporation',
      'Low vertical wind shear allowing storm structure to organize',
      'Coriolis effect providing rotational spin away from the equator',
    ],
    warningSigns: [
      'Tropical storm or hurricane watches/warnings issued 36–48 hours ahead',
      'Increasing ocean swells and falling barometric pressure',
      'Outer rainbands bringing gusty winds and squalls',
    ],
    beforeSteps: [
      'Board up windows or close storm shutters and secure outdoor furniture.',
      'Stock at least 3–7 days of drinking water, non-perishable food, and medications.',
      'Fuel vehicles and charge power banks; know your evacuation zone.',
    ],
    duringSteps: [
      'Evacuate immediately if ordered by local authorities.',
      'Stay indoors away from windows and glass doors; shelter in an interior room.',
      'Do not go outside during the calm "eye" of the storm—winds will reverse violently.',
    ],
    afterSteps: [
      'Avoid driving through flooded roads ("Turn Around, Don\'t Drown").',
      'Watch for downed power lines and never run generators indoors.',
      'Document property damage with photos for insurance before cleanup.',
    ],
    keyFacts: [
      'Storm surge—not wind—is historically the leading cause of hurricane-related fatalities.',
      'Category 5 hurricanes have sustained winds of 252 km/h (157 mph) or higher.',
    ],
    historicalEvents: [
      HistoricalEvent(
        title: 'Hurricane Katrina',
        year: '2005',
        location: 'Gulf Coast, United States',
        impact: 'Catastrophic levee failures in New Orleans; over 1,800 fatalities and \$125B+ in damage.',
      ),
    ],
  ),
  Disaster(
    id: 'wildfire',
    name: 'Wildfire',
    subtitle: 'Uncontrolled fire spreading rapidly through vegetation and wildlands',
    category: DisasterCategory.climatological,
    icon: Icons.local_fire_department,
    severityScale: 'Fire Weather Index / Acres Burned & Containment %',
    summary:
        'Wildfires are unplanned, uncontrolled fires in forests, grasslands, or brushlands. Driven by dry fuel, high temperatures, and strong winds, they can spread at astonishing speeds and create their own weather systems.',
    causes: [
      'Lightning strikes during dry thunderstorms',
      'Human activities: unattended campfires, downed power lines, or arson',
      'Prolonged drought and heatwaves drying out vegetation',
    ],
    warningSigns: [
      'Red Flag Warnings indicating extreme fire weather conditions',
      'Thick smoke plumes, falling ash, and orange-tinted skies',
      'Evacuation alerts (Ready, Set, Go)',
    ],
    beforeSteps: [
      'Create a 30-foot defensible space around your home by clearing dry brush and leaves.',
      'Clean gutters and roofs of pine needles and flammable debris.',
      'Prepare N95 masks, important documents, and a go-bag.',
    ],
    duringSteps: [
      'Evacuate immediately when advised—do not wait until flames are visible.',
      'Close all windows, vents, and doors to prevent embers from entering.',
      'Stay low under smoke where air is cleaner; test closed doors with the back of your hand before opening.',
      'If clothing catches fire: Stop, Drop, and Roll until flames are out.',
      'If trapped in a vehicle, park in an area clear of vegetation, keep windows up, and stay low.',
    ],
    afterSteps: [
      'Do not return until authorities declare the area safe.',
      'Watch for hot spots, smoldering roots, and weakened trees.',
      'Wear N95 masks and gloves when handling ash and debris.',
    ],
    keyFacts: [
      'Flying embers carried by wind can ignite homes miles ahead of the main fire front.',
      'Large wildfires can generate pyrocumulonimbus clouds that produce their own lightning.',
    ],
    historicalEvents: [
      HistoricalEvent(
        title: 'Australian Black Summer Bushfires',
        year: '2019–2020',
        location: 'Southeastern Australia',
        impact: 'Burned over 24 million hectares, destroying thousands of homes and impacting billions of animals.',
      ),
    ],
  ),
  Disaster(
    id: 'flood',
    name: 'Flood',
    subtitle: 'Overflow of water submerging normally dry land',
    category: DisasterCategory.hydrological,
    icon: Icons.flood,
    severityScale: 'Flood Stage / Return Period (e.g., 100-year flood)',
    summary:
        'Floods are the most common natural disaster worldwide. They can develop slowly over days from prolonged rainfall or strike within minutes as flash floods from intense storms, dam failures, or rapid snowmelt.',
    causes: [
      'Heavy or prolonged rainfall exceeding soil absorption capacity',
      'Rapid snowmelt or ice jams blocking river channels',
      'Storm surges, levee breaches, or dam failures',
    ],
    warningSigns: [
      'Flash Flood Warnings and rapidly rising creek or river levels',
      'Muddy, debris-filled water rushing through storm drains',
      'Intense upstream rainfall even when skies overhead are clear',
    ],
    beforeSteps: [
      'Know if your home is in a floodplain and elevate utilities above base flood level.',
      'Keep sandbags, waterproof document pouches, and emergency supplies ready.',
      'Plan multiple evacuation routes that avoid low-lying underpasses.',
    ],
    duringSteps: [
      'Move to higher ground immediately if flash flooding is possible.',
      'Never walk or drive through floodwaters—just 15 cm (6 in) of moving water can knock you down.',
      'Avoid bridges over fast-moving water.',
    ],
    afterSteps: [
      'Stay out of floodwater, which can be contaminated or hide downed power lines.',
      'Boil tap water until authorities confirm the supply is safe.',
      'Dry and disinfect flooded areas promptly to prevent mold growth.',
    ],
    keyFacts: [
      'Just 30 cm (12 inches) of rushing water can float most passenger vehicles.',
      'Flash floods are the leading cause of weather-related deaths in many countries.',
    ],
    historicalEvents: [
      HistoricalEvent(
        title: 'Pakistan Monsoon Floods',
        year: '2022',
        location: 'Pakistan',
        impact: 'Submerged one-third of the country, affecting 33 million people.',
      ),
    ],
  ),
  Disaster(
    id: 'volcano',
    name: 'Volcanic Eruption',
    subtitle: 'Ejection of magma, ash, and gases from a volcanic vent',
    category: DisasterCategory.geological,
    icon: Icons.volcano,
    severityScale: 'Volcanic Explosivity Index (VEI 0–8)',
    summary:
        'Volcanic eruptions occur when molten rock (magma), gas, and ash escape from beneath the Earth\'s crust. Hazards include lava flows, pyroclastic flows, lahars (volcanic mudflows), and widespread ashfall.',
    causes: [
      'Buoyant magma rising through cracks in the Earth\'s crust',
      'Buildup of dissolved volcanic gases increasing subsurface pressure',
      'Subduction of oceanic plates or mantle hotspots',
    ],
    warningSigns: [
      'Swarms of small earthquakes beneath the volcano',
      'Ground swelling or deformation detected by tiltmeters',
      'Increased sulfur dioxide gas emissions and steam vents',
    ],
    beforeSteps: [
      'Know local volcano hazard zones, especially lahar valleys.',
      'Stock N95 respirators, goggles, and extra air filters for vehicles and homes.',
      'Prepare an evacuation kit and plan.',
    ],
    duringSteps: [
      'Evacuate immediately if ordered—pyroclastic flows move faster than vehicles.',
      'If caught in ashfall, stay indoors, seal windows, and wear an N95 mask.',
      'Avoid driving in heavy ash, which clogs engines and reduces visibility to zero.',
    ],
    afterSteps: [
      'Clear heavy ash from roofs carefully to prevent structural collapse.',
      'Keep ash out of drains and wear eye/lung protection during cleanup.',
      'Listen for lahar warnings during subsequent rainstorms.',
    ],
    keyFacts: [
      'Volcanic ash consists of pulverized rock and glass—it is abrasive and conducts electricity when wet.',
      'Major eruptions can inject aerosols into the stratosphere, temporarily cooling global climate.',
    ],
    historicalEvents: [
      HistoricalEvent(
        title: 'Mount Tambora Eruption',
        year: '1815',
        location: 'Sumbawa, Indonesia',
        impact: 'VEI 7 eruption; caused the 1816 "Year Without a Summer" globally.',
      ),
    ],
  ),
  Disaster(
    id: 'tornado',
    name: 'Tornado',
    subtitle: 'Violently rotating column of air extending from a thunderstorm to the ground',
    category: DisasterCategory.meteorological,
    icon: Icons.tornado,
    severityScale: 'Enhanced Fujita Scale (EF0–EF5)',
    summary:
        'Tornadoes are among the most concentrated and violent atmospheric storms on Earth. Most form from supercell thunderstorms when strong wind shear creates a rotating updraft.',
    causes: [
      'Warm, moist air near the surface colliding with cool, dry air aloft',
      'Strong vertical wind shear creating horizontal rotation tilted vertically',
      'Supercell thunderstorm updrafts',
    ],
    warningSigns: [
      'Tornado Warning issued by weather radar or storm spotters',
      'Dark, greenish sky, large hail, and a rotating wall cloud',
      'Loud roar similar to a freight train',
    ],
    beforeSteps: [
      'Identify a safe room: basement, storm cellar, or interior windowless room on the lowest floor.',
      'Keep helmets, sturdy shoes, and a weather radio in your shelter.',
    ],
    duringSteps: [
      'Go immediately to your basement or interior lowest-floor room.',
      'Cover yourself with a mattress, heavy blankets, and wear a helmet.',
      'Never stay in a mobile home or try to outrun a tornado in a car.',
    ],
    afterSteps: [
      'Watch for broken glass, nails, and downed power lines.',
      'Do not enter damaged buildings until inspected.',
      'Use flashlights instead of candles due to potential gas leaks.',
    ],
    keyFacts: [
      'EF5 tornadoes can produce wind speeds exceeding 322 km/h (200 mph).',
      'Most tornadoes last only a few minutes, but violent ones can stay on the ground for over an hour.',
    ],
    historicalEvents: [
      HistoricalEvent(
        title: 'Tri-State Tornado',
        year: '1925',
        location: 'Missouri, Illinois, Indiana (USA)',
        impact: 'Longest-tracked tornado in US history (219 miles); 695 fatalities.',
      ),
    ],
  ),
  Disaster(
    id: 'drought',
    name: 'Drought',
    subtitle: 'Prolonged period of abnormally low rainfall leading to water shortages',
    category: DisasterCategory.climatological,
    icon: Icons.wb_sunny,
    severityScale: 'Palmer Drought Severity Index / US Drought Monitor (D0–D4)',
    summary:
        'Drought is a slow-onset disaster characterized by an extended deficit in precipitation. It impacts agriculture, drinking water supplies, ecosystems, and increases wildfire risk.',
    causes: [
      'Persistent high-pressure ridges blocking storm tracks',
      'El Niño / La Niña ocean-atmosphere oscillations',
      'Long-term climate warming increasing evaporation rates',
    ],
    warningSigns: [
      'Below-average seasonal rainfall and snowpack',
      'Declining reservoir, river, and groundwater levels',
      'Stressed crops and dry, cracked soil',
    ],
    beforeSteps: [
      'Install water-efficient fixtures and rainwater harvesting systems.',
      'Choose drought-tolerant native plants for landscaping.',
    ],
    duringSteps: [
      'Follow local water-use restrictions strictly.',
      'Fix household leaks promptly and reuse greywater where permitted.',
      'Prepare for heightened wildfire risk in dry conditions.',
    ],
    afterSteps: [
      'Continue water conservation habits as aquifers recover slowly.',
      'Monitor for flash flooding when heavy rain finally falls on hardened soil.',
    ],
    keyFacts: [
      'Droughts affect more people globally over time than any other natural hazard.',
    ],
    historicalEvents: [
      HistoricalEvent(
        title: 'The Dust Bowl',
        year: '1930–1936',
        location: 'North American Great Plains',
        impact: 'Severe drought and dust storms displaced hundreds of thousands of farming families.',
      ),
    ],
  ),
  Disaster(
    id: 'landslide',
    name: 'Landslide',
    subtitle: 'Downward movement of rock, soil, and debris down a slope',
    category: DisasterCategory.geological,
    icon: Icons.landscape,
    severityScale: 'Volume of Displaced Material & Velocity',
    summary:
        'Landslides, mudslides, and debris flows occur when gravity overcomes the strength of soil and rock on a slope. They can be triggered by heavy rain, earthquakes, or slope alteration.',
    causes: [
      'Intense rainfall saturating steep slopes',
      'Earthquake shaking destabilizing hillsides',
      'Wildfires destroying root systems that hold soil together',
    ],
    warningSigns: [
      'New cracks in plaster, foundations, or paved roads on slopes',
      'Tilting trees, utility poles, or retaining walls',
      'Sudden trickle or surge of muddy water from a hillside',
    ],
    beforeSteps: [
      'Avoid building on steep slopes or at the base of drainage channels.',
      'Maintain proper hillside drainage and plant deep-rooted ground cover.',
    ],
    duringSteps: [
      'Evacuate immediately if you hear rumbling or see debris moving.',
      'Move perpendicular to the path of the slide, not downhill.',
      'Curl into a tight ball and protect your head if escape is impossible.',
    ],
    afterSteps: [
      'Stay away from the slide area; secondary slides often follow.',
      'Check for broken utility lines and report them.',
    ],
    keyFacts: [
      'Debris flows can travel at speeds exceeding 55 km/h (35 mph), carrying boulders and trees.',
    ],
    historicalEvents: [
      HistoricalEvent(
        title: 'Vargas Tragedy',
        year: '1999',
        location: 'Vargas State, Venezuela',
        impact: 'Torrential rains triggered massive debris flows, killing tens of thousands.',
      ),
    ],
  ),
  Disaster(
    id: 'pandemic',
    name: 'Pandemic / Biohazard',
    subtitle: 'Global outbreak of an infectious disease across continents',
    category: DisasterCategory.biological,
    icon: Icons.coronavirus,
    severityScale: 'WHO Pandemic Phase / Case Fatality & Reproduction Number (R0)',
    summary:
        'A pandemic occurs when a new infectious pathogen—such as a virus or bacterium—emerges and spreads efficiently among humans across multiple continents, straining healthcare systems and supply chains.',
    causes: [
      'Zoonotic spillover from wildlife or livestock to humans',
      'Rapid global air travel accelerating cross-border transmission',
      'Antimicrobial resistance or novel viral mutations',
    ],
    warningSigns: [
      'Clusters of unusual respiratory or systemic illness',
      'Public health advisories from WHO or national health agencies',
    ],
    beforeSteps: [
      'Maintain a 2-week supply of essential medications, food, and hygiene items.',
      'Keep vaccinations up to date and practice regular hand hygiene.',
    ],
    duringSteps: [
      'Follow public health guidance on masking, distancing, and isolation.',
      'Rely on verified health agencies for medical information.',
      'Monitor symptoms and seek medical care early if high-risk.',
    ],
    afterSteps: [
      'Continue recommended booster vaccinations and health monitoring.',
      'Replenish household emergency supplies.',
    ],
    keyFacts: [
      'The 1918 influenza pandemic infected roughly one-third of the world\'s population.',
    ],
    historicalEvents: [
      HistoricalEvent(
        title: 'COVID-19 Pandemic',
        year: '2019–2023',
        location: 'Global',
        impact: 'Caused by SARS-CoV-2; resulted in millions of deaths and unprecedented global disruption.',
      ),
    ],
  ),
];
