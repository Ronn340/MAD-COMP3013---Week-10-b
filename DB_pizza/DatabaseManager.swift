//
//  DatabaseManager.swift
//  DB_pizza
//
//  Created by ron on 3/10/2025.
//

import UIKit
import CoreData

class DatabaseManager: NSObject {
    
    func addRow(name:String, size:String, price:Double){
        // set the core data to access the Person Entity and declare a context
        guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else {
            return } //use this in every function for DB
        
        let managedContext = appDelegate.persistentContainer.viewContext
        
        let pizza = Pizza(context: managedContext)
        pizza.name = name
        pizza.size = size
        pizza.price = price
        
        do {
            try managedContext.save()
            print("Item is added")
            
        } catch {
            let nserror = error as NSError
            fatalError("Unresolved error \(nserror), \(nserror.userInfo)")
            
        }
        
    }
    
    func retrieveAllRows() -> [String]{
        var records: [String] = []
        guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else {
            return records
        }
        let managedContext = appDelegate.persistentContainer.viewContext
        let fetchRequest: NSFetchRequest<Pizza> = Pizza.fetchRequest()
        do {
            let pizzas = try managedContext.fetch(fetchRequest)
            for pizza in pizzas {
                //for each record, get the values
                let name = pizza.name
                let size = pizza.size
                let price = pizza.price
                //add info to returning records
                records.append("\(name ?? "Unknown") | \(size ?? "Unknown") | $\(price)")

            }
        } catch let error as NSError{
            print("Error \(error)")
            }
            return records
        }
    }

