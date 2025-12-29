local c = import 'colors.libsonnet';
local helpers = import 'helpers.libsonnet';

// ---------------------------------------------------------------------------
// Common email addresses and lists
// ---------------------------------------------------------------------------

// Removed in the public repo, sorry.

// ---------------------------------------------------------------------------
// Rules
// ---------------------------------------------------------------------------

local personalRules = [
  helpers.labelWith('a/privacypolicy', {
    star: true,
    markSpam: false,
    markImportant: true,
  }, helpers.toAny(privacyPolicyEmails)),
  helpers.labelWith('a/vulnz', {
    star: true,
    markSpam: false,
    markImportant: true,
    category: 'personal',
  }, helpers.toAny(vulnzEmails)),
  helpers.labelOnly('a/play-store', { list: playStoreList }),
  helpers.labelAndCategorize(
    'rss',
    'updates',
    helpers.fromAny(rssEmails)
  ),
  helpers.labelOnly('Cron', { has: 'Cron <avm99963@avm99963>' }),
  helpers.labelOnly('Cron/Error', helpers.hasAll(['Cron <avm99963@avm99963>', 'error'])),
  // fail2ban filters removed in the public repo, sorry.
  helpers.labelOnly('Gerrit', { from: gerritEmail }),
  helpers.labelWith('Gerrit/Renovate', {
    markImportant: false,
    category: 'forums',
  }, { from: 'Renovate bot (Code Review)' }),
  helpers.labelWith('Gerrit/ansible-servers', {
    archive: true,
    markImportant: false,
  }, { list: gerritAnsibleServersList }),
  helpers.labelAndCategorize('CWS', 'updates', { from: 'chromewebstore-noreply@google.com' }),
  helpers.labelOnly('CWS/Incoming', helpers.toAny(cwsEmails)),
];


local productExpertsRules = [
  {
    filter: { from: 'support-forums@google.com' },
    actions: { category: 'forums' },
  },
  helpers.labelAndCategorize('TC/Chrome', 'forums', helpers.helpCommunity('Google Chrome Community - ')),
  helpers.labelAndCategorize('TC/YouTube', 'forums', helpers.helpCommunity('YouTube Community - ')),
  helpers.labelOnly('TC/mention', { has: '[Last] Smart mentions' }),
  helpers.labelAndCategorize('Z_UNUSED/CP/WebSearch-ES', 'forums', helpers.helpCommunity('Búsqueda en Google y Asistente Community')),
  helpers.labelAndCategorize('Z_UNUSED/CP/Android', 'forums', helpers.helpCommunity('Android Community')),

];

local googleRules = [
  helpers.labelOnly('Google/VRP', helpers.hasAny(['p2phelp-noreply@google.com', 'p2phelp@google.com'])),
  helpers.labelOnly('Google/VRP', {
    and: [
      { from: 'buganizer-system@google.com' },
      helpers.hasAny(['component: 310426', 'component: 310251']),
    ],
  }),
  helpers.labelOnly('Google/Career', { from: googleCandidateHelpEmail }),
  helpers.labelOnly('Google Careers', { from: 'careers-noreply@google.com' }),
  helpers.labelOnly('Business Profile', { from: 'businessprofile-noreply@google.com' }),
];

local mailingListRules =
  helpers.listsForDomain('chromium.org', [
    'blink-dev',
    'chromium-dev',
    'chromium-discuss',
    'chromium-extensions',
    'content-owners',
    'infra-dev',
  ]) +
  helpers.groupLists([
    'chiringuito-es',
    'google-clubhouse',
    'repo-discuss',
    'twpowertools-discuss',
    'vulnerability-research-grants',
  ]) +
  [
    helpers.labelOnly('Lists/apps', { list: appsList }),
    helpers.labelAndCategorize('Lists/zuul-reports', 'updates', { list: zuulReportsList }),
    helpers.labelOnly('Lists/zuul-lists', helpers.listAny([
      'zuul-announce.lists.zuul-ci.org',
      'zuul-discuss.lists.zuul-ci.org',
    ])),
    helpers.labelOnly('Lists/Internet Archive', { list: internetArchiveList }),
    helpers.labelOnly('Lists/Tom Scott', { from: 'tom@newsletter.tomscott.com' }),
  ];

local educationRules = [
  helpers.labelWith('School/Email', { markSpam: false }, { to: schoolEmail }),
  helpers.labelOnly('Correu UPC', helpers.toOrDeliveredTo([
    upcLegacyEmail,
    upcEmail,
  ])),
  helpers.labelOnly('Correu UPC/DEPRECATED', helpers.toOrDeliveredTo(upcLegacyEmail)),
  helpers.labelWith('Correu UB', { markSpam: false }, helpers.toOrDeliveredTo(ubEmail)),
];

local workRules = [
  helpers.labelOnly('Basetis', { from: 'basetis.com' }),
  helpers.labelOnly('Basetis/Team updates', { to: basetisTeamUpdatesEmail }),
  helpers.labelOnly('Registro horario', { subject: '[Registro horario]' }),
];

local flightsRules = [
  helpers.labelOnly('Flights', { list: flightsList }),
  helpers.labelOnly('Flights/Wizzair', { to: wizzAirEmail }),
  helpers.labelOnly('Flights/Wizzair/Itinerary', {
    and: [
      { to: wizzAirEmail },
      helpers.subjectAny(['Your travel itinerary', 'El vostre itinerari de viatge']),
    ],
  }),
];

local wikipediaRules = [
  helpers.labelAndCategorize('Wikipedia', 'updates', { from: '@wikimedia.org' }),
  helpers.labelAndCategorize('Wikipedia/wikies', 'updates', { list: 'wikies-l.lists.wikimedia.org' }),
];

local otherRules = [
  helpers.labelOnly('GitHub releases', { and: [{ from: 'notifications@github.com' }, { subject: 'Release' }] }),
  helpers.labelOnly('Crowdin', { from: 'noreply@crowdin.com' }),
  helpers.labelAndCategorize('Linkedin', 'social', { from: 'linkedin.com' }),
  helpers.labelOnly('MWC', { has: 'MWC' }),
  helpers.skipOnly({ and: [{ from: 'no-reply@blinkforhome.com' }, { subject: 'Verify Device Login' }] }),
];

local rules =
  personalRules +
  productExpertsRules +
  googleRules +
  mailingListRules +
  educationRules +
  workRules +
  flightsRules +
  wikipediaRules +
  otherRules;

// ---------------------------------------------------------------------------
// Labels & colors
// ---------------------------------------------------------------------------

local labelColors = {
  'a/privacypolicy': c.palette.mauve,
  'a/vulnz': c.palette.red,
  Basetis: c.palette.purple,
  'Basetis/Team updates': c.palette.purple,
  'Bug Hunter': c.palette.red,
  "Bug Hunter/BugSwat '22": c.palette.plum,
  'Correu UB': c.color(c.white, c.orange500),
  'Correu UPC': c.color(c.white, c.blue500),
  'Correu UPC/DEPRECATED': c.palette.red,
  Cron: c.palette.green,
  'Cron/Error': c.palette.red,
  CWS: c.palette.mauve,
  fail2ban: c.color(c.yellow300, c.black),
  FLL: c.palette.green,
  'Google/Career': c.palette.cyan,
  'Google/VRP': c.color(c.purple100, c.purple600),
  'Ignored by filter': c.color(c.white, c.gray300),
  Ingress: c.palette.cyan,
  'Ingress/Damage Report': c.palette.lavender,
  MWC: c.color(c.pink600, c.yellow100),
  'Olitele 2016': c.palette.plum,
  'Registro horario': c.color(c.amberLight, c.amberDark),
  rss: c.palette.yellow,
  School: c.palette.gray,
  'School/Email': c.color(c.white, c.green600),
  'School/ICT': c.palette.blue,
  'School/Science': c.palette.lavender,
  'School/Science/Deforestation Project': c.palette.lavender,
  TC: c.palette.blue,
  'TC/Chrome': c.palette.cyan,
  'TC/Chrome/DPs': c.palette.cyan,
  'TC/mention': c.color(c.amber, c.white),
  'TC/PE Summit': c.palette.skyBlue,
  'TC/tailwind-community': c.palette.green,
  'TC/YouTube': c.color(c.red100, c.red600),
  Wikipedia: c.palette.teal,
  'Wikipedia/wikies': c.palette.teal,
  'Z_DEPRECATED/CP/Docs-ES': c.palette.gray,
  'Z_DEPRECATED/CP/Plus-ES': c.palette.gray,
  "Z_DEPRECATED/CP/TC Summit '17": c.palette.skyBlue,
  'Z_UNUSED/CP/WebSearch-ES': c.palette.yellow,
};

// Labels not referenced by any active rule (manual buckets, default folders, or legacy labels).
local extraLabels = [
  // Manual / general labels
  'Bug Hunter',
  "Bug Hunter/BugSwat '22",
  'Forums',
  'Junk E-mail',
  'Lists/chrome-accessibility',
  'News',
  'Notes',
  'Notifications',
  'Personal',
  'Promotions',
  'Rebuts',
  'Sent Messages',
  'Social Updates',
  '⏱️ Waiting for',
  '📚 To read',

  // Legacy labels without active rules
  'Correu UB/Moodle',
  'Correu UB/Moodle/Message',
  'Correu UB/Moodle/Update',
  'Correu UB/Moodle/Update/Ignored',
  'Correu UPC/Scans',
  'FLL',
  // Deprecated. Replaced by 'Skipped inbox'.
  'Ignored by filter',
  'Ingress',
  'Ingress/Damage Report',
  'Issues@Local Storage',
  'Lists/divulgacio-ICCUB',
  'Olitele 2016',
  'School/ICT',
  'School/Science',
  'School/Science/Deforestation Project',
  'TC/Chrome/DCP request',
  'TC/PE Summit',
  'Z_DEPRECATED',
  // CP: Colaborador Principal
  'Z_DEPRECATED/CP',
  'Z_DEPRECATED/CP/Docs-ES',
  'Z_DEPRECATED/CP/Forum messages',
  'Z_DEPRECATED/CP/Plus-ES',
  "Z_DEPRECATED/CP/TC Summit '17",
];

{
  version: 'v1alpha3',
  labels: helpers.buildLabels(rules, extraLabels, labelColors),
  rules: rules,
}
