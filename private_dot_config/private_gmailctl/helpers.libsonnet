// Custom helpers for gmailctl configuration using native v1alpha3 filter operators.

local lib = import 'gmailctl.libsonnet';

// ---------------------------------------------------------------------------
// Actions
// ---------------------------------------------------------------------------

local skipInboxActions = {
  archive: true,
  labels: ['Skipped inbox'],
};

// ---------------------------------------------------------------------------
// Filter builders
// ---------------------------------------------------------------------------

local fromAny(senders) = {
  or: [{ from: s } for s in senders],
};

local toAny(recipients) = {
  or: [{ to: r } for r in recipients],
};

local subjectAny(subjects) = {
  or: [{ subject: s } for s in subjects],
};

local subjectHasAll(parts) = {
  and: [{ subject: p } for p in parts],
};

local hasAny(terms) = {
  or: [{ has: t } for t in terms],
};

local hasAll(terms) = {
  and: [{ has: t } for t in terms],
};

local listAny(lists) = {
  or: [{ list: l } for l in lists],
};

local groupList(name) = {
  list: name + '.googlegroups.com',
};

local toOrDeliveredTo(addrs) =
  local items = if std.isArray(addrs) then addrs else [addrs];
  { or: [{ to: a } for a in items] + [{ deliveredto: a } for a in items] };

local helpCommunity(community) = {
  and: [
    { from: 'help-communities@google.com' },
    if std.isArray(community) then subjectAny(community) else { subject: community },
  ],
};

// ---------------------------------------------------------------------------
// Rule builders
// ---------------------------------------------------------------------------

local labelOnly(label, filter) = {
  filter: filter,
  actions: { labels: [label] },
};

local labelWith(label, actions, filter) = {
  filter: filter,
  actions: actions + {
    labels: [label] + std.get(actions, 'labels', []),
  },
};

local labelAndCategorize(label, category, filter) =
  labelWith(label, { category: category }, filter);

local skipOnly(filter) = {
  filter: filter,
  actions: skipInboxActions,
};

local listsForDomain(domain, names) = [
  labelOnly('Lists/' + name, { list: name + '.' + domain })
  for name in names
];

local groupLists(names) = [
  labelOnly('Lists/' + name, groupList(name))
  for name in names
];

// ---------------------------------------------------------------------------
// Label builder
// ---------------------------------------------------------------------------

// Combines labels automatically derived from `rules` (including parent labels)
// with manual/legacy `extraLabels`, then attaches colors from `labelColors`.
local buildLabels(rules, extraLabels, labelColors) =
  local ruleLabelNames = [l.name for l in lib.rulesLabels(rules)];
  local allNames = std.uniq(std.sort(ruleLabelNames + extraLabels));
  local unknownColored = std.setDiff(std.set(std.objectFields(labelColors)), allNames);
  assert std.length(unknownColored) == 0 : 'Unknown labels in labelColors: ' + std.join(', ', unknownColored);
  [
    { name: name } + (if std.objectHas(labelColors, name) then { color: labelColors[name] } else {})
    for name in allNames
  ];

{
  skipInboxActions:: skipInboxActions,
  fromAny:: fromAny,
  toAny:: toAny,
  subjectAny:: subjectAny,
  subjectHasAll:: subjectHasAll,
  hasAny:: hasAny,
  hasAll:: hasAll,
  listAny:: listAny,
  groupList:: groupList,
  toOrDeliveredTo:: toOrDeliveredTo,
  helpCommunity:: helpCommunity,
  labelOnly:: labelOnly,
  labelWith:: labelWith,
  labelAndCategorize:: labelAndCategorize,
  skipOnly:: skipOnly,
  listsForDomain:: listsForDomain,
  groupLists:: groupLists,
  buildLabels:: buildLabels,
}
