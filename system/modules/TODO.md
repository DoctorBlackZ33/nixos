# sysMod
## Purpose
These are general purpose nix modules to build a system. These rulse should contain everthing that requires sudo, needs to run user agnostic or contains system functionality that should not be touched by users. 

## Docs
### desktop.nix
Supports and configures basic compositors and supports: Hyprland and Niri. For that support it also configures the xdg-desktop-portal implementations. It also enables audio support via pipewire and adds basic system fonts.

### development.nix
Enables all the default packages needed to start developing and provide basic functionality

### networking.nix
Enables network manager and a basic integrated firewall as well as ssh

### nix-settings.nix
Configures nix garbage collection and store auto omptimization. It also sets some default nix settings and experimental features

### tty.nix
Adds options for time zone and locale if there ever needs to be additional implementation around this. It also adds an option to configure the greeter with current choices: greetd and SDDM

## Plan
- [ ] Add support for the [river](https://codeberg.org/river/river) compositors
- [ ] Replace the basic firewall with a more advanced firewall
- [ ] Currently cross boundary checks are handled by an enum, this means i have to import hyprland in homeMod and also set the correct enum in sysMod, this is stupid, i should have a single toggle somewhere like a feature toggle that all configuration everywhere references.
- [ ] Find a way to automatically detect the standalone application sysMod dependency problem and make it visible

For the enum check there are a few considerations to be made: first of all who sets a global toggle? user Settings maybe but then a standalone application would set this and things are in sysMod precisely because they are not user space.
This means a standalone activation could enable and install the hyprland package but could not configure pam or drivers via the sysMod. For this i could write a warning overlay in this sepearate global toggle that tells me whether a sysMod would be needed and what to configure on the host. Then again this would be manual unless there is a way to do this automatically? 
First idea for standalone sysMod problem: Just write ansible or other tool tooling that is a standalone alternative to setup things onetime? this adds overhead but could be a manageable solution for a few specific extra hosts.
