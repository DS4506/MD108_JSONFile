//
//  ExportImport.swift
//  MD1_108_NotesJSON
//
//  Created by Willie Earl on 9/13/25.
//

import Foundation
import CoreData

public struct NoteDTO: Codable, Hashable {
    public let title: String
    public let content: String
    public let timestamp: Date
}
struct NoteKey:Hashable{
    let title:String
    let timestamp:Date
}

// Map Core Data -> DTO
public func makeDTOs(from notes: [Note]) -> [NoteDTO] {
    notes.compactMap {n in
        guard let title = n.title
                let content = n.content
                let ts = n.timestamp else { return nil }
        return NoteDTO(title: title, content: content, timestamp: ts)
        
    }
    
//Fetch all notes with a consistent sort
public func fetchAllNotes(in ctx: NSManagedObjectContext) throws -> [Note] {
        let req: NSFetchRequest<Note> = Note.fetchRequest()
        req.sortDescriptors = [NSSortDescriptor(key: #keyPath(Note.timestamp), ascending: false)]
        return try ctx.fetch(req)
        
        
    }
    
// Mark: - FileManager helpers
public func documentsURL() -> URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }
    
public func printDocumentsURL() {
        let u = documentsURL()
        print("📁 Documents URL:", u.path)
    }
    
    //Programmatic export to Documents with timestamp filename
    @discardableResult
    public func exportNotesToDocuments(_ notes: [Note]) throws -> URL {
        let dtos = makeDTOs(from: notes)
        let data = try JSONEncoder().encode(dtos)
        let stamp = IS08601DateFormatter().string(from: Date()).replacingOccurrences(of: ":", with: "-")
        let url = documentsURL().appendingPathComponent("notes-\(stamp).json")
        try data.write(to: url, options: .atomic)
        print("✅ Exported to:", url.path)
        return url
        
    }
    
    // Decode from Data -> [DTO]
    public func decodeNotes(from data: Data) throws -> [NoteDTO] {
        try JSONDecoder().decode([NoteDTO].self, from: data)
    }
    
    //Import from URL -> Core Data
    public func importNotes(from url: URL, into ctx: NSManagedObjectContext) throws {
        let data = try Data(contentsOf: url)
        let dtos = try decodeNotes(from: data)
        try importNotes(from: dtos, into: ctx, replace: replace)
        
    }
    
// Import from DTOs -> Core Data (replace or merge)
    public func importNotes(from dtos: [NoteDTO], into ctx: NSManagedObjectContext, Replace: Bool) throws{
        if replace
    }
    
