#import "@preview/arkheion:0.1.0": arkheion, arkheion-appendices

#show: arkheion.with(
  title: "Explainable Artificial Inteligence",
  authors: (
    (name: "Dimitrije Stamenković", affiliation: "Broj indeksa 1495"),
    (name: "Prof. Dr. Aleksandar Stanimirović", affiliation: "Mentor"),
  ),
  // Insert your abstract after the colon, wrapped in brackets.
  // Example: `abstract: [This is my abstract...]`
  abstract: [Explainable AI (XAI) polako postaje ključan deo naučnog istraživanja i razvoja u domenu veštačke inteligencije. Sa porastom kompleksnosti AI sitema kao i porastom integracija tih sistema u društvo javlja se i velika potreba za razumevanje kako ti sistemi u stvari donose odluke. Teži se da AI sistemi budu transparentni odnosno interopabilni. Ovaj rad objašnjava koncept XAI, njen značaj u transformaciji AI sistema u AI sisteme kojima se može verovati. Rad će obraditi različite algoritme počevši od model agnostik sve do usko specijaliziranih. Biće reči i o uticaju XAI-ja na različite industrije kao što su zdravstvo, finansije i autonomna vožnja. Objašnjavanjem AI-a tj. alogoritama koji odlučuju jača se poverenje između AI sistema i korisnika uz to i AI sistemi bivaju sve više prihvaćeniji.],
  // keywords: ("First keyword", "Second keyword", "etc."),
  date: "May 16, 2023",
)
#set cite(style: "chicago-author-date")
#show link: underline

= Uvod
Veštačka inteligencija (eng. artificial intelligence) je oblast računarstva čiji je cilj razvijanje sistema koji omogućavaju računarima da se ponašaju na način koji bi se mogao okarakterisati inteligentim. Veštačka inteligencija obuhvata različite discipline, čiji značajan deo čine oblasti mašinskog i dubokog učenja, koje su danas u samom centru naučnih istraživanja i praktičnih eksperimenata. Mašinsko učenje odnosi se na sposobnost softverskog sistema da generalizuje na osnovu prethodnog iskustva i da koristi kreirane generalizacije kako bi pružio odgovre na pitanja koja se tiču entiteta/pojava koje pre nije sretao.
Objašnjiva veštačka inteligencija (eng. explainable artificial intelligence - XAI) je podcelina veštačke inteligencije u kojoj ljudi mogu razumeti kako je AI došla do pretpostavke/nagađanja. Napredovanje algoritma mašinskog učenja dovelo je do značajnog poboljšanja predpostavki i preciznosti, ali sa druge strane i algoritmi bivaju sve kompleksniji za razumevanje gde čovek sve teže može razumeti rezonovanje iza samog algoritma (Slika 1) 

#figure(
  placement: none,
  image("xai.jpg", width: 60%),
    caption: [
     Preciznost i interoperabilnost algoritma - prikazuje odnos preciznosti modela/algoritma sa njegovom interoperabilnoststi. Primetno je da su preciznost i interoperabilnost inverzno proporcionalni tj. sa porastom preciznosti smanjuje se objašnjivost modela pa tako on sve više postaje crna kutija (eng. Black box - model se uzima zdravo za gotovo bez imalo uvida u algoritam i to kako on odlučuje).
  ],
  supplement: [Slika]
) <figure>

Težnja XAI je objasniti kompleksne modele poput neuronskih mreža.

== XAI pristup i klasifikacija metoda

Algoritam iza modela se može objasniti na više načina, samim tim možemo klasifikovate te metode.

*Klasifikacija metoda za interoperabilnost modela*

- Intristic (I) ili post hoc (PH)
- Model-specific (S) ili model-agnostic (A)
- Local (L) ili global (G)


=== Intristic ili post hoc 
Ovaj kriterijum razlikuje da li se interpretabilnost postiže pomoću
ograničavanja složenosti modela *(intristic)* ili primenom metoda koje
analizirati model nakon obuke *(post hoc)*. 

*Intristic* prilaz je uglavnom poželjan kod jednostavnijih modela mašinskog učenja kao što su stablo odlučivanja, linearni modeli i drugi... 

Najlakši način za postizanje objašnjivosti modela jeste korišćenje modela koji su sami po sebi interpretabilni. Linearna regresija, logistička regresija, stablo odlučivanja i drugi su ćesto korišćeni interopabilni modeli.

*Interpretabilni modeli*

- Linearna regresija
- logistička regresija
- Stablo odlučivanja
- Rule Fit
- Naive bayes
- k-nearest neighbors

Ovaj rad se više fokusira na model-agnostik prilaze, samim tim osim liste modela neće ulaziti u implementacije i specifičnosti iznad navedenih modela.

*Post hoc* prilaz se odnosi na primenu interpretacije nakon obuke modela. Na primer _permutation feature importance_ model je jedan od post hoc prilaza.
Post hoc metode se takođe mogu primeniti na modele koji su projektovani kao instristic. Na primer, _permutation feature importance_ se može izračunati i za stablo odlučivanja

=== Model-specific ili model-agnostic
Objašnjivost na nivou modela (*model specific*) uslovljena je samim modelom. Ukoliko je taj model  linearna regresija morali bi istražiti težine tačaka koje čine taj model. Uviđamo da _model specific_ prilaz odgovora _intristic_ kriterijumu, pa tako možemo reći da se objašnjivost *svakog* modela uvek svesti na _intristic_ prilaz. Interpretator za model nuronskih mreža neće moći biti primenjen na model linearni regresije i obratno.

Generalizovan prilaz u kome bi jedan alat mogao da objasni više modela naziva se *model agnostic*. Kod ovog prilaza radi se analiza ulaza i izlaza samog modela, dakle ova strategija nema pristup unutrašnjim komponentama modela kao što je to bio slučaj kod _intristic/model-specific_ prilaza. Obzirom da se model analizira nakon obuke modela, radi se o *(post hoc)* prilazu i analiza se može izvrišiti na bilo kom modelu mašinskog učenja.

Velika prednost model-agnostic metoda u odnosu na model-specifične je njihova fleksibilnost. Kroz model agnostic pristup programeri bivaju slobodni da koriste bilo koji model mašinskog učenja, jer interoperabilnost nije zavisna od samog meodela. Obično se ne radi samo o jednom modelu već se skup podataka propušta kroz čitav niz modela sa ciljem da se pronađe što precizniji model. Sa model-agnostic pristupom upoređivanje rezultata postaje dosta olakšano zato što imamo generalizovan način za proveru modela, i ne trebamo salaziti u specifičnosti modela.

Suprotno model-agnostic metodama je korišćenje interpretabilnih modela, mana tog pristupa je je ograničavanje na specifične modele (lista u poglavlju 2), što dalje može značiti smanjenje performansi predikcije. Druga alternativa je korišćenje model-specifičnih metoda interpretacije, nedostatak ovoga je što se takođe vezujemo za jedan tip modela gde bi eventualna promena modela bila jako teška ako ne i nemoguća.

*Poželjne karakteristike model-agnostic sistema:*

- *Fleksibilnost kod modela* - Sistem bi trebao biti u mogućnosti objasniti različite modele kao što su linearna regresija ili duboke neuronske mreže.
- *Fleksibilnost kod objašnjivosti* - Sistem bi trebao imati više načina za interpretaciju modela. Na primer neki model će se lakše objasniti uz jednostavnu linearnu funkciju, dok će za drugi biti potrebna grafička reprezentacija u vidu važnosti atributa (_feature importances_)

=== Lokalno ili Globalno
Razlikujemo da li se objašava konkretna individualna predpostavka (*local*) ili se uzima u obzir ceo model (*global*).

#figure(
  placement: none,
  image("xai-podela.jpg", width: 80%),
    caption: [
     Metode objašnjivosti
  ],
  supplement: [Slika]
) <figure>



// = Objašnjivost tabularnih podataka - set podataka
// Pod tabularne podatke misli se na podatke organizovane u set podataka. Set podatka je oblikovan vristama i kolonama, dakle radi se o strukturiranim podacima. Kolone predstavljaju atribute (_Features_), dok vrste predstavljaju subjekat za koji se prethodni atributi odnose. Na primer, za set podataka o studentima, kolone bi mogle biti ime, prezime, datum rođenja, broj poena, itd.

// Objašnjivost 






= LIME

Local intepretable model-agnostic explanation (LIME) je XAI algoritam koji objašnjava black box modele. LIME je po sebi model-agnostic model koji lokalno pokušava da objasni konkretnu individualnu predpostavku.

#figure(
  placement: none,
  image("XAI-Page-2.drawio.svg", width: 100%),
    caption: [
     Princip rada LIME modela - kompleksni modeli se mapiraju na linearni model odnosno gleda se konkretni slučaj na lokalnom nivou.Linearni model koji se koristi lokalno se često naziva _surogat_ model.
  ],
  supplement: [Slika]
) <figure>

*Osobine LIME-a:*

- Radi kod svakog black-box modela
- Radi po principu komparacije ulaza i izlaza (ne zalazi u specifičnosti black-box modela)
- Radi kod različitih tipova podataka (tekst, slika)
- Pruža uvid u rad black-box modela
- Objašnjivosti iako merodavne na lokalnom nivou ne oslikavaju uvek globalni nivo

// 

== Matematička interpretacija

$ "explanation"(x) = arg min_(g in G) L(f,g,pi_x) + ohm(g) $

Izraz dat pod (1) opisuje LIME matematički. Kako bi jednostavnije objasnili navedenu formulu predpostavićemo da crvena tačka (slika 3) predstavlja referentnu tačku na koju se $ "explanation"(x)$ odnosi. Obzirom da se radi o srčanom udaru, tu tačku će opisati godine, pol i pridružene bolesti. Kompleksni model (globalni model) dat je notacijom $f$, dok je lokalni model označen slovom $g$. Kako je $g in G$, kažemo da $g$ dolazi iz skupa interopabilnih modela koji su po svojoj implementaciji lako objašnjivi. Prva loss funkcija $L(f,g,pi_x)$ odnosi se na aproksimaciju kompleksnog modela $f$ na jednostavniji model $g$ u okruženju naše tačke $x$, drugim rečima želimo dobiti dobru predpostavku u okruženju $pi_x$. Druga loss funkcija $ohm(g)$ služi za regularizciju surogat modela kako bi model ostao što jednostavniji. Na primer ukoliko se radi o linearnoj regresiji loss funkcija $ohm(g)$ bi sve atribute koji ne doprinose predpostavki izostavila iz modela a ostavila one atribute koji su bitni. Dok ukoliko bi se radilo o stablu odlučivanja ova loss funkcija bi težila što manjoj dubini stabla. Dakle $ohm$ predstavlja meru kompleksnosti i kako je naš cilj smanjenje kompleksnosti tragaćemo za što jednostavnijim modelom $arg min_(g in G)$.

#figure(
  placement: none,
  image("XAI-Page-3.drawio.svg", width: 40%),
    caption: [ Treniranje surogat modela
    
  ],
  supplement: [Slika]
) <figure>

Na slici 4 vidimo prvi korak u treniranju surogat modela a to je generasanje slučajnih tačaka (žuta boja) u okruženju naše referentne tačke ( $L(f,g,pi_x)$ ). Tačke su slučajno generisane promenom ulaznih podataka. Težina koja im se pridružuje označava razdaljinu od referentne tačke. Po generisanju podataka (tačaka), podaci se propuštaju kroz kompleksi model $f$, tako će sve tačke sa desne strane linije razgraničenja biti okarakterisane kao da nije došlo do srčanog udara dok sve sa leve strane kao jeste. 

$ L(f,g,pi_x) = sum pi_x (z)(f(z) - g(z'))^2 $

Kod izraza (2) vidimo kako dolazimo do mere verodostojnosti izmedju složenog modela $f$ i prostog $g$. Što je razlika kvadrata između predikcija složenog i prostog/surogat modela manja to je aproksimacija bolja.

== Ograničenja
- Lokalnost - Ovo može biti jedan od problema kod korišćenje LIME-a nad tabularnim podacima. Kod velikih količina podataka ne možemo biti sigurni, pa tako lokalnost može pokrivati ogroman broj tačaka što dovodi do toga da zapravo nemamo lokalnost. #cite(<Molnar>)
- Nelinearnost - Obzirom da $G$ predstavlja skup linearnih modela, u nekim slučajevima ukoliko je sam model koji se objašnjava visoko nelinearan (uključujući lokalne delove)
- Pogrešno generisanje tački - Obzirom da se tačke generišu po principu normalne raspodele, ovo može dovesti do toga da generisane tačke ne doprinose objašnjavavanju lokalnog modela.
- Nestabilnost - U radu #cite(<Alvarez>), dokazano je da dve relativno susedne tačke mogu dati skroz različite rezultate. Ukoliko bi se procedura ponovila tačke bi se opet slučajno generisale pa je samim tim teško imati uvid u samo odlučivanje.

== Lime kod tabularnih podataka

1. Odabir uzorka (instance)

- Prvo biramo uzorak iz skupa podataka za koji želimo da dobijemo objašnjenje modelove odluke. Na primer, ako je naš model klasifikator koji predviđa da li će doći do srčanog udara, možemo odabrati jednog pacijenta i pokušati da razumemo zašto je model odlučio da (ne)dolazi do srčanog udara kod njega.

2. Generisanje novih modifikovanih podataka

- LIME kreira nove (testne) uzorke blizu izabrane instance tako što nasumično menja vrednosti karakteristika (feature) izabrane instance. Na primer, u našem slučaju generisaće se novi podaci koji su po karakteristikama blizu odabrane instance.

3. Dobijanje predikcija za sintetičke uzorke

- Svaka od testnih instanci (kreirane tokom Lime procesa) prolazi kroz originalni model, i beleže se njihove predikcije. Ove predikcije se koriste za razumevanje kako promene u različitim feature-ima utiču na modelovu odluku.

4. Treniranje lokalnog linearnog modela

- LIME koristi testne uzorke i njihove predikcije da trenira jednostavan linearni model (npr. linearna regresija), koji može da aproksimira odluku originalnog modela u blizini odabrane instance. Ovaj lokalni model se fokusira samo na objašnjavanje ponašanja modela za konkretan uzorak, a ne globalno ponašanje celog modela.

5.Izračunavanje važnosti feature-a

- Linearni model određuje koeficijente koji pokazuju koliko svaka promena u vrednostima karakteristika utiče na promenu izlaza modela. LIME koristi ove koeficijente da odredi važnost pojedinih karakteristika za odluku. Na primer, može da pokaže da su holesterol i godine najbitniji uzroci za srčani udar.

6. Vizualizacija objašnjenja

Na kraju, LIME daje objašnjenje u obliku grafikona ili tabele, gde se vidi kako svaka karakteristika doprinosi predikciji. Na primer, može da prikaže da "visok holesterol" negativno doprinosi odluci.

#figure(
  placement: none,
  ```
  rf = RandomForestClassifier()   
rf.fit(X_train, y_train)  # Treniranje modela
y_pred = rf.predict(X_test)  # Predikcije na test setu

# Evaluacija performansi
print(f"F1 Score {f1_score(y_test, y_pred, average='macro')}")
print(f"Accuracy {accuracy_score(y_test, y_pred)}")

# LIME implementacija
lime = LimeTabular(rf,
                   data=X_train, 
                   random_state=1)  # Inicijalizacija

lime_local = lime.explain_local(X_test[-20:], 
                                y_test[-20:], 
                                name='LIME')

show(lime_local)
  ```,
     caption: [
     Treniranje modela i primena LIME-a nad tabularnim podacima
  ],
  supplement: [Kod]
)

Kod prikazan iznad prikazuje kako se koristi Lime na tabularnim podacima. Prvo se kreira model, zatim se trenira model na podacima, i na kraju se koristi LimeTabular klasa za objašnjavanje modela. Prikazuje objašnjenje za poslednjih 20 instanci iz test skupa. Slika 5 prikazuje Lime vizualizacije.


#figure(
  placement: none,
  image("Screenshot_20241013_120239.png", width: 80%),
    caption: [
     Lime kod tabularnih podataka
  ],
  supplement: [Slika]
) <figure>

Na slici 5 vidimo da je Lime naranžastom bojom označio atribute koji su bili u korist predikcije dok su plave linije u suprotnosti predikcije.

== Lime kod slika

Lime se uspešno može primeniti i na slikama. Sam tok algoritma izgleda:

1. Segmentacija slike

- LIME uzima originalnu sliku i deli je na segmente (super-piksele). Svaki segment je deo slike koji sadrži slične piksele. Na primer, ako je na slici pas, segmentacija može da podeli sliku na delove kao što su telo psa, pozadina, ili okolni objekti.

2. Generisanje novih modifikovanih slika

- LIME zatim stvara modifikovane verzije slike tako što slučajno isključuje (maskira) neke segmente. Na primer, jedan segment može biti zamračen ili obrisan, dok drugi ostaje vidljiv. Kreira se mnoštvo takvih verzija sa različitim segmentima koji su isključeni ili uključeni.

3. Predikcije svih modifikacija

- Svaka modifikovana slika se prosleđuje kroz model i dobija se predikcija. LIME prati kako promene u segmentima slike utiču na izlaz modela.

4. Linearni model za interpretaciju

- Na osnovu dobijenih predikcija, LIME konstruše linearan model koji pokušava da aproksimira izlaz originalnog modela u blizini datog uzorka (originalne slike). Linearni model određuje koje segmente slike najviše doprinose odluci originalnog modela.


5. Vizualizacija važnih segmenata

- Na kraju, LIME prikazuje segmente koji su najviše uticali na odluku modela. Ovo se obično predstavlja kao "toplota" preko segmenta: segmenti koji su važni za odluku obeleženi su svetlijim  ili toplijim bojama, dok manje bitni segmenti ostaju tamni ili transparentni.

#figure(
  placement: none,
  image("Screenshot_20240929_154815.png", width: 80%),
    caption: [
     Lime na primeru slike tumora mozga - Zeleni segmenti su oni koji idu u korist tumora, dok crveni označavaju kontra argument ( segment koji više ide u smeru da nema tumora )
  ],
  supplement: [Slika]
) <figure>

*Učitavanje podataka*

Kreirana je klasa BrainTumorDataset koja nasleđuje _torch.utils.data.Dataset_ klasu.
Dataset učitava slike iz dva foldera:
"yes" (slike sa tumorom)
"no" (slike bez tumora)
Slike se transformišu po sledećim koracima:

- Menjanje veličine na 224x224 piksela
- Konverzija u tenzor
- Normalizacija prema ImageNet statistikama
DataLoader omogućava učitavanje slika u batch-evima od 32.

*Definisanje modela*

Koristi se ResNet50 model predtreniran na ImageNet dataset-u.
Zamrzavaju se težine svih slojeva osim poslednjeg, kako bi se model prilagodio novom problemu klasifikacije tumora mozga.

Modifikuje se poslednji fully-connected sloj:

```
model.fc = nn.Sequential(
    nn.Linear(2048, 512),  # Redukcija dimenzionalnosti
    nn.ReLU(),             # Nelinearna aktivacija
    nn.Dropout(0.4),       # Sprečavanje overfitting-a
    nn.Linear(512, 1),     # Izlazni sloj za binarnu klasifikaciju
    nn.Sigmoid()           # Aktivacija za verovatnoću [0,1]
)
```

*Proces treniranja*

Model se trenira kroz 10 epoha. U svakoj od epoha postavljen je režim treniranja. Dok je za svaki batch postavljeno:  Forward pass kroz model, Računanje _Binary Cross Entropy_ gubitka,_Backpropagation_, ažuriranje težina optimizerom. Prati se prosečan gubitak po epohi i tačnost klasifikacije.

*Objašnjavanje modela*

LIME objašnjava pojedinačne predikcije modela kroz:

1. Generisanje perturbovanih verzija ulazne slike
2. Dobijanje predikcija modela za te perturbacije
3. Kreiranje interpretabilnog lokalnog modela


#figure(
  placement: none,

```
def explain_with_lime(image, model):
    # Inicijalizacija LIME explainer-a
    explainer = lime_image.LimeImageExplainer()
    
    # Konverzija slike u format pogodan za LIME
    np_image = np.array(image)
    
    # Funkcija za batch predikcije
    def batch_predict(images):
        batch = torch.stack([transform(Image.fromarray(img)) for img in images])
        with torch.no_grad():
            probs = torch.sigmoid(model(batch))
        return probs.cpu().numpy()
    
    # Generisanje objašnjenja
    explanation = explainer.explain_instance(
        np_image,
        batch_predict,
        top_labels=1,
        hide_color=0,
        num_samples=1000  # Broj perturbacija
    )
    
    return explanation
```,
     caption: [
      Kod za objašnjavanje slike pomoću LIME-a
  ],
  supplement: [Kod]
)

Na kraju se prikazuju važni segmenti slike koji su uticali na odluku modela.

*Rezultati*

- Visoka tačnost (93.28%) nakon 10 epoha treniranja
- Sposobnost da identifikuje relevantne regione na MRI snimcima
- Interpretabilne rezultate kroz LIME vizualizacije koje pokazuju koje delove slike model koristi za donošenje odluka


= SHAP

== Shap Vrednosti
Shap model uzima ideju iz 50-ih godina prošlog veka gde _Lloyd Shapley_ predstavlja koncept *Shap vrednosti* za šta i dobija Nobelovu nagradu iz oblasti ekonomije 1951 godine. Zamislimo grupu ljudi koja se takmiči u nekoj igri, recimo da je to kviz Potera gde je tim od vise igrača (recimo 3) uzeo nagradu od 100 eura. Imamo problem kako podeliti osvojenu zaradu tako da svako dobije onoliko koliko je doprineo.

*Koraci za izračunavanje SHAP vrednosti:*
1. Lista svih mogućih podskupova igrača ($2^n$ gde je n broj igrača, u ovom slučaju $2^3$ = 8):

- Prazan skup: {} 
- Jedan igrač: {Crveni}, {Zeleni}, {Plavi}
- Parovi igrača: {Crveni, Zeleni}, {Crveni, Plavi}, {Zeleni, Plavi}
- Svi igrači: {Crveni, Zeleni, Plavi}

2. Lista svih mogućih permutacija igrača:

- Crveni, Zeleni, Plavi
- Crveni, Plavi, Zeleni
- Zeleni, Crveni, Plavi
- Zeleni, Plavi, Crveni
- Plavi, Crveni, Zeleni
- Plavi, Zeleni, Crveni

3. Nasumične vrednosti za svaki podskup:

- V({}) = 0
- V({Crveni}) = 20
- V({Zeleni}) = 15
- V({Plavi}) = 25
- V({Crveni, Zeleni}) = 40
- V({Crveni, Plavi}) = 50
- V({Zeleni, Plavi}) = 45
- V({Crveni, Zeleni, Plavi}) = 100

4. Izračunavanje Shapley vrednosti za svakog igrača::
Prema definiciji marginalni doprinos računa se preko izraza:
$ Delta v_i (S) = v(S union {i})-v(S) $
Marginalni doprinos $Delta v_i (S)$ igrača $i$ računa se kao razlika $v(S union {i})$ i $v(S)$. Gde $v(S)$ je vrednost skupa $S$. A $v(S union {i})$ je vrednost skupa $S$ sa dodatom vrednoscu za igrača  $i$.

  $ phi.alt_i (v) =  sum_(S subset.eq N  \\ {i}) (|S|!(|N|-|S| - 1)!)/(|N|!) (v(S union {i})-v(S))  $

- $|S|!$ : Broj permutacija skupa $S$ pre dodavanja ${i}$
- $(|S|!(|N|-|S| - 1)!)$ : Broj načina kako preostali igrači mogu biti dodati
- $|N|!$ : Broj mogućih permutacija u podskupu

Kada formulu (4) primenimo na naš primer, dobićemo:

$ phi.alt_"crveni" (v) = 1/3((v({"Crveni"})-v(emptyset))\ +(v({"Crveni","Zeleni"})-v("Zeleni"))\ +(v({"Crveni","Plavi"})-v("Plavi"))\ +(v({"Crveni","Zeleni","Plavi"})-v("Zeleni","Plavi")))  $

$ phi.alt_"crveni" (v) = 1/3!(20+(40-15)+(50-25)+(100-45))\ =  1/6(20+25+25+55) = 125/6 approx 20,83 $

Shap vrednosti računamo istom metodom i za ostale igrače:

$ phi.alt_"zeleni" (v) = 1/6(15+20+20+50) = 105/6 approx 17,5 $
$ phi.alt_"plavi" (v) = 1/6(25+30+3060) = 145/6 approx 24,17 $

Dakle pojedinačni doprinosi svakog od igrača su:

- Crveni: 20,83 $euro$
- Zeleni: 17,5 $euro$
- Plavi: 24,17 $euro$

// == Shap i XAI
// Shapley vrednosti lako možemo prebaciti na XAI #cite(<Shap>). Igrači sada postaju atributi (_features_), dok  doprinosi (izrazi (6)(7)(8)) postaju vrednosti koje se odnose na to koliko je sam atribut bitan u rezultatu predikcije.
== Shap kod tabularnih podataka
Shapley vrednosti lako možemo prebaciti na XAI. Igrači sada postaju atributi (_features_), dok doprinosi postaju vrednosti koje se odnose na to koliko je sam atribut bitan u rezultatu predikcije.

Na primer, ako imamo model koji predviđa verovatnoću srčanog udara na osnovu atributa kao što su godine, pol, holesterol, krvni pritisak, itd., možemo koristiti SHAP vrednosti da objasnimo doprinos svakog atributa.

#figure(
  placement: none,

```
# Blackbox model
rf = RandomForestClassifier()
rf.fit(X_train, y_train)
y_pred = rf.predict(X_test)
print(f"F1 Score {f1_score(y_test, y_pred, average='macro')}")
print(f"Accuracy {accuracy_score(y_test, y_pred)}")

# Kreiranje SHAP explainer-a
explainer = shap.TreeExplainer(rf)
# Računanje shap vrednosti za testne podatke
start_index = 1
end_index = 2
shap_values = explainer.shap_values(X_test[start_index:end_index])
X_test[start_index:end_index]

# Klasifikacija podataka
# class 0 = doprinosi klasi 1
# class 1 = doprinosi klasi 2
print(shap_values[0].shape)
shap_values
```,
     caption: [
      objašnjavanje tabularnih podataka pomoću SHAP-a
  ],
  supplement: [Kod]
)


1. *Odabir instance*:
  - Prvo biramo uzorak iz skupa podataka za koji želimo da dobijemo objašnjenje modelove odluke. Na primer, pacijent sa sledećim atributima:
    - Godine: 55
    - Pol: Muški
    - Holesterol: 250
    - Krvni pritisak: 140

2. *Generisanje podskupova*:
  - Generišemo sve moguće podskupove atributa i izračunavamo marginalne doprinose za svaki atribut.

3. *Izračunavanje SHAP vrednosti*:
  - Na osnovu marginalnih doprinosa, izračunavamo SHAP vrednosti za svaki atribut. Na primer:
    - Godine: 0.25
    - Pol: 0.10
    - Holesterol: 0.40
    - Krvni pritisak: 0.25

4. *Vizualizacija doprinosa*:
  - Prikazujemo SHAP vrednosti kako bismo vizualizovali doprinos svakog atributa odluci modela. Na primer, holesterol ima najveći doprinos u odluci modela da pacijent ima visok rizik od srčanog udara.

// #figure(
//   image("shap_example.png", width: 80%),
//   caption: [
//    SHAP vrednosti za predikciju srčanog udara - Holesterol ima najveći doprinos u odluci modela.
//   ],
//   supplement: [Slika]
// ) <figure>


== Shap kod slika
Shap Image Explainer je metoda koja koristi SHAP vrednosti za objašnjavanje odluka modela koji rade sa slikama. Ova metoda omogućava vizualizaciju doprinosa pojedinih piksela ili segmenata slike na odluku modela. Evo kako Shap Image Explainer funkcioniše:

1. *Segmentacija slike*:
  - Prvi korak je podela slike na segmente (super-piksele). Segmentacija grupiše slične piksele zajedno, stvarajući regije koje imaju slične karakteristike. Na primer, na slici melanoma, segmentacija može podeliti sliku na delove kao što su lezija, okolna koža, ili drugi objekti.

2. *Generisanje novih modifikovanih slika*:
  - Nakon segmentacije, Shap Image Explainer generiše nove verzije slike tako što nasumično uključuje ili isključuje segmente. Na primer, jedan segment može biti zamračen ili obrisan, dok drugi ostaje vidljiv. Kreira se mnoštvo takvih verzija sa različitim segmentima koji su isključeni ili uključeni.

3. *Predikcije svih modifikacija*:
  - Svaka modifikovana slika se prosleđuje kroz model i dobija se predikcija. Shap Image Explainer prati kako promene u segmentima slike utiču na izlaz modela. Na primer, može se pratiti kako uklanjanje segmenta koji sadrži leziju utiče na odluku modela da li je na slici melanom ili ne.

4. *Izračunavanje SHAP vrednosti*:
  - Na osnovu dobijenih predikcija, Shap Image Explainer izračunava SHAP vrednosti za svaki segment. SHAP vrednosti kvantifikuju doprinos svakog segmenta odluci modela. Na primer, segment koji sadrži leziju može imati visoku SHAP vrednost, što znači da značajno doprinosi odluci modela da je na slici melanom.

5. *Vizualizacija važnih segmenata*:
  - Na kraju, Shap Image Explainer prikazuje segmente koji su najviše uticali na odluku modela. Ovo se obično predstavlja kao "toplota" preko segmenta: segmenti koji su važni za odluku obeleženi su svetlijim ili toplijim bojama, dok manje bitni segmenti ostaju tamni ili transparentni.

Shap Image Explainer omogućava korisnicima da vizualno razumeju koje delove slike model smatra najbitnijim za svoju odluku. Ovo je posebno korisno u aplikacijama kao što su medicinska dijagnostika, gde je važno razumeti koje delove slike (npr. rendgen snimka) model koristi za donošenje odluke.

#figure(
  placement: none,
  image("Screenshot_20250111_191845.png", width: 80%),
    caption: [
     Shap na primeru slika melanoma - Ljubičasto/roze su tačkice koje je _shap_ okarakterisao kao melanom.
  ],
  
  supplement: [Slika]
) <figure>


*Definisanje modela*

#figure(
  placement: none,

```
def model_fn(input_shape):
    input_image = L.Input(shape=input_shape, name='input_image')
    ResNet18, preprocess_input = Classifiers.get('resnet18')
    base_model = ResNet18(input_shape=input_shape, 
                          weights=None, 
                          include_top=False)

    x = base_model(input_image)
    x = L.GlobalAveragePooling2D()(x)
    output = L.Dense(1, activation='sigmoid')(x)
    
    model = Model(inputs=input_image, outputs=output)
    
    return model
```,
     caption: [
      ResNet18 model za klasifikaciju slika
  ],
  supplement: [Kod]
)

Model je modifikovan za binarnu klasifikaciju (melanom/nije melanom). Korišćen je ResNet18 model sa ImageNet težinama, ali bez poslednjeg klasifikacionog sloja. Dodat je GlobalAveragePooling2D sloj za smanjenje dimenzionalnosti, i završni Dense sloj sa sigmoid aktivacijom za binarnu klasifikaciju.


*Priprema podataka i predikcija*

#figure(
  placement: none,

```
HEIGHT = 256
WIDTH = 256
CHANNELS = 3
BATCH_SIZE = 64

eval_datagen = ImageDataGenerator(rescale=1./255)

eval_generator=eval_datagen.flow_from_dataframe(
    dataframe=eval_df,
    directory='to_explain/',
    x_col='image_name',
    y_col='target',
    class_mode='binary', 
    batch_size=BATCH_SIZE,   
    target_size=(HEIGHT, WIDTH),
    shuffle=False,
    seed=SEED)
```,
     caption: [
      Priprema podataka za evaluaciju
  ],
  supplement: [Kod]
)

Kreira se generator podataka koji učitava slike. Slike se skaliraju na opseg [0,1] deljenjem sa 255. Podaci se učitavaju iz DataFrame-a koji sadrži imena slika i njihove oznake. shuffle=False održava redosled podataka konstantnim.

#figure(
  placement: none,

```
eval_df['preds'] = model.predict(eval_generator)
```,
     caption: [
      Priprema podataka za evaluaciju
  ],
  supplement: [Kod]
)

Model nakon treniranja daje predikcije za slike iz generatora. Predikcije se dodaju u DataFrame za dalju analizu.


*Shap Objašnjenjenja*

Shap explainer se koristi za objašnjavanje odluka modela. U ovom slučaju, koristi se DeepExplainer koji je specifično dizajniran za deep learning modele. Kao referentna tačka koristi se set pozadinskih slika (background) kako bi se dobile relevantne SHAP vrednosti.

#figure(
  placement: none,

```
e = shap.GradientExplainer(model, background)
shap_values = e.shap_values(background)
image_plot(shap_values, background[:10], labels=lbls, preds=eval_df['preds'].values[:10].reshape(10, 1))
```,
     caption: [
      Priprema podataka za evaluaciju i objašnjavanje modela pomoću SHAP-a
  ],
  supplement: [Kod]
)

Vizuelizacija SHAP vrednosti omogućava korisnicima da razumeju koje delove slike model smatra najbitnijim za svoju odluku. Na primer, crvene oblasti na slici melanoma ukazuju na karakteristične znakove melanoma (povećavaju verovatnoću melanoma), dok plave oblasti ukazuju na zdravu kožu (smanjuju verovatnoću melanoma) (Slika 7).

= Kontrafaktualna objašnjenja i adversarijalni napadi

Kontrafaktualna objašnjenja i adversarijalni napadi su tehnike koje se koriste za razumevanje i interpretaciju modela mašinskog učenja generisanjem primera koji su bliski originalnom ulazu, ali dovode do različitih ishoda.

Kontrafaktualna objašnjenja pružaju scenarije "šta ako" koji pokazuju kako je potrebno promeniti ulazne karakteristike da bi se postigla drugačija predikcija. Na primer, ako je zahtev za kredit odbijen, kontrafaktualno objašnjenje može ukazati da bi kredit bio odobren ako bi prihod podnosioca zahteva bio veći za $dollar$10,000. Ovo pomaže korisnicima da razumeju promene potrebne za promenu odluke modela i može biti korisnije od tradicionalnih objašnjenja.

Adversarijalni napadi, s druge strane, uključuju pravljenje malih, često neprimetnih promena u ulaznim podacima kako bi se model naveo na pogrešne predikcije. Ovi napadi ističu ranjivosti modela mašinskog učenja i mogu se koristiti za poboljšanje robusnosti modela. Na primer, dodavanje blage šumove slici može uzrokovati da model pogrešno klasifikuje sliku, otkrivajući slabosti u sposobnosti modela da generalizuje.

Obe tehnike su vredne za poboljšanje transparentnosti, robusnosti i pouzdanosti modela mašinskog učenja, posebno u kritičnim domenima kao što su finansije, zdravstvo.


#figure(
  placement: none,
  image("xai2.svg", width: 60%),
    caption: [
     Princip rada kontrafaktualnih objašnjenja - Generisanje primera koji dovode do različitih ishoda. U ovom slucaju promena godina dovodi do promene odluke tako da više nema srčanog udara.
  ],
  supplement: [Slika]
) <figure>


#figure(
  placement: none,

```
input_datapoint = X_test[0:1]
cf = explainer.generate_counterfactuals(
    input_datapoint,
    total_CFs=3,
    desired_class="opposite"
)

features_to_vary = ['avg_glucose_level', 'bmi', 'smoking_status_smokes']
permitted_range = {
    'avg_glucose_level': [50,250],
    'bmi': [18, 35]
}

```,
     caption: [
      Generisanje kontrafaktualnih primera za objašnjenje modela. U ovom slučaju, menjaju se karakteristike pacijenta kako bi se postigla suprotna klasifikacija.
  ],
  supplement: [Kod]
)

= Layerwise Relevance Propagation

Layerwise Relevance Propagation (LRP) je tehnika za objašnjavanje odluka neuronskih mreža. Osnovna ideja LRP-a je da pomaže u razumevanju zašto je neuronska mreža donela određenu odluku tako što "unazad" prolazi kroz slojeve mreže, od izlaza ka ulazu, i pokazuje koliko je svaki ulazni piksel ili karakteristika doprineo konačnoj odluci. To funkcioniše tako što se "relevantnost" distribuira unazad kroz mrežu, očuvavajući ukupnu sumu relevantnosti između slojeva.

#figure(
  placement: none,
  image("Neural net.png", width: 60%),
    caption: [
     Neuroni u neuronskoj mreži sa doprinosima relevantnosti],
  supplement: [Slika]
) <figure>

U primeru iznad (Slika 9), vidimo neuronsku mrežu sa četiri sloja: ulazni sloj, dva skrivena sloja i izlazni sloj. LRP se koristi za određivanje koliko svaki ulazni piksel doprinosi konačnoj odluci mreže. Na primer, ako je mreža klasifikovala sliku kao "mačka", LRP može pokazati koji delovi slike su bili najvažniji za tu odluku, kao što su uši, oči ili rep mačke.

Počinjemo od izlaznog neurona ($f(x)=0.8$), u ovom slučaju to bi značilo je verovatnoća da se radi o mački 80% odnosno 20% da se ne radi o mački. Tu funkciju dodeljujemo varijabli _Relavnce Score_ (vrednost doprinosa), koja je na stepenu 4 zato što se radi o poslednjem nivou (četvrtom po redu). Nakon toga računamo _Relevance Score_ za svaki prethodni nivo, odnosno sloj po sledećoj formuli:

$ R_i^(l) = sum_j z_(i j)/ (sum_i'z_(i' j))  R_j^(l+1) $ gde je $z_(i j)$ težina između i-tog i j-tog neurona odnosno $z_(i j)= x_i^(l) w_(i j)^(l,l+1) $, a $R_i^(l)$ je Relevance Score za i-ti neuron u l-tom sloju.

U prvoj iteraciji predposlednji sloj ima indeks l dok poslednji ima indeks l+1. U svakoj narednoj iteraciji l se smanjuje za 1. Na kraju, kada se dođe do prvog sloja, Relevance Score za svaki piksel je izračunat i može se koristiti za vizualizaciju. Pikseli sa većim Relevance Score-om su oni koji su bili najvažniji za konačnu odluku mreže. Bitno je napomenuti i da suma svih Relevance Score-ova u svakom sloju mora biti jednaka Relevance score-u iz poslednjeg nivoa odnosno 0.8 u našem slučaju. 

LRP ne radi samo kod perceptrona već i kod konvolucionih mreža.

#figure(
  placement: none,
  image("Screenshot_20250118_135820.png", width: 60%),
    caption: [
     Priper progapacije bitnosti u neuronskoj mreži],
  supplement: [Slika]
) <figure>

== Primer



== Heading: second level
#lorem(20)

=== Heading: third level

==== Paragraph
#lorem(20)
v
#lorem(20)

= Math

*Inline:* Let $a$, $b$, and $c$ be the side
lengths of right-angled triangle. Then, we know that: $a^2 + b^2 = c^2$

*Block without numbering:*

#math.equation(block: true, numbering: none, [
    $
    sum_(k=1)^n k = (n(n+1)) / 2
    $
  ]
)

*Block with numbering:*

As shown in @equation.

$
sum_(k=1)^n k = (n(n+1)) / 2
$ <equation>

*More information:*
- #link("https://typst.app/docs/reference/math/equation/")


= Citation

You can use citations by using the `#cite` function with the key for the reference and adding a bibliography. Typst supports BibLateX and Hayagriva.#cite(<Vaswani2017AttentionIA>)

```typst
#bibliography("bibliography.bib")
```

Single citation @Vaswani2017AttentionIA. Multiple citations @Vaswani2017AttentionIA @hinton2015distilling. In text #cite(<Vaswani2017AttentionIA>, form: "prose")

*More information:*
- #link("https://typst.app/docs/reference/meta/bibliography/")
- #link("https://typst.app/docs/reference/meta/cite/")

= Figures and Tables


#figure(
  placement: none,
  table(
    align: center,
    columns: (auto, auto),
    row-gutter: (2pt, auto),
    stroke: 0.5pt,
    inset: 5pt,
    [header 1], [header 2],
    [cell 1], [cell 2],
    [cell 3], [cell 4],
  ),
  caption: [#lorem(5)]
) <table>

#figure(
  placement: none,
  image("image.png", width: 30%),
  caption: [#lorem(7)]
) <figure>

*More information*

- #link("https://typst.app/docs/reference/meta/figure/")
- #link("https://typst.app/docs/reference/layout/table/")

= Referencing

// @figure #lorem(10), @table.

*More information:*

- #link("https://typst.app/docs/reference/meta/ref/")

= Lists

 

*Numbered list*

+ #lorem(10)
+ #lorem(8)
+ #lorem(12)

*More information:*
- #link("https://typst.app/docs/reference/layout/enum/")
- #link("https://typst.app/docs/reference/meta/cite/")


// Add bibliography and create Bibiliography section
#bibliography(title: "Literatura","bibliography.bib")

// Create appendix section
#show: arkheion-appendices
=

== Appendix section

#lorem(100)

