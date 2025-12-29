// Gmail label color constants and reusable label color palettes.

local color(background, text) = {
  background: background,
  text: text,
};

// All 99 official Gmail API label colors, plus 2 legacy grays (#eeeeee, #222222)
// already present on existing labels.
local hex = {
  // Grayscale
  black: '#000000',
  gray900: '#222222', // legacy
  gray800: '#434343',
  gray700: '#464646',
  gray600: '#666666',
  gray500: '#999999',
  gray400: '#c2c2c2',
  gray300: '#cccccc',
  gray200: '#e7e7e7',
  gray150: '#eeeeee', // legacy
  gray100: '#efefef',
  gray50: '#f3f3f3',
  white: '#ffffff',

  // Red & coral
  red: '#fb4c2f',
  red100: '#f6c5be',
  red200: '#efa093',
  red300: '#e66550',
  red400: '#cc3a21',
  red500: '#ac2b16',
  red600: '#822111',
  coralLight: '#f2b2a8',
  coralDark: '#8a1c0a',

  // Tangerine
  tangerineLight: '#ffc8af',
  tangerine: '#ff7537',
  tangerineDark: '#7a2e0b',

  // Orange & amber
  orange: '#ffad47',
  orange100: '#ffe6c7',
  orange200: '#ffd6a2',
  orange300: '#ffbc6b',
  orange400: '#eaa041',
  orange500: '#cf8933',
  orange600: '#a46a21',
  amberLight: '#ffdeb5',
  amber: '#ffad46',
  amberDark: '#7a4706',

  // Yellow, lemon & cream
  yellow: '#fad165',
  yellow100: '#fef1d1',
  yellow200: '#fce8b3',
  yellow300: '#fcda83',
  yellow400: '#f2c960',
  yellow500: '#d5ae49',
  yellow600: '#aa8831',
  lemonLight: '#fbe983',
  lemonDark: '#594c05',
  creamLight: '#fdedc1',
  creamDark: '#684e07',

  // Green & sage
  green: '#16a766',
  green100: '#b9e4d0',
  green200: '#89d3b2',
  green300: '#44b984',
  green400: '#149e60',
  green500: '#0b804b',
  green600: '#076239',
  sageLight: '#a2dcc1',
  sageDark: '#04502e',

  // Mint
  mint: '#43d692',
  mint100: '#c6f3de',
  mint200: '#a0eac9',
  mint300: '#68dfa9',
  mint400: '#3dc789',
  mint500: '#2a9c68',
  mint600: '#1a764d',
  mintLight: '#b3efd3',
  mintDark: '#0b4f30',

  // Cyan & teal
  cyanLight: '#98d7e4',
  teal: '#2da2bb',
  cyanDark: '#0d3b44',

  // Blue & sky
  blue: '#4a86e8',
  blue100: '#c9daf8',
  blue200: '#a4c2f4',
  blue300: '#6d9eeb',
  blue400: '#3c78d8',
  blue500: '#285bac',
  blue600: '#1c4587',
  skyLight: '#b6cff5',
  sky: '#4986e7',
  skyDark: '#0d3472',

  // Purple & lavender
  purple: '#a479e2',
  purple100: '#e4d7f5',
  purple200: '#d0bcf1',
  purple300: '#b694e8',
  purple400: '#8e63ce',
  purple500: '#653e9b',
  purple600: '#41236d',
  lavenderLight: '#e3d7ff',
  lavender: '#b99aff',
  lavenderDark: '#3d188e',

  // Pink, rose & mauve
  pink: '#f691b3',
  pink100: '#fcdee8',
  pink200: '#fbc8d9',
  pink300: '#f7a7c0',
  pink400: '#e07798',
  pink500: '#b65775',
  pink600: '#83334c',
  roseLight: '#fbd3e0',
  rose: '#f691b2',
  roseMuted: '#994a64',
  roseDark: '#711a36',
  mauveLight: '#ebdbde',
  mauve: '#cca6ac',
  mauveDark: '#662e37',
};

local palette = {
  blue: color(hex.sky, hex.white),
  cyan: color(hex.cyanLight, hex.cyanDark),
  gray: color(hex.gray150, hex.gray900),
  green: color(hex.green, hex.white),
  lavender: color(hex.lavender, hex.white),
  mauve: color(hex.mauveLight, hex.mauveDark),
  plum: color(hex.pink500, hex.pink100),
  purple: color(hex.purple, hex.white),
  red: color(hex.red, hex.white),
  skyBlue: color(hex.blue200, hex.blue600),
  teal: color(hex.teal, hex.white),
  yellow: color(hex.lemonLight, hex.lemonDark),
};

hex + {
  color:: color,
  palette:: palette,
}
