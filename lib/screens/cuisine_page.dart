import 'package:flutter/material.dart';

class CuisinePage extends StatelessWidget {
  const CuisinePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A), // Fond gris foncé
      body: SafeArea(
        child: Column(
          children: [
            // En-tête EXACT comme image
            Container(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '# YOUR FOOD',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          letterSpacing: 0.5,
                          fontFamily: 'Inter',
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Liste Anti-Gaspillage',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white.withOpacity(0.7),
                          fontFamily: 'Inter',
                        ),
                      ),
                    ],
                  ),
                  // Bouton scan (comme sur l'image)
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.2),
                        width: 1,
                      ),
                    ),
                    child: const Icon(
                      Icons.qr_code_scanner,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            // Corps avec scroll
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Section Frigo - ROUGE comme votre image
                        _buildSection(
                          title: 'Frigo',
                          count: 5,
                          color: const Color(0xFFFF3B30), // ROUGE VIF
                          items: [
                            _buildFoodItem(
                              name: 'Tomates',
                              date: '02/07/2024',
                              quantity: 'x3',
                              emojis: '🥕🍅', // CAROTTE et TOMATE
                              color: const Color(0xFFFF3B30),
                            ),
                            _buildFoodItem(
                              name: 'Ravioli',
                              date: '08/07/2024',
                              quantity: 'x1',
                              emojis: '🥔🥬', // POMME DE TERRE et SALADE
                              color: const Color(0xFFFF3B30),
                            ),
                            _buildFoodItem(
                              name: 'Framboise',
                              date: '11/07/2024',
                              quantity: '0.75 kg',
                              emojis: '🍓🍎', // FRAISE et POMME
                              color: const Color(0xFFFF3B30),
                            ),
                            _buildFoodItem(
                              name: 'Jambon',
                              date: '14/07/2024',
                              quantity: '250.00 g',
                              emojis: '🧀🍖', // FROMAGE et VIANDE
                              color: const Color(0xFFFF3B30),
                            ),
                            _buildFoodItem(
                              name: 'Jus d\'orange',
                              date: '17/07/2024',
                              quantity: '40%',
                              emojis: '🍊🍋', // ORANGE et CITRON
                              color: const Color(0xFFFF3B30),
                            ),
                          ],
                        ),

                        const SizedBox(height: 25),

                        // Section Congélateur - BLEU comme votre image
                        _buildSection(
                          title: 'Congélateur',
                          count: 2,
                          color: const Color(0xFF007AFF), // BLEU VIF
                          items: [
                            _buildFoodItem(
                              name: 'Baguette',
                              date: '13/09/2025',
                              quantity: 'x4',
                              emojis: '🥞🥢', // CRÊPE et BAGUETTES
                              color: const Color(0xFF007AFF),
                            ),
                            _buildFoodItem(
                              name: 'Saumon',
                              date: '27/10/2025',
                              quantity: '0.60 kg',
                              emojis: '🐠🐟', // DEUX POISSONS
                              color: const Color(0xFF007AFF),
                            ),
                          ],
                        ),

                        const SizedBox(height: 25),

                        // Section Rando - VERT (implicite dans votre image)
                        _buildSection(
                          title: 'Rando',
                          count: 2,
                          color: const Color(0xFF34C759), // VERT
                          items: [
                            _buildFoodItem(
                              name: 'Pansement',
                              date: null,
                              quantity: 'x4',
                              emojis: '🧂🧅', // SEL et OIGNON
                              color: const Color(0xFF34C759),
                            ),
                            _buildFoodItem(
                              name: 'Bouteille d\'eau',
                              date: null,
                              quantity: '1.50 l',
                              emojis: '💦', // GOUTTE D'EAU
                              color: const Color(0xFF34C759),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget pour une section
  Widget _buildSection({
    required String title,
    required int count,
    required Color color,
    required List<Widget> items,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Titre de section avec compteur
          Padding(
            padding: const EdgeInsets.only(bottom: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      margin: const EdgeInsets.only(right: 10),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: color,
                      ),
                    ),
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                        fontFamily: 'Inter',
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Text(
                    'X$count',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: color,
                      fontFamily: 'Inter',
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Liste des items
          Column(
            children: items,
          ),
        ],
      ),
    );
  }

  // Widget pour un item alimentaire - AVEC EMOJIS EXACTEMENT
  Widget _buildFoodItem({
    required String name,
    required String? date,
    required String quantity,
    required String emojis,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey.shade200,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // CONTENEUR DES EMOJIS - EXACTEMENT COMME IMAGE
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: color.withOpacity(0.2),
                width: 1,
              ),
            ),
            child: Center(
              child: Text(
                emojis,
                style: const TextStyle(fontSize: 24),
                textAlign: TextAlign.center,
              ),
            ),
          ),

          const SizedBox(width: 16),

          // Informations texte
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Nom du produit
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                    fontFamily: 'Inter',
                  ),
                ),

                const SizedBox(height: 6),

                // Date et quantité
                Row(
                  children: [
                    if (date != null)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          date,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade700,
                            fontFamily: 'Inter',
                          ),
                        ),
                      ),
                    if (date != null) const SizedBox(width: 10),
                    Text(
                      quantity,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                        fontFamily: 'Inter',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Bouton d'action (comme sur l'image)
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withOpacity(0.1),
            ),
            child: Center(
              child: Icon(
                Icons.check,
                color: color,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}