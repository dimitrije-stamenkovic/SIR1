= Kontrafaktualna objašnjenja i adversarijalni napadi

Kontrafaktualna objašnjenja i adversarijalni napadi su tehnike koje se koriste za razumevanje i interpretaciju modela mašinskog učenja generisanjem primera koji su bliski originalnom ulazu, ali dovode do različitih ishoda.

Kontrafaktualna objašnjenja pružaju scenarije "šta ako" koji pokazuju kako je potrebno promeniti ulazne karakteristike da bi se postigla drugačija predikcija. Na primer, ako je zahtev za kredit odbijen, kontrafaktualno objašnjenje može ukazati da bi kredit bio odobren ako bi prihod podnosioca zahteva bio veći za \$10,000. Ovo pomaže korisnicima da razumeju promene potrebne za promenu odluke modela i može biti korisnije od tradicionalnih objašnjenja.

Adversarijalni napadi, s druge strane, uključuju pravljenje malih, često neprimetnih promena u ulaznim podacima kako bi se model naveo na pogrešne predikcije. Ovi napadi ističu ranjivosti modela mašinskog učenja i mogu se koristiti za poboljšanje robusnosti modela. Na primer, dodavanje blage šumove slici može uzrokovati da model pogrešno klasifikuje sliku, otkrivajući slabosti u sposobnosti modela da generalizuje.

Obe tehnike su vredne za poboljšanje transparentnosti, robusnosti i pouzdanosti modela mašinskog učenja, posebno u kritičnim domenima kao što su finansije, zdravstvo.

#figure(
  placement: none,
  image("assets/xai2.svg", width: 60%),
  caption: [
    Princip rada kontrafaktualnih objašnjenja - Generisanje primera koji dovode do različitih ishoda. U ovom slučaju promena godina dovodi do promene odluke tako da više nema srčanog udara.
  ],
  supplement: [Slika]
) <figure-counterfactual-principle>

== Implementacija kontrafaktualnih objašnjenja

Kontrafaktualna objašnjenja se mogu generisati pomoću različitih tehnika. Jedan od pristupa je korišćenje optimizacionih algoritama koji traže najmanje izmene ulaznih podataka koje bi dovele do željene predikcije.

#figure(
  placement: none,
  ```python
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

Kod prikazan iznad demonstrira kako se koriste kontrafaktualna objašnjenja u praksi. Prvo se odabire instanca za koju želimo da generišemo objašnjenja. Zatim se definiše koje karakteristike mogu da se menjaju i u kom opsegu. Na kraju, algoritam pronalazi minimalne promene koje bi dovele do suprotne klasifikacije.

== Prednosti kontrafaktualnih objašnjenja

- *Intuitivnost*: Kontrafaktualna objašnjenja su prirodna i laka za razumevanje jer odgovaraju na pitanje "šta bi se moralo promeniti da bi rezultat bio drugačiji?"
- *Akciona*: Pružaju konkretne smernice kako promeniti ulazne podatke da bi se postigao željeni ishod
- *Model-agnostic*: Mogu se primeniti na bilo koji tip modela mašinskog učenja

== Izazovi

- *Realističnost*: Nije uvek moguće ili realno promeniti određene karakteristike (npr. godine starosti)
- *Računska složenost*: Pronalaženje optimalnih kontrafaktualnih primera može biti računski zahtevno
- *Višestruka rešenja*: Može postojati više načina da se postigne isti cilj, što otežava izbor najboljeg objašnjenja
