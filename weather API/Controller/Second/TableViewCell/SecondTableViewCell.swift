//
//  SecondTableViewCell.swift
//  weather API
//
//  Created by imac-3282 on 2025/7/30.
//

import UIKit

class SecondTableViewCell: UITableViewCell {


    
    @IBOutlet weak var infoTextView: UITextView!
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func configure(with weatherData: WeatherData, index: Int) {
            let location = weatherData.records.Locations[0].Location[0]
            guard let baseTime = location.WeatherElement.first?.Time[index] else { return }
            let startTime = baseTime.StartTime
            let endTime = baseTime.EndTime

            func value(for elementName: String) -> ElementValueData? {
                if let element = location.WeatherElement.first(where: { $0.ElementName == elementName }) {
                    if let time = element.Time.first(where: { $0.StartTime == startTime && $0.EndTime == endTime }) {
                        return time.ElementValue.first
                    }
                }
                return nil
            }
            
            func show(_ value: String?) -> String {
                if let v = value, v != "-" { return v }
                return "無資料"
            }

            // 溫度資料修正
            var temperature: String = "無資料"
            if let tempElement = value(for: "溫度"), let tempValue = tempElement.Temperature, tempValue != "-" {
                temperature = tempValue
            } else if let avgTempElement = value(for: "平均溫度"), let avgTempValue = avgTempElement.Temperature, avgTempValue != "-" {
                temperature = avgTempValue
            }

            let maxApparentTempValue = value(for: "最高體感溫度")
            let minApparentTempValue = value(for: "最低體感溫度")
            let maxComfortValue = value(for: "最大舒適度指數")
            let minComfortValue = value(for: "最小舒適度指數")
            let windSpeedValue = value(for: "風速")
            let windDirectionValue = value(for: "風向")
            let popValue = value(for: "12小時降雨機率")
            let weatherValue = value(for: "天氣現象")
            let uvValue = value(for: "紫外線指數")
            let weatherDescValue = value(for: "天氣預報綜合描述")

            var info = ""
            info += "時間區間：\n\(startTime) ~ \(endTime)\n\n"
            info += "溫度：\(temperature)\n"
            info += "最高體感溫度：\(show(maxApparentTempValue?.MaxApparentTemperature))\n"
            info += "最低體感溫度：\(show(minApparentTempValue?.MinApparentTemperature))\n"
            info += "最大舒適度指數：\(show(maxComfortValue?.MaxComfortIndex))（\(show(maxComfortValue?.MaxComfortIndexDescription))）\n"
            info += "最小舒適度指數：\(show(minComfortValue?.MinComfortIndex))（\(show(minComfortValue?.MinComfortIndexDescription))）\n"
            info += "風速：\(show(windSpeedValue?.WindSpeed)) m/s（蒲福風級：\(show(windSpeedValue?.BeaufortScale))）\n"
            info += "風向：\(show(windDirectionValue?.WindDirection))\n"
            info += "12小時降雨機率：\(show(popValue?.ProbabilityOfPrecipitation))%\n"
            info += "天氣現象：\(show(weatherValue?.Weather))（代碼：\(show(weatherValue?.WeatherCode))）\n"
            info += "紫外線指數：\(show(uvValue?.UVIndex))（\(show(uvValue?.UVExposureLevel))）\n"
            info += "天氣預報綜合描述：\n\(show(weatherDescValue?.WeatherDescription))\n"

            infoTextView.text = info
        }
}
