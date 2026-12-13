let
  engine = name: alias: url: suggest: {
    Name = name;
    Alias = alias;
    URLTemplate = url;
    SuggestURLTemplate = suggest;
  };
in {
  Default = "Startpage (EU)";
  DefaultPrivate = "Startpage (EU)";
  PreventInstalls = true;
  SearchSuggestEnabled = true;

  Remove = [
    "DuckDuckGo No-AI"
    "Mojeek"
    "Startpage"
  ];

  Add = [
    (engine "Startpage (EU)" "spe"
      "https://eu.startpage.com/sp/search?q={searchTerms}"
      "https://eu.startpage.com/osuggestions?q={searchTerms}")
    (engine "Startpage (Global)" "sp"
      "https://www.startpage.com/sp/search?q={searchTerms}"
      "https://www.startpage.com/osuggestions?q={searchTerms}")
    (engine "SearXNG" "srx"
      "https://search.disroot.org/search?q={searchTerms}"
      "https://search.disroot.org/autocompleter?q={searchTerms}")
  ];
}
