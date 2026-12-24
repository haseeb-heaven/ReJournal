//! RattleCraft design tokens: neutral gray palettes, one accent, thin lines.
//!
//! Colors, type sizes and component dimensions live here so the interface uses
//! the same surface hierarchy as RattleCraft: stage, chrome, panel, raised,
//! control, and one accent for selection, focus, and switches. The main action
//! button is light-on-dark (or dark-on-light), never the accent color.

use egui::{Color32, CornerRadius, Stroke};

const fn rgb(r: u8, g: u8, b: u8) -> Color32 {
    Color32::from_rgb(r, g, b)
}

const fn rgba(r: u8, g: u8, b: u8, a: u8) -> Color32 {
    Color32::from_rgba_unmultiplied_const(r, g, b, a)
}

const fn white(a: u8) -> Color32 {
    rgba(255, 255, 255, a)
}

const fn black(a: u8) -> Color32 {
    rgba(0, 0, 0, a)
}

/// Logical grid sizes from the RattleCraft design system.
pub mod size {
    pub const TITLE_H: f32 = 40.0;
    pub const TABS_H: f32 = 32.0;
    pub const STATUS_H: f32 = 24.0;
    pub const DOCK_W: f32 = 288.0;
    pub const PAD: f32 = 12.0;
    pub const FIELD_H: f32 = 24.0;
    pub const BUTTON_H: f32 = 28.0;
    pub const MENU_ROW_H: f32 = 26.0;
    pub const ROW_H: f32 = 56.0;
    pub const R_FIELD: f32 = 5.0;
    pub const R_BUTTON: f32 = 6.0;
    pub const R_POPOVER: f32 = 9.0;
    pub const R_DIALOG: f32 = 12.0;
}

/// The colors of one palette. The names say where each color is used.
#[derive(Debug, Clone, Copy)]
pub struct Palette {
    pub dark: bool,
    /// Area around the document.
    pub stage: Color32,
    /// Bars and rails.
    pub chrome: Color32,
    /// Dock and lists.
    pub panel: Color32,
    /// Popovers, dialogs and raised cards.
    pub raised: Color32,
    /// Fields and secondary buttons.
    pub control: Color32,
    pub control_hover: Color32,
    /// Transparent layers over chrome, panel and raised.
    pub hover: Color32,
    pub press: Color32,
    pub selection: Color32,
    pub line: Color32,
    pub line_strong: Color32,
    pub text: Color32,
    pub text2: Color32,
    pub text3: Color32,
    pub accent: Color32,
    pub accent_hover: Color32,
    /// Accent for text and icons on a panel.
    pub accent_text: Color32,
    pub on_accent: Color32,
    pub danger: Color32,
    pub ok: Color32,
    /// The one main button of a view.
    pub primary: Color32,
    pub primary_hover: Color32,
    pub on_primary: Color32,
    pub knob: Color32,
    pub track: Color32,
    pub shadow: Color32,
    /// Dim layer behind a modal dialog.
    pub scrim: Color32,
}

pub const DARK: Palette = Palette {
    dark: true,
    stage: rgb(0x15, 0x15, 0x15),
    chrome: rgb(0x1c, 0x1c, 0x1c),
    panel: rgb(0x21, 0x21, 0x21),
    raised: rgb(0x28, 0x28, 0x28),
    control: rgb(0x2c, 0x2c, 0x2c),
    control_hover: rgb(0x35, 0x35, 0x35),
    hover: white(14),
    press: white(23),
    selection: rgba(91, 141, 239, 51),
    line: white(18),
    line_strong: white(31),
    text: rgb(0xec, 0xec, 0xec),
    text2: rgb(0xb4, 0xb4, 0xb4),
    text3: rgb(0x94, 0x94, 0x94),
    accent: rgb(0x5b, 0x8d, 0xef),
    accent_hover: rgb(0x6d, 0x9a, 0xf2),
    accent_text: rgb(0x8f, 0xb2, 0xf8),
    on_accent: rgb(0x0d, 0x14, 0x24),
    danger: rgb(0xe8, 0x7f, 0x7a),
    ok: rgb(0x6c, 0xc4, 0x95),
    primary: rgb(0xec, 0xec, 0xec),
    primary_hover: rgb(0xff, 0xff, 0xff),
    on_primary: rgb(0x16, 0x16, 0x16),
    knob: rgb(0xf2, 0xf2, 0xf2),
    track: rgb(0x3b, 0x3b, 0x3b),
    shadow: black(115),
    scrim: black(107),
};

pub const MEDIUM: Palette = Palette {
    dark: true,
    stage: rgb(0x28, 0x28, 0x28),
    chrome: rgb(0x36, 0x36, 0x36),
    panel: rgb(0x3c, 0x3c, 0x3c),
    raised: rgb(0x44, 0x44, 0x44),
    control: rgb(0x49, 0x49, 0x49),
    control_hover: rgb(0x53, 0x53, 0x53),
    hover: white(15),
    press: white(26),
    selection: rgba(110, 158, 246, 61),
    line: white(19),
    line_strong: white(36),
    text: rgb(0xf2, 0xf2, 0xf2),
    text2: rgb(0xd6, 0xd6, 0xd6),
    text3: rgb(0xb9, 0xb9, 0xb9),
    accent: rgb(0x6e, 0x9e, 0xf6),
    accent_hover: rgb(0x83, 0xac, 0xf8),
    accent_text: rgb(0xc3, 0xd6, 0xfd),
    on_accent: rgb(0x0d, 0x14, 0x24),
    danger: rgb(0xf5, 0xa6, 0xa1),
    ok: rgb(0x86, 0xd6, 0xaa),
    primary: rgb(0xf2, 0xf2, 0xf2),
    primary_hover: rgb(0xff, 0xff, 0xff),
    on_primary: rgb(0x1c, 0x1c, 0x1c),
    knob: rgb(0xf7, 0xf7, 0xf7),
    track: rgb(0x5a, 0x5a, 0x5a),
    shadow: black(107),
    scrim: black(102),
};

pub const GRAY: Palette = Palette {
    dark: false,
    stage: rgb(0x9a, 0x9a, 0x9a),
    chrome: rgb(0xc9, 0xc9, 0xc9),
    panel: rgb(0xd2, 0xd2, 0xd2),
    raised: rgb(0xe0, 0xe0, 0xe0),
    control: rgb(0xc2, 0xc2, 0xc2),
    control_hover: rgb(0xb7, 0xb7, 0xb7),
    hover: black(13),
    press: black(26),
    selection: rgba(38, 92, 196, 43),
    line: black(28),
    line_strong: black(51),
    text: rgb(0x16, 0x16, 0x16),
    text2: rgb(0x36, 0x36, 0x36),
    text3: rgb(0x4a, 0x4a, 0x4a),
    accent: rgb(0x26, 0x5c, 0xc4),
    accent_hover: rgb(0x1f, 0x50, 0xae),
    accent_text: rgb(0x17, 0x3c, 0x84),
    on_accent: rgb(0xff, 0xff, 0xff),
    danger: rgb(0x94, 0x22, 0x1d),
    ok: rgb(0x14, 0x56, 0x36),
    primary: rgb(0x1c, 0x1c, 0x1c),
    primary_hover: rgb(0x00, 0x00, 0x00),
    on_primary: rgb(0xfa, 0xfa, 0xfa),
    knob: rgb(0xff, 0xff, 0xff),
    track: rgb(0xa6, 0xa6, 0xa6),
    shadow: black(61),
    scrim: black(66),
};

pub const LIGHT: Palette = Palette {
    dark: false,
    stage: rgb(0xd3, 0xd3, 0xd3),
    chrome: rgb(0xf3, 0xf3, 0xf3),
    panel: rgb(0xfa, 0xfa, 0xfa),
    raised: rgb(0xff, 0xff, 0xff),
    control: rgb(0xec, 0xec, 0xec),
    control_hover: rgb(0xe2, 0xe2, 0xe2),
    hover: black(11),
    press: black(20),
    selection: rgba(47, 107, 221, 33),
    line: black(23),
    line_strong: black(38),
    text: rgb(0x1a, 0x1a, 0x1a),
    text2: rgb(0x4b, 0x4b, 0x4b),
    text3: rgb(0x66, 0x66, 0x66),
    accent: rgb(0x2f, 0x6b, 0xdd),
    accent_hover: rgb(0x26, 0x5c, 0xc4),
    accent_text: rgb(0x24, 0x59, 0xbd),
    on_accent: rgb(0xff, 0xff, 0xff),
    danger: rgb(0xb8, 0x34, 0x2e),
    ok: rgb(0x22, 0x70, 0x4a),
    primary: rgb(0x1c, 0x1c, 0x1c),
    primary_hover: rgb(0x00, 0x00, 0x00),
    on_primary: rgb(0xfa, 0xfa, 0xfa),
    knob: rgb(0xff, 0xff, 0xff),
    track: rgb(0xcf, 0xcf, 0xcf),
    shadow: black(46),
    scrim: black(61),
};

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Theme {
    Dark,
    Medium,
    Gray,
    Light,
}

impl Theme {
    pub const ALL: [Self; 4] = [Self::Dark, Self::Medium, Self::Gray, Self::Light];

    pub fn from_setting(value: Option<&str>) -> Self {
        match value {
            Some("medium") => Self::Medium,
            Some("gray") => Self::Gray,
            Some("light") => Self::Light,
            Some("dark") => Self::Dark,
            _ => Self::Dark,
        }
    }

    pub fn setting_value(self) -> &'static str {
        match self {
            Self::Dark => "dark",
            Self::Medium => "medium",
            Self::Gray => "gray",
            Self::Light => "light",
        }
    }

    pub fn label(self) -> &'static str {
        match self {
            Self::Dark => "Dark",
            Self::Medium => "Medium",
            Self::Gray => "Gray",
            Self::Light => "Light",
        }
    }

    pub fn is_dark(self) -> bool {
        matches!(self, Self::Dark | Self::Medium)
    }

    pub fn palette(self) -> Palette {
        match self {
            Self::Dark => DARK,
            Self::Medium => MEDIUM,
            Self::Gray => GRAY,
            Self::Light => LIGHT,
        }
    }

    pub fn theme_preference(self) -> egui::ThemePreference {
        if self.is_dark() {
            egui::ThemePreference::Dark
        } else {
            egui::ThemePreference::Light
        }
    }

    pub fn egui_theme(self) -> egui::Theme {
        if self.is_dark() {
            egui::Theme::Dark
        } else {
            egui::Theme::Light
        }
    }

    pub fn visuals(self) -> egui::Visuals {
        let palette = self.palette();
        let mut visuals = if self.is_dark() {
            egui::Visuals::dark()
        } else {
            egui::Visuals::light()
        };

        visuals.dark_mode = self.is_dark();
        visuals.panel_fill = palette.stage;
        visuals.window_fill = palette.raised;
        visuals.extreme_bg_color = palette.control;
        visuals.text_edit_bg_color = Some(palette.control);
        visuals.faint_bg_color = palette.panel;
        visuals.code_bg_color = palette.control;
        visuals.selection.bg_fill = palette.selection;
        visuals.selection.stroke = Stroke::new(1.0, palette.accent);
        visuals.hyperlink_color = palette.accent_text;
        visuals.warn_fg_color = palette.danger;
        visuals.error_fg_color = palette.danger;
        visuals.window_stroke = Stroke::new(1.0, palette.line_strong);
        visuals.window_corner_radius = CornerRadius::same(size::R_DIALOG as u8);
        visuals.menu_corner_radius = CornerRadius::same(size::R_POPOVER as u8);

        visuals.widgets.noninteractive.fg_stroke = Stroke::new(1.0, palette.text);
        visuals.widgets.noninteractive.bg_stroke = Stroke::new(1.0, palette.line);
        visuals.widgets.noninteractive.bg_fill = palette.panel;
        visuals.widgets.noninteractive.weak_bg_fill = palette.panel;

        visuals.widgets.inactive.fg_stroke = Stroke::new(1.0, palette.text);
        visuals.widgets.inactive.bg_stroke = Stroke::new(1.0, palette.line);
        visuals.widgets.inactive.bg_fill = palette.control;
        visuals.widgets.inactive.weak_bg_fill = palette.control;

        visuals.widgets.hovered.fg_stroke = Stroke::new(1.0, palette.text);
        visuals.widgets.hovered.bg_stroke = Stroke::new(1.0, palette.line_strong);
        visuals.widgets.hovered.bg_fill = palette.control_hover;
        visuals.widgets.hovered.weak_bg_fill = palette.control_hover;

        visuals.widgets.active.fg_stroke = Stroke::new(1.0, palette.text);
        visuals.widgets.active.bg_stroke = Stroke::new(1.0, palette.accent);
        visuals.widgets.active.bg_fill = palette.selection;
        visuals.widgets.active.weak_bg_fill = palette.selection;

        visuals.widgets.open.fg_stroke = Stroke::new(1.0, palette.text);
        visuals.widgets.open.bg_stroke = Stroke::new(1.0, palette.accent);
        visuals.widgets.open.bg_fill = palette.control_hover;
        visuals.widgets.open.weak_bg_fill = palette.control_hover;

        visuals
    }
}
