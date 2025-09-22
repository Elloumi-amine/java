public class Main {
    public static void main(String[] args) {
        // Créer animaux
        Animal lion = new Animal("Felidae", "Lion", 5, true);
        Animal eagle = new Animal("Accipitridae", "Eagle", 3, false);
        Animal eagle2 = new Animal("Accipitridae", "Eagle", 3, false); // identique à eagle

        // Créer zoo
        Zoo myZoo = new Zoo("Safari Park", "Tunis", 20);

        // Test ajout
        myZoo.addAnimal(lion);
        myZoo.addAnimal(eagle);
        myZoo.addAnimal(eagle2); // refusé car doublon

        // Affichage
        myZoo.displayZoo();

        // Test recherche
        System.out.println("Recherche lion: " + myZoo.searchAnimal(lion));
        System.out.println("Recherche eagle2: " + myZoo.searchAnimal(eagle2));

        // Test suppression
        myZoo.removeAnimal(lion);
        myZoo.displayZoo();

        // Test isZooFull
        System.out.println("Zoo plein ? " + myZoo.isZooFull());

        // Comparaison de deux zoos
        Zoo zoo2 = new Zoo("Friguia", "Sousse", 15);
        zoo2.addAnimal(new Animal("Canidae", "Wolf", 4, true));

        Zoo bigger = Zoo.comparerZoo(myZoo, zoo2);
        System.out.println("Le zoo le plus grand est: " + bigger);
    }
}