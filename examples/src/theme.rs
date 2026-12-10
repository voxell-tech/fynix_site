//! The theme the pictures are drawn with: js_fynix's Monokai, so a
//! picture and a live demo on one page match.

use core::time::Duration;

use bevy::color::Color;
use bevy_fynix::tokens::{
    Curve, MotionTokens, SpacingTokens, SurfaceTokens, TextTokens,
    Tone,
};

pub struct MyTheme;

fn hex(rgb: u32) -> Color {
    let [_, r, g, b] = rgb.to_be_bytes();
    Color::srgb_u8(r, g, b)
}

impl TextTokens for MyTheme {
    fn tone(&self, tone: Tone) -> Color {
        match tone {
            Tone::Dim | Tone::Faint | Tone::Rest => hex(0x939293),
            Tone::Accent => hex(0xfc9867),
            Tone::OnAccent | Tone::OnSolid => hex(0x19181a),
            Tone::Critical => hex(0xff6188),
            _ => hex(0xfcfcfa),
        }
    }

    fn body_size(&self) -> f32 {
        14.0
    }

    fn small_size(&self) -> f32 {
        11.0
    }
}

impl SurfaceTokens for MyTheme {
    fn fill(&self) -> Color {
        hex(0x2d2a2e)
    }

    fn hover(&self) -> Color {
        hex(0x403e41)
    }

    fn panel(&self) -> Color {
        hex(0x221f22)
    }

    fn hairline(&self) -> Color {
        hex(0x403e41)
    }

    fn accent(&self) -> Color {
        hex(0xfc9867)
    }
}

impl SpacingTokens for MyTheme {
    fn gap(&self) -> f32 {
        8.0
    }

    fn row(&self) -> f32 {
        28.0
    }

    fn radius(&self) -> f32 {
        6.0
    }
}

fn ease_out(millis: u64) -> Curve {
    Curve {
        duration: Duration::from_millis(millis),
        ease: |t| 1.0 - (1.0 - t) * (1.0 - t),
    }
}

impl MotionTokens for MyTheme {
    fn interact(&self) -> Curve {
        ease_out(160)
    }

    fn expand(&self) -> Curve {
        ease_out(260)
    }
}
