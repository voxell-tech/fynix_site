//! Renders one snippet to a PNG, without a window:
//!
//!     docs_examples <snippet> <out.png> <width> <height> [action..]
//!
//! An action is `hover=TEXT`, `click=TEXT`, `right=TEXT` or
//! `press=TEXT`, on the label showing TEXT, done in order.
//! `scripts/build-shots.sh` renders every picture the docs use.

mod extras;
mod snippets;
mod theme;

use core::time::Duration;

use bevy::DefaultPlugins;
use bevy::app::{
    App, AppExit, PluginGroup, ScheduleRunnerPlugin, Startup, Update,
};
use bevy::asset::{AssetId, Assets, RenderAssetUsages};
use bevy::camera::{
    Camera, Camera2d, ClearColor, ImageRenderTarget, RenderTarget,
};
use bevy::color::Color;
use bevy::ecs::message::MessageWriter;
use bevy::ecs::observer::On;
use bevy::ecs::resource::Resource;
use bevy::ecs::system::{Commands, Query, Res, ResMut};
use bevy::ecs::world::World;
use bevy::image::Image;
use bevy::math::Vec2;
use bevy::picking::pointer::{
    Location, PointerAction, PointerButton, PointerId, PointerInput,
};
use bevy::render::render_resource::{
    Extent3d, TextureDimension, TextureFormat, TextureUsages,
};
use bevy::render::view::window::screenshot::{
    Screenshot, ScreenshotCaptured,
};
use bevy::text::Font;
use bevy::time::TimeUpdateStrategy;
use bevy::ui::widget::Text;
use bevy::ui::{IsDefaultUiCamera, UiGlobalTransform};
use bevy::window::{ExitCondition, WindowPlugin};
use bevy::winit::WinitPlugin;
use bevy_fynix::dock::{DockIcons, DockPlugin};
use bevy_fynix::{FynixPlugin, Theme};

use theme::MyTheme;

/// Physical pixels per logical one.
const SCALE: f32 = 2.0;
/// The page's demo box, as `.fynix-demo-shell` in tailwind.css.
const BACKGROUND: [u8; 3] = [0x19, 0x18, 0x1a];
/// Frames given to each action, and to the view before the first.
const BEAT: u32 = 40;

#[derive(Clone)]
enum Step {
    Move,
    Down(PointerButton),
    Click(PointerButton),
}

#[derive(Resource)]
struct Shot {
    name: String,
    out: String,
    size: Vec2,
    steps: Vec<(Step, String)>,
    target: RenderTarget,
    frame: u32,
}

fn main() {
    let args: Vec<String> = std::env::args().skip(1).collect();
    let [name, out, width, height, actions @ ..] = args.as_slice()
    else {
        panic!(
            "usage: docs_examples <snippet> <out> <w> <h> [action..]"
        );
    };
    let steps = actions
        .iter()
        .map(|action| {
            let (kind, text) =
                action.split_once('=').expect("kind=TEXT");
            let step = match kind {
                "hover" => Step::Move,
                "press" => Step::Down(PointerButton::Primary),
                "click" => Step::Click(PointerButton::Primary),
                "right" => Step::Click(PointerButton::Secondary),
                _ => panic!("no action {kind}"),
            };
            (step, text.to_string())
        })
        .collect();
    let size =
        Vec2::new(width.parse().unwrap(), height.parse().unwrap());
    let [r, g, b] = BACKGROUND;

    App::new()
        .add_plugins((
            DefaultPlugins
                .set(WindowPlugin {
                    primary_window: None,
                    exit_condition: ExitCondition::DontExit,
                    ..Default::default()
                })
                .disable::<WinitPlugin>(),
            ScheduleRunnerPlugin::run_loop(Duration::from_millis(16)),
            FynixPlugin::<MyTheme>::default(),
            DockPlugin::<MyTheme>::default(),
        ))
        .insert_resource(TimeUpdateStrategy::ManualDuration(
            Duration::from_secs_f64(1.0 / 60.0),
        ))
        .insert_resource(ClearColor(Color::srgb_u8(r, g, b)))
        .insert_resource(Theme(MyTheme))
        .insert_resource(DockIcons {
            close: Some(bevy_fynix::icons::CLOSE),
            add: Some(bevy_fynix::icons::PLUS),
        })
        .insert_resource(Shot {
            name: name.clone(),
            out: out.clone(),
            size,
            steps,
            target: RenderTarget::default(),
            frame: 0,
        })
        .add_systems(Startup, setup)
        .add_systems(Update, (act, capture))
        .run();
}

fn setup(world: &mut World) {
    let inter = Font::from_bytes(
        include_bytes!("../assets/Inter.ttf").to_vec(),
    );
    world
        .resource_mut::<Assets<Font>>()
        .insert(AssetId::default(), inter)
        .unwrap();

    let size = world.resource::<Shot>().size * SCALE;
    let mut image = Image::new_fill(
        Extent3d {
            width: size.x as u32,
            height: size.y as u32,
            depth_or_array_layers: 1,
        },
        TextureDimension::D2,
        &[0; 4],
        TextureFormat::Rgba8UnormSrgb,
        RenderAssetUsages::default(),
    );
    image.texture_descriptor.usage |=
        TextureUsages::RENDER_ATTACHMENT | TextureUsages::COPY_SRC;
    let image = world.resource_mut::<Assets<Image>>().add(image);
    let target = RenderTarget::Image(ImageRenderTarget {
        handle: image,
        scale_factor: SCALE,
    });
    world.spawn((
        Camera2d,
        Camera::default(),
        target.clone(),
        IsDefaultUiCamera,
    ));

    let mut shot = world.resource_mut::<Shot>();
    shot.target = target;
    let name = shot.name.clone();
    if name == "dock" {
        snippets::dock(world);
    } else {
        let (_, show) = snippets::SNIPPETS
            .iter()
            .find(|(each, _)| *each == name)
            .unwrap_or_else(|| panic!("no snippet {name}"));
        show(world);
    }
}

/// Puts the pointer on the label each step names, then presses.
fn act(
    mut shot: ResMut<Shot>,
    labels: Query<(&Text, &UiGlobalTransform)>,
    mut input: MessageWriter<PointerInput>,
) {
    shot.frame += 1;
    let (beat, at) = (shot.frame / BEAT, shot.frame % BEAT);
    let Some((step, text)) = beat
        .checked_sub(1)
        .and_then(|step| shot.steps.get(step as usize))
    else {
        return;
    };
    let (_, transform) = labels
        .iter()
        .find(|(label, _)| label.0 == *text)
        .unwrap_or_else(|| panic!("no label {text:?}"));
    let action = match (at, step) {
        (0, _) => PointerAction::Move { delta: Vec2::ONE },
        (6, Step::Down(button) | Step::Click(button)) => {
            PointerAction::Press(*button)
        }
        (10, Step::Click(button)) => PointerAction::Release(*button),
        _ => return,
    };
    input.write(PointerInput::new(
        PointerId::Mouse,
        Location {
            target: shot.target.normalize(None).unwrap(),
            position: transform.translation / SCALE,
        },
        action,
    ));
}

/// Once every step has run, takes the picture and quits.
fn capture(shot: Res<Shot>, mut commands: Commands) {
    if shot.frame != BEAT * (shot.steps.len() as u32 + 2) {
        return;
    }
    let out = shot.out.clone();
    commands.spawn(Screenshot(shot.target.clone())).observe(
        move |captured: On<ScreenshotCaptured>,
              mut commands: Commands| {
            let picture = captured
                .image
                .clone()
                .try_into_dynamic()
                .unwrap()
                .to_rgb8();
            cropped(picture).save(&out).unwrap();
            commands.write_message(AppExit::Success);
        },
    );
}

/// `picture` without the plain background around it.
fn cropped(mut picture: image::RgbImage) -> image::RgbImage {
    let (mut left, mut top) = picture.dimensions();
    let (mut right, mut bottom) = (0, 0);
    for (x, y, pixel) in picture.enumerate_pixels() {
        let plain = pixel
            .0
            .iter()
            .zip(BACKGROUND)
            .all(|(a, b)| a.abs_diff(b) <= 2);
        if !plain {
            left = left.min(x);
            top = top.min(y);
            right = right.max(x + 1);
            bottom = bottom.max(y + 1);
        }
    }
    if right <= left {
        return picture;
    }
    image::imageops::crop(
        &mut picture,
        left,
        top,
        right - left,
        bottom - top,
    )
    .to_image()
}
