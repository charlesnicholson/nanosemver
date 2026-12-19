-- nanosemver's toolchain manifest, and envy's root marker. The unit tests need
-- doctest.h. `make size` needs the Arm GNU toolchain, and `make bench-cm` that and uv,
-- which provisions the Python and packages its emulator needs. `make npm-check` needs
-- Node.js and npm's semver. Nothing else fetches any of them. The cache lives under
-- build/ with everything else this repo generates; `make clean` spares it, `rm -rf
-- build` does not.

-- @envy schema "1"
-- @envy version "0.9.1"
-- @envy sha256sums "1d02da4d793c1e0da1acd19dff75123d6ae107f8b7872f0e2453d72dee0eca27"
-- @envy bin "bin"
-- @envy cache-local "build/envy-cache"
-- @envy deploy "true"
-- @envy platforms "all"
-- @envy root "true"

BUNDLES = {
  ["envy"] = {
    identity = "envy.package-specs@r10",
    source = "https://github.com/envy-package-manager/package-specs.git",
    ref = "baff2f5ab12a4d2bb20c2365a5ad370c3a0eedd5",
  },
}

PACKAGES = {
  { spec = "envy.doctest-cpp@r0", bundle = "envy", options = { version = "2.5.3" } },

  -- Cortex-M code size and instruction counts, fetched by the bin/ wrappers on first
  -- use. Not in the envy bundle; the spec is nanocobs's.
  { spec = "local.armgcc@r0",
    source = "envy/local.armgcc.lua",
    options = { version = "15.2.rel1" } },

  -- Runs bench/cm/cmcount.py, whose pinned dependencies it fetches into its own cache.
  { spec = "envy.uv@r3", bundle = "envy", options = { version = "0.13.1" } },

  -- Node.js and npm's semver package, for `make npm-check`. Not in the envy bundle.
  { spec = "local.node@r0", source = "envy/local.node.lua" },
}
