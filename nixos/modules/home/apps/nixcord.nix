{
  lib,
  osConfig,
  ...
}: {
  config = lib.mkIf osConfig.system.chat {
    programs.nixcord = {
      enable = true;

      # -- discord client
      discord = {
        enable = true;
        vencord.enable = true;
        openASAR.enable = true;
        krisp.enable = false;

        settings = {
          hardwareAcceleration = false;
          offloadAdmControls = true;
          openH264Enabled = true;
          openasar = {
            setup = true;
            quickstart = true;
          };
        };
      };

      config = {
        useQuickCss = false;
        plugins = {
          # -- qol
          betterGifPicker.enable = true;
          betterRoleContext.enable = true;
          betterRoleDot.enable = true;
          betterSettings.enable = true;
          betterUploadButton.enable = true;
          clearUrls.enable = true;
          friendInvites.enable = true;
          fullSearchContext.enable = true;
          mutualGroupDms.enable = true;
          permissionsViewer.enable = true;
          platformIndicators.enable = true;
          relationshipNotifier = {
            enable = true;
            notices = true;
          };
          reverseImageSearch.enable = true;
          reviewDb.enable = true;
          serverInfo.enable = true;
          silentTyping.enable = true;
          validReply.enable = true;
          validUser.enable = true;

          # -- utils
          alwaysTrust.enable = true;
          copyUserUrls.enable = true;
          crashHandler.enable = true;
          customIdle = {
            enable = true;
            idleTimeout = 0.0;
          };
          directFileDownload.enable = true;
          disableCallIdle.enable = true;
          expressionManager.enable = true;
          fakeNitro.enable = true;
          newGuildSettings.enable = true;
          noTypingAnimation.enable = true;

          # -- voice
          voiceDownload.enable = true;
          voiceMessages.enable = true;
        };
      };
    };
  };
}
