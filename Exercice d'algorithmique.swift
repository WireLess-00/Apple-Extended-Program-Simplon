    import Playgrounds

#Playground {
    
    //Exercice 1
    
    func add(number1: Int,number2: Int) -> Int {
        let result = number1 + number2
        return result
    }
    let resultatfunc1 = add(number1: 3, number2: 45)
    print(resultatfunc1)
    /*
    On stock le résultat de la fonction sinon erreur car si on dit à une fonction qu'elle return pour swift c'est
    forcément que l'on vas utiliser le résultat, pour l'utiliser il faut le stocker
    */
    
    /*
     func addFunc(x: Int, y: Int) -> String {
         /*var x = 3
         var y = 45*/
         return "-> \(x) + \(y) = \(x+y)"
     }

     func addFunc2() {
         var x = 3
         var y = 45
         print("-> \(x) + \(y) = \(x+y)")
     }
     */
    
    //Exercice 2
    
    func nameAge(name: String, age: Int) -> String {
        if age >= 18 {
            return("Bonjour \(name), vous êtes majeur")
        } else {
            return("Bonjour \(name), vous êtes mineur")
        }
    }
    let resultatfunc2 = nameAge(name: "Marjorie", age: 24)
    print(resultatfunc2)
    
    /*
     func greetingIfElse(name: String, age: Int) -> String {
         let majMin: String
         if age >= 18 {
             majMin = "majeur"
         } else {
             majMin = "mineur"
         }
         return "Bonjour \(name), vous êtes \(majMin)"
     }
     */
    
    /*
     func greetingTernaire(name: String, age: Int) -> String {
         let minMaj = age >= 18 ? "majeur" : "mineur"
         return "Bonjour \(name), vous êtes \(minMaj)"
     }
     */
    
    //Exercice 3
    
    func tableMult(number: Int) -> [String] {
        var listLines: [String] = []
        for multiplicator in 1...10 {
            let calculationLine = "\(number) x \(multiplicator) = \(number * multiplicator)"
            listLines.append(calculationLine)
        }
        return listLines
    }
    let resultatfunc3 = tableMult(number: 4)
    print(resultatfunc3)
    
    /*
    func multiplicationTable(number: Int) -> [String] {
        var tables: [String] = []
        for table in 1...10 {
            tables.append("\(number) x \(table) = \(number * table)")
        }
        for line in tables {
            print(line)
        }
        return tables
    }
    let result = multiplicationTable(number: 4)
    */
    
    /*
     func tableMulti(n: Int) -> [String] {
         var tab: [String] = []
         
         for i in 1...10 { // range
             tab.append("\(n) x \(i) = \(n*i)")
         }
         return tab
     }
     */
    
    //Exercice 4
    
    func threeNumbers(number1: Int, number2: Int, number3: Int) -> [String] {
        let infoTab = "Le tableau obtenu : \(number1), \(number2), \(number3)"
        let average = Double(number1 + number2 + number3) / 3.0
        let averageValue = "La valeur moyenne est : \(average)"
        let greatest = max(number1, number2, number3)
        let greatestValue = "La plus grande valeur est : \(greatest)"
        return [infoTab, averageValue, greatestValue]
    }
    let resultatfunc4 = threeNumbers(number1: 4, number2: 10, number3: 3)
    print(resultatfunc4)
    
    /*
     func analyseArray(n1: Int, n2: Int, n3: Int) -> [String] {
         let tab = [n1, n2, n3]
         var line1 = "Le tableau obtenu est : "
         var sum = 0
         var max = 0
         
         for number in tab {
             line1.append("\(number), ")
             sum += number
             
             if number > max {
                 max = number
             }
         }

         let average = Double(sum) / Double(tab.count)
         return [
             line1,
             "La valeur moyenne est : \(average)",
             "La plus grande valeur est : \(max)"
         ]
     }
     */
    
    //Exercice 5
    
    func sortedArray(nombres: [Int]) -> [String] {
        let tries = nombres.sorted()
        let numberstab = "Le tableau est : \(nombres)"
        let tabtries = "Le tableau trié est : \(tries)"
        return [numberstab, tabtries]
    }
    let resultatfunc5 = sortedArray(nombres: [1, 6, 3, 7, 2])
    print(resultatfunc5)
    
    func triParBulle(tab: [Int]) -> [Int] {
        /*
        // algo de permutation
        var temp = a // temp = 3
        a = b // a = 4
        b = temp // b = 3
        */
        // Ce bloc commenté illustre le principe de base de l'échange de deux variables (`a` et `b`)
        // en passant par une variable temporaire `temp` afin de ne pas écraser une valeur avant de l'avoir déplacée.
        
        // En Swift, le paramètre `tab` est constant (`let`) par défaut : on copie donc son contenu
        // dans une variable `var array: [Int]` modifiable à l'intérieur de la fonction.
        var array: [Int] = tab // copie du tableau provenant du paramètre de la fonction (let par défaut)
        
        for n in 1...array.count { // 6 itérations
        // Cette ligne représente la boucle extérieure qui répète plusieurs passages complets
        // sur le tableau (autant de tours que d'éléments) pour faire remonter les plus grands nombres à chaque fois.
        // Comme elle est commentée ici, seule la boucle intérieure ci-dessous est exécutée (un seul passage).
        
        // Boucle `for` qui parcourt les indices de `0` jusqu'à `array.count - 1` exclu
        // (donc jusqu'à l'avant-dernier élément), afin de pouvoir comparer `array[i]` avec son voisin `array[i+1]`
        // sans sortir des limites du tableau et provoquer un crash.
        for i in 0..<array.count - 1 { // parcours du tableau (glisser la bulle)
            
            // Compare l'élément courant (`array[i]`) avec l'élément suivant (`array[i+1]`).
            // Si l'élément de gauche est strictement plus grand que celui de droite, ils ne sont pas dans l'ordre croissant.
            if array[i] > array[i+1] {
                // permutation
                // 1. Sauvegarde la valeur de `array[i]` dans `temp` avant de la remplacer.
                var temp = array[i]
                // 2. Place la valeur de droite (`array[i+1]`) à la position de gauche (`array[i]`).
                array[i] = array[i+1]
                // 3. Place l'ancienne valeur de gauche (sauvegardée dans `temp`) à la position de droite (`array[i+1]`).
                array[i+1] = temp
                }
            }
        }
        return array
    }
    let resultat = triParBulle(tab: [5, 2, 7, 9, 1, 3])
    print(resultat)
    
}
