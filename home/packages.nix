{
  pkgs,
  pkgs-unstable,
  antigravity,
  clinecli,
  dwsim,
  nixvim,
  terax-ai,
  ...
}:
{
  home.packages =
    # Core System Utilities (Stable)
    (with pkgs; [
      libnotify # Desktop notifications
      wiremix # PipeWire mixer
      btop # System monitor
      lm_sensors # Hardware sensors
      nvtopPackages.nvidia # GPU monitoring for btop
      bluetui # Bluetooth control
      playerctl
    ])
    ++
      # File Manager (Stable)
      (with pkgs; [
        thunar # GUI file manager with drag-and-drop
        thunar-volman # Automatic device management
        thunar-archive-plugin # Archive file support
      ])
    ++
      # CLI Tools (Stable) - themed with Catppuccin
      (with pkgs; [
        eza # Modern 'ls' replacement
        bat # Modern 'cat' with syntax highlighting
        fzf # Fuzzy finder
        zoxide # Smart 'cd' command
        gh # GitHub CLI
        yazi # File Managers
        zip # Zip zips
        unzip # Unzip zips
        gnupg
        pass
      ])
    ++
      # Fonts and Themes (Stable)
      (with pkgs; [
        nerd-fonts.jetbrains-mono # Programming font with icons
        liberation_ttf # Microsoft Fonts
        corefonts # Microsoft's TrueType core fonts for the Web
        #papirus-icon-theme # provided by Catppuccin
        libsForQt5.qtstyleplugin-kvantum # Qt theme engine for Catppuccin
        qt6Packages.qtstyleplugin-kvantum # Qt6 theme engine
      ])
    ++
      # Essential Development Tools (Unstable - Latest Features)
      (with pkgs-unstable; [
        opencode # AI coding assistant
        python3 # Python interpreter
        uv # Python tool runner (pipx alternative)
        nodejs # JavaScript runtime
        android-tools # android tools
      ])
    ++
      # Media and Screenshot Tools (Unstable)
      (with pkgs-unstable; [
        grim # Wayland screenshot tool
        slurp # Screen area selection
        wl-clipboard # Wayland clipboard
        cliphist # Clipboard history manager
        loupe # Image viewer
        mpd # Music player backend
        ncmpcpp # Music player frontend
        ani-cli # Anime player
      ])
    ++
      # Gaming (Unstable - Latest Compatibility)
      (with pkgs-unstable; [
        steam # Gaming platform
        protonup-qt # Proton version manager
        gamemode # Game performance optimization
        gamescope # Gaming compositor
        vulkan-tools # Graphics debugging tools
        prismlauncher # Minecraft launcher (maintained alternative)
        mindustry # Sandbox tower defence game
        luanti # An open-source voxel game creation platform
      ])
    ++
      # Productivity Applications (Unstable)
      (with pkgs-unstable; [
        obsidian # Note-taking and knowledge management
        newsboat # RSS feed reader
        mutt-wizard # Setup mutt
        libreoffice # Office suite
        zathura # PDF reader
        numbat # High precision scientific calculator with full support for physical units
        libqalculate # Qalculate! library and CLI
        mission-planner # ArduPilot ground station
        qgis # Free and Open Source Geographic Information System
        kdePackages.kdenlive # Free and open source video editor
        winbox4 # Graphical configuration utility for RouterOS-based devices
        openpomodoro-cli # Command-line Pomodoro tracker which uses the Open Pomodoro Format
        jetbrains.idea # Java, Kotlin, Groovy and Scala IDE from JetBrains (built from source)
      ])
    ++ [
      antigravity.packages.${pkgs.stdenv.hostPlatform.system}.default
      clinecli.packages.${pkgs.stdenv.hostPlatform.system}.default
      dwsim.packages.${pkgs.stdenv.hostPlatform.system}.default
      nixvim.packages.${pkgs.stdenv.hostPlatform.system}.default
      terax-ai.packages.${pkgs.stdenv.hostPlatform.system}.default
    ]
    ++
      # Communication (Unstable)
      (with pkgs-unstable; [
        discord # Voice and text chat
      ])
    ++
      # Audio Production Tools (Mixed)
      (with pkgs; [
        audacity # Free audio editor
        sox # Sound processing library
        alsa-utils # ALSA utilities (PipeWire compatible)
      ])
    ++ (with pkgs-unstable; [
      ffmpeg-full # Comprehensive media conversion
      mpv # Media player with codec support
      qpwgraph # Qt graph manager for PipeWire, similar to QjackCtl
    ]);
}
