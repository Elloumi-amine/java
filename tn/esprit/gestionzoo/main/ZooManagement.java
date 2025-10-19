package tn.esprit.gestionzoo.main;

import tn.esprit.gestionzoo.entities.*;

class Main {
    public static void main(String[] args) {
        Zoo zoo = new Zoo("Safari Park", "Sousse");

        // === Nouveaux exemples d'animaux aquatiques ===
        Dolphin dolphin1 = new Dolphin("Cétacés", "Blue", 10, true, "Océan Atlantique", 55.0f);
        Dolphin dolphin2 = new Dolphin("Cétacés", "Flash", 7, true, "Mer Rouge", 48.3f);
        Penguin penguin1 = new Penguin("Oiseaux", "Frosty", 2, true, "Arctique", 80.0f);
        Penguin penguin2 = new Penguin("Oiseaux", "Glacier", 5, true, "Antarctique", 90.0f);
        Penguin penguin3 = new Penguin("Oiseaux", "Blizzard", 6, true, "Arctique", 75.0f);

        // Ajout des animaux
        zoo.addAquaticAnimal(dolphin1);
        zoo.addAquaticAnimal(dolphin2);
        zoo.addAquaticAnimal(penguin1);
        zoo.addAquaticAnimal(penguin2);
        zoo.addAquaticAnimal(penguin3);

        System.out.println("=== Instruction 26: Appel de swim() ===");
        zoo.swimAllAquatics();

        System.out.println("\n=== Instruction 27: Profondeur maximale ===");
        System.out.println("Profondeur maximale: " + zoo.maxPenguinSwimmingDepth() + " mètres");

        System.out.println("\n=== Instruction 28: Nombre par type ===");
        zoo.displayNumberOfAquaticsByType();

        System.out.println("\n=== Instruction 31: Test equals() ===");

        // === Nouveaux tests de comparaison ===
        Aquatic dolphinA = new Dolphin("Cétacés", "OceanKing", 8, true, "Océan Indien", 60.0f);
        Aquatic dolphinB = new Dolphin("Cétacés", "OceanKing", 8, true, "Océan Indien", 62.0f);
        Aquatic penguinA = new Penguin("Oiseaux", "Snowball", 3, true, "Antarctique", 45.0f);

        System.out.println("dolphinA equals dolphinB: " + dolphinA.equals(dolphinB));
        System.out.println("dolphinA equals penguinA: " + dolphinA.equals(penguinA));
    }
}
