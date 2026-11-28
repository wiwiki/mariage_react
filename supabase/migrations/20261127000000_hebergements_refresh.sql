-- Align the Où dormir list with the curated selection of 2026-11-27:
-- hide the places that were dropped, move the Grand Hotel to the affordable
-- section, use each place's own site where it has one, and fix Cascinotta's
-- location (S.P. 245, Oviglio; the Castelceriolo address is its registered office).

update public.hebergements set visible = false
where name in ('Hotel Europa', 'Colle Aperto B&B', 'Quadrifoglio Alpaca');

update public.hebergements set url = 'https://www.datunon.it/', sort_order = 10
where name = 'Albergo Ristorante Da Tunon';

update public.hebergements
set url = 'https://www.booking.com/hotel/it/agriturismo-monvicino-oviglio.it.html', drive = '11 min', sort_order = 20
where name = 'B&B Castello di Monvicino';

update public.hebergements set url = 'https://belvederealice.it/en/home-english/', sort_order = 30
where name = 'Hotel Belvedere';

update public.hebergements
set category = 'proche', url = 'https://www.grandhotelnuoveterme.com/en/le-camere/', sort_order = 40
where name = 'Grand Hotel Nuove Terme';

update public.hebergements
set url = 'https://www.agricascinotta.it/', place = 'Oviglio, S.P. 245', drive = '4 min', rooms = '3',
    price = null, estimated = false,
    note = 'Trois chambres récentes, spacieuses et calmes, entre Basso et Alto Monferrato.',
    sort_order = 10
where name = 'Agriturismo Cascinotta';

update public.hebergements set url = 'https://www.agriturismoamarant.it/', sort_order = 20
where name = 'Agriturismo Amarant';

update public.hebergements set url = 'https://www.olivazzi.it/', sort_order = 30
where name = 'Agriturismo Olivazzi';

update public.hebergements
set url = 'https://www.tripadvisor.in/Hotel_Review-g1057042-d1057044-Reviews-I_Vigneti_del_Mandorlo-Mombaruzzo_Province_of_Asti_Piedmont.html',
    sort_order = 40
where name = 'I Vigneti del Mandorlo';

update public.hebergements set url = 'https://www.tenutalaromana.it/', sort_order = 50
where name = 'Tenuta La Romana';

update public.hebergements set url = 'https://www.booking.com/hotel/it/agriturismo-la-mussia.it.html', sort_order = 60
where name = 'La Mussia';

update public.hebergements set url = 'https://lavillahotel.net/gallery/', sort_order = 10
where name = 'La Villa Hotel';

update public.hebergements set url = 'https://www.almaranto.it/', sort_order = 20
where name = 'Relais Almaranto';

update public.hebergements set url = 'https://www.villafontanaaglianoterme.it/', sort_order = 30
where name = 'Villa Fontana Relais Suite & Spa';

update public.hebergements set url = 'https://www.relaisvillaprato.it/en/suites/', sort_order = 40
where name = 'Relais Villa Prato';
