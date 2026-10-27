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
        "calendar.week.d1mondaysoff" = lock-false;		
        "calendar.week.d2tuesdaysoff" =	lock-false;		
        "calendar.week.d3wednesdaysoff" = lock-false;		
        "calendar.week.d4thursdaysoff" = lock-false;		
        "calendar.week.d5fridaysoff" = lock-false;		
        "calendar.week.d6saturdaysoff" = lock-true;	
        "calendar.week.d0sundaysoff" = lock-true;			
        "calendar.week.start" = 1;
      };
    };
  };
}