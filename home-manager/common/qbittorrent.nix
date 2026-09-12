{ inputs, lib, config, pkgs, ... }: {
  xdg.configFile."qBittorrent_i2p/qBittorrent.conf" = {
    text = ''
    [BitTorrent]
    Session\AddTrackersEnabled=true
    Session\AdditionalTrackers=http://tracker2.postman.i2p/announce.php\nhttp://opentracker.dg2.i2p/a\nhttp://opentracker.r4sas.i2p/announce\nhttp://opentracker.simp.i2p/a\nhttp://tracker.eeptorrent.i2p/a\nhttp://opentracker.fattydove.i2p/a\nhttp://opentracker-actix.i2p/announce\nhttp://opentracker.bt.i2p/a\nhttp://vern.i2p:6969/announce\nhttp://atia.i2p/announce\nhttp://sigmatracker.i2p/a\nhttp://opentracker.skank.i2p/a\nhttp://omitracker.i2p/announce\nhttp://psa.i2p/a\nhttp://tracker.nyaa2p.i2p/announce
    Session\I2P\Enabled=true
    Session\Port=11516
    Session\QueueingSystemEnabled=false
    Session\SSL\Port=55531
    Session\StartPaused=false
    Session\Interface=lo
    Session\InterfaceAddress=127.0.0.1
    Session\InterfaceName=lo
    [Core]
    AutoDeleteAddedTorrentFile=Never
    [GUI]
    DownloadTrackerFavicon=true
    Log\Enabled=false
    MainWindow\FiltersSidebarWidth=74
    Qt6\TorrentProperties\FilesListState=@ByteArray(\0\0\0\xff\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\x2X\0\0\0\x6\x1\x1\0\x1\0\0\0\0\0\0\0\0\0\0\0\0\x64\xff\xff\xff\xff\0\0\0\x81\0\0\0\0\0\0\0\x6\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\x3\xe8\0\0\0\0\x64\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\x1)
    Qt6\TorrentProperties\PeerListState=@ByteArray(\0\0\0\xff\0\0\0\0\0\0\0\x1\0\0\0\x1\0\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0\xf@@\0\0\0\x2\0\0\0\xe\0\0\0\x64\0\0\0\x6\0\0\0\x64\0\0\x5\x14\0\0\0\xf\x1\x1\0\0\0\0\0\0\0\0\0\0\0\0\0\0\x64\xff\xff\xff\xff\0\0\0\x81\0\0\0\0\0\0\0\xf\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\x3\xe8\0\xff\xff\xff\xff\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\x1)
    Qt6\TorrentProperties\TrackerListState=@ByteArray(\0\0\0\xff\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\x4L\0\0\0\v\x1\x1\0\0\0\0\0\0\0\0\0\0\0\0\0\0\x64\xff\xff\xff\xff\0\0\0\x81\0\0\0\0\0\0\0\v\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\x3\xe8\0\xff\xff\xff\xff\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\x1)
    Qt6\TransferList\HeaderState=@ByteArray(\0\0\0\xff\0\0\0\0\0\0\0\x1\0\0\0\x1\0\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0&\t\x90\xff\x7f?\0\0\0\x19\0\0\0 \0\0\0\x64\0\0\0\x19\0\0\0\x64\0\0\0\x10\0\0\0\x64\0\0\0\x1a\0\0\0\x64\0\0\0\x12\0\0\0\x64\0\0\0\x16\0\0\0\x64\0\0\0\x11\0\0\0\x64\0\0\0\0\0\0\0\x64\0\0\0\x1d\0\0\0\x64\0\0\0$\0\0\0\x64\0\0\0\x17\0\0\0\x64\0\0\0\x1b\0\0\0\x64\0\0\0\f\0\0\0\x64\0\0\0\x13\0\0\0\x64\0\0\0\"\0\0\0\x64\0\0\0\x1c\0\0\0\x64\0\0\0\x18\0\0\0\x64\0\0\0\x15\0\0\0\x64\0\0\0\x14\0\0\0\x64\0\0\0%\0\0\0\x64\0\0\0\x1e\0\0\0\x64\0\0\0#\0\0\0\x64\0\0\0\xf\0\0\0\x64\0\0\0\x3\0\0\0\x64\0\0\0!\0\0\0\x64\0\0\x5\x14\0\0\0&\x1\x1\0\0\0\0\0\0\0\0\0\0\0\0\0\0\x64\xff\xff\xff\xff\0\0\0\x81\0\0\0\0\0\0\0&\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\0\x64\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\0\0\0\0\0\x1\0\0\0\0\0\0\x3\xe8\0\0\0\0\x64\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\x1)
    StartUpWindowState=Hidden
    [LegalNotice]
    Accepted=true
    [MainWindow]
    geometry=@ByteArray(\x1\xd9\xd0\xcb\0\x3\0\0\0\0\x2\x82\0\0\0/\0\0\x4\xfd\0\0\x4\x32\0\0\x2\x85\0\0\0\x32\0\0\x4\xfa\0\0\x4/\0\0\0\0\0\0\0\0\a\x80\0\0\x2\x85\0\0\0\x32\0\0\x4\xfa\0\0\x4/)
    [Meta]
    MigrationVersion=8
    [Network]
    Proxy\AuthEnabled=false
    Proxy\HostnameLookupEnabled=true
    Proxy\IP=127.0.0.1
    Proxy\Password=
    Proxy\Port=@Variant(\0\0\0\x85\x11_)
    Proxy\Type=SOCKS5
    Proxy\Username=
    [OptionsDialog]
    HorizontalSplitterSizes=115, 638
    LastViewedPage=4
    Size=@Size(779 591)
    [Preferences]
    General\CloseToTrayNotified=true
    General\Locale=ru
    General\CloseToTray=false
    Advanced\TrayIconStyle=MonoDark
    WebUI\Address=127.0.0.1
    WebUI\Enabled=true
    WebUI\LocalHostAuth=false
    WebUI\Password_PBKDF2="@ByteArray(JXhK9WPaZ5FBUA/RxiJV9A==:76aM9LxRudxhMHSfqUVBSu65cARwxCKfqCf9H+eS3zFvN>
    WebUI\Port=1467
    [TorrentProperties]
    SplitterSizes="278,655"
    Visible=true
    '';
    force = true;
  };
  home.file.".local/share/applications/qbittorrent_i2p.desktop".text = ''
    [Desktop Entry]
    Categories=Network;FileTransfer;P2P;Qt;
    Exec=qbittorrent --configuration="i2p" %U
    GenericName=BitTorrent over I2P client
    Comment=Download and share files over BitTorrent
    Icon=qbittorrent
    MimeType=application/x-bittorrent;x-scheme-handler/magnet;
    Name=qBittorrent (I2P configurated)
    Terminal=false
    Type=Application
    StartupNotify=false
    StartupWMClass=qbittorrent
    Keywords=bittorrent;torrent;magnet;download;p2p;
    SingleMainWindow=true
  '';
}