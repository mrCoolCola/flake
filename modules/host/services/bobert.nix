{config, ...}:{
  services.bobert = {
    enable = true;
    qbittorrentIntegration = true;
    tokenFile = config.sops.secrets.bobert_token.path;
    users = [8946571004 7286061639 5003137199 7086304462 5287265462 1713285126 8969867378 5318227045];
    nicknames = ["Кола" "Пустота" "Ветерок" "Бертозар" "Мафий" "Сергсел" "Кот" "Мистик"];
  };
}