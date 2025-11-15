= Uvod

Veštačka inteligencija (eng. artificial intelligence) je oblast računarstva čiji je cilj razvijanje sistema koji omogućavaju računarima da se ponašaju na način koji bi se mogao okarakterisati inteligentim. Veštačka inteligencija obuhvata različite discipline, čiji značajan deo čine oblasti mašinskog i dubokog učenja koje su danas u samom centru naučnih istraživanja i praktičnih eksperimenata. Mašinsko učenje odnosi se na sposobnost softverskog sistema da generalizuje na osnovu prethodnog iskustva i da koristi kreirane generalizacije kako bi pružio odgovore na pitanja koja se tiču entiteta/pojava koje pre nije sretao.

Objašnjiva veštačka inteligencija (eng. explainable artificial intelligence - XAI) je podcelina veštačke inteligencije u kojoj ljudi mogu razumeti kako je AI došla do pretpostavke/nagađanja. Napredovanje algoritma mašinskog učenja dovelo je do značajnog poboljšanja predpostavki i preciznosti, ali sa druge strane i algoritmi bivaju sve kompleksniji za razumevanje gde čovek sve teže može razumeti rezonovanje iza samog algoritma (@figure-accuracy-interpretability). Na slici je prikazan odnos preciznosti i interoperabilnosti algoritama mašinskog učenja, tu vidimo da su algoritmi sa visokom preciznošću često oni koji su najmanje objašnjivi (nelinearni modeli, duže vreme obuke), dok su jednostavniji modeli (često linearni modeli, laki za treniranje), kao što su linearna regresija ili odluke stabala, lakše razumljivi ali sa nižom preciznošću.

#figure(
  placement: none,
  image("assets/xai.jpg", width: 60%),
  caption: [
    Preciznost i interoperabilnost algoritma - prikazuje odnos preciznosti modela/algoritma sa njegovom interoperabilnoststi. Primetno je da su preciznost i interoperabilnost inverzno proporcionalni tj. sa porastom preciznosti smanjuje se objašnjivost modela pa tako on sve više postaje crna kutija (eng. Black box - model se uzima zdravo za gotovo bez imalo uvida u algoritam i to kako on odlučuje).
  ],
  supplement: [Slika]
) <figure-accuracy-interpretability>

Težnja XAI je objasniti kompleksne modele poput neuronskih mreža i tako omogućiti korisnicima da razumeju kako i zašto modeli donose određene odluke. Ovo je posebno važno u kritičnim domenima kao što su zdravstvo, finansije i autonomna vožnja, gdje je neophodno razumevanje procesa donošenja odluka.
