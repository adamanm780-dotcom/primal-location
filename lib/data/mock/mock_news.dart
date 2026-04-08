import '../models/news_item.dart';

final mockNews = <NewsItem>[
  NewsItem(
    id: 'news_001',
    title: 'Neuer Milchautomat in München-Schwabing eröffnet',
    summary:
        'Ab sofort steht ein 24-Stunden-Rohmilchautomat am Josephsplatz. Frische Biomilch vom Hof Achnerberg täglich befüllt.',
    publishedAt: DateTime.now().subtract(const Duration(hours: 3)),
    body:
        'Die Stadt München hat genehmigt, dass Hof Achnerberg aus Eching seinen ersten städtischen '
        'Milchautomaten am Josephsplatz aufstellt. Der Automat ist täglich frisch befüllt und bietet '
        'Rohmilch und pasteurisierte Vollmilch. Glasflaschen sind vor Ort erhältlich (1,50€ Pfand). '
        '\n\n**Wichtiger Hinweis:** Rohmilch vor dem Verzehr abkochen. Nicht geeignet für Schwangere, '
        'Kleinkinder und immungeschwächte Personen.',
    imageUrl: null,
    category: NewsCategory.neuerOrt,
    locationId: null,
    tags: ['milchautomat', 'münchen', 'rohmilch', 'schwabing'],
    isHighlight: true,
  ),

  NewsItem(
    id: 'news_002',
    title: 'Wildsaison beginnt: Reh und Rotwild jetzt verfügbar',
    summary:
        'Die Hauptwildsaison startet. Mehrere Direktvermarkter in Bayern und Österreich bieten ab sofort frisches Wildfleisch an.',
    publishedAt: DateTime.now().subtract(const Duration(hours: 18)),
    body:
        'Mit dem Start der Hauptjagdsaison bieten zahlreiche Direktvermarkter in der DACH-Region wieder '
        'frisches Wildfleisch an. Reh, Rotwild und Wildschwein sind in guter Qualität verfügbar. '
        'Innereien auf Vorbestellung bei den meisten Anbietern. '
        'Bitte beim Wildschwein immer nach dem Trichinentest-Nachweis fragen.',
    imageUrl: null,
    category: NewsCategory.saisonales,
    tags: ['wildfleisch', 'reh', 'hirsch', 'saison', 'direktvermarkter'],
    isHighlight: true,
  ),

  NewsItem(
    id: 'news_003',
    title: 'Demeter-Hof Sonnenblick erweitert Sortiment um Fermentiertes',
    summary:
        'Der Freiburger Demeter-Hof bietet jetzt auch selbstgemachtes Kimchi, Sauerkraut und Kombucha an.',
    publishedAt: DateTime.now().subtract(const Duration(days: 1)),
    body:
        'Demeter-Hof Sonnenblick in Freiburg hat sein Sortiment erweitert. '
        'Seit dieser Woche gibt es im Hofladen auch hausgemachtes Kimchi, Sauerkraut und Kombucha. '
        'Alle Produkte stammen aus ökologischem Anbau und werden traditionell fermentiert.',
    category: NewsCategory.sortimentUpdate,
    locationId: 'loc_004',
    locationName: 'Demeter-Hof Sonnenblick',
    tags: ['demeter', 'freiburg', 'fermentiert', 'sortiment'],
    isHighlight: false,
  ),

  NewsItem(
    id: 'news_004',
    title: 'Denn\'s Biomarkt: Rohmilch-Testphase in 12 Filialen',
    summary:
        'Denns plant, Rohmilch aus regionaler Direktvermarktung in ausgewählten Filialen einzuführen — als Pilotprojekt.',
    publishedAt: DateTime.now().subtract(const Duration(days: 2)),
    body:
        'Die Bio-Supermarktkette Denn\'s Biomarkt plant ab Herbst eine Testphase mit Rohmilch '
        'in 12 ausgewählten Filialen in Bayern und Baden-Württemberg. '
        'Die Milch soll von regionalen Biohöfen bezogen und täglich frisch angeliefert werden. '
        'Der gesetzlich vorgeschriebene Warnhinweis nach §17 Tier-LMHV wird selbstverständlich angebracht.',
    category: NewsCategory.rohmilch,
    tags: ['denns', 'rohmilch', 'supermarkt', 'biomarkt'],
    isHighlight: false,
  ),

  NewsItem(
    id: 'news_005',
    title: 'Wochenmarkt Kollwitzplatz: Neuer Käsestand aus der Lausitz',
    summary:
        'Ab diesem Samstag gibt es am Kollwitzplatz Rohmilchkäse und fermentierten Schnittkäse vom Hof Luckau.',
    publishedAt: DateTime.now().subtract(const Duration(days: 3)),
    category: NewsCategory.markt,
    locationId: 'loc_010',
    locationName: 'Bauernmarkt Kollwitzplatz',
    tags: ['berlin', 'kollwitzplatz', 'käse', 'wochenmarkt'],
    isHighlight: false,
  ),

  NewsItem(
    id: 'news_006',
    title: 'Colostrum: Rechtslage in Deutschland bleibt komplex',
    summary:
        'Colostrum (Erstmilch) darf in DE derzeit nicht als Lebensmittel vermarktet werden. Was Direktvermarkter beachten müssen.',
    publishedAt: DateTime.now().subtract(const Duration(days: 5)),
    body:
        'In Deutschland ist Colostrum (Biestmilch / Erstmilch) nach aktuellem Lebensmittelrecht '
        'nicht als Lebensmittel zugelassen. Der Verkauf ist nur in wenigen Ausnahmen '
        'rechtlich möglich — etwa als Nahrungsergänzungsmittel, wenn bestimmte Voraussetzungen '
        'erfüllt sind. In Österreich und der Schweiz gelten etwas andere Regelungen. '
        'Primal Location empfiehlt, sich bei lokalen Behörden zu erkundigen.',
    category: NewsCategory.allgemein,
    tags: ['colostrum', 'recht', 'lebensmittelrecht', 'deutschland'],
    isHighlight: false,
  ),
];
