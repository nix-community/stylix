{
  mkTarget,
  lib,
  options,
  pkgs,
  ...
}:
mkTarget {
  config = lib.optionals (options.programs ? omp) [
    ({ colors }: {
      programs.omp.settings.theme = {
        dark = "stylix";
        light = "stylix";
      };

      home.file.".omp/agent/themes/stylix.json".source =
        pkgs.writeText "omp-stylix.json"
          (
            builtins.toJSON {
              name = "stylix";
              colors = with colors.withHashtag; {
                accent = base0D;
                border = base03;
                borderAccent = base0D;
                borderMuted = base02;
                success = base0B;
                error = base08;
                warning = base0A;
                muted = base04;
                dim = base03;
                text = base05;
                thinkingText = base04;
                selectedBg = base02;
                userMessageBg = base01;
                userMessageText = base05;
                customMessageBg = base01;
                customMessageText = base05;
                customMessageLabel = base0E;
                toolPendingBg = base01;
                toolSuccessBg = base01;
                toolErrorBg = base01;
                toolTitle = base05;
                toolOutput = base05;
                mdHeading = base0D;
                mdLink = base0D;
                mdLinkUrl = base04;
                mdCode = base0B;
                mdCodeBlock = base05;
                mdCodeBlockBorder = base03;
                mdQuote = base04;
                mdQuoteBorder = base03;
                mdHr = base03;
                mdListBullet = base0D;
                toolDiffAdded = base0B;
                toolDiffRemoved = base08;
                toolDiffContext = base04;
                syntaxComment = base03;
                syntaxKeyword = base0E;
                syntaxFunction = base0D;
                syntaxVariable = base05;
                syntaxString = base0B;
                syntaxNumber = base09;
                syntaxType = base0A;
                syntaxOperator = base0C;
                syntaxPunctuation = base05;
                thinkingOff = base03;
                thinkingMinimal = base04;
                thinkingLow = base0D;
                thinkingMedium = base0C;
                thinkingHigh = base0E;
                thinkingXhigh = base09;
                thinkingMax = base08;
                bashMode = base0C;
                pythonMode = base0E;
                statusLineBg = base00;
                statusLineSep = base03;
                statusLineModel = base0E;
                statusLinePath = base0D;
                statusLineGitClean = base0B;
                statusLineGitDirty = base0A;
                statusLineContext = base0C;
                statusLineSpend = base0C;
                statusLineStaged = base0B;
                statusLineDirty = base0A;
                statusLineUntracked = base08;
                statusLineOutput = base05;
                statusLineCost = base09;
                statusLineSubagents = base0E;
              };
            }
          );
    })
  ];
}
