package tn.esprit.gestionzoo.entities;

public class Terrestrial extends Animal {
    protected int nbrepates;

    public Terrestrial() {}

    public Terrestrial(String name, int age, int nbrepates) {
        super(name, age);
        this.nbrepates = nbrepates;
    }

    @Override
    public String toString() {
        return super.toString() + ", Nombre de pate: " + nbrepates;
    }
}
