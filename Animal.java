public class Animal {
    private String family;
    private String name;
    private int age;
    private boolean isMammal;

    // Constructeur vide
    public Animal() {
        this.family = "mejri";
        this.name = "aziz";
        this.age = 20;
        this.isMammal = true;
    }

    // Constructeur complet
    public Animal(String family, String name, int age, boolean isMammal) {
        this.family = family;
        this.name = name;
        this.age = age;
        this.isMammal = isMammal;
    }

    // Getter
    public String getName() {
        return name;
    }

    // Redéfinir toString pour affichage
    @Override
    public String toString() {
        return "Animal{" +
                "family='" + family + '\'' +
                ", name='" + name + '\'' +
                ", age=" + age +
                ", isMammal=" + isMammal +
                '}';
    }

    // Redéfinir equals pour comparer par contenu
    @Override
    public boolean equals(Object obj) {
        if (this == obj) return true;
        if (!(obj instanceof Animal)) return false;
        Animal other = (Animal) obj;
        return this.name.equals(other.name) &&
                this.family.equals(other.family) &&
                this.age == other.age &&
                this.isMammal == other.isMammal;
    }
}
