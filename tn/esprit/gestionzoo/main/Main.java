package tn.esprit.gestionzoo.main;

import tn.esprit.gestionzoo.entities.Animal;
import tn.esprit.gestionzoo.entities.Zoo;
    public class Main {
        public static void main(String[] args) {

            String name="animal";
            int age=5;
            Animal lion = new Animal(name, age);
            Animal eagle = new Animal("oiseau", "pigon", 3, false);

            Zoo myZoo = new Zoo("belvidaire", "Tunis");

            myZoo.addAnimal(lion);
            myZoo.addAnimal(eagle);
          int find = myZoo.searchAnimal(lion);
            if (find == -1) {
                System.out.println("tn.esprit.gestionzoo.entities.Animal non trouve");
            }
            else {
                System.out.println("tn.esprit.gestionzoo.entities.Animal trouve");
            }




           // myZoo.displayZoo();


           // System.out.println(lion);
        }
    }
