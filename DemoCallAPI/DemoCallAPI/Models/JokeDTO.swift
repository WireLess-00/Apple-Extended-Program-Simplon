//
//  JokeDTO.swift
//  DemoCallAPI
//
//  Created by Apprenant 88 on 04/12/2026.
//

// DTO = Data Transfer Object : structure qui représente exactement les données reçues de l'API (ici en JSON).
// Conforme à "Decodable" pour que JSONDecoder puisse transformer le JSON reçu en objet Swift.
struct JokeDTO: Decodable {
    /*
    // Optimisation : on garde uniquement les champs dont on a vraiment besoin dans l'app !
    // JSONDecoder ignore automatiquement les clés JSON qui ne sont pas déclarées ici.
    // Attention : si tu gardes un champ ici, le nom de la propriété doit correspondre à la clé du JSON
    // (ex. created_at, icon_url).
    let categories: [String]
    let created_at: String
    let icon_url: String
    let id: String
    let updated_at: String
    let url: String
    */

    // Seule propriété utile pour notre écran : le texte de la blague.
    let value: String
}

/*
// Exemple de ce que JSONDecoder produit quand il décode tout le JSON :
JokeDTO(
    categories: ["dev"],
    created_at: "2020-01-05 13:42:19.324003",
    icon_url: <#T##String#>,
    id: <#T##String#>,
    updated_at: <#T##String#>,
    url: <#T##String#>,
    value: <#T##String#>
)
*/

/*
// Exemple réel du JSON renvoyé par l'API https://api.chucknorris.io/jokes/random?category=dev :
 {
   "categories": [
     "dev"
   ],
   "created_at": "2020-01-05 13:42:19.324003",
   "icon_url": "https://api.chucknorris.io/img/avatar/chuck-norris.png",
   "id": "gll-vunmsluzrad8sfafwg",
   "updated_at": "2020-01-05 13:42:19.324003",
   "url": "https://api.chucknorris.io/jokes/gll-vunmsluzrad8sfafwg",
   "value": "No one has ever pair-programmed with Chuck Norris and lived to tell about it."
 }
 */
