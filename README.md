# Datasentteri
Nimiäisleikki selaimessa. Vastaukset tallennetaan Supabaseen, ja kaikki vieraat näkevät yhteisen listan.

## Supabase-asennus

1. Avaa tämän sivun Supabase-projektin **SQL Editor**, liitä `supabase/schema.sql` ja suorita se.
2. Projektin URL ja julkinen publishable-avain on asetettu `index.html`-tiedostoon.
3. GitHub Pages julkaisee sivun repoon tehtyjen muutosten jälkeen.

Älä koskaan lisää `service_role`-avainta selaimessa käytettävään tiedostoon. Supabase-taulussa on RLS käytössä: vierailijat voivat lukea ja lisätä veikkauksia, mutta eivät muokata tai poistaa niitä. Nimet, veikkaukset ja mahdolliset tervehdykset näkyvät julkisesti sivulla. Voit poistaa vastaukset Supabasen Table Editorista.
