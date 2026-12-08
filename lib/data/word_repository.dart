import 'package:impostor_game/models/topic.dart';

class WordRepository {
  final List<TopicPair> _topics = [
    // =========================================================
    // 📺 YOUTUBERS Y STREAMERS (100 PARES - SOLO PERSONAS Y EVENTOS)
    // =========================================================

    // --- LOS REYES DE ESPAÑA (TOP TIER) ---
    const TopicPair(id: 'st1', realWord: 'Ibai Llanos', fakeWord: 'AuronPlay', category: 'STREAMERS'),
    const TopicPair(id: 'st2', realWord: 'El Rubius', fakeWord: 'TheGrefg', category: 'STREAMERS'),
    const TopicPair(id: 'st3', realWord: 'IlloJuan', fakeWord: 'DjMaRiiO', category: 'STREAMERS'),
    const TopicPair(id: 'st4', realWord: 'El Xokas', fakeWord: 'Jordi Wild', category: 'STREAMERS'),
    const TopicPair(id: 'st5', realWord: 'Vegetta777', fakeWord: 'Willyrex', category: 'STREAMERS'),
    const TopicPair(id: 'st6', realWord: 'Wismichu', fakeWord: 'Dalas Review', category: 'STREAMERS'),
    const TopicPair(id: 'st7', realWord: 'YoSoyPlex', fakeWord: 'Cecilio G', category: 'STREAMERS'),
    const TopicPair(id: 'st8', realWord: 'Alexby', fakeWord: 'Mangel', category: 'STREAMERS'),
    const TopicPair(id: 'st9', realWord: 'Luzu', fakeWord: 'Staxx', category: 'STREAMERS'),
    const TopicPair(id: 'st10', realWord: 'Knekro', fakeWord: 'Reven', category: 'STREAMERS'),

    // --- LAS REINAS DEL STREAM ---
    const TopicPair(id: 'st11', realWord: 'Cristinini', fakeWord: 'IamCristinini', category: 'STREAMERS'), // Broma interna
    const TopicPair(id: 'st12', realWord: 'Rivers GG', fakeWord: 'AriGameplays', category: 'STREAMERS'),
    const TopicPair(id: 'st13', realWord: 'Gemita', fakeWord: 'Mayichi', category: 'STREAMERS'),
    const TopicPair(id: 'st14', realWord: 'Nissaxter', fakeWord: 'Zeling', category: 'STREAMERS'),
    const TopicPair(id: 'st15', realWord: 'Espe', fakeWord: 'Paracetamor', category: 'STREAMERS'),
    const TopicPair(id: 'st16', realWord: 'Paula Gonu', fakeWord: 'Laura Escanes', category: 'STREAMERS'),
    const TopicPair(id: 'st17', realWord: 'Amouranth', fakeWord: 'Pokimane', category: 'STREAMERS'),
    const TopicPair(id: 'st18', realWord: 'Lluna Clark', fakeWord: 'Viviendo en la calle', category: 'STREAMERS'),
    const TopicPair(id: 'st19', realWord: 'Ama Blitz', fakeWord: 'Abril Abdamari', category: 'STREAMERS'),
    const TopicPair(id: 'st20', realWord: 'Biyín', fakeWord: 'Aroyitt', category: 'STREAMERS'),

    // --- LATAM Y MÉXICO ---
    const TopicPair(id: 'st21', realWord: 'ElMariana', fakeWord: 'JuanSGuarnizo', category: 'STREAMERS'),
    const TopicPair(id: 'st22', realWord: 'Spreen', fakeWord: 'Quackity', category: 'STREAMERS'),
    const TopicPair(id: 'st23', realWord: 'Westcol', fakeWord: 'Davo Xeneize', category: 'STREAMERS'),
    const TopicPair(id: 'st24', realWord: 'Luisito Comunica', fakeWord: 'Alan x el Mundo', category: 'STREAMERS'),
    const TopicPair(id: 'st25', realWord: 'German Garmendia', fakeWord: 'Fernanfloo', category: 'STREAMERS'),
    const TopicPair(id: 'st26', realWord: 'Dross', fakeWord: 'Tri-Line', category: 'STREAMERS'),
    const TopicPair(id: 'st27', realWord: 'Coscu', fakeWord: 'Momo', category: 'STREAMERS'),
    const TopicPair(id: 'st28', realWord: 'Fedevigevani', fakeWord: 'Antrax', category: 'STREAMERS'),
    const TopicPair(id: 'st29', realWord: 'Missasinfonia', fakeWord: 'Ded', category: 'STREAMERS'),
    const TopicPair(id: 'st30', realWord: 'Robleis', fakeWord: 'Carreraaa', category: 'STREAMERS'),

    // --- INTERNACIONALES ---
    const TopicPair(id: 'st31', realWord: 'MrBeast', fakeWord: 'PewDiePie', category: 'STREAMERS'),
    const TopicPair(id: 'st32', realWord: 'IShowSpeed', fakeWord: 'Kai Cenat', category: 'STREAMERS'),
    const TopicPair(id: 'st33', realWord: 'Logan Paul', fakeWord: 'KSI', category: 'STREAMERS'),
    const TopicPair(id: 'st34', realWord: 'xQc', fakeWord: 'Ninja', category: 'STREAMERS'),
    const TopicPair(id: 'st35', realWord: 'Markiplier', fakeWord: 'Jacksepticeye', category: 'STREAMERS'),
    const TopicPair(id: 'st36', realWord: 'Dream', fakeWord: 'GeorgeNotFound', category: 'STREAMERS'),
    const TopicPair(id: 'st37', realWord: 'Khaby Lame', fakeWord: 'Hasbulla', category: 'STREAMERS'),
    const TopicPair(id: 'st38', realWord: 'Adin Ross', fakeWord: 'Trainwreck', category: 'STREAMERS'),
    const TopicPair(id: 'st39', realWord: 'Dr Disrespect', fakeWord: 'TimTheTatman', category: 'STREAMERS'),
    const TopicPair(id: 'st40', realWord: 'Shroud', fakeWord: 'Summit1g', category: 'STREAMERS'),

    // --- EVENTOS, SERIES Y ORGANIZACIONES ---
    const TopicPair(id: 'st41', realWord: 'La Velada del Año', fakeWord: 'Dogfight Wild Tournament', category: 'STREAMERS'),
    const TopicPair(id: 'st42', realWord: 'Kings League', fakeWord: 'Mundial de Globos', category: 'STREAMERS'),
    const TopicPair(id: 'st43', realWord: 'Premios Esland', fakeWord: 'Rewind Hispano', category: 'STREAMERS'),
    const TopicPair(id: 'st44', realWord: 'Karmaland', fakeWord: 'Tortillaland', category: 'STREAMERS'),
    const TopicPair(id: 'st45', realWord: 'Marbella Vice', fakeWord: 'Egoland', category: 'STREAMERS'),
    const TopicPair(id: 'st46', realWord: 'Squid Craft Games', fakeWord: 'Minecraft Extremo', category: 'STREAMERS'),
    const TopicPair(id: 'st47', realWord: 'Campanadas con Ibai', fakeWord: 'Campanadas TVE', category: 'STREAMERS'),
    const TopicPair(id: 'st48', realWord: 'Team Heretics', fakeWord: 'KOI', category: 'STREAMERS'),
    const TopicPair(id: 'st49', realWord: 'Giants', fakeWord: 'Fnatic', category: 'STREAMERS'),
    const TopicPair(id: 'st50', realWord: 'Porcinos FC', fakeWord: 'Saiyans FC', category: 'STREAMERS'),

    // --- VARIETY SPAIN & SALSEO ---
    const TopicPair(id: 'st51', realWord: 'Nil Ojeda', fakeWord: 'Misho', category: 'STREAMERS'),
    const TopicPair(id: 'st52', realWord: 'ByCalitos', fakeWord: 'Werlyb', category: 'STREAMERS'),
    const TopicPair(id: 'st53', realWord: 'Spursito', fakeWord: 'Papi Gavi', category: 'STREAMERS'),
    const TopicPair(id: 'st54', realWord: 'Mister Jagger', fakeWord: 'Maximus', category: 'STREAMERS'),
    const TopicPair(id: 'st55', realWord: 'Orslok', fakeWord: 'Cheeto', category: 'STREAMERS'),
    const TopicPair(id: 'st56', realWord: 'Ampeter', fakeWord: 'Vicens', category: 'STREAMERS'),
    const TopicPair(id: 'st57', realWord: 'DaniRep', fakeWord: 'Agustin51', category: 'STREAMERS'),
    const TopicPair(id: 'st58', realWord: 'RickyEdit', fakeWord: 'Widler Soldier', category: 'STREAMERS'),
    const TopicPair(id: 'st59', realWord: 'Mostopapi', fakeWord: 'Roma Gallardo', category: 'STREAMERS'),
    const TopicPair(id: 'st60', realWord: 'Javi Oliveira', fakeWord: 'Un Tio Blanco Hetero', category: 'STREAMERS'),

    // --- MÚSICA, TECH Y CIENCIA (YOUTUBE) ---
    const TopicPair(id: 'st61', realWord: 'Nate Gentile', fakeWord: 'DotCSV', category: 'STREAMERS'),
    const TopicPair(id: 'st62', realWord: 'Jaime Altozano', fakeWord: 'ShaunTrack', category: 'STREAMERS'),
    const TopicPair(id: 'st63', realWord: 'QuantumFracture', fakeWord: 'CdeCiencia', category: 'STREAMERS'),
    const TopicPair(id: 'st64', realWord: 'Vicesat', fakeWord: 'Coches.net', category: 'STREAMERS'),
    const TopicPair(id: 'st65', realWord: 'Topes de Gama', fakeWord: 'MarcianoTech', category: 'STREAMERS'),
    const TopicPair(id: 'st66', realWord: 'Alvinsch', fakeWord: 'Music Radar Clan', category: 'STREAMERS'),
    const TopicPair(id: 'st67', realWord: 'La Gata de Schrödinger', fakeWord: 'Santaolalla', category: 'STREAMERS'),
    const TopicPair(id: 'st68', realWord: 'Tamayo', fakeWord: 'Carles Tamayo', category: 'STREAMERS'),
    const TopicPair(id: 'st69', realWord: 'Lethal Crysis', fakeWord: 'Clavero', category: 'STREAMERS'),
    const TopicPair(id: 'st70', realWord: 'Ter', fakeWord: 'Linguriosa', category: 'STREAMERS'),

    // --- GAMERS PUROS ---
    const TopicPair(id: 'st71', realWord: 'Faker', fakeWord: 'Chovy', category: 'STREAMERS'),
    const TopicPair(id: 'st72', realWord: 'Mixwell', fakeWord: 'BlackEspanolito', category: 'STREAMERS'),
    const TopicPair(id: 'st73', realWord: 'Elyoya', fakeWord: 'Jankos', category: 'STREAMERS'),
    const TopicPair(id: 'st74', realWord: 'Knekro (LoL)', fakeWord: 'Knekro (Pokemon)', category: 'STREAMERS'),
    const TopicPair(id: 'st75', realWord: 'Folagor', fakeWord: 'FrigoAdri', category: 'STREAMERS'),
    const TopicPair(id: 'st76', realWord: 'Th3Antonio', fakeWord: 'Yuste', category: 'STREAMERS'),
    const TopicPair(id: 'st77', realWord: 'RicharBetaCode', fakeWord: 'Eurogamer', category: 'STREAMERS'),
    const TopicPair(id: 'st78', realWord: 'Chigre', fakeWord: 'Gravesen', category: 'STREAMERS'),
    const TopicPair(id: 'st79', realWord: 'Kolderiu', fakeWord: 'ElmiilloR', category: 'STREAMERS'),
    const TopicPair(id: 'st80', realWord: 'Manute', fakeWord: 'BarbeQ', category: 'STREAMERS'),

    // --- DEPORTE Y CROSSOVER ---
    const TopicPair(id: 'st81', realWord: 'Gerard Piqué', fakeWord: 'Iker Casillas', category: 'STREAMERS'),
    const TopicPair(id: 'st82', realWord: 'Kun Agüero', fakeWord: 'Messi (Twitch)', category: 'STREAMERS'),
    const TopicPair(id: 'st83', realWord: 'Siro López', fakeWord: 'Chiringuito', category: 'STREAMERS'),
    const TopicPair(id: 'st84', realWord: 'Maldini', fakeWord: 'MisterChip', category: 'STREAMERS'),
    const TopicPair(id: 'st85', realWord: 'Ibai (Caster)', fakeWord: 'Ulises', category: 'STREAMERS'),
    const TopicPair(id: 'st86', realWord: 'Neymar Jr', fakeWord: 'Vinicius Jr', category: 'STREAMERS'),
    const TopicPair(id: 'st87', realWord: 'Courtois', fakeWord: 'Borja Iglesias', category: 'STREAMERS'),
    const TopicPair(id: 'st88', realWord: 'Pedrerol', fakeWord: 'Gerard Romero', category: 'STREAMERS'),

    // --- OLD SCHOOL / LEYENDAS ---
    const TopicPair(id: 'st89', realWord: 'HolaSoyGerman', fakeWord: 'JuegaGerman', category: 'STREAMERS'),
    const TopicPair(id: 'st90', realWord: 'El Rincón de Giorgio', fakeWord: 'Auron (Cámera)', category: 'STREAMERS'),
    const TopicPair(id: 'st91', realWord: 'Loulogio', fakeWord: 'Mister Jägger', category: 'STREAMERS'),
    const TopicPair(id: 'st92', realWord: 'YellowMellow', fakeWord: 'RoEnLaRed', category: 'STREAMERS'),
    const TopicPair(id: 'st93', realWord: 'JPelirrojo', fakeWord: 'Rush Smith', category: 'STREAMERS'),
    const TopicPair(id: 'st94', realWord: 'Celopan', fakeWord: 'Zeus Santorini', category: 'STREAMERS'),
    const TopicPair(id: 'st95', realWord: 'Zarcort', fakeWord: 'Kronno Zomber', category: 'STREAMERS'),
    const TopicPair(id: 'st96', realWord: 'Keyblade', fakeWord: 'Cyclo', category: 'STREAMERS'),
    const TopicPair(id: 'st97', realWord: 'PiewDiePie (2012)', fakeWord: 'Smosh', category: 'STREAMERS'),
    const TopicPair(id: 'st98', realWord: 'Werevertumorro', fakeWord: 'Yuya', category: 'STREAMERS'),

    // --- FORMATOS ---
    const TopicPair(id: 'st99', realWord: 'Charlando Tranquilamente', fakeWord: 'The Wild Project', category: 'STREAMERS'),
    const TopicPair(id: 'st100', realWord: 'Club 113', fakeWord: 'Yo Interneto', category: 'STREAMERS'),

// =========================================================
    // 🇪🇸 MADE IN SPAIN (100 PARES - ALTO CONTRASTE)
    // =========================================================

    // --- COMIDA (Sabores y texturas opuestas) ---
    const TopicPair(id: 'es1', realWord: 'Tortilla de Patatas', fakeWord: 'Gazpacho', category: 'ESPAÑA'), // Sólido/Caliente vs Líquido/Frío
    const TopicPair(id: 'es2', realWord: 'Paella', fakeWord: 'Jamón Ibérico', category: 'ESPAÑA'), // Plato principal vs Entrante/Embutido
    const TopicPair(id: 'es3', realWord: 'Churros', fakeWord: 'Bocadillo de Calamares', category: 'ESPAÑA'), // Desayuno dulce vs Cena salada
    const TopicPair(id: 'es4', realWord: 'Cocido Madrileño', fakeWord: 'Pescaíto Frito', category: 'ESPAÑA'), // Cuchara/Invierno vs Fritura/Verano
    const TopicPair(id: 'es5', realWord: 'Cola Cao', fakeWord: 'Zumo de Naranja', category: 'ESPAÑA'), // Leche/Noche vs Fruta/Mañana
    const TopicPair(id: 'es6', realWord: 'Cerveza (Caña)', fakeWord: 'Vino Tinto', category: 'ESPAÑA'), // Espuma/Bar vs Copa/Cena
    const TopicPair(id: 'es7', realWord: 'Aceitunas', fakeWord: 'Patatas Bravas', category: 'ESPAÑA'), // Pequeño/Hueso vs Caliente/Salsa
    const TopicPair(id: 'es8', realWord: 'Turrón', fakeWord: 'Roscón de Reyes', category: 'ESPAÑA'), // Duro/Tableta vs Bollo/Nata
    const TopicPair(id: 'es9', realWord: 'Pipas', fakeWord: 'Chicle', category: 'ESPAÑA'), // Cáscara/Salado vs Goma/Dulce
    const TopicPair(id: 'es10', realWord: 'Croquetas', fakeWord: 'Ensaladilla Rusa', category: 'ESPAÑA'), // Frito/Caliente vs Frío/Mayonesa
    const TopicPair(id: 'es11', realWord: 'Sangría', fakeWord: 'Agua del Grifo (Madrid)', category: 'ESPAÑA'), // Alcohol/Fiesta vs Salud/Básico
    const TopicPair(id: 'es12', realWord: 'Lentejas', fakeWord: 'Macarrones', category: 'ESPAÑA'), // Legumbre/Cuchara vs Pasta/Tenedor
    const TopicPair(id: 'es13', realWord: 'Pan con Tomate', fakeWord: 'Cruasán', category: 'ESPAÑA'), // Salado/Aceite vs Dulce/Mantequilla
    const TopicPair(id: 'es14', realWord: 'Salchichón', fakeWord: 'Queso Manchego', category: 'ESPAÑA'), // Carne vs Lácteo
    const TopicPair(id: 'es15', realWord: 'Horchata', fakeWord: 'Café con Leche', category: 'ESPAÑA'), // Fría/Valencia vs Caliente/Despertar

    // --- TELEVISIÓN (Formatos opuestos) ---
    const TopicPair(id: 'es16', realWord: 'Aquí no hay quien viva', fakeWord: 'El Telediario', category: 'ESPAÑA'), // Ficción/Risas vs Realidad/Noticias
    const TopicPair(id: 'es17', realWord: 'El Hormiguero', fakeWord: 'Saber y Ganar', category: 'ESPAÑA'), // Show/Ciencia vs Cultura/Serio
    const TopicPair(id: 'es18', realWord: 'Gran Hermano', fakeWord: 'Documental de La 2', category: 'ESPAÑA'), // Gritos/Trash vs Animales/Siesta
    const TopicPair(id: 'es19', realWord: 'La Isla de las Tentaciones', fakeWord: 'MasterChef', category: 'ESPAÑA'), // Cuernos/Parejas vs Cocina/Jueces
    const TopicPair(id: 'es20', realWord: 'Los Simpson', fakeWord: 'Cuéntame cómo pasó', category: 'ESPAÑA'), // Dibujos/Amarillo vs Historia/Actores
    const TopicPair(id: 'es21', realWord: 'Sálvame', fakeWord: 'Bricomanía', category: 'ESPAÑA'), // Cotilleo/Plató vs Jardín/Herramientas
    const TopicPair(id: 'es22', realWord: 'Pasapalabra', fakeWord: 'First Dates', category: 'ESPAÑA'), // Letras/Rosco vs Amor/Cena
    const TopicPair(id: 'es23', realWord: 'Chiquito de la Calzada', fakeWord: 'Matías Prats', category: 'ESPAÑA'), // Humor absurdo vs Noticias serias
    const TopicPair(id: 'es24', realWord: 'Ramón García', fakeWord: 'Bob Esponja', category: 'ESPAÑA'), // Capa/Campanadas vs Dibujos/Mar
    const TopicPair(id: 'es25', realWord: 'El Chiringuito', fakeWord: 'La Ruleta de la Suerte', category: 'ESPAÑA'), // Gritos/Fútbol vs Paneles/Coches

    // --- FAMOSOS Y PERSONAJES (Mundos distintos) ---
    const TopicPair(id: 'es26', realWord: 'Belén Esteban', fakeWord: 'Reina Letizia', category: 'ESPAÑA'), // Pueblo/Tele vs Realeza/Palacio
    const TopicPair(id: 'es27', realWord: 'Rosalía', fakeWord: 'Julio Iglesias', category: 'ESPAÑA'), // Motomami/Moderna vs Truhán/Clásico
    const TopicPair(id: 'es28', realWord: 'C. Tangana', fakeWord: 'David Bisbal', category: 'ESPAÑA'), // El Madrileño/Serio vs Rizos/Vuelta
    const TopicPair(id: 'es29', realWord: 'Penélope Cruz', fakeWord: 'Paquita Salas', category: 'ESPAÑA'), // Hollywood/Glamour vs Ficción/Torrezno
    const TopicPair(id: 'es30', realWord: 'Rafa Nadal', fakeWord: 'Kiko Rivera', category: 'ESPAÑA'), // Esfuerzo/Deporte vs DJ/Fiesta
    const TopicPair(id: 'es31', realWord: 'Iker Casillas', fakeWord: 'Torrente', category: 'ESPAÑA'), // Portero/Héroe vs Policía/Sucio
    const TopicPair(id: 'es32', realWord: 'Fernando Alonso', fakeWord: 'Don Quijote', category: 'ESPAÑA'), // Coche/Futuro vs Caballo/Libro
    const TopicPair(id: 'es33', realWord: 'Joaquín Sabina', fakeWord: 'Quevedo (Cantante)', category: 'ESPAÑA'), // Bombín/Voz rota vs Autotune/Canarias
    const TopicPair(id: 'es34', realWord: 'Estopa', fakeWord: 'Pocoyó', category: 'ESPAÑA'), // Rumba/Coche vs Infantil/Azul
    const TopicPair(id: 'es35', realWord: 'La Pantoja', fakeWord: 'La Veneno', category: 'ESPAÑA'), // Copla/Cárcel vs Icono Trans/TV
    const TopicPair(id: 'es36', realWord: 'Amancio Ortega', fakeWord: 'El Dioni', category: 'ESPAÑA'), // Rico/Zara vs Ladrón/Furgón
    const TopicPair(id: 'es37', realWord: 'Ibai Llanos', fakeWord: 'Pedro Sánchez', category: 'ESPAÑA'), // Streamer/Silla vs Presidente/Moncloa
    const TopicPair(id: 'es38', realWord: 'Iniesta', fakeWord: 'Chicote', category: 'ESPAÑA'), // Fútbol/Gol vs Cocina/Bronca
    const TopicPair(id: 'es39', realWord: 'Alaska', fakeWord: 'Maradona', category: 'ESPAÑA'), // Movida/Música vs Fútbol/Mano de Dios
    const TopicPair(id: 'es40', realWord: 'Melendi', fakeWord: 'Picasso', category: 'ESPAÑA'), // Rastas/Guitarra vs Pintor/Cubismo

    // --- LUGARES (Entornos opuestos) ---
    const TopicPair(id: 'es41', realWord: 'Benidorm', fakeWord: 'Picos de Europa', category: 'ESPAÑA'), // Playa/Rascacielos vs Montaña/Osos
    const TopicPair(id: 'es42', realWord: 'Ibiza', fakeWord: 'La Biblioteca', category: 'ESPAÑA'), // Fiesta/Ruido vs Estudio/Silencio
    const TopicPair(id: 'es43', realWord: 'El Camino de Santiago', fakeWord: 'Magaluf', category: 'ESPAÑA'), // Andar/Espiritual vs Alcohol/Balconing
    const TopicPair(id: 'es44', realWord: 'La Sagrada Familia', fakeWord: 'Estadio Santiago Bernabéu', category: 'ESPAÑA'), // Iglesia/Gaudí vs Fútbol/Césped
    const TopicPair(id: 'es45', realWord: 'Puerta del Sol', fakeWord: 'Desierto de Tabernas', category: 'ESPAÑA'), // Gente/Reloj vs Arena/Western
    const TopicPair(id: 'es46', realWord: 'Metro de Madrid', fakeWord: 'Tractor', category: 'ESPAÑA'), // Subsuelo/Rápido vs Campo/Lento
    const TopicPair(id: 'es47', realWord: 'Chiringuito', fakeWord: 'Museo del Prado', category: 'ESPAÑA'), // Arena/Cerveza vs Cuadros/Silencio
    const TopicPair(id: 'es48', realWord: 'Feria de Abril', fakeWord: 'Oficina de Empleo (SEPE)', category: 'ESPAÑA'), // Sevillanas/Color vs Cola/Tristeza
    const TopicPair(id: 'es49', realWord: 'La Alhambra', fakeWord: 'IKEA', category: 'ESPAÑA'), // Historia/Árabe vs Muebles/Suecia
    const TopicPair(id: 'es50', realWord: 'Valle de los Caídos', fakeWord: 'Park Güell', category: 'ESPAÑA'), // Gris/Cruz vs Color/Mosaico

    // --- MARCAS Y TIENDAS (Usos distintos) ---
    const TopicPair(id: 'es51', realWord: 'Mercadona', fakeWord: 'Zara', category: 'ESPAÑA'), // Comida/Hacendado vs Ropa/Moda
    const TopicPair(id: 'es52', realWord: 'El Corte Inglés', fakeWord: 'Wallapop', category: 'ESPAÑA'), // Caro/Señoras vs Segunda Mano/App
    const TopicPair(id: 'es53', realWord: 'Renfe', fakeWord: 'Glovo', category: 'ESPAÑA'), // Tren/Viaje vs Moto/Comida
    const TopicPair(id: 'es54', realWord: 'Telepizza', fakeWord: 'Farmacia', category: 'ESPAÑA'), // Comida basura vs Medicinas
    const TopicPair(id: 'es55', realWord: '100 Montaditos', fakeWord: 'Restaurante Estrella Michelin', category: 'ESPAÑA'), // Barato/Pan vs Lujo/Plato grande
    const TopicPair(id: 'es56', realWord: 'Correos', fakeWord: 'Netflix', category: 'ESPAÑA'), // Cartas/Lento vs Series/Streaming
    const TopicPair(id: 'es57', realWord: 'Movistar', fakeWord: 'Ferry', category: 'ESPAÑA'), // Teléfono/Internet vs Barco/Mar
    const TopicPair(id: 'es58', realWord: 'BBVA', fakeWord: 'Bar Manolo', category: 'ESPAÑA'), // Banco/Dinero vs Cañas/Tapas
    const TopicPair(id: 'es59', realWord: 'MediaMarkt', fakeWord: 'Frutería', category: 'ESPAÑA'), // Tecnología vs Fruta
    const TopicPair(id: 'es60', realWord: 'Repsol', fakeWord: 'Gimnasio', category: 'ESPAÑA'), // Gasolina/Coche vs Sudor/Pesas

    // --- COSTUMBRISMO (Acciones opuestas) ---
    const TopicPair(id: 'es61', realWord: 'Siesta', fakeWord: 'Maratón', category: 'ESPAÑA'), // Dormir/Sofá vs Correr/Cansancio
    const TopicPair(id: 'es62', realWord: 'Botellón', fakeWord: 'Misa de Domingo', category: 'ESPAÑA'), // Alcohol/Calle vs Rezar/Iglesia
    const TopicPair(id: 'es63', realWord: 'Lotería de Navidad', fakeWord: 'Declaración de la Renta', category: 'ESPAÑA'), // Ganar/Ilusión vs Pagar/Hacienda
    const TopicPair(id: 'es64', realWord: 'Las Uvas', fakeWord: 'Lavarse los dientes', category: 'ESPAÑA'), // Comer rápido vs Limpiar
    const TopicPair(id: 'es65', realWord: 'San Fermín', fakeWord: 'Yoga', category: 'ESPAÑA'), // Toros/Correr vs Paz/Estiramiento
    const TopicPair(id: 'es66', realWord: 'Fregar el suelo', fakeWord: 'Ver Netflix', category: 'ESPAÑA'), // Trabajo/Cubo vs Ocio/Sofá
    const TopicPair(id: 'es67', realWord: 'Cotillear (Marujeo)', fakeWord: 'Estudiar Oposiciones', category: 'ESPAÑA'), // Ventana/Hablar vs Biblioteca/Silencio
    const TopicPair(id: 'es68', realWord: 'Persianas bajadas', fakeWord: 'Tomar el sol', category: 'ESPAÑA'), // Oscuridad/Casa vs Luz/Playa
    const TopicPair(id: 'es69', realWord: 'Pasar la aspiradora', fakeWord: 'Dormir al bebé', category: 'ESPAÑA'), // Ruido/Limpiar vs Silencio/Cuna
    const TopicPair(id: 'es70', realWord: 'Aplaudir en el balcón', fakeWord: 'Ir al cine', category: 'ESPAÑA'), // Pandemia/Casa vs Salir/Pantalla

    // --- JUEGOS Y OBJETOS ---
    const TopicPair(id: 'es71', realWord: 'Parchís', fakeWord: 'PlayStation 5', category: 'ESPAÑA'), // Tablero/Dados vs Mando/Tele
    const TopicPair(id: 'es72', realWord: 'Baraja Española', fakeWord: 'Balón de Fútbol', category: 'ESPAÑA'), // Cartas/Mesa vs Patadas/Campo
    const TopicPair(id: 'es73', realWord: 'Abanico', fakeWord: 'Radiador', category: 'ESPAÑA'), // Aire/Calor vs Calefacción/Invierno
    const TopicPair(id: 'es74', realWord: 'Bota de Vino', fakeWord: 'Biberón', category: 'ESPAÑA'), // Alcohol/Cuero vs Leche/Bebé
    const TopicPair(id: 'es75', realWord: 'Castañuelas', fakeWord: 'Violín', category: 'ESPAÑA'), // Flamenco/Manos vs Orquesta/Arco
    const TopicPair(id: 'es76', realWord: 'Fregona', fakeWord: 'Thermomix', category: 'ESPAÑA'), // Limpiar/Suelo vs Cocinar/Robot
    const TopicPair(id: 'es77', realWord: 'Brasero', fakeWord: 'Aire Acondicionado', category: 'ESPAÑA'), // Mesa camilla/Calor vs Pared/Frío
    const TopicPair(id: 'es78', realWord: 'Tazos', fakeWord: 'iPad', category: 'ESPAÑA'), // Plástico/Patio vs Pantalla/Caro
    const TopicPair(id: 'es79', realWord: 'Chupachups', fakeWord: 'Cigarrillo', category: 'ESPAÑA'), // Caramelo/Niños vs Tabaco/Adultos
    const TopicPair(id: 'es80', realWord: 'Botijo', fakeWord: 'Botella de Plástico', category: 'ESPAÑA'), // Barro/Antiguo vs Plástico/Moderno

    // --- DEPORTES (Mecánicas distintas) ---
    const TopicPair(id: 'es81', realWord: 'Real Madrid', fakeWord: 'Selección de Baloncesto', category: 'ESPAÑA'), // Club/Fútbol vs País/Basket
    const TopicPair(id: 'es82', realWord: 'Formula 1', fakeWord: 'Ciclismo', category: 'ESPAÑA'), // Motor/Rápido vs Bici/Piernas
    const TopicPair(id: 'es83', realWord: 'Tenis', fakeWord: 'Natación Sincronizada', category: 'ESPAÑA'), // Raqueta/Individual vs Agua/Equipo
    const TopicPair(id: 'es84', realWord: 'Árbitro', fakeWord: 'Animadora', category: 'ESPAÑA'), // Pitar/Odio vs Bailar/Apoyo
    const TopicPair(id: 'es85', realWord: 'Gol', fakeWord: 'Canasta', category: 'ESPAÑA'), // Pies/Red grande vs Manos/Aro pequeño
    
    // --- NOSTALGIA ---
    const TopicPair(id: 'es86', realWord: 'Espinete', fakeWord: 'Pikachu', category: 'ESPAÑA'), // Erizo rosa vs Rata amarilla
    const TopicPair(id: 'es87', realWord: 'Messenger (MSN)', fakeWord: 'TikTok', category: 'ESPAÑA'), // PC/Zumbidos vs Móvil/Bailes
    const TopicPair(id: 'es88', realWord: 'Peseta', fakeWord: 'Bitcoin', category: 'ESPAÑA'), // Moneda vieja vs Cripto
    const TopicPair(id: 'es89', realWord: 'Cabina Telefónica', fakeWord: 'Smartphone', category: 'ESPAÑA'), // Calle/Monedas vs Bolsillo/Táctil
    const TopicPair(id: 'es90', realWord: 'Videoclub', fakeWord: 'Netflix', category: 'ESPAÑA'), // Alquilar cinta vs Streaming
    const TopicPair(id: 'es91', realWord: 'Walkman', fakeWord: 'Spotify', category: 'ESPAÑA'), // Cassette vs Nube
    const TopicPair(id: 'es92', realWord: 'Enciclopedia', fakeWord: 'Google', category: 'ESPAÑA'), // Libros pesados vs Buscador
    const TopicPair(id: 'es93', realWord: 'Tamagotchi', fakeWord: 'Perro Real', category: 'ESPAÑA'), // Llavero/Pixel vs Animal/Pelo
    const TopicPair(id: 'es94', realWord: 'Tuenti', fakeWord: 'Instagram', category: 'ESPAÑA'), // Red social muerta vs Fotos
    const TopicPair(id: 'es95', realWord: 'SMS', fakeWord: 'Audio de WhatsApp', category: 'ESPAÑA'), // Texto corto/Caro vs Voz larga/Gratis
    
    // --- VARIOS ---
    const TopicPair(id: 'es96', realWord: 'Guardia Civil', fakeWord: 'Bombero', category: 'ESPAÑA'), // Multas/Verde vs Fuego/Rojo
    const TopicPair(id: 'es97', realWord: 'Cura', fakeWord: 'DJ', category: 'ESPAÑA'), // Misa/Silencio vs Fiesta/Ruido
    const TopicPair(id: 'es98', realWord: 'Abuela', fakeWord: 'Bebé', category: 'ESPAÑA'), // Mayor/Comida vs Pequeño/Lloro
    const TopicPair(id: 'es99', realWord: 'Cuñado', fakeWord: 'Científico', category: 'ESPAÑA'), // Opina de todo vs Sabe de algo
    const TopicPair(id: 'es100', realWord: 'Vecina del visillo', fakeWord: 'Cámara de seguridad', category: 'ESPAÑA'), // Persona cotilla vs Máquina

// =========================================================
    // 🎵 MÚSICA (100 PARES - GÉNEROS Y ESTILOS OPUESTOS)
    // =========================================================

    // --- ARTISTAS: URBANO VS CLÁSICO/POP ---
    const TopicPair(id: 'm1', realWord: 'Bad Bunny', fakeWord: 'Beethoven', category: 'MÚSICA'), // Perreo/Actual vs Clásico/Sordo
    const TopicPair(id: 'm2', realWord: 'Rosalía', fakeWord: 'Julio Iglesias', category: 'MÚSICA'), // Motomami/Moderna vs Galán/Antiguo
    const TopicPair(id: 'm3', realWord: 'Quevedo', fakeWord: 'David Bisbal', category: 'MÚSICA'), // Voz grave/Canarias vs Rizos/Almería
    const TopicPair(id: 'm4', realWord: 'Bizarrap', fakeWord: 'Mozart', category: 'MÚSICA'), // Ordenador/Estudio vs Piano/Partitura
    const TopicPair(id: 'm5', realWord: 'C. Tangana', fakeWord: 'Manolo Escobar', category: 'MÚSICA'), // El Madrileño/Trap vs Copla/Carro
    const TopicPair(id: 'm6', realWord: 'Karol G', fakeWord: 'Adele', category: 'MÚSICA'), // Bichota/Reggaeton vs Balada/Triste
    const TopicPair(id: 'm7', realWord: 'Duki', fakeWord: 'Chayanne', category: 'MÚSICA'), // Tatuajes/Trap vs Torero/Baile
    const TopicPair(id: 'm8', realWord: 'Rauw Alejandro', fakeWord: 'Luis Miguel', category: 'MÚSICA'), // Baile/Futurista vs Traje/Bolero
    const TopicPair(id: 'm9', realWord: 'Tokischa', fakeWord: 'Laura Pausini', category: 'MÚSICA'), // Explícito/Calle vs Romántico/Italia
    const TopicPair(id: 'm10', realWord: 'Anuel AA', fakeWord: 'Pablo Alborán', category: 'MÚSICA'), // Real hasta la muerte vs Novio ideal

    // --- BANDAS Y GRUPOS (Estilos chocantes) ---
    const TopicPair(id: 'm11', realWord: 'Estopa', fakeWord: 'BTS', category: 'MÚSICA'), // Rumba/Coche vs K-Pop/Coreografía
    const TopicPair(id: 'm12', realWord: 'AC/DC', fakeWord: 'La Oreja de Van Gogh', category: 'MÚSICA'), // Hard Rock/Gritos vs Pop/Dulce
    const TopicPair(id: 'm13', realWord: 'Queen', fakeWord: 'Daft Punk', category: 'MÚSICA'), // Rock/Freddie vs Electrónica/Robots
    const TopicPair(id: 'm14', realWord: 'Metallica', fakeWord: 'Parchís', category: 'MÚSICA'), // Metal/Negro vs Infantil/Colores
    const TopicPair(id: 'm15', realWord: 'Nirvana', fakeWord: 'Spice Girls', category: 'MÚSICA'), // Grunge/Depre vs Pop/Girl Power
    const TopicPair(id: 'm16', realWord: 'Coldplay', fakeWord: 'Extremoduro', category: 'MÚSICA'), // Piano/Colores vs Rock Transgresivo/Sucio
    const TopicPair(id: 'm17', realWord: 'Imagine Dragons', fakeWord: 'Los Del Río (Macarena)', category: 'MÚSICA'), // Épico/Radio vs Feria/Baile
    const TopicPair(id: 'm18', realWord: 'The Beatles', fakeWord: 'Blackpink', category: 'MÚSICA'), // 60s/Trajes vs K-Pop/Baile
    const TopicPair(id: 'm19', realWord: 'Rolling Stones', fakeWord: 'One Direction', category: 'MÚSICA'), // Viejos rockeros vs Boyband joven
    const TopicPair(id: 'm20', realWord: 'Mecano', fakeWord: 'Slipknot', category: 'MÚSICA'), // Pop 80s vs Máscaras/Metal

    // --- DIVAS DEL POP VS OTROS ---
    const TopicPair(id: 'm21', realWord: 'Shakira', fakeWord: 'Marilyn Manson', category: 'MÚSICA'), // Caderas/Loba vs Oscuro/Maquillaje
    const TopicPair(id: 'm22', realWord: 'Taylor Swift', fakeWord: 'Snoop Dogg', category: 'MÚSICA'), // Guitarra/Ex-novios vs Rap/Humo
    const TopicPair(id: 'm23', realWord: 'Beyoncé', fakeWord: 'Ed Sheeran', category: 'MÚSICA'), // Show/Baile vs Quieto/Guitarra
    const TopicPair(id: 'm24', realWord: 'Lady Gaga', fakeWord: 'Plácido Domingo', category: 'MÚSICA'), // Extravagante/Pop vs Ópera/Tenor
    const TopicPair(id: 'm25', realWord: 'Rihanna', fakeWord: 'Melendi', category: 'MÚSICA'), // Barbados/Empresaria vs Asturias/Rastas
    const TopicPair(id: 'm26', realWord: 'Madonna', fakeWord: 'Camilo', category: 'MÚSICA'), // Reina Pop vs Bigote/Ukelele
    const TopicPair(id: 'm27', realWord: 'Dua Lipa', fakeWord: 'Joaquín Sabina', category: 'MÚSICA'), // Disco/Joven vs Bombín/Voz rota
    const TopicPair(id: 'm28', realWord: 'Ariana Grande', fakeWord: 'Pitbull', category: 'MÚSICA'), // Coleta/Agudos vs Calvo/Dale
    const TopicPair(id: 'm29', realWord: 'Miley Cyrus', fakeWord: 'Andrea Bocelli', category: 'MÚSICA'), // Wrecking Ball vs Ciego/Ópera
    const TopicPair(id: 'm30', realWord: 'Katy Perry', fakeWord: 'Bob Marley', category: 'MÚSICA'), // Colores/Pop vs Reggae/Relax

    // --- INSTRUMENTOS (Mecánicas distintas) ---
    const TopicPair(id: 'm31', realWord: 'Guitarra Eléctrica', fakeWord: 'Flauta Dulce', category: 'MÚSICA'), // Rock/Cuerdas vs Colegio/Soplido
    const TopicPair(id: 'm32', realWord: 'Batería', fakeWord: 'Violín', category: 'MÚSICA'), // Golpes/Ritmo vs Arco/Melodía
    const TopicPair(id: 'm33', realWord: 'Piano', fakeWord: 'Maracas', category: 'MÚSICA'), // Teclas/Sentado vs Agitar/Pie
    const TopicPair(id: 'm34', realWord: 'Saxofón', fakeWord: 'Ukelele', category: 'MÚSICA'), // Jazz/Viento vs Hawaiano/Cuerdas
    const TopicPair(id: 'm35', realWord: 'Trompeta', fakeWord: 'Arpa', category: 'MÚSICA'), // Metal/Fuerte vs Cuerdas/Ángel
    const TopicPair(id: 'm36', realWord: 'Bajo', fakeWord: 'Triángulo', category: 'MÚSICA'), // Grave/Grande vs Agudo/Pequeño
    const TopicPair(id: 'm37', realWord: 'Acordeón', fakeWord: 'Mesa de Mezclas (DJ)', category: 'MÚSICA'), // Folk/Aire vs Electrónica/Botones
    const TopicPair(id: 'm38', realWord: 'Gaita', fakeWord: 'Castanyuelas', category: 'MÚSICA'), // Galicia/Soplar vs Flamenco/Manos
    const TopicPair(id: 'm39', realWord: 'Micrófono', fakeWord: 'Batuta de Director', category: 'MÚSICA'), // Cantar/Voz vs Dirigir/Silencio
    const TopicPair(id: 'm40', realWord: 'Autotune', fakeWord: 'Voz a Capela', category: 'MÚSICA'), // Robot/Arreglo vs Natural/Difícil

    // --- GÉNEROS MUSICALES (Opuestos) ---
    const TopicPair(id: 'm41', realWord: 'Reggaeton', fakeWord: 'Música Clásica', category: 'MÚSICA'), // Perreo vs Auditorio
    const TopicPair(id: 'm42', realWord: 'Heavy Metal', fakeWord: 'Nana (Para dormir)', category: 'MÚSICA'), // Ruido/Despertar vs Calma/Dormir
    const TopicPair(id: 'm43', realWord: 'Rap', fakeWord: 'Ópera', category: 'MÚSICA'), // Hablar rápido/Calle vs Cantar agudo/Teatro
    const TopicPair(id: 'm44', realWord: 'K-Pop', fakeWord: 'Flamenco', category: 'MÚSICA'), // Corea/Industrial vs España/Guitarra
    const TopicPair(id: 'm45', realWord: 'Techno', fakeWord: 'Jazz', category: 'MÚSICA'), // Máquina/Repetitivo vs Improvisación/Saxofón
    const TopicPair(id: 'm46', realWord: 'Bachata', fakeWord: 'Punk', category: 'MÚSICA'), // Baile pegado vs Empujones
    const TopicPair(id: 'm47', realWord: 'Trap', fakeWord: 'Gospel', category: 'MÚSICA'), // Drogas/Autotune vs Iglesia/Coro
    const TopicPair(id: 'm48', realWord: 'Salsa', fakeWord: 'Dubstep', category: 'MÚSICA'), // Latino/Ritmo vs Skrillex/Ruido
    const TopicPair(id: 'm49', realWord: 'Country', fakeWord: 'House', category: 'MÚSICA'), // Vaqueros/Guitarra vs Ibiza/Fiesta
    const TopicPair(id: 'm50', realWord: 'Villancicos', fakeWord: 'Rock and Roll', category: 'MÚSICA'), // Navidad/Paz vs Rebeldía/Cuernos

    // --- OBJETOS Y LUGARES ---
    const TopicPair(id: 'm51', realWord: 'Auriculares', fakeWord: 'Altavoces de Concierto', category: 'MÚSICA'), // Privado/Pequeño vs Público/Gigante
    const TopicPair(id: 'm52', realWord: 'Spotify', fakeWord: 'Disco de Vinilo', category: 'MÚSICA'), // Digital/Móvil vs Analógico/Aguja
    const TopicPair(id: 'm53', realWord: 'Karaoke', fakeWord: 'Estudio de Grabación', category: 'MÚSICA'), // Amateur/Risas vs Profesional/Serio
    const TopicPair(id: 'm54', realWord: 'Radio', fakeWord: 'YouTube', category: 'MÚSICA'), // Solo voz/Coche vs Vídeo/Pantalla
    const TopicPair(id: 'm55', realWord: 'Discoteca', fakeWord: 'Conservatorio', category: 'MÚSICA'), // Alcohol/Bailar vs Estudiar/Silencio
    const TopicPair(id: 'm56', realWord: 'Escenario', fakeWord: 'Ducha (Cantar)', category: 'MÚSICA'), // Público/Focos vs Privado/Agua
    const TopicPair(id: 'm57', realWord: 'Grammy', fakeWord: 'Moneda en el sombrero', category: 'MÚSICA'), // Premio oro vs Músico callejero
    const TopicPair(id: 'm58', realWord: 'Videoclip', fakeWord: 'Partitura', category: 'MÚSICA'), // Imagen/Cine vs Papel/Notas
    const TopicPair(id: 'm59', realWord: 'Festival de Música', fakeWord: 'Ascensor (Hilo musical)', category: 'MÚSICA'), // Multitud/Barro vs Solo/Aburrido
    const TopicPair(id: 'm60', realWord: 'Cassette', fakeWord: 'MP3', category: 'MÚSICA'), // Cinta/Boli Bic vs Archivo/Digital

    // --- CANCIONES Y CONCEPTOS ---
    const TopicPair(id: 'm61', realWord: 'Despacito', fakeWord: 'Himno Nacional', category: 'MÚSICA'), // Luis Fonsi/Verano vs Serio/País
    const TopicPair(id: 'm62', realWord: 'Macarena', fakeWord: 'Thriller', category: 'MÚSICA'), // Baile feria vs Zombies/Terror
    const TopicPair(id: 'm63', realWord: 'Baby Shark', fakeWord: 'Bohemian Rhapsody', category: 'MÚSICA'), // Niños/Repetitivo vs Obra Maestra/Larga
    const TopicPair(id: 'm64', realWord: 'Cumpleaños Feliz', fakeWord: 'Marcha Fúnebre', category: 'MÚSICA'), // Celebrar/Vida vs Llorar/Muerte
    const TopicPair(id: 'm65', realWord: 'Playback', fakeWord: 'Directo', category: 'MÚSICA'), // Mentira/Mover boca vs Verdad/Voz real
    const TopicPair(id: 'm66', realWord: 'Gira Mundial', fakeWord: 'Orquesta de Pueblo', category: 'MÚSICA'), // Avión/Estadios vs Camión/Verbena
    const TopicPair(id: 'm67', realWord: 'Tatuaje en la cara', fakeWord: 'Traje y Corbata', category: 'MÚSICA'), // Estética Trap vs Estética Clásica
    const TopicPair(id: 'm68', realWord: 'Videoclip Viral', fakeWord: 'Disco Fracaso', category: 'MÚSICA'), // Éxito vs Olvido
    const TopicPair(id: 'm69', realWord: 'Fan', fakeWord: 'Hater', category: 'MÚSICA'), // Amor/Gritos vs Odio/Crítica
    const TopicPair(id: 'm70', realWord: 'Bis (Otra, otra)', fakeWord: 'Abucheo', category: 'MÚSICA'), // Pedir más vs Echar fuera

    // --- ESPAÑA ESPECÍFICO (VARIADO) ---
    const TopicPair(id: 'm71', realWord: 'Operación Triunfo', fakeWord: 'La Voz', category: 'MÚSICA'), // Academia/Convivencia vs Sillas/Audición
    const TopicPair(id: 'm72', realWord: 'Benidorm Fest', fakeWord: 'Eurovisión', category: 'MÚSICA'), // Selección España vs Final Europa
    const TopicPair(id: 'm73', realWord: 'Chiquilicuatre', fakeWord: 'Chanel (SloMo)', category: 'MÚSICA'), // Broma/Guitarra vs Baile/Profesional
    const TopicPair(id: 'm74', realWord: 'Paquito el Chocolatero', fakeWord: 'Sinfonía nº 5', category: 'MÚSICA'), // Fiesta pueblo vs Serio
    const TopicPair(id: 'm75', realWord: 'Camela', fakeWord: 'Héroes del Silencio', category: 'MÚSICA'), // Tecno-Rumba/Gasolinera vs Rock/Mítico
    const TopicPair(id: 'm76', realWord: 'Lola Índigo', fakeWord: 'Isabel Pantoja', category: 'MÚSICA'), // Baile/Actual vs Copla/Antigua
    const TopicPair(id: 'm77', realWord: 'Raphael', fakeWord: 'Morad', category: 'MÚSICA'), // Mi gran noche vs MDLR
    const TopicPair(id: 'm78', realWord: 'Amaral', fakeWord: 'Yung Beef', category: 'MÚSICA'), // Pop Rock vs Trap Underground
    const TopicPair(id: 'm79', realWord: 'Ska-P', fakeWord: 'Taburete', category: 'MÚSICA'), // Punk/Obrero vs Pop/Pijo
    const TopicPair(id: 'm80', realWord: 'Fito & Fitipaldis', fakeWord: 'Pica-Pica', category: 'MÚSICA'), // Rock/Gorra vs Infantil

    // --- MIX FINAL ---
    const TopicPair(id: 'm81', realWord: 'Guitar Hero', fakeWord: 'Tocar de verdad', category: 'MÚSICA'), // Juego botones vs Instrumento real
    const TopicPair(id: 'm82', realWord: 'Elvis Presley', fakeWord: 'Justin Bieber', category: 'MÚSICA'), // Rey del Rock vs Ídolo Teen
    const TopicPair(id: 'm83', realWord: 'Michael Jackson', fakeWord: 'Luciano Pavarotti', category: 'MÚSICA'), // Moonwalk/Pop vs Ópera/Gordo
    const TopicPair(id: 'm84', realWord: 'Eminem', fakeWord: 'Enya', category: 'MÚSICA'), // Rápido/Agresivo vs Relax/Místico
    const TopicPair(id: 'm85', realWord: 'Gorillaz', fakeWord: 'Spice Girls', category: 'MÚSICA'), // Dibujos vs Personas reales
    const TopicPair(id: 'm86', realWord: 'Skrillex', fakeWord: 'Simon & Garfunkel', category: 'MÚSICA'), // Ruido electrónico vs Guitarra acústica
    const TopicPair(id: 'm87', realWord: 'Linkin Park', fakeWord: 'Backstreet Boys', category: 'MÚSICA'), // Nu Metal/Gritos vs Boyband/Baile
    const TopicPair(id: 'm88', realWord: 'Red Hot Chili Peppers', fakeWord: 'Il Divo', category: 'MÚSICA'), // Funk/Saltos vs Trajes/Lírico
    const TopicPair(id: 'm89', realWord: 'Rammstein', fakeWord: 'Abba', category: 'MÚSICA'), // Fuego/Alemán vs Disco/Sueco
    const TopicPair(id: 'm90', realWord: 'Snoop Dogg', fakeWord: 'Celine Dion', category: 'MÚSICA'), // Rap/Humo vs Titanic/Vozarrón

   
// =========================================================
    // 🎮 VIDEOJUEGOS (100 PARES - ALTO CONTRASTE)
    // =========================================================

    // --- SHOOTERS VS COSAS TRANQUILAS ---
    const TopicPair(id: 'v1', realWord: 'Call of Duty', fakeWord: 'Animal Crossing', category: 'GAMES'), // Guerra/Sangre vs Pescar/Deudas
    const TopicPair(id: 'v2', realWord: 'Fortnite', fakeWord: 'Candy Crush', category: 'GAMES'), // Construir/Disparos vs Caramelos/Madres
    const TopicPair(id: 'v3', realWord: 'Counter-Strike (CS:GO)', fakeWord: 'Los Sims', category: 'GAMES'), // Terroristas/Bomba vs Familia/Piscina
    const TopicPair(id: 'v4', realWord: 'Valorant', fakeWord: 'Stardew Valley', category: 'GAMES'), // Habilidades/Táctico vs Granja/Relajante
    const TopicPair(id: 'v5', realWord: 'Overwatch', fakeWord: 'Tetris', category: 'GAMES'), // Héroes/Caos vs Bloques/Orden
    const TopicPair(id: 'v6', realWord: 'Doom Eternal', fakeWord: 'Nintendogs', category: 'GAMES'), // Demonios/Violencia vs Perritos/Acariciar
    const TopicPair(id: 'v7', realWord: 'Apex Legends', fakeWord: 'Sudoku', category: 'GAMES'), // Battle Royale/Rápido vs Números/Lento
    const TopicPair(id: 'v8', realWord: 'Halo', fakeWord: 'Cooking Mama', category: 'GAMES'), // Jefe Maestro/Aliens vs Cocina/Cortar
    const TopicPair(id: 'v9', realWord: 'Rainbow Six Siege', fakeWord: 'Just Dance', category: 'GAMES'), // Táctico/Sigilo vs Bailar/Fiesta
    const TopicPair(id: 'v10', realWord: 'PUBG', fakeWord: 'Farmville', category: 'GAMES'), // Sartén/Sobrevivir vs Cosechar/Facebook

    // --- RPG/FANTASÍA VS DEPORTES/REALISMO ---
    const TopicPair(id: 'v11', realWord: 'Elden Ring', fakeWord: 'FIFA (EAFC)', category: 'GAMES'), // Difícil/Magia vs Fútbol/Balón
    const TopicPair(id: 'v12', realWord: 'The Witcher 3', fakeWord: 'NBA 2K', category: 'GAMES'), // Brujo/Espadas vs Baloncesto/Canastas
    const TopicPair(id: 'v13', realWord: 'Skyrim', fakeWord: 'F1 (Fórmula 1)', category: 'GAMES'), // Dragones/Gritos vs Coches/Motor
    const TopicPair(id: 'v14', realWord: 'Final Fantasy', fakeWord: 'UFC', category: 'GAMES'), // Turnos/Pelo raro vs Puñetazos/Jaula
    const TopicPair(id: 'v15', realWord: 'World of Warcraft', fakeWord: 'Tony Hawk Skater', category: 'GAMES'), // Misión/Orco vs Skate/Trucos
    const TopicPair(id: 'v16', realWord: 'Zelda: Breath of the Wild', fakeWord: 'Gran Turismo', category: 'GAMES'), // Explorar/Link vs Circuito/Simulación
    const TopicPair(id: 'v17', realWord: 'Baldur\'s Gate 3', fakeWord: 'Wii Sports', category: 'GAMES'), // Dados/Rol denso vs Tenis/Abuela
    const TopicPair(id: 'v18', realWord: 'Dark Souls', fakeWord: 'Rocket League', category: 'GAMES'), // Morir mucho vs Coches voladores
    const TopicPair(id: 'v19', realWord: 'Diablo IV', fakeWord: 'Padel Manager', category: 'GAMES'), // Infierno/Loot vs Deporte de moda
    const TopicPair(id: 'v20', realWord: 'Genshin Impact', fakeWord: 'Madden NFL', category: 'GAMES'), // Anime/Gacha vs Fútbol Americano

    // --- MUNDOS ABIERTOS VS JUEGOS DE MÓVIL/PUZLE ---
    const TopicPair(id: 'v21', realWord: 'GTA V', fakeWord: 'Clash Royale', category: 'GAMES'), // Crimen/Coches vs Cartas/Torres
    const TopicPair(id: 'v22', realWord: 'Red Dead Redemption 2', fakeWord: 'Subway Surfers', category: 'GAMES'), // Vaqueros/Caballo vs Correr/Trenes
    const TopicPair(id: 'v23', realWord: 'Cyberpunk 2077', fakeWord: 'Angry Birds', category: 'GAMES'), // Futuro/Bugs vs Pájaros/Tirachinas
    const TopicPair(id: 'v24', realWord: 'Assassin\'s Creed', fakeWord: 'Wordle', category: 'GAMES'), // Parkour/Matar vs Palabras/Diario
    const TopicPair(id: 'v25', realWord: 'Minecraft', fakeWord: 'League of Legends', category: 'GAMES'), // Cubos/Relax vs Grieta/Toxicity
    const TopicPair(id: 'v26', realWord: 'Roblox', fakeWord: 'God of War', category: 'GAMES'), // Niños/Minijuegos vs Kratos/Dioses
    const TopicPair(id: 'v27', realWord: 'Terraria', fakeWord: 'Clash of Clans', category: 'GAMES'), // 2D/Cavar vs Aldea/Esperar
    const TopicPair(id: 'v28', realWord: 'No Man\'s Sky', fakeWord: 'Pou', category: 'GAMES'), // Espacio infinito vs Cuidar mascota
    const TopicPair(id: 'v29', realWord: 'Hogwarts Legacy', fakeWord: 'Fruit Ninja', category: 'GAMES'), // Magia/Harry vs Cortar fruta
    const TopicPair(id: 'v30', realWord: 'Spider-Man 2', fakeWord: 'Flappy Bird', category: 'GAMES'), // Telarañas/Ciudad vs Tuberías/Difícil

    // --- TERROR VS INFANTIL ---
    const TopicPair(id: 'v31', realWord: 'Resident Evil', fakeWord: 'Super Mario Bros', category: 'GAMES'), // Zombies/Miedo vs Saltos/Setas
    const TopicPair(id: 'v32', realWord: 'Silent Hill', fakeWord: 'Kirby', category: 'GAMES'), // Niebla/Psicológico vs Rosa/Comer
    const TopicPair(id: 'v33', realWord: 'Five Nights at Freddy\'s', fakeWord: 'Peppa Pig El Videojuego', category: 'GAMES'), // Animatrónicos/Susto vs Charcos/Barro
    const TopicPair(id: 'v34', realWord: 'Outlast', fakeWord: 'Lego Star Wars', category: 'GAMES'), // Cámara/Correr vs Piezas/Risas
    const TopicPair(id: 'v35', realWord: 'Amnesia', fakeWord: 'Splatoon', category: 'GAMES'), // Oscuridad/Locura vs Pintura/Calamar
    const TopicPair(id: 'v36', realWord: 'Dead by Daylight', fakeWord: 'Fall Guys', category: 'GAMES'), // Gancho/Asesino vs Humor amarillo/Caídas
    const TopicPair(id: 'v37', realWord: 'Phasmophobia', fakeWord: 'Mario Kart', category: 'GAMES'), // Fantasmas/Micro vs Carreras/Caparazón
    const TopicPair(id: 'v38', realWord: 'Alien Isolation', fakeWord: 'Yoshi\'s Island', category: 'GAMES'), // Espacio/Esconderse vs Huevo/Colores
    const TopicPair(id: 'v39', realWord: 'The Last of Us', fakeWord: 'Ratchet & Clank', category: 'GAMES'), // Hongos/Triste vs Robots/Disparos locos
    const TopicPair(id: 'v40', realWord: 'Bloodborne', fakeWord: 'Donkey Kong', category: 'GAMES'), // Sangre/Bestias vs Gorila/Bananas

    // --- PERSONAJES ICÓNICOS (Opuestos) ---
    const TopicPair(id: 'v41', realWord: 'Mario', fakeWord: 'Kratos', category: 'GAMES'), // Fontanero bajito vs Dios espartano
    const TopicPair(id: 'v42', realWord: 'Sonic', fakeWord: 'Solid Snake', category: 'GAMES'), // Erizo rápido vs Espía sigiloso
    const TopicPair(id: 'v43', realWord: 'Pikachu', fakeWord: 'Nemesis', category: 'GAMES'), // Rata eléctrica vs Monstruo gigante
    const TopicPair(id: 'v44', realWord: 'Lara Croft', fakeWord: 'Pac-Man', category: 'GAMES'), // Arqueóloga/Pistolas vs Bola amarilla
    const TopicPair(id: 'v45', realWord: 'Master Chief', fakeWord: 'Princesa Peach', category: 'GAMES'), // Casco/Futuro vs Vestido/Castillo
    const TopicPair(id: 'v46', realWord: 'Geralt de Rivia', fakeWord: 'Steve (Minecraft)', category: 'GAMES'), // Pelo blanco/Sexy vs Cuadrado/Pico
    const TopicPair(id: 'v47', realWord: 'Crash Bandicoot', fakeWord: 'Arthur Morgan', category: 'GAMES'), // Marsupial/Giros vs Vaquero/Tisis
    const TopicPair(id: 'v48', realWord: 'Link', fakeWord: 'Trevor Philips (GTA)', category: 'GAMES'), // Espada/Mudo vs Loco/Drogas
    const TopicPair(id: 'v49', realWord: 'Cloud Strife', fakeWord: 'Rabbids', category: 'GAMES'), // Espadón/Emo vs Conejos locos
    const TopicPair(id: 'v50', realWord: 'Ryu (Street Fighter)', fakeWord: 'Tom Nook', category: 'GAMES'), // Karate/Hadouken vs Mapache/Hipoteca

    // --- CULTURA GAMER Y CONCEPTOS ---
    const TopicPair(id: 'v61', realWord: 'Lag (Conexión lenta)', fakeWord: '60 FPS', category: 'GAMES'), // Teletransporte/Ira vs Fluidez/Suave
    const TopicPair(id: 'v62', realWord: 'Noob (Novato)', fakeWord: 'Hacker', category: 'GAMES'), // Malo/Aprender vs Tramposo/Volar
    const TopicPair(id: 'v63', realWord: 'Camper', fakeWord: 'Speedrunner', category: 'GAMES'), // Quieto/Esquina vs Correr/Récord
    const TopicPair(id: 'v64', realWord: 'Pay to Win', fakeWord: 'Free to Play', category: 'GAMES'), // Pagar ganar vs Gratis
    const TopicPair(id: 'v65', realWord: 'Respawn', fakeWord: 'Game Over', category: 'GAMES'), // Revivir vs Final
    const TopicPair(id: 'v66', realWord: 'Boss Final', fakeWord: 'Tutorial', category: 'GAMES'), // Difícil/Grande vs Fácil/Texto
    const TopicPair(id: 'v67', realWord: 'Loot Box (Caja)', fakeWord: 'Nivel Secreto', category: 'GAMES'), // Azar/Dinero vs Escondido/Habilidad
    const TopicPair(id: 'v68', realWord: 'Streamer', fakeWord: 'Desarrollador', category: 'GAMES'), // Jugar/Cámara vs Programar/Código
    const TopicPair(id: 'v69', realWord: 'E-Sports', fakeWord: 'Jugar en el baño', category: 'GAMES'), // Estadio/Dinero vs Casual/Móvil
    const TopicPair(id: 'v70', realWord: 'Rage Quit', fakeWord: 'GG (Good Game)', category: 'GAMES'), // Enfurruñarse/Salir vs Deporte/Saludo

    // --- MIX RANDOM ---
    const TopicPair(id: 'v71', realWord: 'Among Us', fakeWord: 'Guitar Hero', category: 'GAMES'), // Mentir/Nave vs Música/Guitarra
    const TopicPair(id: 'v72', realWord: 'Mortal Kombat', fakeWord: 'Pokemon GO', category: 'GAMES'), // Sangre/Fatality vs Andar/Calle
    const TopicPair(id: 'v73', realWord: 'Street Fighter', fakeWord: 'SimCity', category: 'GAMES'), // Peleas callejeras vs Alcalde/Ciudad
    const TopicPair(id: 'v74', realWord: 'Tomb Raider', fakeWord: 'Buscaminas', category: 'GAMES'), // Aventura/Puzles 3D vs Windows/Bombas
    const TopicPair(id: 'v75', realWord: 'Uncharted', fakeWord: 'Solitario', category: 'GAMES'), // Cine/Acción vs Cartas/Abuelo
    const TopicPair(id: 'v76', realWord: 'Metroid', fakeWord: 'FIFA Street', category: 'GAMES'), // Alienígenas/Espacio vs Regates/Barrio
    const TopicPair(id: 'v77', realWord: 'Castlevania', fakeWord: 'Mario Party', category: 'GAMES'), // Drácula/Látigo vs Tablero/Amistades rotas
    const TopicPair(id: 'v78', realWord: 'Hollow Knight', fakeWord: 'Gran Turismo', category: 'GAMES'), // Insectos/Espada vs Coches/Realismo
    const TopicPair(id: 'v79', realWord: 'Cuphead', fakeWord: 'Los Sims 4', category: 'GAMES'), // Difícil/Dibujos 30s vs Decorar casa
    const TopicPair(id: 'v80', realWord: 'Sekiro', fakeWord: 'Just Dance 2024', category: 'GAMES'), // Samurai/Parry vs Reggaeton/Baile

    // --- CLÁSICOS DE SIEMPRE ---
    const TopicPair(id: 'v81', realWord: 'Pac-Man', fakeWord: 'World of Warcraft', category: 'GAMES'), // Laberinto simple vs Mundo masivo
    const TopicPair(id: 'v82', realWord: 'Space Invaders', fakeWord: 'Red Dead Redemption', category: 'GAMES'), // Marcianitos vs Caballos HD
    const TopicPair(id: 'v83', realWord: 'Pong', fakeWord: 'Cyberpunk', category: 'GAMES'), // Dos palitos vs Futuro distópico
    const TopicPair(id: 'v84', realWord: 'Super Mario 64', fakeWord: 'Flappy Bird', category: 'GAMES'), // Revolución 3D vs Tocar pantalla
    const TopicPair(id: 'v85', realWord: 'Metal Gear Solid', fakeWord: 'Candy Crush Saga', category: 'GAMES'), // Historia densa vs Colores
    const TopicPair(id: 'v86', realWord: 'Half-Life', fakeWord: 'Wii Fit', category: 'GAMES'), // Ciencia/Palanca vs Tabla/Yoga
    const TopicPair(id: 'v87', realWord: 'Portal', fakeWord: 'Pro Evolution Soccer', category: 'GAMES'), // Portales/Pastel vs Fútbol antiguo
    const TopicPair(id: 'v88', realWord: 'Bioshock', fakeWord: 'Farming Simulator', category: 'GAMES'), // Bajo el mar/Susto vs Tractor/Campo
    const TopicPair(id: 'v89', realWord: 'Mass Effect', fakeWord: 'Tetris Effect', category: 'GAMES'), // Aliens/Sexo vs Bloques/Luces
    const TopicPair(id: 'v90', realWord: 'Spyro the Dragon', fakeWord: 'Silent Hill 2', category: 'GAMES'), // Dragón morado vs Trauma psicológico

    // --- GENERACIONES Y TRIBUS ---
    const TopicPair(id: 'v91', realWord: 'Niño Rata', fakeWord: 'Boomer', category: 'GAMES'), // Minecraft/Gritos vs Pinball
    const TopicPair(id: 'v92', realWord: 'Sonyer (Fan PS)', fakeWord: 'Xbot (Fan Xbox)', category: 'GAMES'), // Exclusivos vs Gamepass
    const TopicPair(id: 'v93', realWord: 'Nintendero', fakeWord: 'PC Master Race', category: 'GAMES'), // Mario/Diversión vs Gráficos/FPS
    const TopicPair(id: 'v94', realWord: 'Casual', fakeWord: 'Tryhard', category: 'GAMES'), // Jugar por diversión vs Sudar sangre
    const TopicPair(id: 'v95', realWord: 'Single Player', fakeWord: 'Multiplayer', category: 'GAMES'), // Historia solo vs Gente online
    const TopicPair(id: 'v96', realWord: 'Mundo Abierto', fakeWord: 'Pasillero (Lineal)', category: 'GAMES'), // Libertad total vs Ir recto
    const TopicPair(id: 'v97', realWord: 'Indie', fakeWord: 'Triple A (AAA)', category: 'GAMES'), // Pocos recursos/Arte vs Millones/Marketing
    const TopicPair(id: 'v98', realWord: 'Early Access', fakeWord: 'Juego Completo', category: 'GAMES'), // Con bugs/Beta vs Terminado
    const TopicPair(id: 'v99', realWord: 'DLC', fakeWord: 'Juego Base', category: 'GAMES'), // Contenido extra/Pago vs Lo principal
    const TopicPair(id: 'v100', realWord: 'Skin', fakeWord: 'Habilidad', category: 'GAMES'), // Estética/Pago vs Skill/Manos
    // =========================================================
    // ⚽ DEPORTES (100 PARES - ALTO CONTRASTE Y SUDOR)
    // =========================================================

    // --- DEPORTES DE EQUIPO VS INDIVIDUALES/OTROS ---
    const TopicPair(id: 'd1', realWord: 'Fútbol', fakeWord: 'Fórmula 1', category: 'DEPORTES'), // Correr/Balón vs Motor/Sentado
    const TopicPair(id: 'd2', realWord: 'Baloncesto', fakeWord: 'Natación', category: 'DEPORTES'), // Parquet/Saltos vs Agua/Nadar
    const TopicPair(id: 'd3', realWord: 'Rugby', fakeWord: 'Golf', category: 'DEPORTES'), // Contacto/Barro vs Silencio/Césped
    const TopicPair(id: 'd4', realWord: 'Voleibol', fakeWord: 'Boxeo', category: 'DEPORTES'), // Red/Equipo vs Cuadrilátero/Puñetazos
    const TopicPair(id: 'd5', realWord: 'Balonmano', fakeWord: 'Ciclismo', category: 'DEPORTES'), // Manos/Pista vs Piernas/Carretera
    const TopicPair(id: 'd6', realWord: 'Béisbol', fakeWord: 'Maratón', category: 'DEPORTES'), // Batear/Quieto vs Correr sin parar
    const TopicPair(id: 'd7', realWord: 'Hockey Hielo', fakeWord: 'Vóley Playa', category: 'DEPORTES'), // Frío/Patines vs Calor/Arena
    const TopicPair(id: 'd8', realWord: 'Waterpolo', fakeWord: 'Tenis de Mesa (Ping Pong)', category: 'DEPORTES'), // Agua/Ahogarse vs Mesa/Rápido
    const TopicPair(id: 'd9', realWord: 'Fútbol Americano', fakeWord: 'Gimnasia Rítmica', category: 'DEPORTES'), // Casco/Placaje vs Cinta/Baile
    const TopicPair(id: 'd10', realWord: 'Fútbol Sala', fakeWord: 'Salto de Pértiga', category: 'DEPORTES'), // Goles/Suelo vs Altura/Palo

    // --- RAQUETA VS COMBATE/FUERZA ---
    const TopicPair(id: 'd11', realWord: 'Tenis', fakeWord: 'Sumo', category: 'DEPORTES'), // Elegante/Distancia vs Gordos/Empujar
    const TopicPair(id: 'd12', realWord: 'Pádel', fakeWord: 'Escalada', category: 'DEPORTES'), // Cristal/Pareja vs Montaña/Solo
    const TopicPair(id: 'd13', realWord: 'Bádminton', fakeWord: 'Halterofilia (Pesas)', category: 'DEPORTES'), // Pluma ligera vs 200kg
    const TopicPair(id: 'd14', realWord: 'Squash', fakeWord: 'Tiro con Arco', category: 'DEPORTES'), // Pared/Sudor vs Puntería/Quieto
    const TopicPair(id: 'd15', realWord: 'Frontón', fakeWord: 'Judo', category: 'DEPORTES'), // Pelota/Muro vs Llaves/Kimono
    
    // --- MOTOR VS TRACCIÓN HUMANA ---
    const TopicPair(id: 'd16', realWord: 'MotoGP', fakeWord: 'Atletismo (100m)', category: 'DEPORTES'), // Motor/Gasolina vs Zapatillas/Velocidad
    const TopicPair(id: 'd17', realWord: 'Rally', fakeWord: 'Hípica (Caballos)', category: 'DEPORTES'), // Coche/Copiloto vs Animal/Salto
    const TopicPair(id: 'd18', realWord: 'Karting', fakeWord: 'Remo', category: 'DEPORTES'), // Circuito/Ruedas vs Río/Brazos
    const TopicPair(id: 'd19', realWord: 'Motocross', fakeWord: 'Patinaje Artístico', category: 'DEPORTES'), // Barro/Saltos vs Hielo/Música
    const TopicPair(id: 'd20', realWord: 'Nascar', fakeWord: 'Tour de Francia', category: 'DEPORTES'), // Óvalo/Coches vs Montaña/Bicis

    // --- LEYENDAS DEL DEPORTE (Crossover imposible) ---
    const TopicPair(id: 'd21', realWord: 'Leo Messi', fakeWord: 'Mike Tyson', category: 'DEPORTES'), // Regate/Pequeño vs KO/Mordisco
    const TopicPair(id: 'd22', realWord: 'Cristiano Ronaldo', fakeWord: 'Michael Phelps', category: 'DEPORTES'), // SIUUU/Césped vs Piscina/Medallas
    const TopicPair(id: 'd23', realWord: 'Rafa Nadal', fakeWord: 'Fernando Alonso', category: 'DEPORTES'), // Vamos/Tierra vs Coche/Asturias
    const TopicPair(id: 'd24', realWord: 'LeBron James', fakeWord: 'Tiger Woods', category: 'DEPORTES'), // Mate/Gigante vs Swing/Palo
    const TopicPair(id: 'd25', realWord: 'Maradona', fakeWord: 'Usain Bolt', category: 'DEPORTES'), // Mano de Dios vs Hombre más rápido
    const TopicPair(id: 'd26', realWord: 'Michael Jordan', fakeWord: 'Conor McGregor', category: 'DEPORTES'), // Aire/Canasta vs Sangre/Jaula
    const TopicPair(id: 'd27', realWord: 'Pelé', fakeWord: 'Valentino Rossi', category: 'DEPORTES'), // O Rei/Brasil vs Moto/Italia
    const TopicPair(id: 'd28', realWord: 'Serena Williams', fakeWord: 'The Rock (Wrestling)', category: 'DEPORTES'), // Raqueta/Gritos vs Show/Músculos
    const TopicPair(id: 'd29', realWord: 'Roger Federer', fakeWord: 'Shaquille O\'Neal', category: 'DEPORTES'), // Clase/Suizo vs Tanque/Tablero roto
    const TopicPair(id: 'd30', realWord: 'Pau Gasol', fakeWord: 'Ilia Topuria', category: 'DEPORTES'), // Altura/Balón vs Matador/UFC

    // --- GIMNASIO Y LIFESTYLE ---
    const TopicPair(id: 'd31', realWord: 'Crossfit', fakeWord: 'Yoga', category: 'DEPORTES'), // Ruedas/Gritos vs Paz/Estiramiento
    const TopicPair(id: 'd32', realWord: 'Zumba', fakeWord: 'Powerlifting', category: 'DEPORTES'), // Baile/Señoras vs Sentadilla/Venas
    const TopicPair(id: 'd33', realWord: 'Bodybuilding (Culturismo)', fakeWord: 'Senderismo', category: 'DEPORTES'), // Poser/Aceite vs Campo/Mochila
    const TopicPair(id: 'd34', realWord: 'Pilates', fakeWord: 'Boxeo', category: 'DEPORTES'), // Máquinas raras/Respirar vs Guantes/Dientes
    const TopicPair(id: 'd35', realWord: 'Running', fakeWord: 'Ajedrez', category: 'DEPORTES'), // Sudar/Calle vs Pensar/Silla
    const TopicPair(id: 'd36', realWord: 'Calistenia (Parques)', fakeWord: 'Esgrima', category: 'DEPORTES'), // Barras/Calle vs Espada/Traje blanco
    const TopicPair(id: 'd37', realWord: 'Spinning', fakeWord: 'Paracaidismo', category: 'DEPORTES'), // Bici estática/Música vs Avión/Adrenalina
    const TopicPair(id: 'd38', realWord: 'Proteína (Batido)', fakeWord: 'Cerveza (Tercer Tiempo)', category: 'DEPORTES'), // Músculo/Polvos vs Bar/Tripa
    const TopicPair(id: 'd39', realWord: 'Entrenador Personal', fakeWord: 'Árbitro', category: 'DEPORTES'), // Te ayuda/Pagas vs Te pita/Odias
    const TopicPair(id: 'd40', realWord: 'Mancuernas', fakeWord: 'Pelota de Pilates', category: 'DEPORTES'), // Hierro/Pesado vs Aire/Bote

    // --- EVENTOS Y COMPETICIONES ---
    const TopicPair(id: 'd41', realWord: 'Juegos Olímpicos', fakeWord: 'Kings League', category: 'DEPORTES'), // Serio/4 años vs Show/Streamers
    const TopicPair(id: 'd42', realWord: 'Super Bowl', fakeWord: 'Vuelta a España', category: 'DEPORTES'), // Show/Descanso vs Siesta/Bicis
    const TopicPair(id: 'd43', realWord: 'Mundial de Fútbol', fakeWord: 'Wimbledon', category: 'DEPORTES'), // Países/Ruido vs Blanco/Silencio
    const TopicPair(id: 'd44', realWord: 'Champions League', fakeWord: 'NBA All-Star', category: 'DEPORTES'), // Himno/Europa vs Mates/USA
    const TopicPair(id: 'd45', realWord: 'Copa Davis', fakeWord: 'Dakar', category: 'DEPORTES'), // Tenis/Pista vs Desierto/Camiones
    const TopicPair(id: 'd46', realWord: 'El Clásico', fakeWord: 'Royal Rumble (WWE)', category: 'DEPORTES'), // Madrid-Barça vs 30 luchadores
    const TopicPair(id: 'd47', realWord: 'Roland Garros', fakeWord: 'X Games', category: 'DEPORTES'), // Tierra batida vs Skate/Motos
    const TopicPair(id: 'd48', realWord: 'Ryder Cup', fakeWord: 'Ironman', category: 'DEPORTES'), // Golf/Equipo vs Triatlón/Sufrimiento
    const TopicPair(id: 'd49', realWord: 'La Liga', fakeWord: 'UFC 300', category: 'DEPORTES'), // 38 jornadas vs 1 noche/Sangre
    const TopicPair(id: 'd50', realWord: 'Balón de Oro', fakeWord: 'Cinturón de Campeón', category: 'DEPORTES'), // Traje/Voto vs Lucha/Ganar

    // --- POSICIONES Y ROLES ---
    const TopicPair(id: 'd51', realWord: 'Portero', fakeWord: 'Piloto', category: 'DEPORTES'), // Parar/Manos vs Conducir/Volante
    const TopicPair(id: 'd52', realWord: 'Delantero', fakeWord: 'Caddie (Golf)', category: 'DEPORTES'), // Goles/Estrella vs Llevar palos
    const TopicPair(id: 'd53', realWord: 'Defensa', fakeWord: 'Cheerleader', category: 'DEPORTES'), // Pegar/Cortar vs Bailar/Pompones
    const TopicPair(id: 'd54', realWord: 'Entrenador', fakeWord: 'Comentarista', category: 'DEPORTES'), // Banquillo/Estrategia vs Micro/Narrar
    const TopicPair(id: 'd55', realWord: 'Árbitro', fakeWord: 'Mascota del equipo', category: 'DEPORTES'), // Tarjetas/Odio vs Disfraz/Fotos
    const TopicPair(id: 'd56', realWord: 'Suplente', fakeWord: 'Hooligan (Ultra)', category: 'DEPORTES'), // Banquillo/Frío vs Grada/Bengalas
    const TopicPair(id: 'd57', realWord: 'Capitán', fakeWord: 'Aguador', category: 'DEPORTES'), // Brazalete/Líder vs Botellas/Toallas
    const TopicPair(id: 'd58', realWord: 'Fisioterapeuta', fakeWord: 'Presidente', category: 'DEPORTES'), // Masaje/Camilla vs Palco/Traje
    const TopicPair(id: 'd59', realWord: 'Recogepelotas', fakeWord: 'Safety Car', category: 'DEPORTES'), // Correr/Niño vs Coche/Lento
    const TopicPair(id: 'd60', realWord: 'Pichichi', fakeWord: 'Farolillo Rojo', category: 'DEPORTES'), // Máximo goleador vs Último puesto

    // --- OBJETOS Y EQUIPAMIENTO ---
    const TopicPair(id: 'd61', realWord: 'Balón de Fútbol', fakeWord: 'Disco de Hockey', category: 'DEPORTES'), // Esfera/Aire vs Plano/Duro
    const TopicPair(id: 'd62', realWord: 'Raqueta', fakeWord: 'Guantes de Boxeo', category: 'DEPORTES'), // Cuerdas/Golpe vs Acolchado/Protección
    const TopicPair(id: 'd63', realWord: 'Bate de Béisbol', fakeWord: 'Bañador (Speedo)', category: 'DEPORTES'), // Madera/Duro vs Ropa/Agua
    const TopicPair(id: 'd64', realWord: 'Canasta', fakeWord: 'Portería', category: 'DEPORTES'), // Aro/Arriba vs Red/Suelo
    const TopicPair(id: 'd65', realWord: 'Botas de Tacos', fakeWord: 'Pies de Gato (Escalada)', category: 'DEPORTES'), // Césped/Clavar vs Roca/Apretar
    const TopicPair(id: 'd66', realWord: 'Casco', fakeWord: 'Cinta del pelo', category: 'DEPORTES'), // Moto/Seguridad vs Sudor/Estética
    const TopicPair(id: 'd67', realWord: 'Silbato', fakeWord: 'Bandera a cuadros', category: 'DEPORTES'), // Sonido/Falta vs Final/Meta
    const TopicPair(id: 'd68', realWord: 'Cronómetro', fakeWord: 'Marcador', category: 'DEPORTES'), // Tiempo/Récord vs Goles/Puntos
    const TopicPair(id: 'd69', realWord: 'Trofeo', fakeWord: 'Tarjeta Roja', category: 'DEPORTES'), // Ganar/Metal vs Expulsión/Cartón
    const TopicPair(id: 'd70', realWord: 'Camiseta (Dorsal)', fakeWord: 'Kimono', category: 'DEPORTES'), // Equipo/Color vs Artes Marciales/Blanco
    // --- DEPORTES OLÍMPICOS VS NO OLÍMPICOS ---
    const TopicPair(id: 'd71', realWord: 'Atletismo', fakeWord: 'Skateboarding', category: 'DEPORTES'), // Pista/Zapatillas vs Rampa/Trucos
    const TopicPair(id: 'd72', realWord: 'Natación', fakeWord: 'Wakeboard', category: 'DEPORTES'), // Piscina/Gorro vs Lago/Tabla
    const TopicPair(id: 'd73', realWord: 'Gimnasia', fakeWord: 'Parkour', category: 'DEPORTES'), // Suelo/Anillas vs Calles/Obstáculos
    const TopicPair(id: 'd74', realWord: 'Ciclismo', fakeWord: 'BMX', category: 'DEPORTES'), // Carretera/Vuelta vs Tierra/Saltos
    const TopicPair(id: 'd75', realWord: 'Tiro con Arco', fakeWord: 'Tiro al Plato', category: 'DEPORTES'), // Flechas/Puntería vs Escopeta/Disparos
    const TopicPair(id: 'd76', realWord: 'Levantamiento de Pesas', fakeWord: 'Strongman', category: 'DEPORTES'), // Halterofilia/Técnica vs Fuerza/Objetos raros
    const TopicPair(id: 'd77', realWord: 'Esgrima', fakeWord: 'Krav Maga', category: 'DEPORTES'), // Espadas/Puntuación vs Defensa real
    const TopicPair(id: 'd78', realWord: 'Lucha Grecorromana', fakeWord: 'Wrestling (WWE)', category: 'DEPORTES'), // Olímpico/Técnico vs Show/Guionizado
    const TopicPair(id: 'd79', realWord: 'Gimnasia Rítmica', fakeWord: 'Cheerleading', category: 'DEPORTES'), // Cinta/Precisión vs Animar/Porristas
    const TopicPair(id: 'd80', realWord: 'Pentatlón Moderno', fakeWord: 'Decatlón', category: 'DEPORTES'), // Varios/5 vs Varios/10
    // --- DEPORTES RAROS O EXTREMOS ---
    const TopicPair(id: 'd81', realWord: 'Curling', fakeWord: 'Parkour', category: 'DEPORTES'), // Escobas/Hielo vs Saltos/Calle
    const TopicPair(id: 'd82', realWord: 'Surf', fakeWord: 'Bolos', category: 'DEPORTES'), // Olas/Equilibrio vs Zapatos feos/Strike
    const TopicPair(id: 'd83', realWord: 'Skate', fakeWord: 'Pesca', category: 'DEPORTES'), // Trucos/Asfalto vs Paciencia/Caña
    const TopicPair(id: 'd84', realWord: 'Paintball', fakeWord: 'Billar', category: 'DEPORTES'), // Disparos/Pintura vs Tacos/Bar
    const TopicPair(id: 'd85', realWord: 'Dardos', fakeWord: 'Salto Base', category: 'DEPORTES'), // Bar/Puntería vs Morir/Paracaídas
    const TopicPair(id: 'd86', realWord: 'Petanca', fakeWord: 'Snowboard', category: 'DEPORTES'), // Abuelos/Parque vs Nieve/Jóvenes
    const TopicPair(id: 'd87', realWord: 'Esports', fakeWord: 'Alpinismo', category: 'DEPORTES'), // Silla/PC vs Everest/Frío
    const TopicPair(id: 'd88', realWord: 'Quidditch', fakeWord: 'Polo', category: 'DEPORTES'), // Harry Potter/Falso vs Caballos/Pijos
    const TopicPair(id: 'd89', realWord: 'Lucha Libre (WWE)', fakeWord: 'Lucha Grecorromana', category: 'DEPORTES'), // Teatro/Sillas vs JJOO/Abrazos
    const TopicPair(id: 'd90', realWord: 'Bofetadas (Slap)', fakeWord: 'Esgrima', category: 'DEPORTES'), // Bruto/Cara vs Fino/Estocada

    // --- CLUBS Y RIVALIDADES MUNDIALES ---
    const TopicPair(id: 'd91', realWord: 'Real Madrid', fakeWord: 'Lakers', category: 'DEPORTES'), // Fútbol/Blanco vs Basket/Amarillo
    const TopicPair(id: 'd92', realWord: 'FC Barcelona', fakeWord: 'Ferrari', category: 'DEPORTES'), // Fútbol/Camp Nou vs F1/Rojo
    const TopicPair(id: 'd93', realWord: 'Boca Juniors', fakeWord: 'New York Yankees', category: 'DEPORTES'), // Argentina/Pasión vs Béisbol/Gorra
    const TopicPair(id: 'd94', realWord: 'River Plate', fakeWord: 'All Blacks (Rugby)', category: 'DEPORTES'), // Fútbol vs Haka/Rugby
    const TopicPair(id: 'd95', realWord: 'PSG', fakeWord: 'Chicago Bulls', category: 'DEPORTES'), // Petrodólares/París vs Jordan/Historia
    const TopicPair(id: 'd96', realWord: 'Manchester City', fakeWord: 'Dallas Cowboys', category: 'DEPORTES'), // Guardiola/Azul vs NFL/Casco
    const TopicPair(id: 'd97', realWord: 'Atlético de Madrid', fakeWord: 'Golden State Warriors', category: 'DEPORTES'), // Sufrimiento/Cholo vs Triples/Curry
    const TopicPair(id: 'd98', realWord: 'Flamengo', fakeWord: 'Mercedes F1', category: 'DEPORTES'), // Brasil/Maracaná vs Coche alemán
    const TopicPair(id: 'd99', realWord: 'Juventus', fakeWord: 'Red Bull Racing', category: 'DEPORTES'), // Italia/Rayas vs Bebida/Verstappen
    const TopicPair(id: 'd100', realWord: 'Selección Española', fakeWord: 'Dream Team (USA)', category: 'DEPORTES'), // La Roja vs Basket 92
    // =========================================================
    // 🍔 COMIDA Y BEBIDA (100 PARES - ALTO CONTRASTE)
    // =========================================================

    // --- CALIENTE VS FRÍO ---
    const TopicPair(id: 'c1', realWord: 'Sopa', fakeWord: 'Helado', category: 'COMIDA'), // Ardiendo/Salado vs Congelado/Dulce
    const TopicPair(id: 'c2', realWord: 'Café', fakeWord: 'Gazpacho', category: 'COMIDA'), // Taza/Caliente vs Bol/Frío
    const TopicPair(id: 'c3', realWord: 'Pizza', fakeWord: 'Ensaladilla Rusa', category: 'COMIDA'), // Horno/Queso vs Nevera/Mayonesa
    const TopicPair(id: 'c4', realWord: 'Chocolate a la Taza', fakeWord: 'Granizado', category: 'COMIDA'), // Espeso/Caliente vs Hielo/Frío
    const TopicPair(id: 'c5', realWord: 'Estofado', fakeWord: 'Sushi', category: 'COMIDA'), // Olla/Lento vs Crudo/Rápido
    const TopicPair(id: 'c6', realWord: 'Lasaña', fakeWord: 'Yogur', category: 'COMIDA'), // Capas/Horno vs Cucharita/Postre
    const TopicPair(id: 'c7', realWord: 'Té', fakeWord: 'Refresco con Hielo', category: 'COMIDA'), // Infusión/Calma vs Gas/Burbujas
    const TopicPair(id: 'c8', realWord: 'Pollo Asado', fakeWord: 'Sandwich Mixto (Frío)', category: 'COMIDA'), // Trinchar/Domingo vs Pan/Rápido
    const TopicPair(id: 'c9', realWord: 'Fondue (Queso)', fakeWord: 'Polo (Hielo)', category: 'COMIDA'), // Derretido/Pan vs Chupar/Palo
    const TopicPair(id: 'c10', realWord: 'Churros', fakeWord: 'Batido', category: 'COMIDA'), // Frito/Aceite vs Leche/Vaso

    // --- DULCE VS SALADO ---
    const TopicPair(id: 'c11', realWord: 'Chocolate', fakeWord: 'Queso', category: 'COMIDA'), // Postre/Marrón vs Aperitivo/Amarillo
    const TopicPair(id: 'c12', realWord: 'Palomitas Dulces', fakeWord: 'Pipas con Sal', category: 'COMIDA'), // Cine/Caramelo vs Parque/Cáscaras
    const TopicPair(id: 'c13', realWord: 'Donut', fakeWord: 'Bagel de Salmón', category: 'COMIDA'), // Bollo/Glaseado vs Pan/Pescado
    const TopicPair(id: 'c14', realWord: 'Tarta de Queso', fakeWord: 'Tortilla de Patatas', category: 'COMIDA'), // Mermelada/Dulce vs Huevo/Salado
    const TopicPair(id: 'c15', realWord: 'Miel', fakeWord: 'Vinagre', category: 'COMIDA'), // Pegajoso/Abejas vs Líquido/Ácido
    const TopicPair(id: 'c16', realWord: 'Nutella', fakeWord: 'Paté', category: 'COMIDA'), // Cacao/Niños vs Hígado/Tostada
    const TopicPair(id: 'c17', realWord: 'Crepe (Nutella)', fakeWord: 'Taco (Carne)', category: 'COMIDA'), // Merienda/Francés vs Cena/Mexicano
    const TopicPair(id: 'c18', realWord: 'Galleta', fakeWord: 'Patata Frita (Bolsa)', category: 'COMIDA'), // Desayuno/Mojar vs Aperitivo/Crujir
    const TopicPair(id: 'c19', realWord: 'Flan', fakeWord: 'Huevo Frito', category: 'COMIDA'), // Gelatinoso/Vainilla vs Aceite/Yema
    const TopicPair(id: 'c20', realWord: 'Azúcar', fakeWord: 'Sal', category: 'COMIDA'), // El contraste definitivo

    // --- COMIDA RÁPIDA VS SANA ---
    const TopicPair(id: 'c21', realWord: 'Hamburguesa', fakeWord: 'Ensalada', category: 'COMIDA'), // Grasa/Manos vs Verde/Tenedor
    const TopicPair(id: 'c22', realWord: 'McDonald\'s', fakeWord: 'Frutería', category: 'COMIDA'), // BigMac vs Manzanas
    const TopicPair(id: 'c23', realWord: 'Kebab', fakeWord: 'Arroz Blanco', category: 'COMIDA'), // Salsa/Noche vs Dieta/Enfermo
    const TopicPair(id: 'c24', realWord: 'Perrito Caliente (Hot Dog)', fakeWord: 'Pescado a la Plancha', category: 'COMIDA'), // Salchicha/Pan vs Mar/Sano
    const TopicPair(id: 'c25', realWord: 'Nuggets', fakeWord: 'Brócoli', category: 'COMIDA'), // Rebozado/Pollo vs Verdura/Odiada
    const TopicPair(id: 'c26', realWord: 'Pizza', fakeWord: 'Sopa de Verduras', category: 'COMIDA'), // Masa/Fiesta vs Caldo/Cuchara
    const TopicPair(id: 'c27', realWord: 'Nachos con Queso', fakeWord: 'Zanahoria Cruda', category: 'COMIDA'), // Cine/Grasa vs Bugs Bunny/Naranja
    const TopicPair(id: 'c28', realWord: 'Bacon', fakeWord: 'Espinacas', category: 'COMIDA'), // Cerdo/Frito vs Popeye/Verde
    const TopicPair(id: 'c29', realWord: 'Refresco (Coca-Cola)', fakeWord: 'Agua Mineral', category: 'COMIDA'), // Azúcar/Gas vs Hidratar/Sano
    const TopicPair(id: 'c30', realWord: 'Bollería Industrial', fakeWord: 'Manzana', category: 'COMIDA'), // Plástico/Grasa vs Fruta/Piel

    // --- INGREDIENTES Y TEXTURAS ---
    const TopicPair(id: 'c31', realWord: 'Pan', fakeWord: 'Agua', category: 'COMIDA'), // Seco/Miga vs Mojado/Líquido
    const TopicPair(id: 'c32', realWord: 'Arroz', fakeWord: 'Espaguetis', category: 'COMIDA'), // Granos/Cuchara vs Tiras/Enrollar
    const TopicPair(id: 'c33', realWord: 'Huevo Duro', fakeWord: 'Puré de Patatas', category: 'COMIDA'), // Sólido/Blanco vs Blando/Aplastar
    const TopicPair(id: 'c34', realWord: 'Coco', fakeWord: 'Uva', category: 'COMIDA'), // Duro/Pelos vs Blando/Pequeño
    const TopicPair(id: 'c35', realWord: 'Chicle', fakeWord: 'Pan Tostado', category: 'COMIDA'), // Goma/Elástico vs Crujiente/Se rompe
    const TopicPair(id: 'c36', realWord: 'Gelatina', fakeWord: 'Turrón Duro', category: 'COMIDA'), // Tiembla/Blando vs Dientes/Piedra
    const TopicPair(id: 'c37', realWord: 'Caramelo', fakeWord: 'Nube (Marshmallow)', category: 'COMIDA'), // Chupar/Duro vs Morder/Esponja
    const TopicPair(id: 'c38', realWord: 'Harina', fakeWord: 'Aceite', category: 'COMIDA'), // Polvo/Blanco vs Líquido/Oro
    const TopicPair(id: 'c39', realWord: 'Mantequilla', fakeWord: 'Salchicha', category: 'COMIDA'), // Untar/Amarillo vs Carne/Alargado
    const TopicPair(id: 'c40', realWord: 'Pimienta', fakeWord: 'Leche', category: 'COMIDA'), // Estornudar/Negro vs Beber/Blanco

    // --- BEBIDAS VS COMIDAS ---
    const TopicPair(id: 'c41', realWord: 'Cerveza', fakeWord: 'Bocadillo', category: 'COMIDA'), // Caña/Líquido vs Pan/Morder
    const TopicPair(id: 'c42', realWord: 'Vino Tinto', fakeWord: 'Uvas', category: 'COMIDA'), // Copa/Alcohol vs Fruta/Nochevieja
    const TopicPair(id: 'c43', realWord: 'Zumo', fakeWord: 'Naranja (Fruta)', category: 'COMIDA'), // Vaso/Exprimidor vs Morder/Pelar
    const TopicPair(id: 'c44', realWord: 'Sopa', fakeWord: 'Filete', category: 'COMIDA'), // Cuchara/Sorber vs Cuchillo/Masticar
    const TopicPair(id: 'c45', realWord: 'Batido de Chocolate', fakeWord: 'Tableta de Chocolate', category: 'COMIDA'), // Pajita/Beber vs Onzas/Morder
    const TopicPair(id: 'c46', realWord: 'Café', fakeWord: 'Grano de Café', category: 'COMIDA'), // Líquido/Taza vs Duro/Amargo
    const TopicPair(id: 'c47', realWord: 'Agua', fakeWord: 'Hielo', category: 'COMIDA'), // Grifo/Líquido vs Cubito/Sólido
    const TopicPair(id: 'c48', realWord: 'Leche', fakeWord: 'Vaca', category: 'COMIDA'), // Brik/Blanco vs Animal/Muge
    const TopicPair(id: 'c49', realWord: 'Champán', fakeWord: 'Tarta de Cumpleaños', category: 'COMIDA'), // Brindis/Bebida vs Velas/Comida
    const TopicPair(id: 'c50', realWord: 'Chupito', fakeWord: 'Sandía', category: 'COMIDA'), // Pequeño/Alcohol vs Gigante/Fruta

    // --- LUGARES Y MARCAS ---
    const TopicPair(id: 'c51', realWord: 'Burger King', fakeWord: 'Restaurante Lujo', category: 'COMIDA'), // Corona/Rápido vs Mantel/Caro
    const TopicPair(id: 'c52', realWord: 'Starbucks', fakeWord: 'Bar de Pueblo', category: 'COMIDA'), // Caro/Nombre vaso vs Barato/Palillo
    const TopicPair(id: 'c53', realWord: 'Mercadona', fakeWord: 'Huerto', category: 'COMIDA'), // Supermercado/Carro vs Tierra/Cultivar
    const TopicPair(id: 'c54', realWord: 'Telepizza', fakeWord: 'Comedor Escolar', category: 'COMIDA'), // Moto/Casa vs Bandeja/Colegio
    const TopicPair(id: 'c55', realWord: 'Cine (Palomitas)', fakeWord: 'Cena Romántica', category: 'COMIDA'), // Película/Cartón vs Velas/Plato
    const TopicPair(id: 'c56', realWord: 'Máquina Expendedora', fakeWord: 'Cocina de la Abuela', category: 'COMIDA'), // Monedas/Frío vs Cariño/Casero
    const TopicPair(id: 'c57', realWord: 'Barbacoa', fakeWord: 'Microondas', category: 'COMIDA'), // Fuego/Jardín vs Rápido/Interior
    const TopicPair(id: 'c58', realWord: 'Picnic', fakeWord: 'Banquete de Boda', category: 'COMIDA'), // Mantel suelo/Hormigas vs Elegante/Traje
    const TopicPair(id: 'c59', realWord: 'Buffet Libre', fakeWord: 'Dieta', category: 'COMIDA'), // Comer todo vs Pasar hambre
    const TopicPair(id: 'c60', realWord: 'Uber Eats', fakeWord: 'Cocinar', category: 'COMIDA'), // App/Moto vs Sartén/Esfuerzo

    // --- FRUTAS Y VERDURAS (Colores y sabores) ---
    const TopicPair(id: 'c61', realWord: 'Plátano', fakeWord: 'Sandía', category: 'COMIDA'), // Amarillo/Curvo vs Verde/Bola gigante
    const TopicPair(id: 'c62', realWord: 'Limón', fakeWord: 'Fresa', category: 'COMIDA'), // Amarillo/Ácido vs Rojo/Dulce
    const TopicPair(id: 'c63', realWord: 'Cebolla', fakeWord: 'Manzana', category: 'COMIDA'), // Llorar/Capas vs Blancanieves/Morder
    const TopicPair(id: 'c64', realWord: 'Ajo', fakeWord: 'Menta', category: 'COMIDA'), // Vampiro/Olor fuerte vs Fresco/Chicle
    const TopicPair(id: 'c65', realWord: 'Tomate', fakeWord: 'Patata', category: 'COMIDA'), // Rojo/Blando vs Marrón/Tierra
    const TopicPair(id: 'c66', realWord: 'Piña', fakeWord: 'Pizza', category: 'COMIDA'), // Fruta/Polémica vs Plato italiano
    const TopicPair(id: 'c67', realWord: 'Aguacate', fakeWord: 'Pan', category: 'COMIDA'), // Verde/Hueso vs Harina/Horno
    const TopicPair(id: 'c68', realWord: 'Calabaza', fakeWord: 'Pepino', category: 'COMIDA'), // Halloween/Naranja vs Ensalada/Verde
    const TopicPair(id: 'c69', realWord: 'Champiñón', fakeWord: 'Lechuga', category: 'COMIDA'), // Hongo/Mario vs Hoja/Ensalada
    const TopicPair(id: 'c70', realWord: 'Naranja', fakeWord: 'Huevo', category: 'COMIDA'), // Gajos/Zumo vs Cáscara/Frito

    // --- CARNES Y PESCADOS ---
    const TopicPair(id: 'c71', realWord: 'Pollo', fakeWord: 'Ternera', category: 'COMIDA'), // Ave/Blanca vs Vaca/Roja
    const TopicPair(id: 'c72', realWord: 'Pescado', fakeWord: 'Jamón', category: 'COMIDA'), // Mar/Espinas vs Cerdo/Salado
    const TopicPair(id: 'c73', realWord: 'Gambas', fakeWord: 'Chuletón', category: 'COMIDA'), // Pelar/Pequeño vs Hueso/Sangre
    const TopicPair(id: 'c74', realWord: 'Pulpo', fakeWord: 'Salchicha', category: 'COMIDA'), // Tentáculos/Gallega vs Perrito/Frankfurt
    const TopicPair(id: 'c75', realWord: 'Atún (Lata)', fakeWord: 'Bogavante', category: 'COMIDA'), // Despensa/Barato vs Lujo/Pinzas
    const TopicPair(id: 'c76', realWord: 'Sushi', fakeWord: 'Cocido', category: 'COMIDA'), // Crudo/Japón vs Hervido/España
    const TopicPair(id: 'c77', realWord: 'Alitas de Pollo', fakeWord: 'Lenguado', category: 'COMIDA'), // Manos/Hueso vs Cubiertos/Plano
    const TopicPair(id: 'c78', realWord: 'Mejillones', fakeWord: 'Bistec', category: 'COMIDA'), // Concha/Naranja vs Carne/Plancha
    const TopicPair(id: 'c79', realWord: 'Sardinas', fakeWord: 'Caviar', category: 'COMIDA'), // Olor fuerte/Barato vs Bolitas/Caro
    const TopicPair(id: 'c80', realWord: 'Cerdo', fakeWord: 'Lechuga', category: 'COMIDA'), // Animal/Grasa vs Planta/Light

    // --- DESAYUNO VS CENA ---
    const TopicPair(id: 'c81', realWord: 'Cereales', fakeWord: 'Sopa', category: 'COMIDA'), // Leche/Mañana vs Caldo/Noche
    const TopicPair(id: 'c82', realWord: 'Tostada', fakeWord: 'Paella', category: 'COMIDA'), // Pan/Rápido vs Arroz/Domingo
    const TopicPair(id: 'c83', realWord: 'Mermelada', fakeWord: 'Ketchup', category: 'COMIDA'), // Fruta/Desayuno vs Tomate/Hamburguesa
    const TopicPair(id: 'c84', realWord: 'Cruasán', fakeWord: 'Ensalada', category: 'COMIDA'), // Bollería/Café vs Lechuga/Cena
    const TopicPair(id: 'c85', realWord: 'Zumo de Naranja', fakeWord: 'Vino', category: 'COMIDA'), // Vitamina/Mañana vs Alcohol/Cena
    
    // --- UTENSILIOS ---
    const TopicPair(id: 'c86', realWord: 'Tenedor', fakeWord: 'Cuchara', category: 'COMIDA'), // Pinchar/Sólido vs Sorber/Líquido
    const TopicPair(id: 'c87', realWord: 'Cuchillo', fakeWord: 'Servilleta', category: 'COMIDA'), // Cortar/Metal vs Limpiar/Papel
    const TopicPair(id: 'c88', realWord: 'Palillos Chinos', fakeWord: 'Batidora', category: 'COMIDA'), // Madera/Manual vs Eléctrico/Ruido
    const TopicPair(id: 'c89', realWord: 'Sartén', fakeWord: 'Nevera', category: 'COMIDA'), // Fuego/Cocinar vs Frío/Guardar
    const TopicPair(id: 'c90', realWord: 'Vaso', fakeWord: 'Plato', category: 'COMIDA'), // Beber/Alto vs Comer/Plano

    // --- SABORES EXTREMOS ---
    const TopicPair(id: 'c91', realWord: 'Picante (Tabasco)', fakeWord: 'Dulce (Azúcar)', category: 'COMIDA'), // Arde/Rojo vs Rico/Blanco
    const TopicPair(id: 'c92', realWord: 'Limón', fakeWord: 'Chocolate', category: 'COMIDA'), // Ácido/Amarillo vs Dulce/Marrón
    const TopicPair(id: 'c93', realWord: 'Sal', fakeWord: 'Pimienta', category: 'COMIDA'), // Blanco/Soso vs Negro/Estornudo
    const TopicPair(id: 'c94', realWord: 'Wasabi', fakeWord: 'Pan', category: 'COMIDA'), // Verde/Picante vs Marrón/Neutro
    const TopicPair(id: 'c95', realWord: 'Café Solo', fakeWord: 'Leche Condensada', category: 'COMIDA'), // Amargo/Negro vs Muy Dulce/Blanco

    // --- MIX RANDOM FINAL ---
    const TopicPair(id: 'c96', realWord: 'Chicle', fakeWord: 'Tragar', category: 'COMIDA'), // Masticar/Tirar vs Comer/Nutrir
    const TopicPair(id: 'c97', realWord: 'Hielo', fakeWord: 'Fuego', category: 'COMIDA'), // Bebida/Frío vs Cocina/Calor
    const TopicPair(id: 'c98', realWord: 'Chef', fakeWord: 'Camarero', category: 'COMIDA'), // Cocina/Gorro vs Mesa/Bandeja
    const TopicPair(id: 'c99', realWord: 'Menú del Día', fakeWord: 'Carta', category: 'COMIDA'), // Barato/Fijo vs Elegir/Variado
    const TopicPair(id: 'c100', realWord: 'Cuenta (Pagar)', fakeWord: 'Propina', category: 'COMIDA'), // Obligatorio/Dolor vs Voluntario/Monedas
// =========================================================
    // 🐾 ANIMALES (100 PARES - ALTO CONTRASTE Y NATURALEZA)
    // =========================================================

    // --- DOMÉSTICOS VS SALVAJES ---
    const TopicPair(id: 'a1', realWord: 'Perro', fakeWord: 'Lobo', category: 'ANIMALES'), // Amigo/Casa vs Peligro/Bosque
    const TopicPair(id: 'a2', realWord: 'Gato', fakeWord: 'León', category: 'ANIMALES'), // Pequeño/Sofá vs Gigante/Selva
    const TopicPair(id: 'a3', realWord: 'Hámster', fakeWord: 'Rata de alcantarilla', category: 'ANIMALES'), // Rueda/Mono vs Sucio/Calle
    const TopicPair(id: 'a4', realWord: 'Conejo', fakeWord: 'Canguro', category: 'ANIMALES'), // Orejas/Pequeño vs Boxeo/Australia
    const TopicPair(id: 'a5', realWord: 'Cerdo', fakeWord: 'Jabalí', category: 'ANIMALES'), // Rosa/Granja vs Colmillos/Bosque
    const TopicPair(id: 'a6', realWord: 'Canario', fakeWord: 'Águila', category: 'ANIMALES'), // Amarillo/Jaula vs Cazador/Cielo
    const TopicPair(id: 'a7', realWord: 'Pez Dorado (Pecera)', fakeWord: 'Tiburón Blanco', category: 'ANIMALES'), // Mascota/Bloop vs Depredador/Mar
    const TopicPair(id: 'a8', realWord: 'Vaca', fakeWord: 'Bisonte', category: 'ANIMALES'), // Leche/Manso vs Estampida/Fuerte
    const TopicPair(id: 'a9', realWord: 'Gallina', fakeWord: 'Pavo Real', category: 'ANIMALES'), // Comer/Huevos vs Plumas/Lujo
    const TopicPair(id: 'a10', realWord: 'Burro', fakeWord: 'Caballo de Carreras', category: 'ANIMALES'), // Lento/Carga vs Rápido/Jockey

    // --- DEPREDADOR VS PRESA (Dieta opuesta) ---
    const TopicPair(id: 'a11', realWord: 'Lobo', fakeWord: 'Oveja', category: 'ANIMALES'), // Comer carne vs Comer hierba
    const TopicPair(id: 'a12', realWord: 'Gato', fakeWord: 'Ratón', category: 'ANIMALES'), // Cazador vs Cazado
    const TopicPair(id: 'a13', realWord: 'Zorro', fakeWord: 'Gallina', category: 'ANIMALES'), // Astuto/Robar vs Poner huevos
    const TopicPair(id: 'a14', realWord: 'Oso', fakeWord: 'Salmón', category: 'ANIMALES'), // Pelo/Bosque vs Escamas/Río
    const TopicPair(id: 'a15', realWord: 'Serpiente', fakeWord: 'Rana', category: 'ANIMALES'), // Reptar/Veneno vs Saltar/Croar
    const TopicPair(id: 'a16', realWord: 'Búho', fakeWord: 'Gusano', category: 'ANIMALES'), // Volar/Noche vs Tierra/Lento
    const TopicPair(id: 'a17', realWord: 'Guepardo', fakeWord: 'Gacela', category: 'ANIMALES'), // Garras/Rápido vs Cuernos/Huida
    const TopicPair(id: 'a18', realWord: 'Orca', fakeWord: 'Foca', category: 'ANIMALES'), // Ballena asesina vs Aplaudir/Hielo
    const TopicPair(id: 'a19', realWord: 'Oso Hormiguero', fakeWord: 'Hormiga', category: 'ANIMALES'), // Lengua larga vs Colonia
    const TopicPair(id: 'a20', realWord: 'Araña', fakeWord: 'Mosca', category: 'ANIMALES'), // Tela/8 patas vs Alas/Molesta

    // --- TAMAÑOS EXTREMOS (David vs Goliat) ---
    const TopicPair(id: 'a21', realWord: 'Elefante', fakeWord: 'Ratón', category: 'ANIMALES'), // Gigante/Trompa vs Diminuto/Queso
    const TopicPair(id: 'a22', realWord: 'Ballena Azul', fakeWord: 'Sardina', category: 'ANIMALES'), // El más grande vs Lata/Pequeño
    const TopicPair(id: 'a23', realWord: 'Jirafa', fakeWord: 'Erizo', category: 'ANIMALES'), // Cuello largo/Alto vs Bolita/Pinchos
    const TopicPair(id: 'a24', realWord: 'Hipopótamo', fakeWord: 'Libélula', category: 'ANIMALES'), // Gordo/Río vs Volar/Insecto
    const TopicPair(id: 'a25', realWord: 'Gorila', fakeWord: 'Mono Tití', category: 'ANIMALES'), // King Kong/Fuerza vs Dedo/Mano
    const TopicPair(id: 'a26', realWord: 'Avestruz', fakeWord: 'Colibrí', category: 'ANIMALES'), // Correr/Huevo gigante vs Volar/Néctar
    const TopicPair(id: 'a27', realWord: 'Cocodrilo', fakeWord: 'Lagartija', category: 'ANIMALES'), // Dientes/Peligro vs Pared/Cola
    const TopicPair(id: 'a28', realWord: 'Tiburón', fakeWord: 'Caballito de Mar', category: 'ANIMALES'), // Miedo/Aleta vs Curioso/Lento
    const TopicPair(id: 'a29', realWord: 'Águila', fakeWord: 'Mosquito', category: 'ANIMALES'), // Majestuoso/Vista vs Picadura/Sangre
    const TopicPair(id: 'a30', realWord: 'Rinoceronte', fakeWord: 'Escarabajo', category: 'ANIMALES'), // Cuerno/Embestir vs Caparazón/Suelo

    // --- HÁBITATS OPUESTOS (Tierra, Mar, Aire) ---
    const TopicPair(id: 'a31', realWord: 'Delfín', fakeWord: 'Mono', category: 'ANIMALES'), // Mar/Nadar vs Árbol/Trepar
    const TopicPair(id: 'a32', realWord: 'Murciélago', fakeWord: 'Topo', category: 'ANIMALES'), // Aire/Cueva techo vs Tierra/Cavar
    const TopicPair(id: 'a33', realWord: 'Pingüino', fakeWord: 'Camello', category: 'ANIMALES'), // Hielo/Frío vs Desierto/Calor
    const TopicPair(id: 'a34', realWord: 'Oso Polar', fakeWord: 'Escorpión', category: 'ANIMALES'), // Nieve/Blanco vs Arena/Veneno
    const TopicPair(id: 'a35', realWord: 'Pez Payaso (Nemo)', fakeWord: 'Loro', category: 'ANIMALES'), // Agua/Arrecife vs Aire/Hablar
    const TopicPair(id: 'a36', realWord: 'Cangrejo', fakeWord: 'Cabra', category: 'ANIMALES'), // Playa/Pinzas vs Montaña/Cuernos
    const TopicPair(id: 'a37', realWord: 'Lombriz', fakeWord: 'Mariposa', category: 'ANIMALES'), // Bajo tierra/Feo vs Aire/Colores
    const TopicPair(id: 'a38', realWord: 'Castor', fakeWord: 'Ardilla', category: 'ANIMALES'), // Río/Presa vs Parque/Nueces
    const TopicPair(id: 'a39', realWord: 'Estrella de Mar', fakeWord: 'Estrella Fugaz', category: 'ANIMALES'), // Fondo mar vs (Trampa conceptual)
    const TopicPair(id: 'a40', realWord: 'Medusa', fakeWord: 'Puercoespín', category: 'ANIMALES'), // Blando/Mar vs Pinchos/Tierra

    // --- VELOCIDAD Y MOVIMIENTO ---
    const TopicPair(id: 'a41', realWord: 'Guepardo', fakeWord: 'Tortuga', category: 'ANIMALES'), // Máxima velocidad vs Lento/Caparazón
    const TopicPair(id: 'a42', realWord: 'Perezoso', fakeWord: 'Liebre', category: 'ANIMALES'), // No moverse vs Correr/Saltar
    const TopicPair(id: 'a43', realWord: 'Caracol', fakeWord: 'Halcón', category: 'ANIMALES'), // Baba/Lento vs Picado/Vuelo
    const TopicPair(id: 'a44', realWord: 'Koala', fakeWord: 'Canguro', category: 'ANIMALES'), // Dormir/Eucalipto vs Saltar/Boxeo
    const TopicPair(id: 'a45', realWord: 'Serpiente', fakeWord: 'Saltamontes', category: 'ANIMALES'), // Reptar/Suelo vs Saltar/Hierba

    // --- CARACTERÍSTICAS FÍSICAS ÚNICAS ---
    const TopicPair(id: 'a46', realWord: 'Jirafa', fakeWord: 'Hipopótamo', category: 'ANIMALES'), // Alto/Delgado vs Bajo/Gordo
    const TopicPair(id: 'a47', realWord: 'Zebra', fakeWord: 'Caballo', category: 'ANIMALES'), // Rayas/Selva vs Liso/Establo
    const TopicPair(id: 'a48', realWord: 'Elefante', fakeWord: 'Rinoceronte', category: 'ANIMALES'), // Trompa/Orejas vs Cuerno/Nariz
    const TopicPair(id: 'a49', realWord: 'Puercoespín', fakeWord: 'Oso Panda', category: 'ANIMALES'), // Pinchos/Dolor vs Suave/Bambú
    const TopicPair(id: 'a50', realWord: 'Camaleón', fakeWord: 'Dálmata', category: 'ANIMALES'), // Cambia color vs Manchas fijas
    const TopicPair(id: 'a51', realWord: 'Tucán', fakeWord: 'Pingüino', category: 'ANIMALES'), // Pico color/Selva vs Frac/Hielo
    const TopicPair(id: 'a52', realWord: 'Flamenco', fakeWord: 'Cuervo', category: 'ANIMALES'), // Rosa/Una pata vs Negro/Terror
    const TopicPair(id: 'a53', realWord: 'Ciempiés', fakeWord: 'Serpiente', category: 'ANIMALES'), // Mil patas vs Cero patas
    const TopicPair(id: 'a54', realWord: 'Pulpo', fakeWord: 'Pez Espada', category: 'ANIMALES'), // Blando/Tinta vs Duro/Nariz
    const TopicPair(id: 'a55', realWord: 'Canguro', fakeWord: 'Vaca', category: 'ANIMALES'), // Bolsa/Salto vs Ubres/Pasto

    // --- SONIDOS Y COMPORTAMIENTO ---
    const TopicPair(id: 'a56', realWord: 'Loro', fakeWord: 'Mimo', category: 'ANIMALES'), // Habla mucho vs (Trampa humana)
    const TopicPair(id: 'a57', realWord: 'Gallo', fakeWord: 'Búho', category: 'ANIMALES'), // Despertador/Día vs Silencio/Noche
    const TopicPair(id: 'a58', realWord: 'Hiena', fakeWord: 'León', category: 'ANIMALES'), // Risa/Carroña vs Rugido/Rey
    const TopicPair(id: 'a59', realWord: 'Grillo', fakeWord: 'Mariposa', category: 'ANIMALES'), // Ruido/Noche vs Silencio/Día
    const TopicPair(id: 'a60', realWord: 'Perro', fakeWord: 'Gato', category: 'ANIMALES'), // Ladra/Leal vs Maúlla/Independiente

    // --- INSECTOS Y BICHOS (El asco vs lo bonito) ---
    const TopicPair(id: 'a61', realWord: 'Mariposa', fakeWord: 'Cucaracha', category: 'ANIMALES'), // Bonita/Flores vs Asco/Cocina
    const TopicPair(id: 'a62', realWord: 'Abeja', fakeWord: 'Avispa', category: 'ANIMALES'), // Miel/Buena vs Pica/Mala
    const TopicPair(id: 'a63', realWord: 'Mariquita', fakeWord: 'Escorpión', category: 'ANIMALES'), // Rojo/Suerte vs Veneno/Muerte
    const TopicPair(id: 'a64', realWord: 'Hormiga', fakeWord: 'Cigarra', category: 'ANIMALES'), // Trabajadora vs Vaga
    const TopicPair(id: 'a65', realWord: 'Mosquito', fakeWord: 'Luciérnaga', category: 'ANIMALES'), // Pica/Sangre vs Brilla/Luz

    // --- ANIMALES DE GRANJA (Utilidad) ---
    const TopicPair(id: 'a66', realWord: 'Vaca', fakeWord: 'Toro', category: 'ANIMALES'), // Leche/Hembra vs Cuernos/Macho
    const TopicPair(id: 'a67', realWord: 'Oveja', fakeWord: 'Cabra', category: 'ANIMALES'), // Lana/Suave vs Leche/Loca
    const TopicPair(id: 'a68', realWord: 'Cerdo', fakeWord: 'Perro', category: 'ANIMALES'), // Comida/Jamón vs Mascota/Amigo
    const TopicPair(id: 'a69', realWord: 'Pato', fakeWord: 'Gallina', category: 'ANIMALES'), // Agua/Cuac vs Tierra/Cocoricó
    const TopicPair(id: 'a70', realWord: 'Burro', fakeWord: 'Unicornio', category: 'ANIMALES'), // Real/Feo vs Fantasía/Bonito

    // --- DINOSAURIOS Y EXTINTOS ---
    const TopicPair(id: 'a71', realWord: 'T-Rex', fakeWord: 'Gallina', category: 'ANIMALES'), // Dientes/Extinto vs Comida/Vivo
    const TopicPair(id: 'a72', realWord: 'Mamut', fakeWord: 'Elefante', category: 'ANIMALES'), // Pelo/Hielo vs Piel/Sabana
    const TopicPair(id: 'a73', realWord: 'Velociraptor', fakeWord: 'Tortuga', category: 'ANIMALES'), // Rápido/Listo vs Lento/Duro
    const TopicPair(id: 'a74', realWord: 'Pterodáctilo', fakeWord: 'Paloma', category: 'ANIMALES'), // Dinosaurio volador vs Rata del aire
    const TopicPair(id: 'a75', realWord: 'Triceratops', fakeWord: 'Rinoceronte', category: 'ANIMALES'), // Tres cuernos vs Un cuerno

    // --- CRIATURAS MARINAS RARAS ---
    const TopicPair(id: 'a76', realWord: 'Caballito de Mar', fakeWord: 'Caballo', category: 'ANIMALES'), // Agua/Pequeño vs Tierra/Grande
    const TopicPair(id: 'a77', realWord: 'Anguila Eléctrica', fakeWord: 'Manguera', category: 'ANIMALES'), // Pez/Chispazo vs Goma/Jardín
    const TopicPair(id: 'a78', realWord: 'Pez Globo', fakeWord: 'Globo de fiesta', category: 'ANIMALES'), // Pinchos/Veneno vs Aire/Explotar
    const TopicPair(id: 'a79', realWord: 'Calamar', fakeWord: 'Anillas de Calamar (Frito)', category: 'ANIMALES'), // Vivo/Tinta vs Comida/Limón
    const TopicPair(id: 'a80', realWord: 'Esponja de Mar', fakeWord: 'Bob Esponja', category: 'ANIMALES'), // Animal real vs Dibujo animado

    // --- MIX RANDOM FINAL ---
    const TopicPair(id: 'a81', realWord: 'Humano', fakeWord: 'Mono', category: 'ANIMALES'), // Ropa/Hablar vs Pelo/Banana
    const TopicPair(id: 'a82', realWord: 'Piojo', fakeWord: 'Gato', category: 'ANIMALES'), // Pelo/Pica vs Pelo/Mimo
    const TopicPair(id: 'a83', realWord: 'Termita', fakeWord: 'Castor', category: 'ANIMALES'), // Come madera/Insecto vs Corta madera/Mamífero
    const TopicPair(id: 'a84', realWord: 'Topo', fakeWord: 'Águila', category: 'ANIMALES'), // Ciego/Tierra vs Vista/Aire
    const TopicPair(id: 'a85', realWord: 'Dragón de Komodo', fakeWord: 'Dragón (Fuego)', category: 'ANIMALES'), // Lagarto real vs Mito
    const TopicPair(id: 'a86', realWord: 'Mofeta', fakeWord: 'Perfume', category: 'ANIMALES'), // Peste/Rallas vs Olor bien/Frasco
    const TopicPair(id: 'a87', realWord: 'Mapache', fakeWord: 'Ladrón', category: 'ANIMALES'), // Antifaz/Basura vs Persona/Cárcel
    const TopicPair(id: 'a88', realWord: 'Suricata', fakeWord: 'Vigilar', category: 'ANIMALES'), // Timón/Rey León vs Acción
    const TopicPair(id: 'a89', realWord: 'Ornitorrinco', fakeWord: 'Pato', category: 'ANIMALES'), // Veneno/Raro vs Normal/Cuac
    const TopicPair(id: 'a90', realWord: 'Axolote', fakeWord: 'Salamandra', category: 'ANIMALES'), // Agua/Rosa/Mexico vs Tierra/Fuego

    // --- CATEGORÍAS GENERALES ---
    const TopicPair(id: 'a91', realWord: 'Mamífero', fakeWord: 'Pez', category: 'ANIMALES'), // Leche/Pulmones vs Huevos/Branquias
    const TopicPair(id: 'a92', realWord: 'Reptil', fakeWord: 'Ave', category: 'ANIMALES'), // Sangre fría/Escamas vs Sangre caliente/Plumas
    const TopicPair(id: 'a93', realWord: 'Carnívoro', fakeWord: 'Herbívoro', category: 'ANIMALES'), // Comer carne vs Comer plantas
    const TopicPair(id: 'a94', realWord: 'Anfibio', fakeWord: 'Insecto', category: 'ANIMALES'), // Rana/Agua vs Bicho/6 patas
    const TopicPair(id: 'a95', realWord: 'Mascota', fakeWord: 'Animal Salvaje', category: 'ANIMALES'), // Casa/Nombre vs Selva/Peligro
    const TopicPair(id: 'a96', realWord: 'Veterinario', fakeWord: 'Médico', category: 'ANIMALES'), // Animales vs Personas
    const TopicPair(id: 'a97', realWord: 'Zoológico', fakeWord: 'Safari', category: 'ANIMALES'), // Jaulas/Ciudad vs Libertad/Coche
    const TopicPair(id: 'a98', realWord: 'Pecera', fakeWord: 'Océano', category: 'ANIMALES'), // Cristal/Casa vs Sal/Mundo
    const TopicPair(id: 'a99', realWord: 'Granja', fakeWord: 'Jungla', category: 'ANIMALES'), // Trabajo/Comida vs Supervivencia
    const TopicPair(id: 'a100', realWord: 'Peluche', fakeWord: 'Animal Real', category: 'ANIMALES'), // Algodón/Cama vs Vivo
   // =========================================================
    // 🎬 CINE Y SERIES (100 PARES - ALTO CONTRASTE)
    // =========================================================

    // --- PELÍCULAS: GÉNEROS OPUESTOS ---
    const TopicPair(id: 'p1', realWord: 'Titanic', fakeWord: 'Fast & Furious', category: 'CINE/TV'), // Barco/Lento/Amor vs Coches/Rápido/Acción
    const TopicPair(id: 'p2', realWord: 'Barbie', fakeWord: 'Oppenheimer', category: 'CINE/TV'), // Rosa/Muñeca vs Bomba/Gris
    const TopicPair(id: 'p3', realWord: 'El Rey León', fakeWord: 'Jurassic Park', category: 'CINE/TV'), // Dibujos/Simba vs Real/T-Rex comiendo gente
    const TopicPair(id: 'p4', realWord: 'Harry Potter', fakeWord: 'Misión Imposible', category: 'CINE/TV'), // Magia/Varitas vs Espías/Tecnología
    const TopicPair(id: 'p5', realWord: 'Star Wars', fakeWord: 'El Diario de Noa', category: 'CINE/TV'), // Espacio/Láser vs Lluvia/Beso
    const TopicPair(id: 'p6', realWord: 'Shrek', fakeWord: 'El Exorcista', category: 'CINE/TV'), // Ogro/Risas vs Demonio/Miedo
    const TopicPair(id: 'p7', realWord: 'Frozen', fakeWord: 'Mad Max', category: 'CINE/TV'), // Hielo/Princesa vs Desierto/Fuego
    const TopicPair(id: 'p8', realWord: 'Avatar (Azules)', fakeWord: 'El Padrino', category: 'CINE/TV'), // Alienígenas/3D vs Mafia/Trajes
    const TopicPair(id: 'p9', realWord: 'Toy Story', fakeWord: 'Saw', category: 'CINE/TV'), // Juguetes/Amistad vs Tortura/Sangre
    const TopicPair(id: 'p10', realWord: 'Spider-Man', fakeWord: 'La La Land', category: 'CINE/TV'), // Héroe/Saltos vs Baile/Jazz

    // --- SERIES: DRAMA VS COMEDIA/FANTASÍA ---
    const TopicPair(id: 'p11', realWord: 'Juego de Tronos', fakeWord: 'Friends', category: 'CINE/TV'), // Dragones/Muerte vs Café/Risas
    const TopicPair(id: 'p12', realWord: 'Breaking Bad', fakeWord: 'Peppa Pig', category: 'CINE/TV'), // Drogas/Calvo vs Cerdo/Niños
    const TopicPair(id: 'p13', realWord: 'Stranger Things', fakeWord: 'Los Bridgerton', category: 'CINE/TV'), // Monstruos/80s vs Vestidos/Época
    const TopicPair(id: 'p14', realWord: 'El Juego del Calamar', fakeWord: 'Bob Esponja', category: 'CINE/TV'), // Muerte/Corea vs Mar/Piña
    const TopicPair(id: 'p15', realWord: 'La Casa de Papel', fakeWord: 'Los Simpson', category: 'CINE/TV'), // Atraco/Rojo vs Amarillo/Familia
    const TopicPair(id: 'p16', realWord: 'The Walking Dead', fakeWord: 'Ted Lasso', category: 'CINE/TV'), // Zombies/Triste vs Fútbol/Feliz
    const TopicPair(id: 'p17', realWord: 'Black Mirror', fakeWord: 'Modern Family', category: 'CINE/TV'), // Tech/Distopía vs Familia/Documental
    const TopicPair(id: 'p18', realWord: 'Vikingos', fakeWord: 'Emily in Paris', category: 'CINE/TV'), // Hachas/Sangre vs Moda/Croissant
    const TopicPair(id: 'p19', realWord: 'The Office', fakeWord: 'Anatomía de Grey', category: 'CINE/TV'), // Oficina/Vergüenza vs Hospital/Llorar
    const TopicPair(id: 'p20', realWord: 'Narcos', fakeWord: 'Pokemon', category: 'CINE/TV'), // Patrón/Coca vs Ash/Pikachu

    // --- SUPERHÉROES VS VILLANOS (O MUNDOS DISTINTOS) ---
    const TopicPair(id: 'p21', realWord: 'Batman', fakeWord: 'Joker', category: 'CINE/TV'), // Héroe/Serio vs Loco/Risa
    const TopicPair(id: 'p22', realWord: 'Iron Man', fakeWord: 'Gandalf', category: 'CINE/TV'), // Robot/Futuro vs Mago/Anillo
    const TopicPair(id: 'p23', realWord: 'Superman', fakeWord: 'Drácula', category: 'CINE/TV'), // Sol/Capa vs Noche/Colmillos
    const TopicPair(id: 'p24', realWord: 'Hulk', fakeWord: 'Minions', category: 'CINE/TV'), // Gigante/Verde vs Enanos/Amarillos
    const TopicPair(id: 'p25', realWord: 'Thor', fakeWord: 'Jack Sparrow', category: 'CINE/TV'), // Martillo/Dios vs Pirata/Ron
    const TopicPair(id: 'p26', realWord: 'Capitán América', fakeWord: 'Darth Vader', category: 'CINE/TV'), // Escudo/Bueno vs Sable/Malo
    const TopicPair(id: 'p27', realWord: 'Wonder Woman', fakeWord: 'Cruella de Vil', category: 'CINE/TV'), // Guerrera/Lazo vs Abrigos/Dálmatas
    const TopicPair(id: 'p28', realWord: 'Deadpool', fakeWord: 'Winnie the Pooh', category: 'CINE/TV'), // Insultos/Rojo vs Miel/Oso
    const TopicPair(id: 'p29', realWord: 'Thanos', fakeWord: 'Yoda', category: 'CINE/TV'), // Chasquido/Grande vs Pequeño/Verde
    const TopicPair(id: 'p30', realWord: 'Los Vengadores', fakeWord: 'La Patrulla Canina', category: 'CINE/TV'), // Salvar mundo/Épico vs Perros/Rescate

    // --- PERSONAJES ICÓNICOS ---
    const TopicPair(id: 'p31', realWord: 'Mickey Mouse', fakeWord: 'Godzilla', category: 'CINE/TV'), // Ratón/Disney vs Monstruo/Japón
    const TopicPair(id: 'p32', realWord: 'James Bond (007)', fakeWord: 'Mr. Bean', category: 'CINE/TV'), // Elegante/Arma vs Torpe/Mudo
    const TopicPair(id: 'p33', realWord: 'Sherlock Holmes', fakeWord: 'Homer Simpson', category: 'CINE/TV'), // Genio/Lupa vs Tonto/Donut
    const TopicPair(id: 'p34', realWord: 'Tarzán', fakeWord: 'Wall-E', category: 'CINE/TV'), // Selva/Grito vs Espacio/Robot
    const TopicPair(id: 'p35', realWord: 'Mario Bros', fakeWord: 'Hannibal Lecter', category: 'CINE/TV'), // Videojuego/Setas vs Caníbal/Máscara
    const TopicPair(id: 'p36', realWord: 'Indiana Jones', fakeWord: 'La Sirenita', category: 'CINE/TV'), // Látigo/Tierra vs Cola/Mar
    const TopicPair(id: 'p37', realWord: 'Forrest Gump', fakeWord: 'Terminator', category: 'CINE/TV'), // Correr/Caja bombones vs Robot/Volveré
    const TopicPair(id: 'p38', realWord: 'Rocky Balboa', fakeWord: 'Mary Poppins', category: 'CINE/TV'), // Boxeo/Ojo morado vs Niñera/Paraguas
    const TopicPair(id: 'p39', realWord: 'Goku', fakeWord: 'Dora la Exploradora', category: 'CINE/TV'), // Kamehameha vs Mochila/Mapa
    const TopicPair(id: 'p40', realWord: 'Neo (Matrix)', fakeWord: 'Shrek', category: 'CINE/TV'), // Gafas/Pastilla vs Ciénaga/Burro

    // --- ESPAÑA (Series y Cine) ---
    const TopicPair(id: 'p41', realWord: 'Aquí no hay quien viva', fakeWord: 'Élite', category: 'CINE/TV'), // Patio/Señoras vs Colegio/Fiesta
    const TopicPair(id: 'p42', realWord: 'Torrente', fakeWord: 'El Laberinto del Fauno', category: 'CINE/TV'), // Sucio/Risas vs Fantasía/Guerra
    const TopicPair(id: 'p43', realWord: 'Paquita Salas', fakeWord: 'La Casa de Papel', category: 'CINE/TV'), // Managers/Torreznos vs Atraco/Plan
    const TopicPair(id: 'p44', realWord: 'Los Serrano', fakeWord: 'Vis a Vis', category: 'CINE/TV'), // Escobilla/Sueño vs Cárcel/Amarillo
    const TopicPair(id: 'p45', realWord: 'Ocho Apellidos Vascos', fakeWord: 'Lo Imposible', category: 'CINE/TV'), // Comedia/Boda vs Tsunami/Llorar
    const TopicPair(id: 'p46', realWord: 'Verano Azul', fakeWord: 'Rec (Zombies)', category: 'CINE/TV'), // Bicicletas/Chanquete vs Miedo/Cámara
    const TopicPair(id: 'p47', realWord: 'Cuéntame cómo pasó', fakeWord: 'Física o Química', category: 'CINE/TV'), // Abuela/Franco vs Adolescentes/Líos
    const TopicPair(id: 'p48', realWord: 'Aída', fakeWord: 'El Orfanato', category: 'CINE/TV'), // Barrio/Luisma vs Fantasmas/Niños
    const TopicPair(id: 'p49', realWord: 'Mortadelo y Filemón', fakeWord: 'Los Otros', category: 'CINE/TV'), // Cómic/Disfraces vs Niebla/Nicole Kidman
    const TopicPair(id: 'p50', realWord: 'Camera Café', fakeWord: 'Isabel (Reina)', category: 'CINE/TV'), // Máquina/Oficina vs Historia/Corona

    // --- CONCEPTOS DE CINE ---
    const TopicPair(id: 'p51', realWord: 'Palomitas', fakeWord: 'Cinta de VHS', category: 'CINE/TV'), // Comida/Crujir vs Antiguo/Rebobinar
    const TopicPair(id: 'p52', realWord: 'Netflix', fakeWord: 'Cine de Verano', category: 'CINE/TV'), // Casa/Manta vs Aire libre/Silla plástico
    const TopicPair(id: 'p53', realWord: 'Oscar (Premio)', fakeWord: 'Tomatazo', category: 'CINE/TV'), // Oro/Discurso vs Crítica/Malo
    const TopicPair(id: 'p54', realWord: 'Director', fakeWord: 'Doble de acción', category: 'CINE/TV'), // Silla/Gritar vs Riesgo/Golpes
    const TopicPair(id: 'p55', realWord: 'Spoiler', fakeWord: 'Tráiler', category: 'CINE/TV'), // Arruinar final vs Anuncio/Hype
    const TopicPair(id: 'p56', realWord: 'Pantalla Verde (Croma)', fakeWord: 'Guion', category: 'CINE/TV'), // Efectos/Falso vs Papel/Letras
    const TopicPair(id: 'p57', realWord: 'Cámara Oculta', fakeWord: 'Musical', category: 'CINE/TV'), // Broma/Realidad vs Cantar/Baile
    const TopicPair(id: 'p58', realWord: 'Créditos', fakeWord: 'Entrada de Cine', category: 'CINE/TV'), // Letras final vs Papel inicio
    const TopicPair(id: 'p59', realWord: 'Butaca', fakeWord: 'Alfombra Roja', category: 'CINE/TV'), // Sentarse/Público vs Famosos/Fotos
    const TopicPair(id: 'p60', realWord: 'Mudo (Cine)', fakeWord: 'IMAX 3D', category: 'CINE/TV'), // Blanco y negro/Piano vs Gafas/Sonido

    // --- ACTORES Y FAMOSOS ---
    const TopicPair(id: 'p61', realWord: 'The Rock (Dwayne Johnson)', fakeWord: 'Timothée Chalamet', category: 'CINE/TV'), // Músculos/Calvo vs Flaco/Pelo
    const TopicPair(id: 'p62', realWord: 'Leonardo DiCaprio', fakeWord: 'Mr. Bean (Rowan Atkinson)', category: 'CINE/TV'), // Guapo/Oscar vs Muecas/Torpe
    const TopicPair(id: 'p63', realWord: 'Will Smith', fakeWord: 'Voldemort', category: 'CINE/TV'), // Príncipe Rap/Bofetada vs Sin nariz/Malo
    const TopicPair(id: 'p64', realWord: 'Jackie Chan', fakeWord: 'Marilyn Monroe', category: 'CINE/TV'), // Karate/Saltos vs Vestido/Rubia
    const TopicPair(id: 'p65', realWord: 'Johnny Depp', fakeWord: 'La Roca', category: 'CINE/TV'), // Pirata/Maquillaje vs Gimnasio
    const TopicPair(id: 'p66', realWord: 'Tom Cruise', fakeWord: 'Yoda', category: 'CINE/TV'), // Misión Imposible/Correr vs Maestro/Verde
    const TopicPair(id: 'p67', realWord: 'Zendaya', fakeWord: 'Meryl Streep', category: 'CINE/TV'), // Joven/Euphoria vs Veterana/Oscar
    const TopicPair(id: 'p68', realWord: 'Adam Sandler', fakeWord: 'Clint Eastwood', category: 'CINE/TV'), // Comedia mala vs Western serio
    const TopicPair(id: 'p69', realWord: 'Jim Carrey', fakeWord: 'Terminator', category: 'CINE/TV'), // Muecas/Verde vs Robot/Serio
    const TopicPair(id: 'p70', realWord: 'Penélope Cruz', fakeWord: 'Miércoles Addams', category: 'CINE/TV'), // Española/Oscar vs Gótica/Trenzas

    // --- DIBUJOS ANIMADOS CLÁSICOS VS MODERNOS ---
    const TopicPair(id: 'p71', realWord: 'Tom y Jerry', fakeWord: 'Rick y Morty', category: 'CINE/TV'), // Gato/Ratón vs Ciencia/Alcohol
    const TopicPair(id: 'p72', realWord: 'Los Picapiedra', fakeWord: 'Futurama', category: 'CINE/TV'), // Piedra/Pasado vs Robots/Futuro
    const TopicPair(id: 'p73', realWord: 'Scooby Doo', fakeWord: 'South Park', category: 'CINE/TV'), // Perro/Misterio vs Insultos/Nieve
    const TopicPair(id: 'p74', realWord: 'Bugs Bunny', fakeWord: 'Attack on Titan', category: 'CINE/TV'), // Zanahoria/Risa vs Gigantes/Sangre
    const TopicPair(id: 'p75', realWord: 'Heidi', fakeWord: 'Padre de Familia', category: 'CINE/TV'), // Abuelito/Montaña vs Peter/Cerveza
    const TopicPair(id: 'p76', realWord: 'Doraemon', fakeWord: 'Death Note', category: 'CINE/TV'), // Gato/Bolsillo vs Cuaderno/Muerte
    const TopicPair(id: 'p77', realWord: 'Oliver y Benji', fakeWord: 'Bluey', category: 'CINE/TV'), // Fútbol/Campo infinito vs Perros/Familia
    const TopicPair(id: 'p78', realWord: 'Shin Chan', fakeWord: 'Frozen', category: 'CINE/TV'), // Culo/Trompa vs Hielo/Let it go
    const TopicPair(id: 'p79', realWord: 'Las Supernenas', fakeWord: 'One Piece', category: 'CINE/TV'), // Niñas/Azúcar vs Piratas/Largo
    const TopicPair(id: 'p80', realWord: 'Pokemon', fakeWord: 'Los Simpson', category: 'CINE/TV'), // Pikachu/Combate vs Homer/Sofá

    // --- SAGAS ENFRENTADAS ---
    const TopicPair(id: 'p81', realWord: 'Marvel', fakeWord: 'Telenovela Turca', category: 'CINE/TV'), // Capas/Efectos vs Amor/Drama
    const TopicPair(id: 'p82', realWord: 'El Señor de los Anillos', fakeWord: 'American Pie', category: 'CINE/TV'), // Anillo/Viaje vs Fiesta/Adolescentes
    const TopicPair(id: 'p83', realWord: 'Crepúsculo', fakeWord: 'Alien', category: 'CINE/TV'), // Vampiros/Amor vs Espacio/Monstruo
    const TopicPair(id: 'p84', realWord: 'Los Juegos del Hambre', fakeWord: 'High School Musical', category: 'CINE/TV'), // Arco/Matar vs Baile/Instituto
    const TopicPair(id: 'p85', realWord: 'Indiana Jones', fakeWord: 'Cincuenta Sombras de Grey', category: 'CINE/TV'), // Látigo/Aventura vs Látigo/Sexo
    const TopicPair(id: 'p86', realWord: 'Harry Potter', fakeWord: 'Grease', category: 'CINE/TV'), // Magia/Escuela vs Rock and Roll/Instituto
    const TopicPair(id: 'p87', realWord: 'Star Wars', fakeWord: 'La Bella y la Bestia', category: 'CINE/TV'), // Espada láser/Espacio vs Amor/Castillo
    const TopicPair(id: 'p88', realWord: 'James Bond', fakeWord: 'La Sirenita', category: 'CINE/TV'), // Espía/Acción vs Mar/Cola
    const TopicPair(id: 'p89', realWord: 'Piratas del Caribe', fakeWord: 'El Diario de Noa', category: 'CINE/TV'), // Barco/Aventura vs Amor/Lluvia
    const TopicPair(id: 'p90', realWord: 'Transformers', fakeWord: 'La Vida es Bella', category: 'CINE/TV'), // Robots/Guerra vs Familia/Esperanza
    // --- CONCEPTOS DE TELEVISIÓN ---
    const TopicPair(id: 'p91', realWord: 'Reality Show', fakeWord: 'Documental', category: 'CINE/TV'), // Famosos/Drama vs Realidad/Naturaleza

  ];

  List<String> getCategories() {
    final categories = _topics.map((t) => t.category).toSet().toList();
    categories.sort(); 
    return ['ALEATORIO', ...categories];
  }

  List<TopicPair> getTopics(String category) {
    if (category == 'ALEATORIO') {
      return _topics;
    }
    return _topics.where((t) => t.category == category).toList();
  }
}