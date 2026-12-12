# Factory Sim AI Data Center

An AI pod: 4 liquid-cooled NVIDIA GB200 NVL72 racks, CDUs, CRAHs, UPS and PUE. Data center power and cooling, where one failure shows everywhere.

This is the Fuuz package for the **AI data center (GB200 NVL72 pod)** simulator (`ai-datacenter`) of the [Factory Simulation Suite](https://github.com/Fuuz-Deployment/factory-simulation-suite):
realistic plant machines and business systems that run in Docker on your own computer. It adds to your Fuuz tenant
4 devices, 10 device subscriptions, 5 data flows and 1 screen, bound to the device gateway the suite installs and pairs as `sims-gateway`.

## Install

1. Install the simulator with the Factory Simulation Suite installer: on Windows download
   [Install-AIDataCenter.cmd](https://github.com/Fuuz-Deployment/factory-simulation-suite/releases/latest/download/Install-AIDataCenter.cmd) and double-click it, or in PowerShell
   `& ([scriptblock]::Create((irm https://github.com/Fuuz-Deployment/factory-simulation-suite/releases/latest/download/install.ps1))) -Sim ai-datacenter`. On macOS or Linux:
   `curl -fsSL https://github.com/Fuuz-Deployment/factory-simulation-suite/releases/latest/download/install.sh | bash -s -- ai-datacenter`.
2. Pair the gateway once: open http://localhost:5990, sign in with your Fuuz email, password and domain, pick your
   tenant, keep the suggested gateway user email and click **Create/Log in user**. It pairs as `sims-gateway`.
3. Install this package into the same tenant from the Fuuz Marketplace, or import
   [Plant Sim AI Data Center@1.1.3.fuuz](Plant%20Sim%20AI%20Data%20Center@1.1.3.fuuz) from this repo.
4. Give yourself the **Plant Simulators** role, then open **AI Data Center Dashboard**. The simulator's own page (from the launch panel at
   http://localhost:7990) walks through the same steps under **Connect to Fuuz**.

## What's inside

- Devices: sims: AI pod EPMS / BMS gateway (Modbus TCP), sims: AI pod Prometheus (HTTP Client), sims: AI pod ingest (HTTP Server on the gateway), sims: AI pod ingest client (posts into the HTTP Server)
- Screens: Plant Sim AI Data Center Dashboard
- Routes: AI Data Center Dashboard
- Data flows: simsAidcPoll, simsIngestHealth, simsDeviceDashboard, simsNativeSeed, simsAidcModbusLive
- Roles: Plant Simulators
- Device subscriptions: 10

Version 1.1.3. Built from [fuuz-plant-sim](https://github.com/Fuuz-Deployment/fuuz-plant-sim) and released with
Factory Simulation Suite 0.3.8. For development, demos and training, not for production use.

## The simulator's source

This repo is also the simulator itself: the source, tests and image build. See [SIMULATOR.md](SIMULATOR.md) for the
device, its protocol and how to run it. A `vX.Y.Z` tag (matching `package.json`) runs the tests, pushes
`ghcr.io/fuuz-deployment/plant-sim-ai-datacenter:X.Y.Z` and publishes the release that the Factory Simulation
Suite installs once Fuuz approves the version on the marketplace. It is built on the
[Factory Simulation Suite SDK](https://github.com/Fuuz-Deployment/factory-sim-sdk).
