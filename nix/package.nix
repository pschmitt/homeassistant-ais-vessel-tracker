{
  lib,
  buildHomeAssistantComponent,
  home-assistant,
}:
let
  manifest = lib.importJSON ../custom_components/ais_vessel_tracker/manifest.json;
  inherit (home-assistant) python3Packages;
in
buildHomeAssistantComponent {
  owner = "pschmitt";
  domain = "ais_vessel_tracker";
  inherit (manifest) version;

  src = lib.fileset.toSource {
    root = ../.;
    fileset = ../custom_components;
  };

  dependencies = [
    python3Packages.beautifulsoup4
  ];

  meta = {
    description = "Home Assistant custom component: AIS Vessel Tracker";
    homepage = "https://github.com/pschmitt/homeassistant-ais-vessel-tracker";
    changelog = "https://github.com/pschmitt/homeassistant-ais-vessel-tracker/releases";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.linux;
  };
}
