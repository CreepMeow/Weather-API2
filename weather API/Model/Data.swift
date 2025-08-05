//
//  Data.swift
//  weather API
//
//  Created by imac-3282 on 2025/7/31.
//

import Foundation
import CoreText

struct WeatherData: Codable {
    var success: String
    var result: resultData
    var records: recordsData
}
struct resultData: Codable {
    var resource_id: String
    var fields: [fieldsData]
}
struct fieldsData: Codable {
    var id: String
    var type: String
}
struct recordsData: Codable {
    var Locations: [LocationsData]
}
struct LocationsData: Codable {
    var DatasetDescription: String
    var LocationsName: String
    var Dataid: String
    var Location: [LocationData]
}
struct LocationData: Codable {
    var LocationName: String
    var Geocode: String
    var Latitude: String
    var Longitude: String
    var WeatherElement: [weatherElementData]
}
struct weatherElementData: Codable {
    var ElementName: String
    var Time: [TimeData]
}
struct TimeData: Codable {
    var StartTime: String
    var EndTime: String
    var ElementValue: [ElementValueData]
}
struct ElementValueData: Codable {
    var Temperature: String?
    var MaxTemperature: String?
    var MinTemperature: String?
    var DewPoint: String?
    var RelativeHumidity: String?
    var MaxApparentTemperature: String?
    var MinApparentTemperature: String?
    var MaxComfortIndexDescription: String?
    var MinComfortIndexDescription: String?
    var MinComfortIndex: String?
    var MaxComfortIndex: String?
    var WindSpeed: String?
    var BeaufortScale: String?
    var WindDirection: String?
    var ProbabilityOfPrecipitation: String?
    var Weather: String?
    var WeatherCode: String?
    var UVIndex: String?
    var UVExposureLevel: String?
    var WeatherDescription: String?
}
