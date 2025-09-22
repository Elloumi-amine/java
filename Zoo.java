public class Zoo {
    private Animal[] animals;
    private String name;
    private String city;
    private int count; // compteur animaux

    // Constante : max 25 animaux
    public static final int NBR_CAGES = 25;

    // Constructeur
    public Zoo(String name, String city, int nbrCages) {
        this.name = name;
        this.city = city;
        this.animals = new Animal[NBR_CAGES];
        this.count = 0;
    }

    // Ajouter un animal (unique + pas dépasser capacité)
    public boolean addAnimal(Animal animal) {
        if (isZooFull()) {
            System.out.println("Le zoo est plein !");
            return false;
        }
        if (searchAnimal(animal) != -1) {
            System.out.println("Cet animal existe déjà dans le zoo !");
            return false;
        }
        animals[count++] = animal;
        return true;
    }

    // Afficher zoo et ses animaux
    public void displayZoo() {
        System.out.println(this.toString()); // utilise le toString()
    }

    // Rechercher un animal
    public int searchAnimal(Animal animal) {
        for (int i = 0; i < count; i++) {
            if (animals[i].equals(animal)) {
                return i;
            }
        }
        return -1;
    }

    // Supprimer un animal
    public boolean removeAnimal(Animal animal) {
        int index = searchAnimal(animal);
        if (index == -1) return false;

        // Décaler les éléments
        for (int i = index; i < count - 1; i++) {
            animals[i] = animals[i + 1];
        }
        animals[--count] = null;
        return true;
    }

    // Vérifier si le zoo est plein
    public boolean isZooFull() {
        return count >= NBR_CAGES;
    }

    // Comparer deux zoos (retourne celui avec le plus d’animaux)
    public static Zoo comparerZoo(Zoo z1, Zoo z2) {
        return (z1.count >= z2.count) ? z1 : z2;
    }

    // Redéfinir toString
    @Override
    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append("Zoo{name='").append(name)
                .append("', city='").append(city)
                .append("', animaux=").append(count)
                .append("/").append(NBR_CAGES).append("}\n");

        sb.append("Liste des animaux:\n");
        for (int i = 0; i < count; i++) {
            sb.append(" - ").append(animals[i]).append("\n");
        }
        return sb.toString();
    }
}