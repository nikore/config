{
  config,
  inputs,
  pkgs,
  ...
}:
let
  replacePam =
    package: if config.lib ? pamShim then config.lib.pamShim.replacePam package else package;
  dmsPkgs = inputs.dms.lib.buildDmsPkgs pkgs;
  dfilesPkgs = inputs.dfiles.lib.buildDfilesPkgs pkgs;
in
{
  programs = {
    dsearch = {
      enable = true;
    };
    dux-files = {
      enable = true;
      duxQtBase.package = replacePam dfilesPkgs.dux-qt-base;
      portal = {
        enable = true; # register the dfiles backend with xdg-desktop-portal
        preferred = true; # prefer it for org.freedesktop.impl.portal.FileChooser
        desktop = "niri"; # which xdg.portal.config entry gets the preference, "common" by default
      };
    };
    dank-material-shell = {
      enable = true;
      duxQtBase.package = replacePam dmsPkgs.dux-qt-base;
      managePluginSettings = true;
      systemd = {
        enable = true;
        restartIfChanged = true;
      };
      enableSystemMonitoring = true;
      enableVPN = true;
      enableDynamicTheming = true;
      enableAudioWavelength = true;
      enableCalendarEvents = true;

      plugins = {
        mediaPlayer = {
          enable = true;
          settings = {
            preferredSource = "spotify";
          };
        };
        calculator.enable = true;
        commandRunner.enable = true;
        dockerManager.enable = true;
        emojiLauncher.enable = true;
        kubernetes.enable = true;
        nixMonitor.enable = true;
      };

      settings = {
        currentThemeName = "custom";
        currentThemeCategory = "registry";
        customThemeFile = "${config.home.homeDirectory}/.config/DankMaterialShell/themes/catppuccin/theme.json";
        registryThemeVariants = {
          catppuccin = {
            accent = "blue";
            flavor = "macchiato";
          };
        };
        matugenScheme = "scheme-tonal-spot";
        runUserMatugenTemplates = true;
        matugenTargetMonitor = "";
        popupTransparency = 1;
        dockTransparency = 1;
        widgetBackgroundColor = "sch";
        widgetColorMode = "default";
        cornerRadius = 12;
        niriLayoutGapsOverride = -1;
        niriLayoutRadiusOverride = -1;
        niriLayoutBorderSize = -1;
        hyprlandLayoutGapsOverride = -1;
        hyprlandLayoutRadiusOverride = -1;
        hyprlandLayoutBorderSize = -1;
        mangoLayoutGapsOverride = -1;
        mangoLayoutRadiusOverride = -1;
        mangoLayoutBorderSize = -1;
        use24HourClock = true;
        showSeconds = false;
        useFahrenheit = true;
        nightModeEnabled = false;
        animationSpeed = 1;
        customAnimationDuration = 500;
        wallpaperFillMode = "Fill";
        blurredWallpaperLayer = false;
        blurWallpaperOnOverview = false;
        showLauncherButton = true;
        showWorkspaceSwitcher = true;
        showFocusedWindow = true;
        showWeather = true;
        showMusic = true;
        showClipboard = true;
        showCpuUsage = true;
        showMemUsage = true;
        showCpuTemp = true;
        showGpuTemp = true;
        selectedGpuIndex = 0;
        enabledGpuPciIds = [

        ];
        showSystemTray = true;
        showClock = true;
        showNotificationButton = true;
        showBattery = true;
        showControlCenterButton = true;
        showCapsLockIndicator = true;
        controlCenterShowNetworkIcon = true;
        controlCenterShowBluetoothIcon = true;
        controlCenterShowAudioIcon = true;
        controlCenterShowAudioPercent = false;
        controlCenterShowVpnIcon = true;
        controlCenterShowBrightnessIcon = false;
        controlCenterShowBrightnessPercent = false;
        controlCenterShowMicIcon = false;
        controlCenterShowMicPercent = true;
        controlCenterShowBatteryIcon = false;
        controlCenterShowPrinterIcon = false;
        controlCenterShowScreenSharingIcon = true;
        showPrivacyButton = true;
        privacyShowMicIcon = false;
        privacyShowCameraIcon = false;
        privacyShowScreenShareIcon = false;
        controlCenterWidgets = [
          {
            enabled = true;
            id = "volumeSlider";
            width = 50;
          }
          {
            enabled = true;
            id = "brightnessSlider";
            width = 50;
          }
          {
            enabled = true;
            id = "wifi";
            width = 50;
          }
          {
            enabled = true;
            id = "bluetooth";
            width = 50;
          }
          {
            enabled = true;
            id = "audioOutput";
            width = 50;
          }
          {
            enabled = true;
            id = "audioInput";
            width = 50;
          }
          {
            enabled = true;
            id = "nightMode";
            width = 50;
          }
          {
            enabled = true;
            id = "darkMode";
            width = 50;
          }
        ];
        showWorkspaceIndex = false;
        showWorkspaceName = true;
        showWorkspacePadding = false;
        workspaceScrolling = false;
        showWorkspaceApps = true;
        maxWorkspaceIcons = 3;
        groupWorkspaceApps = true;
        workspaceFollowFocus = false;
        showOccupiedWorkspacesOnly = false;
        reverseScrolling = false;
        dwlShowAllTags = false;
        workspaceColorMode = "default";
        workspaceUnfocusedColorMode = "default";
        workspaceUrgentColorMode = "default";
        workspaceFocusedBorderEnabled = false;
        workspaceFocusedBorderColor = "primary";
        workspaceFocusedBorderThickness = 2;
        workspaceNameIcons = { };
        waveProgressEnabled = true;
        scrollTitleEnabled = true;
        audioVisualizerEnabled = true;
        audioScrollMode = "volume";
        clockCompactMode = false;
        focusedWindowCompactMode = false;
        runningAppsCompactMode = true;
        keyboardLayoutNameCompactMode = false;
        runningAppsCurrentWorkspace = false;
        runningAppsGroupByApp = false;
        appIdSubstitutions = [

        ];
        centeringMode = "index";
        clockDateFormat = "";
        lockDateFormat = "";
        mediaSize = 1;
        appLauncherViewMode = "list";
        spotlightModalViewMode = "list";
        appPickerViewMode = "grid";
        sortAppsAlphabetically = false;
        appLauncherGridColumns = 4;
        spotlightCloseNiriOverview = true;
        niriOverviewOverlayEnabled = true;
        launcherStyle = "spotlight";
        useAutoLocation = false;
        weatherEnabled = true;
        networkPreference = "auto";
        vpnLastConnected = "";
        iconTheme = "System Default";
        cursorSettings = {
          dwl = {
            cursorHideTimeout = 0;
          };
          hyprland = {
            hideOnKeyPress = false;
            hideOnTouch = false;
            inactiveTimeout = 0;
          };
          niri = {
            hideAfterInactiveMs = 0;
            hideWhenTyping = false;
          };
          size = 24;
          theme = "System Default";
        };
        launcherLogoMode = "apps";
        launcherLogoCustomPath = "";
        launcherLogoColorOverride = "";
        launcherLogoColorInvertOnMode = false;
        launcherLogoBrightness = 0.5;
        launcherLogoContrast = 1;
        launcherLogoSizeOffset = 0;
        fontFamily = "Noto Sans";
        monoFontFamily = "JetBrainsMono Nerd Font Mono";
        displayFontFamily = "Noto Sans Display";
        fontWeight = 400;
        fontScale = 1;
        notepadUseMonospace = true;
        notepadFontFamily = "";
        notepadFontSize = 14;
        notepadShowLineNumbers = false;
        notepadTransparencyOverride = -1;
        notepadLastCustomTransparency = 0.7;
        soundsEnabled = true;
        useSystemSoundTheme = false;
        soundNewNotification = true;
        soundVolumeChanged = true;
        soundPluggedIn = true;
        acMonitorTimeout = 0;
        acLockTimeout = 0;
        acSuspendTimeout = 0;
        acSuspendBehavior = 0;
        acProfileName = "";
        batteryMonitorTimeout = 0;
        batteryLockTimeout = 0;
        batterySuspendTimeout = 0;
        batterySuspendBehavior = 0;
        batteryProfileName = "";
        batteryChargeLimit = 100;
        lockBeforeSuspend = true;
        loginctlLockIntegration = true;
        fadeToLockEnabled = true;
        fadeToLockGracePeriod = 5;
        fadeToDpmsEnabled = true;
        fadeToDpmsGracePeriod = 5;
        launchPrefix = "";
        brightnessDevicePins = { };
        wifiNetworkPins = { };
        bluetoothDevicePins = { };
        audioInputDevicePins = { };
        audioOutputDevicePins = { };
        gtkThemingEnabled = false;
        qtThemingEnabled = false;
        syncModeWithPortal = true;
        terminalsAlwaysDark = false;
        runDmsMatugenTemplates = true;
        matugenTemplateGtk = true;
        matugenTemplateNiri = true;
        matugenTemplateHyprland = true;
        matugenTemplateMangowc = true;
        matugenTemplateQt5ct = true;
        matugenTemplateQt6ct = true;
        matugenTemplateFirefox = true;
        matugenTemplatePywalfox = true;
        matugenTemplateZenBrowser = true;
        matugenTemplateVesktop = true;
        matugenTemplateEquibop = true;
        matugenTemplateGhostty = true;
        matugenTemplateKitty = true;
        matugenTemplateFoot = true;
        matugenTemplateAlacritty = true;
        matugenTemplateNeovim = true;
        matugenTemplateWezterm = true;
        matugenTemplateDgop = true;
        matugenTemplateKcolorscheme = true;
        matugenTemplateVscode = true;
        showDock = false;
        dockAutoHide = false;
        dockGroupByApp = false;
        dockOpenOnOverview = false;
        dockPosition = 1;
        dockSpacing = 4;
        dockBottomGap = 0;
        dockMargin = 0;
        dockIconSize = 40;
        dockIndicatorStyle = "circle";
        dockBorderEnabled = false;
        dockBorderColor = "surfaceText";
        dockBorderOpacity = 1;
        dockBorderThickness = 1;
        dockIsolateDisplays = false;
        notificationOverlayEnabled = false;
        modalDarkenBackground = true;
        lockScreenShowPowerActions = true;
        lockScreenShowSystemIcons = true;
        lockScreenShowTime = true;
        lockScreenShowDate = true;
        lockScreenShowProfileImage = true;
        lockScreenShowPasswordField = true;
        enableFprint = true;
        maxFprintTries = 15;
        enableU2f = true;
        u2fMode = "or";
        lockPamPath = "";
        lockPamExternallyManaged = true;
        lockScreenSecurityKeyShortcutEnabled = false;
        lockScreenActiveMonitor = "all";
        lockScreenInactiveColor = "#000000";
        lockScreenNotificationMode = 0;
        hideBrightnessSlider = false;
        notificationTimeoutLow = 5000;
        notificationTimeoutNormal = 5000;
        notificationTimeoutCritical = 0;
        notificationCompactMode = false;
        notificationPopupPosition = 0;
        notificationHistoryEnabled = true;
        notificationHistoryMaxCount = 50;
        notificationHistoryMaxAgeDays = 7;
        notificationHistorySaveLow = true;
        notificationHistorySaveNormal = true;
        notificationHistorySaveCritical = true;
        osdAlwaysShowValue = false;
        osdPosition = 5;
        osdVolumeEnabled = true;
        osdMediaVolumeEnabled = true;
        osdBrightnessEnabled = true;
        osdIdleInhibitorEnabled = true;
        osdMicMuteEnabled = true;
        osdCapsLockEnabled = true;
        osdPowerProfileEnabled = true;
        osdAudioOutputEnabled = true;
        powerActionConfirm = true;
        powerActionHoldDuration = 0.5;
        powerMenuActions = [
          "reboot"
          "logout"
          "poweroff"
          "lock"
          "suspend"
          "restart"
        ];
        powerMenuDefaultAction = "logout";
        powerMenuGridLayout = false;
        customPowerActionLock = "";
        customPowerActionLogout = "";
        customPowerActionSuspend = "";
        customPowerActionHibernate = "";
        customPowerActionReboot = "";
        customPowerActionPowerOff = "";
        updaterHideWidget = false;
        updaterUseCustomCommand = false;
        updaterCustomCommand = "";
        updaterTerminalAdditionalParams = "";
        displayNameMode = "system";
        screenPreferences = {
          dock = [
            {
              model = "G274QPF E2";
              name = "DP-2";
            }
          ];
          notepad = [
            {
              model = "G274QPF E2";
              name = "DP-2";
            }
          ];
          notifications = [
            {
              model = "G274QPF E2";
              name = "DP-2";
            }
          ];
          osd = [
            {
              model = "G274QPF E2";
              name = "DP-2";
            }
          ];
          toast = [
            {
              model = "G274QPF E2";
              name = "DP-2";
            }
          ];
        };
        showOnLastDisplay = {
          dock = true;
          notifications = true;
          osd = true;
          toast = true;
        };
        niriOutputSettings = { };
        hyprlandOutputSettings = { };
        barConfigs = [
          {
            autoHide = false;
            autoHideDelay = 250;
            borderColor = "surfaceText";
            borderEnabled = false;
            borderOpacity = 1;
            borderThickness = 1;
            bottomGap = 0;
            centerWidgets = [
              "music"
              "clock"
              "weather"
            ];
            enabled = true;
            fontScale = 1;
            gothCornerRadiusOverride = false;
            gothCornerRadiusValue = 12;
            gothCornersEnabled = true;
            id = "default";
            innerPadding = 4;
            leftWidgets = [
              {
                id = "launcherButton";
                enabled = true;
              }
              {
                id = "runningApps";
                enabled = true;
              }
              {
                id = "workspaceSwitcher";
                enabled = true;
              }
              {
                id = "focusedWindow";
                enabled = true;
              }
            ];
            maximizeDetection = true;
            name = "Main Bar";
            noBackground = false;
            openOnOverview = false;
            popupGapsAuto = true;
            popupGapsManual = 4;
            position = 0;
            rightWidgets = [
              {
                id = "cpuUsage";
                enabled = true;
                minimumWidth = true;
              }
              {
                id = "memUsage";
                enabled = true;
                minimumWidth = true;
              }
              {
                id = "cpuTemp";
                enabled = true;
                minimumWidth = true;
              }
              {
                id = "gpuTemp";
                enabled = true;
                selectedGpuIndex = 0;
                pciId = "10de:2704";
              }
              {
                id = "network_speed_monitor";
                enabled = true;
              }
              {
                id = "dockerManager";
                enabled = true;
              }
              {
                id = "clipboard";
                enabled = true;
              }
              {
                id = "systemTray";
                enabled = true;
              }
              {
                id = "controlCenterButton";
                enabled = true;
              }
              {
                id = "notificationButton";
                enabled = true;
              }
              {
                id = "powerMenuButton";
                enabled = true;
              }
            ];
            screenPreferences = [
              {
                model = "G274QPF E2";
                name = "DP-2";
              }
            ];
            scrollEnabled = true;
            scrollXBehavior = "column";
            scrollYBehavior = "workspace";
            shadowColorMode = "text";
            shadowCustomColor = "#000000";
            shadowIntensity = 0;
            shadowOpacity = 60;
            showOnLastDisplay = true;
            showOnWindowsOpen = false;
            spacing = 4;
            squareCorners = false;
            transparency = 1;
            visible = true;
            widgetOutlineColor = "primary";
            widgetOutlineEnabled = false;
            widgetOutlineOpacity = 1;
            widgetOutlineThickness = 1;
            widgetTransparency = 1;
          }
        ];
        desktopClockEnabled = false;
        desktopClockStyle = "analog";
        desktopClockTransparency = 0.8;
        desktopClockColorMode = "primary";
        desktopClockCustomColor = {
          r = 1;
          g = 1;
          b = 1;
          a = 1;
          hsvHue = -1;
          hsvSaturation = 0;
          hsvValue = 1;
          hslHue = -1;
          hslSaturation = 0;
          hslLightness = 1;
          valid = true;
        };
        desktopClockShowDate = true;
        desktopClockShowAnalogNumbers = false;
        desktopClockShowAnalogSeconds = true;
        desktopClockX = -1;
        desktopClockY = -1;
        desktopClockWidth = 280;
        desktopClockHeight = 180;
        desktopClockDisplayPreferences = [ "all" ];
        systemMonitorEnabled = false;
        systemMonitorShowHeader = true;
        systemMonitorTransparency = 0.8;
        systemMonitorColorMode = "primary";
        systemMonitorCustomColor = {
          r = 1;
          g = 1;
          b = 1;
          a = 1;
          hsvHue = -1;
          hsvSaturation = 0;
          hsvValue = 1;
          hslHue = -1;
          hslSaturation = 0;
          hslLightness = 1;
          valid = true;
        };
        systemMonitorShowCpu = true;
        systemMonitorShowCpuGraph = true;
        systemMonitorShowCpuTemp = true;
        systemMonitorShowGpuTemp = false;
        systemMonitorGpuPciId = "";
        systemMonitorShowMemory = true;
        systemMonitorShowMemoryGraph = true;
        systemMonitorShowNetwork = true;
        systemMonitorShowNetworkGraph = true;
        systemMonitorShowDisk = true;
        systemMonitorShowTopProcesses = false;
        systemMonitorTopProcessCount = 3;
        systemMonitorTopProcessSortBy = "cpu";
        systemMonitorGraphInterval = 60;
        systemMonitorLayoutMode = "auto";
        systemMonitorX = -1;
        systemMonitorY = -1;
        systemMonitorWidth = 320;
        systemMonitorHeight = 480;
        systemMonitorDisplayPreferences = [ "all" ];
        systemMonitorVariants = [ ];
        desktopWidgetPositions = { };
        desktopWidgetGridSettings = { };
        desktopWidgetInstances = [ ];
        desktopWidgetGroups = [ ];
        builtInPluginSettings = {
          dms_settings_search = {
            trigger = "?";
          };
        };
        configVersion = 5;
      };

      session = {
        isLightMode = false;
        doNotDisturb = false;
        doNotDisturbUntil = 0;
        wallpaperPath = "${config.home.homeDirectory}/Pictures/Backgrounds/lost-in-space.png";
        perMonitorWallpaper = false;
        perModeWallpaper = false;
        wallpaperTransition = "fade";
        includedTransitions = [
          "fade"
          "wipe"
          "disc"
          "stripes"
          "iris bloom"
          "pixelate"
          "portal"
        ];
        wallpaperCyclingEnabled = false;
        wallpaperCyclingMode = "interval";
        wallpaperCyclingInterval = 300;
        wallpaperCyclingTime = "06:00";
        nightModeEnabled = false;
        nightModeTemperature = 4500;
        nightModeHighTemperature = 6500;
        nightModeAutoEnabled = false;
        nightModeAutoMode = "time";
        nightModeStartHour = 18;
        nightModeStartMinute = 0;
        nightModeEndHour = 6;
        nightModeEndMinute = 0;
        latitude = 0;
        longitude = 0;
        nightModeUseIPLocation = false;
        nightModeLocationProvider = "";
        themeModeAutoEnabled = false;
        themeModeAutoMode = "time";
        themeModeStartHour = 18;
        themeModeStartMinute = 0;
        themeModeEndHour = 6;
        themeModeEndMinute = 0;
        themeModeShareGammaSettings = true;
        weatherLocation = "94124, California";
        weatherCoordinates = "37.7405612,-122.3896567";
        showThirdPartyPlugins = false;
        pluginBrowserInstalledFirst = false;
        pluginBrowserSortMode = "default";
        selectedGpuIndex = 0;
        nvidiaGpuTempEnabled = true;
        nonNvidiaGpuTempEnabled = false;
        weatherHourlyDetailed = true;
        searchAppActions = true;
        lastPlayerIdentity = "Mozilla zen-twilight";
        launcherLastMode = "all";
        launcherLastFileSearchType = "all";
        appDrawerLastMode = "apps";
        niriOverviewLastMode = "apps";
        settingsSidebarExpandedIds = ",";
        settingsSidebarCollapsedIds = ",";
        configVersion = 3;
      };

      clipboardSettings = {
        maxHistory = 50;
        maxEntrySize = 5242880;
        autoClearDays = 7;
        clearAtStartup = false;
        disabled = false;
        disableHistory = false;
      };
    };
  };
}
