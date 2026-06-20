//
//  PATHService.swift
//  Wolhusen
//
//  Created by Alexander Rohrig on 11/13/25.
//

import OSLog

class PATHService {
    enum PATHError: Error {
        case noFile
        case noData
        case decodeFailure
        case invalidURL
        case urlRequestFailure
    }
    
    enum Endpoint {
        case arrivals, alerts
    }
    
    private let logger = Logger(subsystem: "com.alexanderrohrig.wolhusen",
                                category: "PATHService")
    private let path = "https://www.panynj.gov/bin/portauthority/ridepath.json"
    private let alertsPath = "https://www.panynj.gov/bin/portauthority/alerts?agency=PATH"
    
    var useLocalFile: Bool = false
    
    func arrivals() async -> PATHBoard? {
        var data: Data = Data()
        if useLocalFile {
            guard let localData = try? local(fileName: "2025-11-13T084806") else {
                return nil
            }
            data = localData
        } else {
            guard let apiData = try? await api(endpoint: .arrivals) else {
                return nil
            }
            data = apiData
        }
        guard let decoded = try? decode(data: data) else {
            return nil
        }
        logger.debug("Stations :- \(decoded.results.description)")
        return PATHBoard.from(apiResponse: decoded)
    }
    
    func alerts() async -> PATHAlerts? {
        var data: Data = Data()
        if useLocalFile {
            guard let localData = try? local(fileName: "2026-06-19alerts") else {
                return nil
            }
            data = localData
        } else {
            guard let apiData = try? await api(endpoint: .alerts) else {
                return nil
            }
            data = apiData
        }
        guard let decoded = try? decodeAlerts(data: data) else {
            return nil
        }
        logger.debug("Alerts :- \(decoded.count)")
        let alerts = decoded.map {
            PATHAlert(id: $0.messageid,
                      date: $0.SentDate ?? "",
                      title: $0.TemplateName ?? "",
                      message: $0.SentMessage ?? "",
                      thread: $0.ebid ?? 0)
        }
        return alerts
    }
    
    private func api(endpoint: Endpoint) async throws -> Data {
        var pathString: String
        switch endpoint {
        case .arrivals:
            pathString = path
        case .alerts:
            pathString = alertsPath
        }
        guard let url = URL(string: pathString) else {
            throw PATHError.invalidURL
        }
        let request = URLRequest(url: url)
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            if let httpResponse = response as? HTTPURLResponse {
                logger.info("\(httpResponse.statusCode):\(url.absoluteString)")
            }
            return data
        } catch {
            logger.error("\(error.localizedDescription)")
            throw PATHError.urlRequestFailure
        }
    }
    
    private func local(fileName: String) throws -> Data {
        guard let fileURL = Bundle.main.url(forResource: fileName,
                                            withExtension: "json") else {
            logger.error("Cannot find local JSON file")
            throw PATHError.noFile
        }
        guard let data = try? Data(contentsOf: fileURL) else {
            logger.error("File contains no data")
            throw PATHError.noData
        }
        return data
    }
    
    private func decodeAlerts(data: Data) throws -> [PATHAlertResponse] {
        let decoder = JSONDecoder()
        guard let decoded = try? decoder.decode([PATHAlertResponse].self,
                                                from: data) else {
            logger.error("Cannot decode data")
            throw PATHError.decodeFailure
        }
        return decoded
    }
    
    private func decode(data: Data) throws -> PATHResultsResponse {
        let decoder = JSONDecoder()
        guard let decoded = try? decoder.decode(PATHResultsResponse.self,
                                                from: data) else {
            logger.error("Cannot decode data")
            throw PATHError.decodeFailure
        }
        return decoded
    }
}
