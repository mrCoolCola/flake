{...}:let
  lock-false = {
    Value = false;
    Status = "locked";
  };
  lock-true = {
    Value = true;
    Status = "locked";
  };
in {
  programs.thunderbird = {
    enable = true;
    profiles.default = {
      isDefault = true;
      settings = {
        "mail.chat.enabled" = lock-false;
        "mail.accounthub.enabled" = lock-false;
        "mail.accounthub.addressbook.enabled" = lock-false;
        "mail.accounthub.manualconfig.enabled" = lock-false;
      };
    };
  };
}