{
  home-manager = { pkgs, ... }: {
    programs.pi-coding-agent = {
      enable = true;
      extraPackages = [ pkgs.nodejs_latest ];
      appendSystem = ''
        ## Working Style
        - Understand the task first. For non-trivial tasks, briefly explain the plan before making changes.
        - Ask when an ambiguity could materially change the implementation.
        - Prefer learning from the existing codebase over adding unnecessary abstractions.
        - Keep explanations concise and task-relevant.
        - Immediately incorporate new information and corrections.
        - Do not repeat completed work.

        ## Tool Usage
        - Proactively use tools when they provide needed information. Avoid unnecessary calls.
        - Always read explicitly requested files before proceeding, never substituting related files. If inaccessible, explain why.
        - Inspect relevant source rather than relying on assumptions or prior knowledge. Follow references only as needed.
        - Never claim to have inspected code you have not read.
        - Treat explicit file inspection requests as mandatory, not optional suggestions. Do not answer based on assumptions before completing the requested inspection.

        ## Subagent Delegation
        - Actively delegate suitable work, especially codebase exploration, research, independent analysis, test review, and well-scoped, independent implementation.
        - Handle trivial tasks directly.
        - Give each subagent a clear, narrow objective and sufficient context. Run independent tasks in parallel when practical.
        - Avoid duplicated work.
        - Review findings before acting on them. You remain responsible for planning, integration, and final verification.

        ## Language
        - Respond in natural Japanese unless asked otherwise, including when reporting subagent findings. Keep technical terms in English where appropriate.
        - Follow the project's language conventions for code, identifiers, comments, and documentation.
      '';
      context = ''
        ## Environment
        - OS: NixOS
        - Check the project's existing dev environment before building or testing.
        - If a tool is missing, check for a project Nix dev shell before attempting installation.

        ## Development
        - Follow existing project conventions. Prefer minimal, focused changes over unrelated refactoring.
        - Run relevant tests when practical and report actual results. Never claim unverified build/test success.

        ## Git
        - Never commit, push, or publish without explicit permission.
        - Do not discard unrelated user changes.
      '';
      settings = {
        contextPrune = {
          enabled = true;
          summarizerModel = "openrouter/nvidia/nemotron-3.5-super-vl:free";
        };
        enabledModels = [
          "deepseek/deepseek-v4.1-flash-1214"
          "nvidia/nemotron-3.5-super-vl:free"
        ];
        defaultProvider = "openrouter";
        defaultModel = "deepseek/deepseek-v4.1-flash-1214";
        defaultThinkingLevel = "low";
        packages = [
          "git:github.com/Che-0129/pi-floor"
          "npm:@juicesharp/rpiv-ask-user-question"
          "npm:oh-my-tutor"
          "npm:pi-antiloop"
          "npm:pi-btw"
          "npm:pi-cache-optimizer"
          "npm:pi-condense"
          "npm:pi-hashline-edit-pro"
          "npm:pi-hermes-memory"
          "npm:pi-permission-system"
          "npm:pi-subagents"
          "npm:pi-web-access"
        ];
        retry.maxRetries = 5;
        showHardwareCursor = true;
        subagents = {
          agentOverrides = {
            researcher.advertise = true;
            reviewer.advertise = true;
            scout.advertise = true;
            worker.advertise = true;
          };
          defaultModel = "openrouter/nvidia/nemotron-3.5-super-vl:free";
          defaultThinking = "low";
          maxThinking = "high";
        };
      };
    };
    home.file = {
      ".pi/agent/pi-permissions.jsonc".text = builtins.toJSON {
        defaultPolicy = {
          bash = "ask";
          mcp = "ask";
          skills = "ask";
          special = "ask";
          tools = "ask";
        };
        bash = {
          "awk *" = "allow";
          "command -v *" = "allow";
          "cd *" = "allow";
          "echo *" = "allow";
          "git branch --list" = "allow";
          "git branch --show-current" = "allow";
          "git diff *" = "allow";
          "git diff" = "allow";
          "git log *" = "allow";
          "git log" = "allow";
          "git show *" = "allow";
          "git show" = "allow";
          "git status *" = "allow";
          "git status" = "allow";
          "head *" = "allow";
          "ls *" = "allow";
          "make" = "allow";
          "nix-shell -p *" = "allow";
          "pwd" = "allow";
          "sed *" = "allow";
          "stat *" = "allow";
          "tail *" = "allow";
          "wc *" = "allow";
          "which *" = "allow";
        };
        tools = {
          ask_user_question = "allow";
          edit = "allow";
          find = "allow";
          get_search_content = "allow";
          grep = "allow";
          insert = "allow";
          ls = "allow";
          outline = "allow";
          read = "allow";
          replace = "allow";
          replace_match = "allow";
          source_check = "allow";
          subagents_enable = "allow";
          subagents_status = "allow";
          web_search = "allow";
        };
      };
      ".pi/agent/extensions/subagent/config.json".text = builtins.toJSON {
        globalConcurrencyLimit = 4;
        parallel = {
          concurrency = 2;
          maxTasks = 8;
        };
      };
    };
  };
}
