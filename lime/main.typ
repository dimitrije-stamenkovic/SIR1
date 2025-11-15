= LIME

Local interpretable model-agnostic explanation (LIME) je XAI algoritam koji objašnjava black box modele. LIME je po sebi model-agnostic model koji lokalno pokušava da objasni konkretnu individualnu predpostavku.

#figure(
  placement: none,
  image("assets/XAI-Page-2.drawio.svg", width: 100%),
  caption: [
    Princip rada LIME modela - kompleksni modeli se mapiraju na linearni model odnosno gleda se konkretni slučaj na lokalnom nivou. Linearni model koji se koristi lokalno se često naziva _surogat_ model.
  ],
  supplement: [Slika]
) <figure-lime-principle>

*Osobine LIME-a:*

- Radi kod svakog black-box modela
- Radi po principu komparacije ulaza i izlaza (ne zalazi u specifičnosti black-box modela)
- Radi kod različitih tipova podataka (tekst, slika)
- Pruža uvid u rad black-box modela
- Objašnjivosti iako merodavne na lokalnom nivou ne oslikavaju uvek globalni nivo

== Matematička interpretacija

$ "explanation"(x) = arg min_(g in G) L(f,g,pi_x) + Omega(g) $

Izraz dat pod (1) opisuje LIME matematički. Kako bi jednostavnije objasnili navedenu formulu predpostavićemo da crvena tačka (@figure-lime-training) predstavlja referentnu tačku na koju se $ "explanation"(x)$ odnosi. Obzirom da se radi o srčanom udaru, tu tačku će opisati godine, pol i pridružene bolesti. Kompleksni model (globalni model) dat je notacijom $f$, dok je lokalni model označen slovom $g$. Kako je $g in G$, kažemo da $g$ dolazi iz skupa interopabilnih modela koji su po svojoj implementaciji lako objašnjivi. Prva loss funkcija $L(f,g,pi_x)$ odnosi se na aproksimaciju kompleksnog modela $f$ na jednostavniji model $g$ u okruženju naše tačke $x$, drugim rečima želimo dobiti dobru predpostavku u okruženju $pi_x$. Druga loss funkcija $Omega(g)$ služi za regularizciju surogat modela kako bi model ostao što jednostavniji. Na primer ukoliko se radi o linearnoj regresiji loss funkcija $Omega(g)$ bi sve atribute koji ne doprinose predpostavki izostavila iz modela a ostavila one atribute koji su bitni. Dok ukoliko bi se radilo o stablu odlučivanja ova loss funkcija bi težila što manjoj dubini stabla. Dakle $Omega$ predstavlja meru kompleksnosti i kako je naš cilj smanjenje kompleksnosti tragaćemo za što jednostavnijim modelom $arg min_(g in G)$.

#figure(
  placement: none,
  image("assets/XAI-Page-3.drawio.svg", width: 40%),
  caption: [
    Treniranje surogat modela
  ],
  supplement: [Slika]
) <figure-lime-training>

Na @figure-lime-training vidimo prvi korak u treniranju surogat modela a to je generasanje slučajnih tačaka (žuta boja) u okruženju naše referentne tačke ( $L(f,g,pi_x)$ ). Tačke su slučajno generisane promenom ulaznih podataka. Težina koja im se pridružuje označava razdaljinu od referentne tačke. Po generisanju podataka (tačaka), podaci se propuštaju kroz kompleksi model $f$, tako će sve tačke sa desne strane linije razgraničenja biti okarakterisane kao da nije došlo do srčanog udara dok sve sa leve strane kao jeste.

$ L(f,g,pi_x) = sum pi_x (z)(f(z) - g(z'))^2 $

Kod izraza (2) vidimo kako dolazimo do mere verodostojnosti izmedju složenog modela $f$ i prostog $g$. Što je razlika kvadrata između predikcija složenog i prostog/surogat modela manja to je aproksimacija bolja.

== Ograničenja

- Lokalnost - Ovo može biti jedan od problema kod korišćenje LIME-a nad tabularnim podacima. Kod velikih količina podataka ne možemo biti sigurni, pa tako lokalnost može pokrivati ogroman broj tačaka što dovodi do toga da zapravo nemamo lokalnost.
- Nelinearnost - Obzirom da $G$ predstavlja skup linearnih modela, u nekim slučajevima ukoliko je sam model koji se objašnjava visoko nelinearan (uključujući lokalne delove) objašnjenja mogu biti netačna.
- Pogrešno generisanje tačaka - Obzirom da se tačke generišu po principu normalne raspodele, ovo može dovesti do toga da generisane tačke ne doprinose objašnjavavanju lokalnog modela.
- Nestabilnost - Dokazano je da dve relativno susedne tačke mogu dati skroz različite rezultate. Ukoliko bi se procedura ponovila tačke bi se opet slučajno generisale pa je samim tim teško imati uvid u samo odlučivanje.

== LIME kod tabularnih podataka

1. Odabir uzorka (instance)

- Prvo biramo uzorak iz skupa podataka za koji želimo da dobijemo objašnjenje modelove odluke. Na primer, ako je naš model klasifikator koji predviđa da li će doći do srčanog udara, možemo odabrati jednog pacijenta i pokušati da razumemo zašto je model odlučio da (ne)dolazi do srčanog udara kod njega.

2. Generisanje novih modifikovanih podataka

- LIME kreira nove (testne) uzorke blizu izabrane instance tako što nasumično menja vrednosti karakteristika (feature) izabrane instance. Na primer, u našem slučaju generisaće se novi podaci koji su po karakteristikama blizu odabrane instance.

3. Dobijanje predikcija za sintetičke uzorke

- Svaka od testnih instanci (kreirane tokom LIME procesa) prolazi kroz originalni model, i beleže se njihove predikcije. Ove predikcije se koriste za razumevanje kako promene u različitim feature-ima utiču na modelovu odluku.

4. Treniranje lokalnog linearnog modela

- LIME koristi testne uzorke i njihove predikcije da trenira jednostavan linearni model (npr. linearna regresija), koji može da aproksimira odluku originalnog modela u blizini odabrane instance. Ovaj lokalni model se fokusira samo na objašnjavanje ponašanja modela za konkretan uzorak, a ne globalno ponašanje celog modela.

5. Izračunavanje važnosti feature-a

- Linearni model određuje koeficijente koji pokazuju koliko svaka promena u vrednostima karakteristika utiče na promenu izlaza modela. LIME koristi ove koeficijente da odredi važnost pojedinih karakteristika za odluku. Na primer, može da pokaže da su holesterol i godine najbitniji uzroci za srčani udar.

6. Vizualizacija objašnjenja

- Na kraju, LIME daje objašnjenje u @Molnar obliku grafikona ili tabele, gde se vidi kako svaka karakteristika doprinosi predikciji. Na primer, može da prikaže da "visok holesterol" negativno doprinosi odluci.

#figure(
  placement: none,
  ```python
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

Kod prikazan iznad prikazuje kako se koristi LIME na tabularnim podacima. Prvo se kreira model, zatim se trenira model na podacima, i na kraju se koristi LimeTabular klasa za objašnjavanje modela. Prikazuje objašnjenje za poslednjih 20 instanci iz test skupa. @figure-lime-tabular prikazuje LIME vizualizacije.

#figure(
  placement: none,
  image("assets/Screenshot_20241013_120239.png", width: 80%),
  caption: [
    LIME kod tabularnih podataka
  ],
  supplement: [Slika]
) <figure-lime-tabular>

Na @figure-lime-tabular vidimo da je LIME naranžastom bojom označio atribute koji su bili u korist predikcije dok su plave linije u suprotnosti predikcije.

== LIME kod slika

LIME se uspešno može primeniti i na slikama. Sam tok algoritma izgleda:

1. Segmentacija slike

- LIME uzima originalnu sliku i deli je na segmente (super-piksele). Svaki segment je deo slike koji sadrži slične piksele. Na primer, ako je na slici pas, segmentacija može da podeli sliku na delove kao što su telo psa, pozadina, ili okolni objekti.

2. Generisanje novih modifikovanih slika

- LIME zatim stvara modifikovane verzije slike tako što slučajno isključuje (maskira) neke segmente. Na primer, jedan segment može biti zamračen ili obrisan, dok drugi ostaje vidljiv. Kreira se mnoštvo takvih verzija sa različitim segmentima koji su isključeni ili uključeni.

3. Predikcije svih modifikacija

- Svaka modifikovana slika se prosleđuje kroz model i dobija se predikcija. LIME prati kako promene u segmentima slike utiču na izlaz modela.

4. Linearni model za interpretaciju

- Na osnovu dobijenih predikcija, LIME konstruše linearan model koji pokušava da aproksimira izlaz originalnog modela u blizini datog uzorka (originalne slike). Linearni model određuje koje segmente slike najviše doprinose odluci originalnog modela.

5. Vizualizacija važnih segmenata

- Na kraju, LIME prikazuje segmente koji su najviše uticali na odluku modela. Ovo se obično predstavlja kao "toplota" preko segmenta: segmenti koji su važni za odluku obeleženi su svetlijim ili toplijim bojama, dok manje bitni segmenti ostaju tamni ili transparentni.

#figure(
  placement: none,
  image("assets/Screenshot_20240929_154815.png", width: 80%),
  caption: [
    LIME na primeru slike tumora mozga - Zeleni segmenti su oni koji idu u korist tumora, dok crveni označavaju kontra argument (segment koji više ide u smeru da nema tumora)
  ],
  supplement: [Slika]
) <figure-lime-brain-tumor>

=== Učitavanje podataka

Kreirana je klasa BrainTumorDataset koja nasleđuje _torch.utils.data.Dataset_ klasu.
Dataset učitava slike iz dva foldera:
"yes" (slike sa tumorom)
"no" (slike bez tumora)

Slike se transformišu po sledećim koracima:

- Menjanje veličine na 224x224 piksela
- Konverzija u tenzor
- Normalizacija prema ImageNet statistikama

DataLoader omogućava učitavanje slika u batch-evima od 32.

=== Definisanje modela

Koristi se ResNet50 model predtreniran na ImageNet dataset-u.
Zamrzavaju se težine svih slojeva osim poslednjeg, kako bi se model prilagodio novom problemu klasifikacije tumora mozga.

Modifikuje se poslednji fully-connected sloj:

```python
model.fc = nn.Sequential(
    nn.Linear(2048, 512),  # Redukcija dimenzionalnosti
    nn.ReLU(),             # Nelinearna aktivacija
    nn.Dropout(0.4),       # Sprečavanje overfitting-a
    nn.Linear(512, 1),     # Izlazni sloj za binarnu klasifikaciju
    nn.Sigmoid()           # Aktivacija za verovatnoću [0,1]
)
```

=== Proces treniranja

Model se trenira kroz 10 epoha. U svakoj od epoha postavljen je režim treniranja. Dok je za svaki batch postavljeno: Forward pass kroz model, Računanje _Binary Cross Entropy_ gubitka, _Backpropagation_, ažuriranje težina optimizerom. Prati se prosečan gubitak po epohi i tačnost klasifikacije.

=== Objašnjavanje modela

LIME objašnjava pojedinačne predikcije modela kroz:

1. Generisanje perturbovanih verzija ulazne slike
2. Dobijanje predikcija modela za te perturbacije
3. Kreiranje interpretabilnog lokalnog modela

#figure(
  placement: none,
  ```python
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

=== Rezultati

- Visoka tačnost (93.28%) nakon 10 epoha treniranja
- Sposobnost da identifikuje relevantne regione na MRI snimcima
- Interpretabilne rezultate kroz LIME vizualizacije koje pokazuju koje delove slike model koristi za donošenje odluka
