_: {
  security = {
    pam.loginLimits = [
      {
        domain = "@audio";
        item = "memlock";
        type = "-";
        value = "unlimited";
      }
      {
        domain = "@audio";
        item = "rtprio";
        type = "-";
        value = "99";
      }
      # PipeWire falls back to RTKit when it can't set its nice level to -11.
      # Its audio threads don't end up with realtime priority then.
      {
        domain = "@audio";
        item = "nice";
        type = "-";
        value = "-11";
      }
      {
        domain = "@audio";
        item = "nofile";
        type = "soft";
        value = "99999";
      }
      {
        domain = "@audio";
        item = "nofile";
        type = "hard";
        value = "99999";
      }
    ];
    rtkit.enable = true;
  };
}
