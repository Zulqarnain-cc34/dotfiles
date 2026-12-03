/* Based on config.def.h from dwm-flexipatch by Stein Bakkeby
 * (https://github.com/bakkeby/dwm-flexipatch), itself built on dwm from
 * suckless.org. MIT licensed: see LICENSE in this folder for copyright and
 * license details. */

/* Helper macros for spawning commands */
#define SHCMD(cmd) { .v = (const char*[]){ "/bin/sh", "-c", cmd, NULL } }
#define CMD(...)   { .v = (const char*[]){ __VA_ARGS__, NULL } }

/* appearance */
static const unsigned int borderpx       = 2;   /* border pixel of windows */
static const unsigned int snap           = 32;  /* snap pixel */
static const int swallowfloating         = 0;   /* 1 means swallow floating windows by default */
static const unsigned int gappih         = 2;  /* horiz inner gap between windows */
static const unsigned int gappiv         = 2;  /* vert inner gap between windows */
static const unsigned int gappoh         = 2;  /* horiz outer gap between windows and screen edge */
static const unsigned int gappov         = 2;  /* vert outer gap between windows and screen edge */
static const int smartgaps_fact          = 1;   /* gap factor when there is only one client; 0 = no gaps, 3 = 3x outer gaps */
static const int showbar                 = 1;   /* 0 means no bar */
static const int bar_height              = 35;  /* polybar's height */
static const int topbar                  = 1;   /* 0 means bottom bar */
/* Status is to be shown on: -1 (all monitors), 0 (a specific monitor by index), 'A' (active monitor) */
static const int statusmon               = 'A';
static const unsigned int systrayspacing = 2;   /* systray spacing */
/* dwmblocks prints the right-hand blocks, then this, then the left-hand ones */
static const char statussep              = ';';
static const int showsystray             = 1;   /* 0 means no systray */

/* Indicators: see patch/bar_indicators.h for options */
static int tagindicatortype              = INDICATOR_NONE;
static int tiledindicatortype            = INDICATOR_NONE;
static int floatindicatortype            = INDICATOR_TOP_LEFT_SQUARE;
static const char *fonts[]               = {
	"Iosevka Nerd Font:size=9.5",
	"Noto Sans CJK JP:size=9",
	"Noto Color Emoji:pixelsize=10",
	/* Last, so it only draws what the fonts above lack: the newer Nerd Font
	 * icons the do-not-disturb block uses, sized to match the other icons. */
	"Symbols Nerd Font:size=10",
};
static const char dmenufont[]            = "Iosevka Nerd Font:size=9.5";

static char c000000[]                    = "#000000"; // placeholder value

static char normfgcolor[]                = "#ABB2BF";
static char normbgcolor[]                = "#282C34";
static char normbordercolor[]            = "#4c566a";
static char normfloatcolor[]             = "#4c566a";

static char selfgcolor[]                 = "#282C34";
static char selbgcolor[]                 = "#61AFEF";
static char selbordercolor[]             = "#327bd1";
static char selfloatcolor[]              = "#327bd1";

static char titlenormfgcolor[]           = "#ABB2BF";
static char titlenormbgcolor[]           = "#282C34";
static char titlenormbordercolor[]       = "#4c566a";
static char titlenormfloatcolor[]        = "#4c566a";

static char titleselfgcolor[]            = "#ABB2BF";
static char titleselbgcolor[]            = "#282C34";
static char titleselbordercolor[]        = "#327bd1";
static char titleselfloatcolor[]         = "#327bd1";

static char tagsnormfgcolor[]            = "#ABB2BF";
static char tagsnormbgcolor[]            = "#282C34";
static char tagsnormbordercolor[]        = "#4c566a";
static char tagsnormfloatcolor[]         = "#4c566a";

static char tagsselfgcolor[]             = "#282C34";
static char tagsselbgcolor[]             = "#61AFEF";
static char tagsselbordercolor[]         = "#327bd1";
static char tagsselfloatcolor[]          = "#327bd1";

static char hidnormfgcolor[]             = "#4c566a";
static char hidselfgcolor[]              = "#61AFEF";
static char hidnormbgcolor[]             = "#282C34";
static char hidselbgcolor[]              = "#282C34";

static char urgfgcolor[]                 = "#282C34";
static char urgbgcolor[]                 = "#E06C75";
static char urgbordercolor[]             = "#E06C75";
static char urgfloatcolor[]              = "#E06C75";

static char ltsymbolfgcolor[]            = "#282C34";
static char ltsymbolbgcolor[]            = "#E5C07B";

static char *colors[][ColCount] = {
	/*                       fg                bg                border                float */
	[SchemeNorm]         = { normfgcolor,      normbgcolor,      normbordercolor,      normfloatcolor },
	[SchemeSel]          = { selfgcolor,       selbgcolor,       selbordercolor,       selfloatcolor },
	[SchemeTitleNorm]    = { titlenormfgcolor, titlenormbgcolor, titlenormbordercolor, titlenormfloatcolor },
	[SchemeTitleSel]     = { titleselfgcolor,  titleselbgcolor,  titleselbordercolor,  titleselfloatcolor },
	[SchemeTagsNorm]     = { tagsnormfgcolor,  tagsnormbgcolor,  tagsnormbordercolor,  tagsnormfloatcolor },
	[SchemeTagsSel]      = { tagsselfgcolor,   tagsselbgcolor,   tagsselbordercolor,   tagsselfloatcolor },
	[SchemeHidNorm]      = { hidnormfgcolor,   hidnormbgcolor,   c000000,              c000000 },
	[SchemeHidSel]       = { hidselfgcolor,    hidselbgcolor,    c000000,              c000000 },
	[SchemeUrg]          = { urgfgcolor,       urgbgcolor,       urgbordercolor,       urgfloatcolor },
	[SchemeLtSymbol]     = { ltsymbolfgcolor,  ltsymbolbgcolor,  c000000,              c000000 },
};

/* polybar's blue launcher button */
static const Launcher launchers[] = {
	/* icon to display                          command */
	{ "^b#61AFEF^^c#282C34^ \uf0c9 ^c#61AFEF^^r0,0,6,100^^f6^^d^",        SHCMD("$HOME/.config/rofi/launchers/ribbon/launcher.sh") },
};

const char *spcmd1[] = {"kitty", "--name", "spterm", NULL };
static Sp scratchpads[] = {
   /* name          cmd  */
   {"spterm",      spcmd1},
};

static char *tagicons[][NUMTAGS] =
{
	[DEFAULT_TAGS]        = { "一", "二", "三", "四", "五", "六", "七", "八", "九" },
	[ALTERNATIVE_TAGS]    = { "A", "B", "C", "D", "E", "F", "G", "H", "I" },
	[ALT_TAGS_DECORATION] = { "<1>", "<2>", "<3>", "<4>", "<5>", "<6>", "<7>", "<8>", "<9>" },
};

static const Rule rules[] = {
	/* xprop(1):
	 *	WM_CLASS(STRING) = instance, class
	 *	WM_NAME(STRING) = title
	 *	WM_WINDOW_ROLE(STRING) = role
	 *	_NET_WM_WINDOW_TYPE(ATOM) = wintype
	 */
	RULE(.wintype = WTYPE "DIALOG", .isfloating = 1)
	RULE(.wintype = WTYPE "UTILITY", .isfloating = 1)
	RULE(.wintype = WTYPE "TOOLBAR", .isfloating = 1)
	RULE(.wintype = WTYPE "SPLASH", .isfloating = 1)
	RULE(.class = "Gimp", .tags = 1 << 7, .isfloating = 1)
	RULE(.class = "Chromium", .tags = 1 << 1)
	RULE(.class = "Screenkey", .unmanaged = 1)
	/* conky is a desktop window; bspwm leaves those alone, dwm would tile it */
	RULE(.class = "Conky", .unmanaged = 2)
	RULE(.class = "kitty", .isterminal = 1)
	RULE(.title = "Event Tester", .noswallow = 1)
	RULE(.instance = "spterm", .tags = SPTAG(0), .isfloating = 1)
};

/* Two bar modules polybar has and flexipatch doesn't. */

/* Tags like polybar's: focused on blue, occupied in purple, empty plain. */
static int
draw_polybar_tags(Bar *bar, BarArg *a)
{
	static Clr *occupied;
	static char *occupiedcolors[] = { "#C678DD", "#282C34", "#4c566a" };
	unsigned int i, occ = 0, urg = 0;
	int w, x = a->x;
	char *icon;
	Client *c;
	Monitor *m = bar->mon;

	if (!occupied)
		occupied = drw_scm_create(drw, occupiedcolors, 3);
	for (c = m->clients; c; c = c->next) {
		occ |= c->tags;
		if (c->isurgent)
			urg |= c->tags;
	}
	for (i = 0; i < NUMTAGS; i++) {
		icon = tagicon(m, i);
		w = TEXTW(icon);
		if (m->tagset[m->seltags] & 1 << i)
			drw_setscheme(drw, scheme[SchemeTagsSel]);
		else if (urg & 1 << i)
			drw_setscheme(drw, scheme[SchemeUrg]);
		else if (occ & 1 << i)
			drw_setscheme(drw, occupied);
		else
			drw_setscheme(drw, scheme[SchemeTagsNorm]);
		drw_text(drw, x, a->y, w, a->h, lrpad / 2, icon, 0, False);
		x += w;
	}
	return 1;
}

#include <time.h>

/* polybar's centred clock with its red icon; a left click switches it to the
 * full date and back. Any status update redraws the bar, and the CPU block
 * updates every two seconds, so it stays current. */
static int clock_show_date;

static void
polybar_clock_text(char *buf, size_t size)
{
	time_t now = time(NULL);
	size_t n = snprintf(buf, size, "^c#E06C75^ ^d^");
	strftime(buf + n, size - n, clock_show_date ? "%A, %d %B %Y" : "%I:%M %p", localtime(&now));
}

static int
width_polybar_clock(Bar *bar, BarArg *a)
{
	char buf[64];

	polybar_clock_text(buf, sizeof(buf));
	return status2dtextlength(buf);
}

static int
draw_polybar_clock(Bar *bar, BarArg *a)
{
	char buf[64];

	polybar_clock_text(buf, sizeof(buf));
	return drawstatusbar(a, buf);
}

/* dwm has no click type for a custom module, and this bar shows no window
 * title, so the clock borrows ClkWinTitle to get its own button binding. */
static int
click_polybar_clock(Bar *bar, Arg *arg, BarArg *a)
{
	return ClkWinTitle;
}

static void
toggleclock(const Arg *arg)
{
	clock_show_date = !clock_show_date;
	drawbars();
}

/* polybar's margin between the layout box and the tags. */
static int
width_polybar_gap(Bar *bar, BarArg *a)
{
	return lrpad;
}

static int
draw_polybar_gap(Bar *bar, BarArg *a)
{
	drw_setscheme(drw, scheme[SchemeNorm]);
	drw_rect(drw, a->x, a->y, a->w, a->h, 1, 1);
	return 1;
}

/* The clock comes first so it centres on the whole bar; everything after it
 * then fills the space to its left (LEFT) or right (RIGHT_RIGHT). */
static const BarRule barrules[] = {
	/* monitor   bar    alignment               widthfunc             drawfunc              clickfunc            hoverfunc   name */
	{ -1,        0,     BAR_ALIGN_CENTER,       width_polybar_clock,  draw_polybar_clock,   click_polybar_clock, NULL,       "clock" },
	{ -1,        0,     BAR_ALIGN_LEFT,         width_launcher,       draw_launcher,        click_launcher,      NULL,       "launcher" },
	{ -1,        0,     BAR_ALIGN_LEFT,         width_ltsymbol,       draw_ltsymbol,        click_ltsymbol,      NULL,       "layout" },
	{ -1,        0,     BAR_ALIGN_LEFT,         width_polybar_gap,    draw_polybar_gap,     NULL,                NULL,       "gap" },
	{ -1,        0,     BAR_ALIGN_LEFT,         width_tags,           draw_polybar_tags,    click_tags,          hover_tags, "tags" },
	{ statusmon, 0,     BAR_ALIGN_LEFT,         width_status2d_es,    draw_status2d_es,     click_statuscmd_es,  NULL,       "status2d_es" },
	{  0,        0,     BAR_ALIGN_RIGHT_RIGHT,  width_systray,        draw_systray,         click_systray,       NULL,       "systray" },
	{ statusmon, 0,     BAR_ALIGN_RIGHT_RIGHT,  width_status2d,       draw_status2d,        click_statuscmd,     NULL,       "status2d" },
};

/* layout(s) */
static const float mfact     = 0.55; /* factor of master area size [0.05..0.95] */
static const int nmaster     = 1;    /* number of clients in master area */
static const int resizehints = 0;    /* 1 means respect size hints in tiled resizals */
static const int lockfullscreen = 1; /* 1 will force focus on the fullscreen window */
static const int refreshrate = 120;  /* refresh rate (per second) for client move/resize */

static const Layout layouts[] = {
	/* symbol     arrange function */
	{ "Tiled",    tile },    /* first entry is default */
	{ "Float",    NULL },    /* no layout function means floating behavior */
	{ "Monocle",  monocle },
};

/* key definitions */
#define MODKEY Mod4Mask
#define TAGKEYS(KEY,TAG) \
	{ MODKEY,                       KEY,      view,           {.ui = 1 << TAG} }, \
	{ MODKEY|ControlMask,           KEY,      toggleview,     {.ui = 1 << TAG} }, \
	{ MODKEY|ShiftMask,             KEY,      tag,            {.ui = 1 << TAG} }, \
	{ MODKEY|ControlMask|ShiftMask, KEY,      toggletag,      {.ui = 1 << TAG} },

/* commands */
static char dmenumon[8]; /* component of dmenucmd, manipulated in spawn() */
static const char *dmenucmd[] = {
	"dmenu_run",
	"-m", dmenumon,
	"-fn", dmenufont,
	"-nb", normbgcolor,
	"-nf", normfgcolor,
	"-sb", selbgcolor,
	"-sf", selfgcolor,
	NULL
};

/* This defines the name of the executable that handles the bar (used for signalling purposes) */
#define STATUSBAR "dwmblocks"

#include <X11/XF86keysym.h>

#define SCREENSHOT(flags) SHCMD("mkdir -p \"$HOME/Pictures/screenshots\" && maim " flags " -u \"$HOME/Pictures/screenshots/$(date +%Y%m%d-%H%M%S).png\"")

static const Key keys[] = {
	/* modifier                     key            function                argument */
	/* apps, system and media keys */
	{ MODKEY,                       XK_space,      spawn,                  SHCMD("$HOME/.config/rofi/launchers/rofi-bangs") },
	{ MODKEY,                       XK_t,          spawn,                  SHCMD("$TERMINAL") },
	{ MODKEY,                       XK_y,          spawn,                  SHCMD("$HOME/bin/bash_scripts/media/ytfzf -D") },
	{ MODKEY,                       XK_o,          spawn,                  SHCMD("$TERMINAL -e htop") },
	{ MODKEY,                       XK_w,          spawn,                  SHCMD("firefox") },
	{ MODKEY,                       XK_m,          spawn,                  SHCMD("$TERMINAL -e neomutt") },
	{ Mod1Mask,                     XK_n,          spawn,                  SHCMD("$TERMINAL -e newsboat") },
	{ MODKEY,                       XK_v,          spawn,                  SHCMD("CM_LAUNCHER=rofi clipmenu") },
	{ MODKEY,                       XK_p,          spawn,                  SHCMD("$HOME/.config/polybar/scripts/powermenu") },
	{ Mod1Mask,                     XK_l,          spawn,                  SHCMD("slock") },
	{ MODKEY|ShiftMask,             XK_n,          spawn,                  SHCMD("$HOME/bin/bash_scripts/system/dunst-dnd-toggle.sh") },
	{ ShiftMask|Mod1Mask,           XK_t,          spawn,                  SHCMD("notifytorrents") },
	{ 0,                            XK_Print,      spawn,                  SCREENSHOT("") },
	{ ShiftMask,                    XK_Print,      spawn,                  SCREENSHOT("-s") },
	{ 0,                            XF86XK_AudioRaiseVolume,  spawn,       SHCMD("$HOME/bin/bash_scripts/system/volume-osd.sh up") },
	{ 0,                            XF86XK_AudioLowerVolume,  spawn,       SHCMD("$HOME/bin/bash_scripts/system/volume-osd.sh down") },
	{ 0,                            XF86XK_AudioMute,         spawn,       SHCMD("$HOME/bin/bash_scripts/system/volume-osd.sh mute") },
	{ 0,                            XF86XK_MonBrightnessUp,   spawn,       SHCMD("$HOME/bin/bash_scripts/system/brightness-osd.sh up") },
	{ 0,                            XF86XK_MonBrightnessDown, spawn,       SHCMD("$HOME/bin/bash_scripts/system/brightness-osd.sh down") },

	/* windows and tags */
	{ MODKEY|Mod1Mask,              XK_q,          quit,                   {0} },
	{ MODKEY|Mod1Mask,              XK_r,          quit,                   {1} },
	{ MODKEY,                       XK_q,          killclient,             {0} },
	{ MODKEY|ShiftMask,             XK_q,          spawn,                  SHCMD("xdotool getactivewindow windowkill") },
	{ MODKEY,                       XK_d,          togglefloating,         {0} },
	{ MODKEY,                       XK_f,          setlayout,              {.v = &layouts[2]} },
	{ MODKEY|ShiftMask,             XK_f,          togglefullscreen,       {0} },
	{ MODKEY,                       XK_b,          togglebar,              {0} },
	{ MODKEY,                       XK_Return,     zoom,                   {0} },
	{ MODKEY,                       XK_grave,      togglescratch,          {.ui = 0 } },
	{ MODKEY,                       XK_h,          focusdir,               {.i = 0 } },
	{ MODKEY,                       XK_l,          focusdir,               {.i = 1 } },
	{ MODKEY,                       XK_k,          focusdir,               {.i = 2 } },
	{ MODKEY,                       XK_j,          focusdir,               {.i = 3 } },
	{ MODKEY|Mod1Mask,              XK_h,          setmfact,               {.f = -0.05} },
	{ MODKEY|Mod1Mask,              XK_l,          setmfact,               {.f = +0.05} },
	{ MODKEY,                       XK_Left,       moveresize,             {.v = "-20x 0y 0w 0h" } },
	{ MODKEY,                       XK_Down,       moveresize,             {.v = "0x 20y 0w 0h" } },
	{ MODKEY,                       XK_Up,         moveresize,             {.v = "0x -20y 0w 0h" } },
	{ MODKEY,                       XK_Right,      moveresize,             {.v = "20x 0y 0w 0h" } },
	{ Mod1Mask,                     XK_Tab,        swapfocus,              {.i = -1 } },
	{ Mod1Mask,                     XK_grave,      view,                   {0} },
	{ ControlMask|Mod1Mask,         XK_Left,       shiftview,              {.i = -1 } },
	{ ControlMask|Mod1Mask,         XK_Right,      shiftview,              {.i = +1 } },
	{ ControlMask|ShiftMask,        XK_Left,       shiftboth,              {.i = -1 } },
	{ ControlMask|ShiftMask,        XK_Right,      shiftboth,              {.i = +1 } },
	{ MODKEY,                       XK_comma,      focusmon,               {.i = -1 } },
	{ MODKEY,                       XK_period,     focusmon,               {.i = +1 } },
	{ MODKEY|ShiftMask,             XK_comma,      tagmon,                 {.i = -1 } },
	{ MODKEY|ShiftMask,             XK_period,     tagmon,                 {.i = +1 } },
	TAGKEYS(                        XK_1,                                  0)
	TAGKEYS(                        XK_2,                                  1)
	TAGKEYS(                        XK_3,                                  2)
	TAGKEYS(                        XK_4,                                  3)
	TAGKEYS(                        XK_5,                                  4)
	TAGKEYS(                        XK_6,                                  5)
	TAGKEYS(                        XK_7,                                  6)
	TAGKEYS(                        XK_8,                                  7)
	TAGKEYS(                        XK_9,                                  8)
};

/* button definitions */
/* click can be ClkTagBar, ClkLtSymbol, ClkStatusText, ClkWinTitle, ClkClientWin, or ClkRootWin */
static const Button buttons[] = {
	/* click                event mask           button          function        argument */
	{ ClkWinTitle,          0,                   Button1,        toggleclock,    {0} },
	{ ClkLtSymbol,          0,                   Button1,        setlayout,      {0} },
	{ ClkLtSymbol,          0,                   Button3,        setlayout,      {.v = &layouts[2]} },
	{ ClkStatusText,        0,                   Button1,        sigstatusbar,   {.i = 1 } },
	{ ClkStatusText,        0,                   Button2,        sigstatusbar,   {.i = 2 } },
	{ ClkStatusText,        0,                   Button3,        sigstatusbar,   {.i = 3 } },
	{ ClkStatusText,        0,                   Button4,        sigstatusbar,   {.i = 4 } },
	{ ClkStatusText,        0,                   Button5,        sigstatusbar,   {.i = 5 } },
	{ ClkClientWin,         MODKEY,              Button1,        movemouse,      {0} },
	{ ClkClientWin,         MODKEY,              Button2,        togglefloating, {0} },
	{ ClkClientWin,         MODKEY,              Button3,        resizemouse,    {0} },
	{ ClkTagBar,            0,                   Button1,        view,           {0} },
	{ ClkTagBar,            0,                   Button3,        toggleview,     {0} },
	{ ClkTagBar,            MODKEY,              Button1,        tag,            {0} },
	{ ClkTagBar,            MODKEY,              Button3,        toggletag,      {0} },
};

