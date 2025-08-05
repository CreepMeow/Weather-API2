//
//  SecondViewController.swift
//  weather API
//
//  Created by imac-3282 on 2025/7/30.
//

import UIKit

class SecondViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    // MARK: - IBOutlet
    @IBOutlet weak var btnData2: UIButton!
    @IBOutlet weak var tbvWeather: UITableView!
    @IBOutlet weak var pickerArea: UIPickerView!
    // MARK: - Proprtty
    var selectedArea: String?
    var weatherData2: WeatherData?
    // MARK: - LifeCycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tbvWeather.delegate = self
        tbvWeather.dataSource = self
        tbvWeather.register(UINib(nibName: "SecondTableViewCell", bundle: nil), forCellReuseIdentifier: "SecondTableViewCell")
        callAPI()
    }
    // MARK: - UI Setting
    
    // MARK: - IBAcion
    @IBAction func btnData2Tapped(_ sender: UIButton) {
        self.dismiss(animated: true, completion: nil)
    }
    // MARK: - Function
    
    // 定義一個func叫LegitimateURL，並給定參數是原本的URL，並返回url的物件
    func LegitimateURL(requestURL: String) -> URL {
            let legitimateURL = requestURL.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)
            //創建一個url，並強制解包legitimateURL，代表legitimateURL不能為空值
            let url = URL.init(string: legitimateURL!)
            return url!
        }
    
    func callAPI() {
        // 這邊強制解包剛剛選取的selectedArea
        let city = "\(selectedArea!)"
        let requestURL = LegitimateURL(requestURL: "https://opendata.cwa.gov.tw/api/v1/rest/datastore/F-D0047-075?Authorization=CWA-AC274CA4-6BF4-4840-BCA4-DF4B3B8449F5&locationName=" + city)
        //這邊是用URLSession.shared.dataTask發送請求，這是一個異步處理喔，這邊的self是防止閉包的循環引用的問題
        URLSession.shared.dataTask(with: requestURL) { [self] (data, response, error) in
            //錯誤處理，如請求失敗則返回錯誤訊息
            if let error = error {
                print(error.localizedDescription)
            }
            //將response轉換為HTTPURLResponse，並 print出HTTPURLResponse
            if let response = response {
                print("====================")
                print(response as! HTTPURLResponse)
                print("====================")
            }
            if let data = data {
                            let decoder = JSONDecoder()
                            
                            do {
                                self.weatherData2 = try decoder.decode(WeatherData.self, from: data)
                                
                                print("====================")
                                print(weatherData2 ?? "")
                                print("====================")
                                
                                //主線成
                                DispatchQueue.main.async {
                                    self.tbvWeather.reloadData()
                                }
                                
                            } catch {
                                print(error.localizedDescription)
                            }
                        }
                    }.resume()
        }
}
// MARK: - Extexsions
extension SecondViewController {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
            // 根據 weatherData2 決定 cell 數量
            return weatherData2?.records.Locations[0].Location[0].WeatherElement[0].Time.count ?? 0
        }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let cell = tableView.dequeueReusableCell(withIdentifier: "SecondTableViewCell", for: indexPath) as! SecondTableViewCell
            if let weatherData = weatherData2 {
                cell.configure(with: weatherData, index: indexPath.row)
            }
            return cell
        }
    
    func setupTableViewFrame() {
        tbvWeather.frame = CGRect(x: 10, y: 80, width: self.view.frame.width - 20, height: self.view.frame.height - 160)
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 200 // 你可以依需求調整高度
    }
}
