= Layerwise Relevance Propagation

Layerwise Relevance Propagation (LRP) je tehnika za objašnjavanje odluka neuronskih mreža. Osnovna ideja LRP-a je da pomaže u razumevanju zašto je neuronska mreža donela određenu odluku tako što "unazad" prolazi kroz slojeve mreže, od izlaza ka ulazu, i pokazuje koliko je svaki ulazni piksel ili karakteristika doprineo konačnoj odluci. To funkcioniše tako što se "relevantnost" distribuira unazad kroz mrežu, očuvavajući ukupnu sumu relevantnosti između slojeva.

#figure(
  placement: none,
  image("assets/Neural net.png", width: 60%),
  caption: [
    Neuroni u neuronskoj mreži sa doprinosima relevantnosti
  ],
  supplement: [Slika]
) <figure-lrp-neural-net>

U primeru iznad (@figure-lrp-neural-net), vidimo neuronsku mrežu sa četiri sloja: ulazni sloj, dva skrivena sloja i izlazni sloj. LRP se koristi za određivanje koliko svaki ulazni piksel doprinosi konačnoj odluci mreže. Na primer, ako je mreža klasifikovala sliku kao "mačka", LRP može pokazati koji delovi slike su bili najvažniji za tu odluku, kao što su uši, oči ili rep mačke.

== Matematička formulacija

Počinjemo od izlaznog neurona ($f(x)=0.8$), u ovom slučaju to bi značilo je verovatnoća da se radi o mački 80% odnosno 20% da se ne radi o mački. Tu funkciju dodeljujemo varijabli _Relevance Score_ (vrednost doprinosa), koja je na stepenu 4 zato što se radi o poslednjem nivou (četvrtom po redu). Nakon toga računamo _Relevance Score_ za svaki prethodni nivo, odnosno sloj po sledećoj formuli:

$ R_i^(l) = sum_j z_(i j)/ (sum_i'z_(i' j)) R_j^(l+1) $

gde je $z_(i j)$ težina između i-tog i j-tog neurona odnosno $z_(i j)= x_i^(l) w_(i j)^(l,l+1)$, a $R_i^(l)$ je Relevance Score za i-ti neuron u l-tom sloju.

U prvoj iteraciji predposlednji sloj ima indeks l dok poslednji ima indeks l+1. U svakoj narednoj iteraciji l se smanjuje za 1. Na kraju, kada se dođe do prvog sloja, Relevance Score za svaki piksel je izračunat i može se koristiti za vizualizaciju. Pikseli sa većim Relevance Score-om su oni koji su bili najvažniji za konačnu odluku mreže. Bitno je napomenuti i da suma svih Relevance Score-ova u svakom sloju mora biti jednaka Relevance score-u iz poslednjeg nivoa odnosno 0.8 u našem slučaju.

LRP ne radi samo kod perceptrona već i kod konvolucionih mreža.

#figure(
  placement: none,
  image("assets/Screenshot_20250118_135820.png", width: 60%),
  caption: [
    Primer propagacije bitnosti u neuronskoj mreži
  ],
  supplement: [Slika]
) <figure-lrp-propagation>

== Primena LRP-a

LRP se može primeniti na različite tipove neuronskih mreža, uključujući:

- *Konvolucione neuronske mreže (CNN)*: Za analizu slika i identifikaciju važnih regiona
- *Rekurentne neuronske mreže (RNN)*: Za razumevanje vremenskih sekvenci i tekstualnih podataka
- *Potpuno povezane mreže*: Za tabularне podatke i opšte klasifikacione zadatke

== Prednosti LRP-a

- *Konzervacija relevantnosti*: Suma relevantnosti ostaje konstantna kroz sve slojeve
- *Model-specific*: Direktno koristi arhitekturu mreže za objašnjenje
- *Vizuelna interpretabilnost*: Omogućava intuitivnu vizualizaciju važnih regiona

== Ograničenja

- *Zavisnost od arhitekture*: LRP mora biti prilagođen za različite tipove slojeva
- *Računska složenost*: Može biti zahtevno za vrlo duboke mreže
- *Izbor pravila propagacije*: Različita pravila mogu dati različite rezultate

#figure(
  placement: none,
  image("assets/Screenshot_20250118_141431.png", width: 80%),
  caption: [
    Primer primene LRP-a na sliku - Prikazuje koje delove slike mreža koristi za svoju odluku
  ],
  supplement: [Slika]
) <figure-lrp-example>
