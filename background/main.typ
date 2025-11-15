= XAI pristup i klasifikacija metoda

Algoritam iza modela se može objasniti na više načina, samim tim možemo klasifikovate te metode.

*Klasifikacija metoda za interoperabilnost modela*

- Intristic (I) ili post hoc (PH)
- Model-specific (S) ili model-agnostic (A)
- Local (L) ili global (G)

#figure(
  image("assets/xai-podela.jpg", width: 80%),
  placement: none,
  caption: [
    Metode objašnjivosti
  ],
  supplement: [Slika]
) <figure-xai-taxonomy>

== Intristic ili post hoc

Ovaj kriterijum razlikuje da li se interpretabilnost postiže pomoću ograničavanja složenosti modela *(intristic)* ili primenom metoda koje analizirati model nakon obuke *(post hoc)*.

*Intristic* prilaz je uglavnom poželjan kod jednostavnijih modela mašinskog učenja kao što su stablo odlučivanja, linearni modeli i drugi...

Najlakši način za postizanje objašnjivosti modela jeste korišćenje modela koji su sami po sebi interpretabilni. Linearna regresija, logistička regresija, stablo odlučivanja i drugi su ćesto korišćeni interopabilni modeli.

*Interpretabilni modeli*

- Linearna regresija
- Logistička regresija
- Stablo odlučivanja
- Rule Fit
- Naive Bayes
- k-nearest neighbors

Ovaj rad se više fokusira na model-agnostik prilaze, samim tim osim liste modela neće ulaziti u implementacije i specifičnosti iznad navedenih modela.

*Post hoc* prilaz se odnosi na primenu interpretacije nakon obuke modela. Na primer _permutation feature importance_ model je jedan od post hoc prilaza. Post hoc metode se takođe mogu primeniti na modele koji su projektovani kao instristic. Na primer, _permutation feature importance_ se može izračunati i za stablo odlučivanja.

== Model-specific ili model-agnostic

Objašnjivost na nivou modela (*model specific*) uslovljena je samim modelom. Ukoliko je taj model linearna regresija morali bi istražiti težine tačaka koje čine taj model. Uviđamo da _model specific_ prilaz odgovara _intristic_ kriterijumu, pa tako možemo reći da se objašnjivost *svakog* modela uvek svede na _intristic_ prilaz. Interpretator za model nuronskih mreža neće moći biti primenjen na model linearni regresije i obratno.

Generalizovan prilaz u kome bi jedan alat mogao da objasni više modela naziva se *model agnostic*. Kod ovog prilaza radi se analiza ulaza i izlaza samog modela, dakle ova strategija nema pristup unutrašnjim komponentama modela kao što je to bio slučaj kod _intristic/model-specific_ prilaza. Obzirom da se model analizira nakon obuke modela, radi se o *(post hoc)* prilazu i analiza se može izvrišiti na bilo kom modelu mašinskog učenja.

Velika prednost model-agnostic metoda u odnosu na model-specifične je njihova fleksibilnost. Kroz model agnostic pristup programeri bivaju slobodni da koriste bilo koji model mašinskog učenja, jer interoperabilnost nije zavisna od samog modela. Obično se ne radi samo o jednom modelu već se skup podataka propušta kroz čitav niz modela sa ciljem da se pronađe što precizniji model. Sa model-agnostic pristupom upoređivanje rezultata postaje dosta olakšano zato što imamo generalizovan način za proveru modela, i ne trebamo zalaziti u specifičnosti modela.

Suprotno model-agnostic metodama je korišćenje interpretabilnih modela, mana tog pristupa je ograničavanje na specifične modele, što dalje može značiti smanjenje performansi predikcije. Druga alternativa je korišćenje model-specifičnih metoda interpretacije, nedostatak ovoga je što se takođe vezujemo za jedan tip modela gde bi eventualna promena modela bila jako teška ako ne i nemoguća.

*Poželjne karakteristike model-agnostic sistema:*

- *Fleksibilnost kod modela* - Sistem bi trebao biti u mogućnosti objasniti različite modele kao što su linearna regresija ili duboke neuronske mreže.
- *Fleksibilnost kod objašnjivosti* - Sistem bi trebao imati više načina za interpretaciju modela. Na primer neki model će se lakše objasniti uz jednostavnu linearnu funkciju, dok će za drugi biti potrebna grafička reprezentacija u vidu važnosti atributa (_feature importances_)

== Lokalno ili Globalno

Razlikujemo da li se objašnja konkretna individualna predpostavka (*local*) ili se uzima u obzir ceo model (*global*).

Lokalna objašnjenja se fokusiraju na razumevanje odluke modela za jedan konkretan primer, dok globalna objašnjenja pokušavaju da objasne ponašanje celog modela na opštem nivou.
