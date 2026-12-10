// Mounts one of the docs' live examples, the snippet in
// examples/snippets/ named by `?name=`, which js_fynix's ExampleDemo
// builds (js_fynix/src/demos/examples.rs).
//
// The name is in the URL so that each example is a module of its own:
// a module runs once per URL.
import { mountDemo } from "/js/fynix-demo.js";

const name = new URL(import.meta.url).searchParams.get("name");
mountDemo(`#${name}-demo`, "ExampleDemo", undefined, name);
