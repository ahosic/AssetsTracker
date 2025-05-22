//
//  SecretsStore.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 24.05.25.
//

protocol SecretsStore<Key, Value>: Actor {
    associatedtype Key
    associatedtype Value
    
    func save(value: Value?, for key: Key) throws
    func retrieve(key: Key) -> Value?
}
