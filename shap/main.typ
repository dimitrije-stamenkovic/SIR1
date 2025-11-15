= SHAP

== SHAP Vrednosti

SHAP model uzima ideju iz 50-ih godina prošlog veka gde _Lloyd Shapley_ predstavlja koncept *SHAP vrednosti* za šta i dobija Nobelovu nagradu iz oblasti ekonomije 1951 godine. Zamislimo grupu ljudi koja se takmiči u nekoj igri, recimo da je to kviz Potera gde je tim od više igrača (recimo 3) uzeo nagradu od 100 eura. Imamo problem kako podeliti osvojenu zaradu tako da svako dobije onoliko koliko je doprineo.

*Koraci za izračunavanje SHAP vrednosti:*

1. Lista svih mogućih podskupova igrača ($2^n$ gde je n broj igrača, u ovom slučaju $2^3$ = 8):

- Prazan skup: {}
- Jedan igrač: {#text(fill: red)[Crveni]}, {#text(fill: green)[Zeleni]}, {#text(fill: blue)[Plavi]}
- Parovi igrača: {#text(fill: red)[Crveni], #text(fill: green)[Zeleni]}, {#text(fill: red)[Crveni], #text(fill: blue)[Plavi]}, {#text(fill: green)[Zeleni], #text(fill: blue)[Plavi]}
- Svi igrači: {#text(fill: red)[Crveni], #text(fill: green)[Zeleni], #text(fill: blue)[Plavi]}

2. Lista svih mogućih permutacija igrača:

- Crveni, Zeleni, Plavi
- Crveni, Plavi, Zeleni
- Zeleni, Crveni, Plavi
- Zeleni, Plavi, Crveni
- Plavi, Crveni, Zeleni
- Plavi, Zeleni, Crveni

3. Nasumične vrednosti za svaki podskup:

- V({}) = 0
- V({#text(fill: red)[Crveni]}) = 20
- V({#text(fill: green)[Zeleni]}) = 15
- V({#text(fill: blue)[Plavi]}) = 25
- V({#text(fill: red)[Crveni], #text(fill: green)[Zeleni]}) = 40
- V({#text(fill: red)[Crveni], #text(fill: blue)[Plavi]}) = 50
- V({#text(fill: green)[Zeleni], #text(fill: blue)[Plavi]}) = 45
- V({#text(fill: red)[Crveni], #text(fill: green)[Zeleni], #text(fill: blue)[Plavi]}) = 100

4. Izračunavanje Shapley vrednosti za svakog igrača:

Prema definiciji marginalni doprinos računa se preko izraza:

$ Delta v_i (S) = v(S union {i})-v(S) $

Marginalni doprinos $Delta v_i (S)$ igrača $i$ računa se kao razlika $v(S union {i})$ i $v(S)$. Gde $v(S)$ je vrednost skupa $S$. A $v(S union {i})$ je vrednost skupa $S$ sa dodatom vrednoscu za igrača $i$.

$ phi.alt_i (v) = sum_(S subset.eq N \\ {i}) (|S|!(|N|-|S| - 1)!)/(|N|!) (v(S union {i})-v(S)) $

- $|S|!$ : Broj permutacija skupa $S$ pre dodavanja ${i}$
- $(|S|!(|N|-|S| - 1)!)$ : Broj načina kako preostali igrači mogu biti dodati
- $|N|!$ : Broj mogućih permutacija u podskupu

Kada formulu primenimo na naš primer, dobićemo:

$ phi.alt_"crveni" (v) = 1/3((v({#text(fill: red)["Crveni"]})-v(emptyset))\ +(v({#text(fill: red)["Crveni"],#text(fill: green)["Zeleni"]})-v(#text(fill: green)["Zeleni"]))\ +(v({#text(fill: red)["Crveni"],#text(fill: blue)["Plavi"]})-v(#text(fill: blue)["Plavi"]))\ +(v({#text(fill: red)["Crveni"],#text(fill: green)["Zeleni"],#text(fill: blue)["Plavi"]})-v(#text(fill: green)["Zeleni"],#text(fill: blue)["Plavi"]))) $

$ phi.alt_"crveni" (v) = 1/3!(20+(40-15)+(50-25)+(100-45))\ = 1/6(20+25+25+55) = 125/6 approx 20,83 $

SHAP vrednosti računamo istom metodom i za ostale igrače:

$ phi.alt_"zeleni" (v) = 1/6(15+20+20+50) = 105/6 approx 17,5 $
$ phi.alt_"plavi" (v) = 1/6(25+30+30+60) = 145/6 approx 24,17 $

Dakle pojedinačni doprinosi svakog od igrača su:

- #text(fill: red)[Crveni]: 20,83 €
- #text(fill: green)[Zeleni]: 17,5 €
- #text(fill: blue)[Plavi]: 24,17 €

== SHAP kod tabularnih podataka

Shapley vrednosti lako možemo prebaciti na XAI. Igrači sada postaju atributi (_features_), dok doprinosi postaju vrednosti koje se odnose na to koliko je sam atribut bitan u rezultatu predikcije.

Na primer, ako imamo model koji predviđa verovatnoću srčanog udara na osnovu atributa kao što su godine, pol, holesterol, krvni pritisak, itd., možemo koristiti SHAP vrednosti da objasnimo doprinos svakog atributa.

#figure(
  placement: none,
  ```python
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
    Objašnjavanje tabularnih podataka pomoću SHAP-a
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

== SHAP kod slika

SHAP Image Explainer je metoda koja koristi SHAP vrednosti za objašnjavanje odluka modela koji rade sa slikama. Ova metoda omogućava vizualizaciju doprinosa pojedinih piksela ili segmenata slike na odluku modela. Evo kako SHAP Image Explainer funkcioniše:

1. *Segmentacija slike*:
  - Prvi korak je podela slike na segmente (super-piksele). Segmentacija grupiše slične piksele zajedno, stvarajući regije koje imaju slične karakteristike. Na primer, na slici melanoma, segmentacija može podeliti sliku na delove kao što su lezija, okolna koža, ili drugi objekti.

2. *Generisanje novih modifikovanih slika*:
  - Nakon segmentacije, SHAP Image Explainer generiše nove verzije slike tako što nasumično uključuje ili isključuje segmente. Na primer, jedan segment može biti zamračen ili obrisan, dok drugi ostaje vidljiv. Kreira se mnoštvo takvih verzija sa različitim segmentima koji su isključeni ili uključeni.

3. *Predikcije svih modifikacija*:
  - Svaka modifikovana slika se prosleđuje kroz model i dobija se predikcija. SHAP Image Explainer prati kako promene u segmentima slike utiču na izlaz modela. Na primer, može se pratiti kako uklanjanje segmenta koji sadrži leziju utiče na odluku modela da li je na slici melanom ili ne.

4. *Izračunavanje SHAP vrednosti*:
  - Na osnovu dobijenih predikcija, SHAP Image Explainer izračunava SHAP vrednosti za svaki segment. SHAP vrednosti kvantifikuju doprinos svakog segmenta odluci modela. Na primer, segment koji sadrži leziju može imati visoku SHAP vrednost, što znači da značajno doprinosi odluci modela da je na slici melanom.

5. *Vizualizacija važnih segmenata*:
  - Na kraju, SHAP Image Explainer prikazuje segmente koji su najviše uticali na odluku modela. Ovo se obično predstavlja kao "toplota" preko segmenta: segmenti koji su važni za odluku obeleženi su svetlijim ili toplijim bojama, dok manje bitni segmenti ostaju tamni ili transparentni.

SHAP Image Explainer omogućava korisnicima da vizualno razumeju koje delove slike model smatra najbitnijim za svoju odluku. Ovo je posebno korisno u aplikacijama kao što su medicinska dijagnostika, gde je važno razumeti koje delove slike (npr. rendgen snimka) model koristi za donošenje odluke.

#figure(
  placement: none,
  image("assets/Screenshot_20250111_191845.png", width: 80%),
  caption: [
    SHAP na primeru slika melanoma - Ljubičasto/roze su tačkice koje je _SHAP_ okarakterisao kao melanom.
  ],
  supplement: [Slika]
) <figure-shap-melanoma>

=== Definisanje modela

#figure(
  placement: none,
  ```python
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

=== Priprema podataka i predikcija

#figure(
  placement: none,
  ```python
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
  ```python
eval_df['preds'] = model.predict(eval_generator)
```,
  caption: [
    Predickija modela
  ],
  supplement: [Kod]
)

Model nakon treniranja daje predikcije za slike iz generatora. Predikcije se dodaju u DataFrame za dalju analizu.

=== SHAP Objašnjenja

SHAP explainer se koristi za objašnjavanje odluka modela. U ovom slučaju, koristi se GradientExplainer koji je specifično dizajniran za deep learning modele. Kao referentna tačka koristi se set pozadinskih slika (background) kako bi se dobile relevantne SHAP vrednosti.

#figure(
  placement: none,
  ```python
e = shap.GradientExplainer(model, background)
shap_values = e.shap_values(background)
image_plot(shap_values, background[:10], labels=lbls, preds=eval_df['preds'].values[:10].reshape(10, 1))
```,
  caption: [
    Priprema podataka za evaluaciju i objašnjavanje modela pomoću SHAP-a
  ],
  supplement: [Kod]
)

Vizuelizacija SHAP vrednosti omogućava korisnicima da razumeju koje delove slike model smatra najbitnijim za svoju odluku. Na primer, crvene oblasti na slici melanoma ukazuju na karakteristične znakove melanoma (povećavaju verovatnoću melanoma), dok plave oblasti ukazuju na zdravu kožu (smanjuju verovatnoću melanoma) (@figure-shap-melanoma).
