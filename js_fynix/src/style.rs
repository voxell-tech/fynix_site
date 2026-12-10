//! Bevy Fynix's `Style` (its style.rs), on this backend.

use fynix::{Condition, Curve, Cx};

use crate::backend::{Hovered, Pressed, Web};
use crate::elements::{Color, Frame, Label, Tone};

type Step<T> = Box<dyn FnOnce(&mut Cx<'_, Web, T>) + Send + Sync>;

/// A chain of rules for a view built under the theme `T`, applied
/// with [`bundle`](Self::bundle).
#[must_use]
pub struct Style<T> {
    steps: Vec<Step<T>>,
}

/// An empty style under the theme `T`.
pub fn style<T: 'static>() -> Style<T> {
    Style { steps: Vec::new() }
}

impl<T: 'static> Default for Style<T> {
    fn default() -> Self {
        style()
    }
}

impl<T: 'static> Style<T> {
    fn step(
        mut self,
        step: impl FnOnce(&mut Cx<'_, Web, T>) + Send + Sync + 'static,
    ) -> Self {
        self.steps.push(Box::new(step));
        self
    }

    /// This, with the root frame restyled by `rule`.
    pub fn frame(
        self,
        rule: impl Fn(Frame, &T) -> Frame + Send + Sync + 'static,
    ) -> Self {
        self.step(|cx| cx.root(|cx| cx.set::<Frame>(rule)))
    }

    /// This, with the root frame filled with the colour `colour`
    /// reads from the theme.
    pub fn fill(
        self,
        colour: impl Fn(&T) -> Color + Send + Sync + 'static,
    ) -> Self {
        self.frame(move |frame, theme| frame.fill(colour(theme)))
    }

    /// This, with every [`Label`] restyled by `rule`.
    pub fn label(
        self,
        rule: impl Fn(Label, &T) -> Label + Send + Sync + 'static,
    ) -> Self {
        self.step(|cx| cx.set::<Label>(rule))
    }

    /// This, with every [`Label`] drawn in `tone`.
    pub fn tone(self, tone: Tone) -> Self {
        self.label(move |label, _| label.tone(tone))
    }

    /// This, with what `look` gives a style holding while the root
    /// node has the component `S`.
    pub fn when<S: Condition<Web>>(
        self,
        look: impl FnOnce(Self) -> Self,
    ) -> Self {
        let inner = look(style());
        self.step(|cx| {
            cx.when::<S>(|cx| inner.apply(cx));
        })
    }

    /// This, with `look` holding while the pointer is over the view.
    pub fn hovered(self, look: impl FnOnce(Self) -> Self) -> Self {
        self.when::<Hovered>(look)
    }

    /// This, with `look` holding while a pointer button is down on
    /// the view. Write it after [`hovered`](Self::hovered).
    pub fn pressed(self, look: impl FnOnce(Self) -> Self) -> Self {
        self.when::<Pressed>(look)
    }

    /// This, with every element in the view travelling to new values
    /// over the curve `pick` takes from the theme, such as
    /// `T::interact`.
    pub fn transition(self, pick: fn(&T) -> Curve) -> Self {
        self.step(move |cx| cx.transition(pick))
    }

    /// Sets the rules of this style in `cx`.
    pub fn apply(self, cx: &mut Cx<'_, Web, T>) {
        for step in self.steps {
            step(cx);
        }
    }

    /// This, as a bundle for `rules`.
    pub fn bundle(
        self,
    ) -> impl FnOnce(&mut Cx<'_, Web, T>) + Send + Sync + 'static
    {
        move |cx: &mut Cx<'_, Web, T>| self.apply(cx)
    }
}
