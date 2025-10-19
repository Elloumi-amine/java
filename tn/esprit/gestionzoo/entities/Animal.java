package tn.esprit.gestionzoo.entities;


public class Animal {
    private String family;
    String name;
    int age;
    private boolean isMammal;

    public Animal(String family, String name, int age, boolean isMammal) {
        this.family = family;
        this.name = name;
        setAge(age);
        this.isMammal = isMammal;
    }

    public Animal() {
    }

    String getFamily() { return family; }
    String getName() { return name; }
    public int getAge() { return age; }
    boolean getIsMammal() { return isMammal; }


    void setFamily(String family) { this.family = family; }
    void setName(String name) { this.name = name; }

    public void setAge(int age) {
        if (age < 0) {
            throw new IllegalArgumentException("L'âge ne peut pas être négatif");
        }
        this.age = age;
    }

    void setIsMammal(boolean isMammal) { this.isMammal = isMammal; }

    @Override
    public String toString() {
        return "Animal{family='" + family + "', name='" + name + "', age=" + age + ", isMammal=" + isMammal + "}";
    }

    @Override
    public boolean equals(Object obj) {
        if (this == obj) return true;
        if (obj == null || getClass() != obj.getClass()) return false;
        Animal animal = (Animal) obj;
        return name.equals(animal.name);
    }
}